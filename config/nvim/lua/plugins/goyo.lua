return {
    {
        "junegunn/goyo.vim",
        ft = "markdown",

        config = function()
            -- Goyo açıldığında spellcheck
            vim.api.nvim_create_autocmd("User", {
                pattern = "GoyoEnter",
                callback = function()
                    vim.opt_local.spell = true
                    vim.opt_local.spelllang = { "en_us", "tr" }
                end,
            })

            -- Goyo kapandığında spellcheck
            vim.api.nvim_create_autocmd("User", {
                pattern = "GoyoLeave",
                callback = function()
                    vim.opt_local.spell = false
                end,
            })

            -- Markdown dosyalarında otomatik Goyo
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

            -- İlk Markdown dosyasını da yakala
            if vim.bo.filetype == "markdown" then
                vim.schedule(function()
                    vim.cmd("Goyo")
                end)
            end
        end,
    },
}

