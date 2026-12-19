vim.lsp.config("clice", {
    cmd = { "clice", "serve", },
    cmd_env = { CLICE_LOG_LEVEL = "debug", },
    filetypes = { "c", "cpp", "cuda", },
    root_markers = { "clice.toml", "compile_commands.json", ".git", },
    on_init = function(client)
        if vim.fn.has 'nvim-0.13' == 0 then
            client.server_capabilities.semanticTokensProvider.range = nil
        end
    end,
    init_options = {
        cache_dir = "/tmp/" .. vim.uv.os_get_passwd().username
            .. "-clice/${workspace}",
        diagnostics = { clang_tidy = true, slow_clang_tidy_checks = true, },
    },
})

vim.lsp.enable "clice"
