return {
  {
    "christoomey/vim-tmux-navigator",
    lazy = false,
    init = function()
      vim.g.tmux_navigator_no_mappings = 1
    end,
    config = function()
      local matches = vim.fn.glob(
        vim.fn.expand("~/.config/herdr/plugins/github-installations/vim-herdr-navigation-*/**/editor/nvim.lua"),
        false,
        true
      )
      if #matches > 0 then
        dofile(matches[1])
      end
    end,
  },
}
