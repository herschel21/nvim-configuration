return {
	"rmagatti/auto-session",
	lazy = false, -- Must be eager: VimEnter fires before lazy plugins load, so auto_restore would never run
	keys = {
		{ "<leader>wr", "<cmd>AutoSession search<cr>", desc = "Session search" },
		{ "<leader>ws", "<cmd>AutoSession save<cr>", desc = "Save session" },
		{ "<leader>wa", "<cmd>AutoSession toggle<cr>", desc = "Toggle autosave" },
		{ "<leader>wd", "<cmd>AutoSession delete<cr>", desc = "Delete session" },
	},
	opts = {
		-- Session management
		enabled = true,
		auto_save = false,
		auto_restore = true,
		auto_create = true,

		-- Simple session naming
		session_lens = {
			load_on_setup = false,
		},

		-- Directory handling
		suppressed_dirs = {
			"~/",
			"~/Downloads",
			"/",
		},

		-- File type filtering
		bypass_save_filetypes = {
			"alpha",
			"dashboard",
			"NvimTree",
			"notify",
		},

		-- Simple hooks - just close nvim-tree before saving
		pre_save_cmds = {
			"NvimTreeClose",
		},

		post_restore_cmds = {
			function()
				-- Refresh lualine after restore
				if package.loaded.lualine then
					require("lualine").refresh()
				end
			end,
		},

		-- Cleanup
		close_unsupported_windows = true,

		-- Logging
		log_level = "error",
	},
}
