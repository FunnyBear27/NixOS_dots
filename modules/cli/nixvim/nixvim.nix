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
			# nodePackages.vscode-langservers-extracted

			nixfmt-rfc-style
			stylua
			ruff
			black
			shfmt
			prettierd
			
			vimPlugins.vimtex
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
				texlivePackage = pkgs.texliveFull;
				settings = {
					compiler_method = "latexmk";
					view_method = "zathura";
				};
			};
			# texpresso.enable = true;
			cmp_luasnip.enable = true;
			nvim_autopairs.enable = true;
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
				keymaps = {
					"<leader>ff" = { 
						action = "find_files";
						options.desc = "Find files"; 
					};

					"<leader>fg" = { 
						action = "live_grep";
						options.desc = "Grep in project"; 
					};

					"<leader>fo" = { 
						action = "oldfiles";
						options.desc = "Recently opened files"; 
					};

					"<leader>fb" = { 
						action = "buffers";
						options.desc = "Show open buffers"; 
					};

					"<leader>fs" = { 
						action = "grep_string";
						options.desc = "Search word under cursor"; 
					};

					"<leader>ft" = { 
						action = "treesitter";
						options.desc = "Search Treesitter symbols"; 
					};
				};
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

			luasnip.enable = true;
			friendly-snippets.enable = true;
			cmp = {
				enable = true;
				autoEnableSources = false;
				experimental.ghost_text = true;
				settings.snippet.expand =  ''
         			function(args)
            			require("luasnip").lsp_expand(args.body)
          			end
        			'';
				settings.sources = [
					{ name = "minuet"; }
            		{ name = "nvim_lsp"; }
            		{ name = "path"; }
            		{ name = "buffer"; }
					{ name = "luasnip"; }
          		];
				
				settings.mapping = {
					"<C-Space>" = "cmp.mapping.complete()";

    				"<CR>" = "cmp.mapping.confirm({ select = true })";

    				"<Tab>" = "cmp.mapping.select_next_item()";
    				"<S-Tab>" = "cmp.mapping.select_prev_item()";

    				"<C-e>" = "cmp.mapping.abort()";
				};
			};
			minuet = {
				enable = false;
				config.notify = "debug";
				n_completions = 1;
	            context_window = 20000;
				request_timeout = 6;
				virtualtext = {
        			auto_trigger_ft = {};
        			keymap = {
            			accept = "<A-A>";
            			accept_line = "<A-a>";
						accept_n_lines = "<A-z>";
						prev = "<A-[>";
						next = "<A-]>";
						dismiss = "<A-e>";
        			};
    			};
				provider = "codestral";
				provider_options = {
	                codestral = {
	                    model = "qwen3-coder-30b-a3b";
	                    end_point = "https://inference.server.physik.uni-muenchen.de/v1/fim/completions";
	                    api_key = "CODESTRAL_API_KEY";
	                    stream = true;
	                    optional = {
	                        max_tokens = 120;
	                        temperature = 0.0;
	                    };
	                };
	            };
			};
			cmp-nvim-lsp.enable = true;
      		cmp-path.enable = true;
      		cmp-buffer.enable = true;

			gitsigns.enable = true;

			luasnip.fromLua = [
				{
					paths = ./snippets;
				}
			];

		};


		extraConfigLua = ''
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
			    local ls = require("luasnip")

			vim.keymap.set({ "i", "s" }, "<Tab>", function()
			  if ls.expand_or_jumpable() then
				return "<Plug>luasnip-expand-or-jump"
			  else
				return "<Tab>"
			  end
			end, { expr = true, silent = true })

			vim.keymap.set({ "i", "s" }, "<S-Tab>", function()
			  if ls.jumpable(-1) then
				return "<Plug>luasnip-jump-prev"
			  else
				return "<S-Tab>"
			  end
			end, { expr = true, silent = true })

      		vim.keymap.set("n", "<leader>dd", vim.diagnostic.open_float, { desc = "Diagnostics float" })

			config = function()
	        require('minuet').setup {
	            notify = 'debug',
	            n_completions = 1,
	            context_window = 20000,
	            provider = 'codestral',
	            request_timeout = 6,
	            provider_options = {
	                codestral = {
	                    model = 'qwen3-coder-30b-a3b',
	                    end_point = 'https://inference.server.physik.uni-muenchen.de/v1/fim/completions',
	                    api_key = 'CODESTRAL_API_KEY',
	                    stream = false,
	                    optional = {
	                        stop = { '\n\n' },
	                        max_tokens = 120,
	                        temperature = 0.0,
	                    },
	                },
	            }
	        }
			end
    	'';

		

	};
}
