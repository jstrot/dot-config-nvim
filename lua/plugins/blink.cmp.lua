-- https://github.com/Saghen/blink.cmp
local blink_version =
  (vim.fn.has('nvim-0.12.0') == 1 and 2)
  or (vim.fn.has('nvim-0.10.0') == 1 and 1)
  or nil
blink_version = 1

return {
  {
    'Saghen/blink.cmp',
    enabled = blink_version ~= nil,
    version = (blink_version == 1 and '1.*') or nil,
    build =
      (blink_version == 2 and
      function()
        -- build the fuzzy matcher, optionally add a timeout to `pwait(timeout_ms)`
        -- you can use `gb` in `:Lazy` to rebuild the plugin as needed
        require('blink.cmp').build():pwait()
      end)
      or false,

    dependencies = {
      -- 'rafamadriz/friendly-snippets', -- optional: provides snippets for the snippet source
      'L3MON4D3/LuaSnip',
      'folke/lazydev.nvim',
      vim.g.agentic_mode_plugin == 'avante' and 'Kaiser-Yang/blink-cmp-avante' or nil, -- https://github.com/Kaiser-Yang/blink-cmp-avante
    },

    ---@module 'blink.cmp'
    ---@type blink.cmp.Config
    opts = {
      -- 'default' (recommended) for mappings similar to built-in completions (C-y to accept)
      -- 'super-tab' for mappings similar to vscode (tab to accept)
      -- 'enter' for enter to accept
      -- 'none' for no mappings
      --
      -- All presets have the following mappings:
      -- C-space: Open menu or open docs if already open
      -- C-n/C-p or Up/Down: Select next/previous item
      -- C-e: Hide menu
      -- C-k: Toggle signature help (if signature.enabled = true)
      --
      -- See :h blink-cmp-config-keymap for defining your own keymap
      keymap = { preset = 'default' },

      -- Default list of enabled providers defined so that you can extend it
      -- elsewhere in your config, without redefining it, due to `opts_extend`
      sources = {
        default = {
          -- 'avante',
          'lsp',
          'path',
          'snippets',
          'buffer',
          -- 'cmdline',
          -- 'omni',
          vim.g.agentic_mode_plugin == 'avante' and 'blink-cmp-avante' or nil,
        },
        providers = {
          lazydev = { module = 'lazydev.integrations.blink', score_offset = 100 },
          ['blink-cmp-avante'] = vim.g.agentic_mode_plugin == 'avante' and {
            module = 'blink-cmp-avante',
            name = 'Avante',
            opts = {
              -- options for blink-cmp-avante
            },
          } or nil,
        },
      },

      cmdline = {
        enabled = false, -- I've never had a good experience with fuzzy completion on the Neovim cmdline
      },

      snippets = {
        preset = 'luasnip' -- 'default', 'luasnip', 'mini_snippets'
      },

      -- Enable or disable per file type:
      enabled = function()
        if vim.tbl_contains({
          -- 'markdown',
        }, vim.bo.filetype) then
          return false
        else
          return true
        end
      end,

      completion = {

        menu = {

          draw = {
            columns = {
              { 'kind_icon', },
              { 'label', 'label_description', gap = 1 },
              { 'source_name', } -- non-default, an extra I like
            },
          },

        },

        documentation = {
          auto_show = true,

          auto_show_delay_ms = 200, -- default is 500ms
          update_delay_ms = 100,    -- default is 50ms
        },

        ghost_text = {
          -- enabled = true, -- Do not enable if other completion agents, like Copilot, use ghost text.
        },

      },

    },

    fuzzy = {
      -- If cargo isn't available to build the Rust fuzzy matcher, silently fallback to Lua
      implementation = "prefer_rust",
    },

    opts_extend = { "sources.default" }
  },
}

-- vim: sw=2 et
