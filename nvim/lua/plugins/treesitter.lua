return {
	"nvim-treesitter/nvim-treesitter",
	build = ":TSUpdate",
	lazy = false, -- new nvim-treesitter does not support lazy-loading
	dependencies = {
		"nvim-treesitter/nvim-treesitter-textobjects",
	},
	config = function()
		-- Install parsers (async; no-op if already installed)
		require("nvim-treesitter").install({
			"c",
			"cpp",
			"lua",
			"vim",
			"vimdoc",
			"python",
			"bash",
			"markdown",
			"markdown_inline",
			"json",
			"yaml",
			"gitcommit",
			"git_rebase",
			"rust",
			"nix",
			"make",
			"devicetree",
			"kconfig",
		})

		-- Enable treesitter highlighting and indentation per filetype
		local ts_group = vim.api.nvim_create_augroup("treesitter_setup", { clear = true })
		vim.api.nvim_create_autocmd("FileType", {
			group = ts_group,
			callback = function(args)
				if not pcall(vim.treesitter.start, args.buf) then return end
				-- Keep Vim's own indenting where the parser has no indent rules (e.g. make)
				local lang = vim.treesitter.language.get_lang(vim.bo[args.buf].filetype)
				if lang and vim.treesitter.query.get(lang, "indents") then
					vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
				end
			end,
		})

		-- Incremental selection: <C-space> selects the node under the cursor and
		-- then grows to its parent; <bs> goes back to the previous selection.
		-- Ranges are { start_row, start_col, end_row, end_col }, 0-based, end-inclusive.
		local history = {}

		local function node_range(node)
			local sr, sc, er, ec = node:range()
			if ec == 0 and er > sr then -- node ends at a line break
				er = er - 1
				ec = #vim.fn.getline(er + 1)
			end
			return { sr, sc, er, math.max(ec - 1, 0) }
		end

		local function visual_range()
			local a, b = vim.fn.getpos("v"), vim.fn.getpos(".")
			if a[2] > b[2] or (a[2] == b[2] and a[3] > b[3]) then
				a, b = b, a
			end
			return { a[2] - 1, a[3] - 1, b[2] - 1, b[3] - 1 }
		end

		local function select_range(r)
			if vim.fn.mode() ~= "n" then
				vim.cmd("normal! \27") -- leave visual mode first
			end
			vim.api.nvim_win_set_cursor(0, { r[1] + 1, r[2] })
			vim.cmd("normal! v")
			vim.api.nvim_win_set_cursor(0, { r[3] + 1, r[4] })
		end

		vim.keymap.set("n", "<C-space>", function()
			local node = vim.treesitter.get_node()
			if not node then return end
			history = { node_range(node) }
			select_range(history[1])
		end, { desc = "Select treesitter node" })

		vim.keymap.set("x", "<C-space>", function()
			local cur = visual_range()
			if not vim.deep_equal(history[#history], cur) then
				history = { cur } -- selection was changed by hand
			end
			local node = vim.treesitter.get_node({ pos = { cur[1], cur[2] } })
			while node do
				local r = node_range(node)
				local covers = (r[1] < cur[1] or (r[1] == cur[1] and r[2] <= cur[2]))
					and (r[3] > cur[3] or (r[3] == cur[3] and r[4] >= cur[4]))
				if covers and not vim.deep_equal(r, cur) then
					table.insert(history, r)
					select_range(r)
					return
				end
				node = node:parent()
			end
		end, { desc = "Expand treesitter selection to parent node" })

		vim.keymap.set("x", "<bs>", function()
			if #history < 2 or not vim.deep_equal(history[#history], visual_range()) then return end
			table.remove(history)
			select_range(history[#history])
		end, { desc = "Shrink treesitter selection" })

		-- Textobject keymaps (new API)
		local to_select = require("nvim-treesitter-textobjects.select")
		vim.keymap.set({ "x", "o" }, "af", function()
			to_select.select_textobject("@function.outer", "textobjects")
		end, { desc = "Select outer function" })
		vim.keymap.set({ "x", "o" }, "if", function()
			to_select.select_textobject("@function.inner", "textobjects")
		end, { desc = "Select inner function" })
		vim.keymap.set({ "x", "o" }, "ac", function()
			to_select.select_textobject("@class.outer", "textobjects")
		end, { desc = "Select outer class" })
		vim.keymap.set({ "x", "o" }, "ic", function()
			to_select.select_textobject("@class.inner", "textobjects")
		end, { desc = "Select inner class" })
	end,
}
