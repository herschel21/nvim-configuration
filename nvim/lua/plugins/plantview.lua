-- PlantView.nvim: VimTeX-like PlantUML compilation
return {
	"herschel21/plant-view",
	ft = "plantuml",
	-- Neovim has no built-in PlantUML filetype; register it before lazy.nvim
	-- decides whether to load the plugin on `ft = "plantuml"`.
	init = function()
		vim.filetype.add({
			extension = { puml = "plantuml", pu = "plantuml", plantuml = "plantuml", iuml = "plantuml" },
		})
	end,
	config = function()
		require("plantview").setup({
			compile = { format = "pdf" },
			viewer = {
				auto_open = true, -- like tex.nvim: open the PDF after the first compile
				-- PDFs in evince (same as the LaTeX setup), everything else via xdg-open.
				-- txt/utxt always open in a Neovim scratch split.
				command = function(path, format)
					if format == "pdf" then
						vim.system({ "evince", path }, { detach = true })
					else
						vim.ui.open(path)
					end
				end,
			},
		})

		vim.api.nvim_create_autocmd("FileType", {
			pattern = "plantuml",
			callback = function(ev)
				local function map(lhs, rhs, desc)
					vim.keymap.set("n", lhs, rhs, { buffer = ev.buf, desc = "PlantView: " .. desc })
				end
				map("<leader>pc", "<cmd>PlantViewCompile<cr>", "compile")
				map("<leader>pv", "<cmd>PlantViewOpen<cr>", "open/view")
				map("<leader>pt", "<cmd>PlantViewToggle<cr>", "toggle auto compile")
				map("<leader>pk", "<cmd>PlantViewStop<cr>", "stop")
				map("<leader>px", "<cmd>PlantViewClean<cr>", "clean")
				map("<leader>pi", "<cmd>PlantViewInfo<cr>", "info")
				map("<leader>pa", "<cmd>PlantViewCompile txt<cr>", "ASCII preview format")
			end,
		})
	end,
}
