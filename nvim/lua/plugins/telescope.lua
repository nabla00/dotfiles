require("telescope").setup({
    defaults = {
    -- applies to all pickers by default
    layout_strategy = "vertical",
    layout_config = {
      vertical = {
        prompt_position = "top",   -- search box acts as the "grep" bar up top
        mirror = false,
        width = 0.8,
        height = 0.9,
        preview_height = 0.5,
      },
    },
  },
  --
  -- pickers = {
  --   -- scope it to just find_files if you don't want it global
  --   find_files = {
  --     theme = "dropdown",         -- optional, dropdown already looks close to your diagram
  --     previewer = false,          -- removes the file preview pane entirely
  --     layout_strategy = "vertical",
  --     layout_config = {
  --       prompt_position = "top",
  --       width = 0.6,
  --       height = 0.6,
  --     },
  --   },
  -- },
})
