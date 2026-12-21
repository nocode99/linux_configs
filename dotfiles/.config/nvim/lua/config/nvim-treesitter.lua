-- nvim-treesitter `main` branch (the `master` branch does not support Neovim 0.12).
-- Highlighting/folding are provided by Neovim itself; this plugin installs
-- parsers + queries and provides (experimental) indentation.
local ts = require("nvim-treesitter")

local parsers = {
  "bash",
  "bibtex",
  "c",
  "comment",
  "cpp",
  "css",
  "dockerfile",
  "dot",
  "gdscript",
  "go",
  "gomod",
  "graphql",
  "hcl",
  "html",
  "java",
  "javascript",
  "jsdoc",
  "json",
  "json5",
  "julia",
  "kotlin",
  "latex",
  "ledger",
  "lua",
  "make",
  "markdown",
  "markdown_inline",
  "mermaid",
  "ocaml",
  "php",
  "prisma",
  "python",
  "query",
  "r",
  "regex",
  "rst",
  "ruby",
  "rust",
  "svelte",
  "terraform",
  "toml",
  "tsx",
  "typescript",
  "vim",
  "yaml",
}

-- No-op for parsers that are already installed; runs asynchronously.
ts.install(parsers)

local function highlight_disabled(lang, bufnr)
  local lines = vim.api.nvim_buf_line_count(bufnr)
  if lang == "javascript" then
    return lines > 10000
  end
  return lines > 50000
end

local function indent_disabled(lang, bufnr)
  return lang == "python" or vim.api.nvim_buf_line_count(bufnr) > 10000
end

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("custom_treesitter", { clear = true }),
  callback = function(args)
    local bufnr = args.buf
    local lang = vim.treesitter.language.get_lang(args.match)
    if not lang or not vim.treesitter.language.add(lang) then
      return -- no parser installed for this filetype
    end

    if not highlight_disabled(lang, bufnr) then
      vim.treesitter.start(bufnr, lang)
    end

    if not indent_disabled(lang, bufnr) then
      vim.bo[bufnr].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end
  end,
})

require("nvim-ts-autotag").setup()
