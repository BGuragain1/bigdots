return {
  "RRethy/vim-illuminate",

  event = { "BufReadPost", "BufNewFile" },

  config = function()
    require("illuminate").configure({
      providers = {
        "lsp",
        "regex",
      },

      delay = 120,

      large_file_cutoff = 2000,

      large_file_overrides = {
        providers = { "lsp" },
      },

      filetypes_denylist = {
        "dirvish",
        "oil",
        "neo-tree",
        "TelescopePrompt",
      },
    })
  end,
}
