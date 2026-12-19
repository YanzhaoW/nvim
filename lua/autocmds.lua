-- cmp:
local cmp_toggle = function()
    if vim.g.cmp_disable_enable_toggle == true then
        vim.g.cmp_disable_enable_toggle = false
        print "autocomplete is OFF"
    else
        vim.g.cmp_disable_enable_toggle = true
        print "autocomplete is ON"
    end
end

-- vim.api.nvim_buf_create_user_command(0, "CmpToggle", cmp_toggle, {})
vim.api.nvim_create_user_command("CmpToggle", cmp_toggle, {})

vim.api.nvim_create_user_command("InlayToggle", function()
    vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
end, {})

vim.api.nvim_create_autocmd({ "FileType", }, {
    pattern = { "cpp", "python", "lua", "cmake", "tex", "typescript", "javascript", "typescriptreact", },
    callback = function(event)
        vim.g.cmp_disable_enable_toggle = true
        -- make script
        if event.match == "cpp" or event.match == "c" or event.match == "tex" then
            vim.opt_local.makeprg = "cmake --build ./build --"
        elseif event.match == "cmake" then
            vim.opt_local.makeprg = "cmake -B ./build -S ."
        elseif event.match == "typescript" or event.match == "javascript" or event.match == "typescriptreact" then
            vim.opt_local.makeprg = "npm run build"
        else
        end
    end,
})

vim.api.nvim_create_autocmd({ "FileType", }, {
    pattern = { "cpp", "python", "lua", "typescript", "javascript", "typescriptreact", },
    callback = function(_)
        vim.treesitter.start()
    end,
})

vim.api.nvim_create_autocmd({ "FileType", }, {
    pattern = { "markdown", "cmake", },
    callback = function()
        vim.treesitter.stop()
    end,
})

vim.api.nvim_create_autocmd("ColorScheme",
    {
        callback = function()
            require "plugins.colorscheme".SetSemHi()
            vim.api.nvim_set_hl(0, "WinSeparator", { fg = "#666666", bg = "NONE", })
        end,
    })

vim.api.nvim_create_autocmd("QuitPre", {
    callback = function()
        local invalid_win = {}
        local wins = vim.api.nvim_list_wins()
        for _, w in ipairs(wins) do
            local bufname = vim.api.nvim_buf_get_name(vim.api
                .nvim_win_get_buf(w))
            if bufname:match "NvimTree_" ~= nil then
                table.insert(invalid_win, w)
            end
        end
        if #invalid_win == #wins - 1 then
            -- Should quit, so we close all invalid windows.
            for _, w in ipairs(invalid_win) do
                vim.api.nvim_win_close(w, true)
            end
        end
    end,
})

local my_augroup = vim.api.nvim_create_augroup("mygroup",
    { clear = true, })

-- vim.api.nvim_create_autocmd("FileType", {
--     -- pattern = { "text", "tex", "markdown", "rst", }, -- disable spellchecking for these filetypes
--     pattern = { "text", "tex", "rst", }, -- disable spellchecking for these filetypes
--     -- command = "setlocal spell spelllang=en_us,de_de | set spellcapcheck= | syntax spell toplevel",
--     command =
--     "setlocal spell spelllang=en_us | set spellcapcheck= | syntax spell toplevel",
--     group = my_augroup,
-- })

vim.api.nvim_create_autocmd("FileType", {
    pattern = { "rst", }, -- disable spellchecking for these filetypes
    callback = function()
        vim.opt_local.tabstop = 2
        vim.opt_local.shiftwidth = 2
        vim.opt_local.expandtab = true
        vim.bo.softtabstop = 2
    end,
    -- command = "setlocal spell spelllang=en_us,de_de | set spellcapcheck= | syntax spell toplevel",
    -- command = "setlocal spell spelllang=en_us | set spellcapcheck= | syntax spell toplevel",
    group = my_augroup,
})

-- vim.api.nvim_create_autocmd("FileType", {
--     pattern = { "qf", }, -- disable spellchecking for these filetypes
--     callback = function(event)
--         vim.cmd "wincmd L"
--         -- vim.schedule(function()
--         --     if vim.api.nvim_buf_is_valid(event.buf) then
--         --         vim.bo[event.buf].modifiable = true
--         --         vim.bo[event.buf].bufhidden = "wipe"
--         --     end
--         -- end)
--         -- vim.api.nvim_create_autocmd({ "TextChanged", "TextChangedI", }, {
--         --     buffer = event.buf,
--         --     callback = function()
--         --         vim.bo[event.buf].modified = false
--         --     end,
--         -- })
--     end,
--     group = my_augroup,
-- })

