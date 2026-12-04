return {
    -- add symbols-outline
    {
        "ThePrimeagen/vim-be-good",
    },
    -- { "akinsho/toggleterm.nvim", version = "*", config = true },
    {
        "jiaoshijie/undotree",
        dependencies = "nvim-lua/plenary.nvim",
        config = true,
        keys = { -- load the plugin only when using it's keybinding:
            { "<leader>vu", "<cmd>lua require('undotree').toggle()<cr>" },
        },
    },

    -- { import = "lazyvim.plugins.extras.linting.eslint" },
    -- { import = "lazyvim.plugins.extras.formatting.prettier", opts = { tabWidth = 4 } },
    {
        "stevearc/conform.nvim",
        opts = {
            formatters_by_ft = {
                swift = { "swiftformat" },
                c = { "clangformat" },
                cpp = { "clangformat" },
            },
            formatters = {
                prettier = {
                    prepend_args = { "--tab-width=4", "--config-precedence=prefer-file" },
                },
                swiftformat = {
                    command = "swift-format",
                    stdin = false,
                    args = { "-i", "$FILENAME" },
                },
                clangformat = {
                    command = "clang-format",
                    args = "--style='{BasedOnStyle: llvm, IndentWidth: 4}'",
                },
            },
        },
    },
    {
        "folke/snacks.nvim",
        opts = {
            picker = {
                hidden = true,
                ignored = true,
                sources = {
                    files = {
                        hidden = true,
                        ignored = true,
                        -- exclude = {
                        -- "**/.git/*",
                        --},
                    },
                },
            },
        },
    },
    { "rhysd/conflict-marker.vim" },
    -- {
    --     "Aietes/esp32.nvim",
    -- },
    -- { { dir = "~/.config/nvim/lua/Arduino-Nvim" } },
    {
        "neovim/nvim-lspconfig",
        opts = {
            servers = {
                -- harper_ls = {
                --     settings = {
                --         ["harper_ls"] = {
                --             linters = {
                --                 OrthographicConsistency = false,
                --                 SentenceCapitalization = false,
                --                 SpellCheck = false,
                --             },
                --             dialect = "Canadian",
                --         },
                --     },
                -- },
                verible = {
                    cmd = { "verible-verilog-ls", "--rules_config_search" },
                },
            },
        },
    },
    {
        "sphamba/smear-cursor.nvim",
        opts = {},
    },
    {
        "lervag/vimtex",
        lazy = false, -- we don't want to lazy load VimTeX
        -- tag = "v2.15", -- uncomment to pin to a specific release
        init = function()
            -- VimTeX configuration goes here, e.g.
            vim.g.vimtex_view_method = "zathura"
        end,
    },
    {
        "yousefhadder/markdown-plus.nvim",
        ft = "markdown", -- Load on markdown files by default
        config = function()
            require("markdown-plus").setup({
                -- Configuration options (all optional)
                enabled = true,
                features = {
                    list_management = true, -- Enable list management features
                    text_formatting = true, -- Enable text formatting features
                    headers_toc = true, -- Enable headers and TOC features
                    links = true, -- Enable link management features
                },
                keymaps = {
                    enabled = true, -- Enable default keymaps
                },
                filetypes = { "markdown" }, -- Filetypes to enable the plugin for
            })
        end,
    },
    {
        "amitds1997/remote-nvim.nvim",
        version = "*", -- Pin to GitHub releases
        dependencies = {
            "nvim-lua/plenary.nvim", -- For standard functions
            "MunifTanjim/nui.nvim", -- To build the plugin UI
            "nvim-telescope/telescope.nvim", -- For picking b/w different remote methods
        },
        ssh_config = {
            ssh_config_file_paths = { "$HOME/.ssh/d398zhan@linux.student.cs.uwaterloo.ca", "$HOME/.ssh/config" },
        },
        config = true,
    },
    {
        "saxon1964/neovim-tips",
        version = "*", -- Only update on tagged releases
        lazy = false, -- Load on startup for daily tip
        dependencies = {
            "MunifTanjim/nui.nvim",
            -- OPTIONAL: Choose your preferred markdown renderer (or omit for raw markdown)
            "MeanderingProgrammer/render-markdown.nvim", -- Clean rendering
            -- OR: "OXY2DEV/markview.nvim", -- Rich rendering with advanced features
        },
        opts = {
            -- OPTIONAL: Daily tip mode (default: 1)
            daily_tip = 1, -- 0 = off, 1 = once per day, 2 = every startup
            -- OPTIONAL: Bookmark symbol (default: "🌟 ")
            bookmark_symbol = "🌟 ",
        },
        init = function()
            -- OPTIONAL: Change to your liking or drop completely
            -- The plugin does not provide default key mappings, only commands
            local map = vim.keymap.set
            map("n", "<leader>to", ":NeovimTips<CR>", { desc = "Neovim tips", silent = true })
            map("n", "<leader>tb", ":NeovimTipsBookmarks<CR>", { desc = "Bookmarked tips", silent = true })
            map("n", "<leader>te", ":NeovimTipsEdit<CR>", { desc = "Edit your Neovim tips", silent = true })
            map("n", "<leader>ta", ":NeovimTipsAdd<CR>", { desc = "Add your Neovim tip", silent = true })
            map("n", "<leader>th", ":help neovim-tips<CR>", { desc = "Neovim tips help", silent = true })
            map("n", "<leader>tr", ":NeovimTipsRandom<CR>", { desc = "Show random tip", silent = true })
            map("n", "<leader>tp", ":NeovimTipsPdf<CR>", { desc = "Open Neovim tips PDF", silent = true })
        end,
    },
    {
        "aikhe/wrapped.nvim",
        dependencies = { "nvzone/volt" },
        cmd = { "NvimWrapped" },
        opts = {},
    },
    { "carderne/pi-nvim", opts = {} },
    {
        "Julian/lean.nvim",
        event = { "BufReadPre *.lean", "BufNewFile *.lean" },

        dependencies = {
            -- optional dependencies:

            "nvim-telescope/telescope.nvim", -- for Lean-specific pickers
            -- 'andymass/vim-matchup',          -- for enhanced % motion behavior
            -- 'andrewradev/switch.vim',        -- for switch support
            -- 'tomtom/tcomment_vim',           -- for commenting
        },

        ---@type lean.Config
        opts = { -- see the manual for full configuration options
            mappings = true,
        },
    },
    {
        "R-nvim/R.nvim",
        -- Only required if you also set defaults.lazy = true
        lazy = false,
    },
}
