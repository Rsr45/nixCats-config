-- if using it on non nix sysemts
if not require("nixCatsUtils").isNixCats then
    vim.cmd.colorscheme("onedark")
end

require("lze").load({
    { import = "myLuaConf.plugins.mini-base16" },
    { import = "myLuaConf.plugins.mini" },
    -- { import = "myLuaConf.plugins.fff" },
    { import = "myLuaConf.plugins.org" },
    { import = "myLuaConf.plugins.img-clip" },
    {
        "mini.icons",
        for_cat = "general.mini",
        after = function()
            require("mini.icons").setup()
            MiniIcons.mock_nvim_web_devicons()
        end,
    },
    {
        "markdown-preview.nvim",
        for_cat = "general.markdown",
        cmd = { "MarkdownPreview", "MarkdownPreviewStop", "MarkdownPreviewToggle" },
        ft = "markdown",
        keys = {
            {
                "<leader>mp",
                "<cmd>MarkdownPreview <CR>",
                mode = { "n" },
                noremap = true,
                desc = "markdown preview",
            },
            {
                "<leader>ms",
                "<cmd>MarkdownPreviewStop <CR>",
                mode = { "n" },
                noremap = true,
                desc = "markdown preview stop",
            },
            {
                "<leader>mt",
                "<cmd>MarkdownPreviewToggle <CR>",
                mode = { "n" },
                noremap = true,
                desc = "markdown preview toggle",
            },
        },
        before = function()
            vim.g.mkdp_auto_close = 0
        end,
    },
    {
        "vim-sleuth",
        for_cat = "general.always",
        lazy = false,
    },
    {
        "vim-eunuch",
        for_cat = "general.always",
        cmd = {
            "SudoEdit",
            "SudoWrite",
        },
    },
    {
        "promise-async",
        for_cat = "general.extra",
        dep_of = "nvim-ufo",
    },
    {
        "vim-startuptime",
        for_cat = "general.extra",
        cmd = { "StartupTime" },
        before = function(_)
            vim.g.startuptime_event_width = 0
            vim.g.startuptime_tries = 10
            vim.g.startuptime_exe_path = nixCats.packageBinPath
        end,
    },
})
