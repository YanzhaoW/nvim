local lazypath = vim.fn.stdpath "data" .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
    vim.fn.system {
        "git",
        "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable", -- latest stable release
        lazypath,
    }
end

vim.opt.rtp:prepend(lazypath)

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

require "lazy".setup {
    ui = { border = "double", },
    install = { colorscheme = { "habamax", }, },
    -- My plugins here
    "tpope/vim-surround",

    "numToStr/comment.nvim",

    "nvim-tree/nvim-web-devicons",

    { "catppuccin/nvim",                 name = "catppuccin", priority = 1000, },

    "nvim-lualine/lualine.nvim",

    { "nvim-treesitter/nvim-treesitter", lazy = false,        branch = "main", build = ":TSUpdate", },

    "jacksonhvisuals/nvim-treesitter-cpp-tools",

    { "dstein64/vim-startuptime", lazy = true,                                             cmd = { "StartupTime", }, },

    "ethanholz/nvim-lastplace",

    { "ojroques/nvim-osc52",      opts = { max_length = 0, silent = true, trim = false, }, },

    --colorscheme:
    "navarasu/onedark.nvim",

    { "ellisonleao/gruvbox.nvim", priority = 1000, },

    "rebelot/kanagawa.nvim",

    -- git plugins:
    "tpope/vim-fugitive",

    { "lewis6991/gitsigns.nvim",  keys = require "keymapping".gitsigns, config = require "plugins.others".gitsings, },

    -- lsp plugins
    -- "nvimtools/none-ls.nvim",
    "mfussenegger/nvim-lint",
    -- "Civitasv/cmake-tools.nvim",

    { "mason-org/mason.nvim",     opts = { PATH = "append", }, },

    "WhoIsSethDaniel/mason-tool-installer.nvim",

    "williamboman/mason-lspconfig.nvim",

    'skywind3000/asyncrun.vim',

    "nvim-lua/lsp-status.nvim",

    { "luukvbaal/statuscol.nvim", opts = require "plugins.others".statuscol, },

    "neovim/nvim-lspconfig",

    -- { "jhofscheier/ltex-utils.nvim", event = "LspAttach", },

    -- 'akinsho/toggleterm.nvim',

    "tamago324/nlsp-settings.nvim",

    { "stevearc/conform.nvim",     keys = require "keymapping".conform, },

    -- "p00f/clangd_extensions.nvim",
    -- 'mfussenegger/nvim-lint',

    -- misc
    { "akinsho/git-conflict.nvim", opts = {},                                                                                                                   version = "*", },
    { "ahmedkhalf/project.nvim",   opts = { detection_methods = { "pattern", "lsp", }, patterns = { "CMakePresets.json", "build", "conanfile.py", ".git", }, }, name = "project_nvim", },

    -- { "lewis6991/hover.nvim",      keys = require "keymapping".hover, },

    { "folke/snacks.nvim",         priority = 1000,                                                                                                             lazy = false,          keys = require "keymapping".snacks, },

    {
        "folke/trouble.nvim",
        opts = {},
        cmd = "Trouble",
        keys = require "keymapping".trouble(),
        dependencies = { "nvim-tree/nvim-web-devicons", },
    },

    {
        "folke/todo-comments.nvim",
        lazy = false,
        dependencies = { "nvim-lua/plenary.nvim", },
        keys = require "keymapping".todo,
        opts = {},
    },
    { "stevearc/oil.nvim",  dependencies = { "nvim-tree/nvim-web-devicons", }, keys = require "keymapping".oil, },
    { "refractalize/oil-git-status.nvim", dependencies = {
        "stevearc/oil.nvim",
    }, },

    -- for unix color output
    { "m00qek/baleia.nvim", },
    -- {
    --     "schrieveslaach/sonarlint.nvim",
    --     url = "https://gitlab.com/schrieveslaach/sonarlint.nvim",
    -- },

    -- debugger
    "mfussenegger/nvim-dap",
    { "rcarriga/nvim-dap-ui", dependencies = { "mfussenegger/nvim-dap", "nvim-neotest/nvim-nio", }, },

    -- -- testing
    -- {
    --     "nvim-neotest/neotest",
    --     dependencies = {
    --         "nvim-neotest/nvim-nio",
    --         "nvim-lua/plenary.nvim",
    --         "antoinemadec/FixCursorHold.nvim",
    --         "nvim-treesitter/nvim-treesitter",
    --         "orjangj/neotest-ctest",
    --         "alfaix/neotest-gtest",
    --     },
    -- },


    {
        "folke/lazydev.nvim",
        ft = "lua",
        dependencies = {
            "LelouchHe/xmake-luals-addon",
        },
        opts = {
            library = {
                {
                    path = "xmake-luals-addon/library",
                    files = { "xmake.lua", },
                },
            },
        },
    },

    --snippet
    {
        "L3MON4D3/LuaSnip",
        -- follow latest release.
        version = "v2.*", -- Replace <CurrentMajor> by the latest released major (first number of latest release)
        build = "make install_jsregexp",
        dependencies = { "rafamadriz/friendly-snippets", "benfowler/telescope-luasnip.nvim", },
        config = function(_, opts)
            if opts then
                require "luasnip".config.setup(opts)
            end
            vim.tbl_map(function(type)
                require("luasnip.loaders.from_" .. type).lazy_load()
            end, { "vscode", "snipmate", "lua", })
            -- friendly-snippets - enable standardized comments snippets
            require "luasnip".filetype_extend("typescript", { "tsdoc", })
            require "luasnip".filetype_extend("lua", { "luadoc", })
            require "luasnip".filetype_extend("python", { "pydoc", })
            require "luasnip".filetype_extend("cpp", { "cppdoc", })
            require "luasnip".filetype_extend("sh", { "shelldoc", })
        end,
    },

    -- "cmp
    {
        "hrsh7th/nvim-cmp",
        dependencies = {
            "hrsh7th/cmp-buffer",
            "hrsh7th/cmp-nvim-lsp",
            "hrsh7th/cmp-cmdline",
            "hrsh7th/cmp-path",
            "saadparwaiz1/cmp_luasnip",
            "L3MON4D3/LuaSnip",
        },
    },

    -- latex
    require "plugins.vimtex",
}

-- load plugin settings:
require "plugins.snacks_config"
require "plugins.colorscheme"
require "plugins.barbar"
require "plugins.treesitter"
require "plugins.mason"
require "plugins.cmp"
require "plugins.nvimlastplace"
require "plugins.nvimcomment"
require "plugins.nvim_lint"
require "plugins.others"
require "plugins.oil"
require "plugins.conform"
require "plugins.cpp_tools"
require "plugins.lualine"
require "plugins.debugger"
-- require "plugins.neo_test"
