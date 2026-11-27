-- require "ltex-utils".setup {
--     dictionary = {
--         path = vim.fn.stdpath "config" .. "/spell",

--     },
-- }

local config_path = vim.fn.stdpath "config"
-- local on_init = function(client, bufnr)
--     _ = bufnr
--     local spell_file_name = config_path .. '/spell/en.utf-8.add'
--     local spell_file = io.open(spell_file_name, 'r')
--     if spell_file then
--         local dict = client.config.settings.ltex.dictionary['en-US']
--         for line in spell_file:lines() do
--             table.insert(dict, line)
--         end
--         spell_file:close()
--     end
-- end

-- local on_attach = function(client, bufnr)
--     -- require "ltex_extra".setup {
--     --     load_langs = { "en-US", },
--     --     init_check = false,
--     --     path = vim.fn.stdpath "config" .. "/spell",
--     --     log_level = "none",
--     -- }
--     -- require "ltex-utils".on_attach(bufnr)
-- end

-- vim.lsp.config.ltex_plus = {
--     cmd = { "ltex-ls-plus", },
--     filetypes = {
--         'bib',
--         'context',
--         'gitcommit',
--         'html',
--         'markdown',
--         'org',
--         'pandoc',
--         'plaintex',
--         'quarto',
--         'mail',
--         'mdx',
--         'rmd',
--         'rnoweb',
--         'rst',
--         'tex',
--         'typst',
--         'xhtml',
--     },
--     on_attach = on_attach,
--     settings = {
--         ltex = {
--             language = "en-US",
--             enabled = {
--                 'bib',
--                 'context',
--                 'gitcommit',
--                 'html',
--                 'markdown',
--                 'org',
--                 'pandoc',
--                 'plaintex',
--                 'quarto',
--                 'mail',
--                 'mdx',
--                 'rmd',
--                 'rnoweb',
--                 'rst',
--                 'tex',
--                 'latex',
--                 'typst',
--                 'xhtml',
--             },
--             dictionary = { ["en-US"] = {}, },
--             disabledRules = { ["en-US"] = {}, },
--             hiddenFalsePositives = { ["en-US"] = {}, },
--         },
--     },
--     on_init = on_init,
-- }
vim.lsp.config["harper_ls"] = {
    cmd = { 'harper-ls', '--stdio', },
    filetypes = { 'markdown', 'text', 'tex', 'cpp', },
    on_attach = function(_, bufnr)
        for _, win in ipairs(vim.fn.win_findbuf(bufnr)) do
            vim.wo[win].spell = false
        end
    end,
    settings = {
        ["harper-ls"] = {
            userDictPath = config_path .. '/spell/en.utf-8.add',
            fileDictPath = config_path .. "/spell/file-dictionaries",
            ignoredLintsPath = config_path .. "/spell/ignored-lints",
            workspaceDictPath = "",
            linters = { LongSentences = false, },
        },
    },
}

vim.lsp.enable "harper_ls"