vim.api.nvim_create_autocmd("BufRead",
    { pattern = { "*.icc", "*.cppm", "*.inc", }, command = "setlocal filetype=cpp", })

vim.api.nvim_create_autocmd("BufRead",
    { pattern = { "*.mac", }, command = "setlocal filetype=bash", })

vim.api.nvim_create_autocmd("User", {
    pattern = { "TelescopePreviewerLoaded", }, -- disable spellchecking for these filetypes
    command = "setlocal wrap",
    group = my_augroup,
})

vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(ev)
        local client = vim.lsp.get_client_by_id(ev.data.client_id)
        if not client then
            return
        end
        vim.bo[ev.buf].omnifunc = "v:lua.vim.lsp.omnifunc"
        require "keymapping".lsp(client, ev.buf)
    end,
})

local spell_sync = function()
    print "syncing spell files...."
    vim.cmd "mkspell ~/.config/nvim/spell/en.utf-8.add"
end

vim.api.nvim_create_user_command("SpellSync", spell_sync, {})

vim.api.nvim_create_user_command("Gcb", function(branch)
    require "gitsigns".change_base(branch.args, true)
end, { nargs = 1, })

vim.api.nvim_create_user_command("Gdiff", function(branch)
    require "gitsigns".diffthis(branch.args)
end, { nargs = 1, })

local osc = vim.api.nvim_create_augroup("OSCYank", { clear = true, })
vim.api.nvim_create_autocmd({ "TextYankPost", }, {
    group = osc,
    callback = function()
        local event = vim.v.event
        if event.operator == "y" and event.regname == "" then
            require "osc52".copy_register '"'
        end
    end,
})

-- auto folds
_G.fold_on_dox_comments = function()
    local line = vim.fn.getline(vim.v.lnum)
    if line:match "^%s*/%*%*%s*$" then
        return ">1"
    elseif line:match "^%s*%*/%s*$" then
        return "<1"
    end
    return "="
end

vim.api.nvim_create_autocmd("FileType", {
    pattern = { "cpp", },
    callback = function()
        vim.opt.foldenable = true
        vim.opt.foldmethod = "expr"
        vim.o.foldexpr = 'v:lua.fold_on_dox_comments()'
    end,
})

vim.api.nvim_create_autocmd("LspTokenUpdate", {
    pattern = { "*.cpp", "*.hpp", "*.cxx", "*.h", },
    callback = function(args)
        local token = args.data.token
        -- print("type: " .. token.type)
        -- for key, val in pairs(token.modifiers) do
        --     print("key: " .. key.. "val: " .. tostring(val))
        -- end
        if token.type == "class" and token.modifiers.defaultLibrary then
            vim.lsp.semantic_tokens.highlight_token(
                token, args.buf, args.data.client_id, "@lsp.typemod.class.defaultLibrary")
        end
        if token.type == "namespace" and token.modifiers.defaultLibrary then
            vim.lsp.semantic_tokens.highlight_token(
                token, args.buf, args.data.client_id, "@lsp.typemod.namespace.defaultLibrary")
        end
        if token.type == "enum" and token.modifiers.globalScope then
            vim.lsp.semantic_tokens.highlight_token(
                token, args.buf, args.data.client_id, "@lsp.mod.globalScope")
        end
    end,
})

vim.api.nvim_create_autocmd("DiagnosticChanged", {
    callback = function(args)
        local count = #vim.diagnostic.get(args.buf)
        if count > 50 then
            vim.diagnostic.enable(false, { bufnr = args.buf, })
            vim.notify("Disabled diagnostics in this buffer: " .. count .. " diagnostics")
        end
    end,
})

vim.api.nvim_create_user_command("LspLog", function()
    vim.cmd.tabnew(vim.lsp.log.get_filename())
end, { desc = "Get Lsp log", })

vim.api.nvim_create_autocmd("QuitPre", {
    group = vim.api.nvim_create_augroup("QuickfixNoModified", { clear = true, }),
    callback = function()
        local buf = vim.fn.getqflist { qfbufnr = 0, }.qfbufnr
        if buf > 0 and vim.api.nvim_buf_is_valid(buf) then
            vim.bo[buf].modified = false
        end
    end,
})
