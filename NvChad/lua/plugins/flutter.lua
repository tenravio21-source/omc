return {
	"nvim-flutter/flutter-tools.nvim",
	ft = { "dart" },
	dependencies = {
		"nvim-lua/plenary.nvim",
		"stevearc/dressing.nvim",
	},
	-- Mappings grouped under <leader>F
	keys = {
		{ "<leader>Ff", "<cmd>FlutterRun<CR>", desc = "Flutter Run" },
		{ "<leader>Fq", "<cmd>FlutterQuit<CR>", desc = "Flutter Quit" },
		{ "<leader>Fr", "<cmd>FlutterReload<CR>", desc = "Flutter Hot Reload" },
		{ "<leader>FR", "<cmd>FlutterRestart<CR>", desc = "Flutter Hot Restart" },
		{ "<leader>Fd", "<cmd>FlutterDevices<CR>", desc = "Flutter Devices" },
		{ "<leader>Fe", "<cmd>FlutterEmulators<CR>", desc = "Flutter Emulators" },
		{ "<leader>Fc", "<cmd>FlutterToggleDeviceLog<CR>", desc = "Flutter Toggle Device Log" },
		{ "<leader>Fo", "<cmd>FlutterOutlineToggle<CR>", desc = "Flutter Outline Toggle" },
	},
	config = function()
		vim.api.nvim_create_autocmd("LspAttach", {
			group = vim.api.nvim_create_augroup("FlutterNativeDocumentColor", { clear = true }),
			callback = function(args)
				local client = vim.lsp.get_client_by_id(args.data.client_id)
				if
					vim.bo[args.buf].filetype == "dart"
					and client
					and client:supports_method("textDocument/documentColor")
				then
					vim.lsp.document_color.enable(true, { bufnr = args.buf }, { style = "virtual" }) --
				end
			end,
		})

		require("flutter-tools").setup({
			ui = {
				border = "rounded",
				notification_style = "native",
			},
			decorations = {
				statusline = {
					app_version = false,
					device = true,
				},
			},
			widget_guides = {
				enabled = true,
			},
			closing_tags = {
				highlight = "ErrorMsg",
				prefix = "//",
				enabled = true,
			},
			lsp = {
				settings = {
					showTodos = true,
					completeFunctionCalls = true,
					enableSnippets = true,
				},
			},
		})
	end,
}
