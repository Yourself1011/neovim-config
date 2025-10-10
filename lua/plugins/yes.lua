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
    {
        "akinsho/toggleterm.nvim",
        version = "*",
        keys = {
            {
                "<leader>td",
                "<cmd>ToggleTerm size=15 dir=git_dir direction=horizontal<cr>",
                desc = "Open a horizontal terminal at the Desktop directory",
            },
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
        opts = function(_, opts)
            -- local esp32 = require("esp32")
            -- opts.servers = opts.servers or {}
            -- opts.servers.clangd = esp32.lsp_config()
            -- opts.setup = function()
            --     local lspconfig = require("lspconfig")
            --     lspconfig.sourcekit.setup({
            --         capabilities = {
            --             workspace = {
            --                 didChangeWatchedFiles = {
            --                     dynamicRegistration = true,
            --                 },
            --             },
            --         },
            --     })
            --     require("Arduino-Nvim.lsp").setup()
            -- end
            -- return opts
        end,
    },
    {
        "sphamba/smear-cursor.nvim",
        opts = {},
    },
}
