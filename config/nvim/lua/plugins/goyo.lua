return {
    {
        "junegunn/goyo.vim",
        ft = "markdown",

        config = function()
            -- Goyo açıldığında
            vim.api.nvim_create_autocmd("User", {
                pattern = "GoyoEnter",
                callback = function()
                    vim.opt.spell = true
                    vim.opt.spelllang = { "en_us", "tr" }
                end,
            })

            -- Goyo kapandığında
            vim.api.nvim_create_autocmd("User", {
                pattern = "GoyoLeave",
                callback = function()
                    vim.opt.spell = false
                end,
            })
        end,
    },
}

