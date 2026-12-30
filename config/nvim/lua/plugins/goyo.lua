return {
    {
        "junegunn/goyo.vim",
        ft = "markdown",

        init = function()
            vim.api.nvim_create_autocmd("FileType", {
                pattern = "markdown",
                callback = function()
                    vim.schedule(function()
                        if vim.bo.filetype == "markdown" then
                            vim.cmd("Goyo")
                        end
                    end)
                end,
            })
        end,

        config = function()
            -- Goyo açıldığında
            vim.api.nvim_create_autocmd("User", {
                pattern = "GoyoEnter",
                callback = function()
                    vim.opt_local.spell = true
                    vim.opt_local.spelllang = { "en_us", "tr" }
                end,
            })

            -- Goyo kapandığında
            vim.api.nvim_create_autocmd("User", {
                pattern = "GoyoLeave",
                callback = function()
                    vim.opt_local.spell = false
                end,
            })
        end,
    },
}

