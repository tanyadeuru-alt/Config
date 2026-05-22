({pkgs,lib , config , ...}: let 
    inherit (lib.options) mkEnableOption;
    inherit (lib.nvim.binds) mkKeymap;
in
{

	vim.vimAlias = true;
	vim.languages = {
	  rust= {enable = true; lsp.enable= true;};
	  nix = {enable = true; lsp.enable= true;};

	};

    vim.theme = {
	enable = true;
	name = "gruvbox";
	style = "dark";

       };

    vim.treesitter = {
    enable = true;
    textobjects.enable = true;
    };
    
    vim.comments.comment-nvim = {
        enable = true;
    };

        vim.options.tabstop =4;
        vim.options.shiftwidth =4;
        vim.lineNumberMode = "number";
        vim.clipboard.enable = true;
        vim.statusline.lualine.enable = true;
        vim.telescope.enable = true;
        vim.autocomplete.nvim-cmp.enable = true;
        vim.binds.whichKey.enable = true;
        vim.ui.colorful-menu-nvim.enable = true;
        vim.visuals.cinnamon-nvim.enable = true;
        vim.visuals.highlight-undo.enable = true;
        vim.autopairs.nvim-autopairs.enable = true;
        vim.mini.surround.enable = true;
        vim.utility.motion.flash-nvim.enable = true;
        vim.ui.colorizer.enable = true;
        vim.notes.neorg ={
             enable = true;
             treesitter.enable=true;
        };
        vim.navigation.harpoon= {
            enable = true;
            mappings = {
                markFile = "<leader>hx";
                listMarks = "<leader>hxl";
                file1 = "<leader>hx1"; 
                file2 = "<leader>hx2"; 
                file3 = "<leader>hx3"; 
                file4 = "<leader>hx4"; 
            };
        };
        vim.keymaps = [
          {
            key = "<leaderff>";
            mode = "n";
            action = ":Telescope find_files<CR>";
          }

          {
            key= "jk";
            mode = "i";
            action = "<ESC>";
          }

          {
            key= ">";
            mode = "v";
            action = ">gv";
          }

          {
            key= "<";
            mode = "v";
            action = "<gv";
          }

          {
            key= "p";
            mode = "v";
            action = " \"_dP";
          }

#           {
#           keys = "<A-j>";
#           mode = "v";
#           action = ":m .+1<CR>==";
#           }

#          {
#            keys = "<A-k>";
#            mode = "v";
#           action = ":m .-1<CR>==";
#         }
#
#           ^=st 
#           $=ed

          {
            key= "<S-b>";
            mode =  ["n"  "v"];
            action = "^";
          }

          {
            key= "<S-e>";
            mode = ["n"  "v"];
            action = "$";
          }

          {

            key = "<S-k>";
            mode = "n";
            action = ":m-2<CR>";
          }

          {

            key = "<S-j>";
            mode = "n";
            action = ":m+ <CR>";
          }


          {
            key = "<S-j>";
            mode = "v";
            action = ":m '>+1<CR>gv=gv";
            desc = "move selected text down";
          }

          {

            key = "<S-k>";
            mode = "v";
            action = ":m '<-2<CR>gv=gv";
            desc = "move selected text up";
          }


        ];


})
