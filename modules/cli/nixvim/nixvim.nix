{ config, lib, pkgs, ... }: { 
	programs.nixvim = {
		enable = true;
		defaultEditor = true;
		viAlias = true;
		vimAlias = true;

		extraPackages = with pkgs; [
			ripgrep
			fd

			nil
			lua-language-server
			rust-analyzer
			pyright
			clang-tools
			texlab
			nodePackages.vscode-langservers-extracted

			nixfmt-rfc-style
			stylua
			ruff
			black
			shfmt
			prettierd
			
			vimPlugins.vimtex
			# texpresso
		];

		opts = {
			number = true;
			relativenumber = true;
			signcolumn = "yes";
			termguicolors = true;
			shiftwidth = 4;
			tabstop = 4;
			smartindent = true;
		};

		globals = {
			mapleader = " ";
			maplocalleader = " ";
		};

		plugins = {
			vimtex = {
				enable = true;
				settings = {
					compiler_method = "latexrun";
					view_method = "zathura";
				};
			};
			# texpresso.enable = true;

			lualine.enable = true;
			web-devicons.enable = true;
			neo-tree.enable = true;
			which-key.enable = true;
			trouble = {
				enable = true;
				settings.use_diagnostic_signs = true;
			};
			telescope = {
				enable = true;
				extensions.fzf-native.enable = true;
			};

			treesitter = {
				enable = true;
				settings = {
					highlight.enable = true;
				    indent.enable = true;
				};
			};

			lsp = {
				enable = true;
				servers = {
					texlab.enable = true;
					nil_ls.enable = true;
					lua_ls.enable = true;
					pyright.enable = true;
					clangd.enable = true;
					cssls.enable = true;
					rust_analyzer = { 
						enable = true;
						installCargo = false;
						installRustc = false;
					};

				};
			};


			cmp = {
				enable = true;
				autoEnableSources = false;
				settings.sources = [
            		{ name = "nvim_lsp"; }
            		{ name = "path"; }
            		{ name = "buffer"; }
          		];
				
				settings.mapping = {
					"<C-Space>" = "cmp.mapping.complete()";

    				"<CR>" = "cmp.mapping.confirm({ select = true })";

    				"<Tab>" = "cmp.mapping.select_next_item()";
    				"<S-Tab>" = "cmp.mapping.select_prev_item()";

    				"<C-e>" = "cmp.mapping.abort()";
				};
			};
			cmp-nvim-lsp.enable = true;
      		cmp-path.enable = true;
      		cmp-buffer.enable = true;

			gitsigns.enable = true;
		};

		extraConfigLua = ''
      		-- Better diagnostics UI
      		vim.diagnostic.config({
        		virtual_text = true,
        		float = { 
					border = "rounded",
					source = "if_many",
					header = "",
					prefix = "",
				},
        		signs = true,
        		underline = true,
        		update_in_insert = false,
      		})

      		-- Show diagnostics on hover
      		vim.keymap.set("n", "<leader>dd", vim.diagnostic.open_float, { desc = "Diagnostics float" })
    '';

	};
}
