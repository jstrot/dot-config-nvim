-- https://github.com/thgrass/tail.nvim

return {
  {
    "thgrass/tail.nvim",
    keys = {
      {
        "<leader>tF",
        "<cmd>TailToggle<CR>",
        mode = { "n" },
        desc = '[T]oggle [F]ollow (`tail -f` style)',
      },
    },
    cmd = {
      "TailEnable",
      "TailDisable",
      "TailToggle",
      "TailTimestampEnable",
      "TailTimestampDisable",
      "TailTimestampToggle",
      "TailLogLevelHlEnable",
      "TailLogLevelHlDisable",
      "TailLogLevelHlToggle",
    },
    opts = {
      -- enable timestamps by default
      timestamps = false,
      -- customise the format (see `:help os.date`)
      timestamp_format = "%Y-%m-%d %H:%M:%S",
      -- customise the highlight group used for the timestamp
      timestamp_hl = "Comment",
      -- enable log level highlighting by default
      log_level_hl = false,
    },
  },
}

-- vim: sw=2 et
