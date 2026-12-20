return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    build = ":TSUpdate",
    config = function()
        -- On the main branch, highlight & indent are handled by Neovim core (enabled by default).
        -- We just need to ensure parsers are installed.
        require("nvim-treesitter").setup({
            ensure_installed = {
                "lua", "python", "rust", "go", "gdscript", "typst",
                "javascript", "typescript", "html", "css", "json", "yaml",
                "markdown", "markdown_inline", "bash", "c", "cpp", "vim", "vimdoc",
            },
        })
    end
}
