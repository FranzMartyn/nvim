
-- nvim-telescope/telescope.nvim
require('telescope').setup {
	file_ignore_patterns = { "^node_modules/", ".cache", "%.o", "%.a", "%.exe", "%.out", "%.class", "%.dll", "%.pdf", "%.mkv", "%.mp4", "%.zip", "%.otf", "%.ttf" }
}


-- akinsho/bufferline.nvim
require("bufferline").setup{}


-- sphamba/smear-cursor.nvim
-- 	 I asked ChatGPT for a "smooth" config, then make it "a little bit faster"
require('smear_cursor').setup({
  enabled = true,
  stiffness = 0.55,                      -- slightly higher: faster response
  trailing_stiffness = 0.45,             -- still smooth trailing
  stiffness_insert_mode = 0.5,           -- balanced for typing
  trailing_stiffness_insert_mode = 0.45,
  damping = 0.92,                        -- slightly higher = more control, less bounce
  damping_insert_mode = 0.92,
  distance_stop_animating = 0.15,        -- finishes smoothly but not too delayed
})


-- Those inline error messages. I thought a plugin was needed for this.
-- Even Claude used a plugin before correcting itself.
-- LSPs are configured and enabled in
-- win.lua and linux.lua.
vim.diagnostic.config({
  virtual_text = {
    prefix = "▲",
    source = "if_many",
  },
  signs = true,
  underline = true,
  float = false,
})

