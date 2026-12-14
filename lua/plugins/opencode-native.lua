-- https://github.com/sudo-tee/opencode.nvim
--
-- Your OpenCode configuration here: ~/.config/opencode/opencode.jsonc
--
require('jst.ai.config')

-- OpenCode in a native Neovim window will be affected by Neovim reload prompts.
-- Enabling autoread is optional but recommended to avoid agent errors.
local autoread = true -- Disable if you find this annoying

return {
  {
    "sudo-tee/opencode.nvim",
    name = 'opencode-native', -- To distinguish from NickvanDyke/opencode.nvim
    enabled = vim.g.agentic_mode_plugin == 'opencode-native',
    event = 'VeryLazy',
    ---@type OpencodeConfig
    opts = {
      preferred_picker = (
        vim.g.picker_plugin == 'fzf-lua' and "fzf"
        or vim.g.picker_plugin == 'telescope' and "telescope"
        or vim.g.picker_plugin == 'snacks.picker' and "snacks"
        or vim.g.picker_plugin == "mini.pick" and "mini.pick"
        or "select"),
      default_global_keymaps = false,
      -- default_mode = 'build',
      -- default_system_prompt = nil,
      -- keymap_prefix = '<leader>o',
      -- opencode_executable = 'opencode',
      -- lock_session_to_directory = false,
      program_status = {
        enabled = true,
        -- With tmux, enable tmux's allow-passthrough option, and enable
        -- focus-events (for example set -g focus-events on).
        tmux = vim.env.TMUX ~= nil,
      },
      -- server = {
      --   url = nil,
      --   port = nil,
      --   timeout = 5,
      --   retry_delay = 2000,
      --   health_check_ttl_ms = 5000,
      --   spawn_command = nil,
      --   kill_command = nil,
      --   auto_kill = true,
      --   path_map = nil,
      --   reverse_path_map = nil,
      --   username = nil,
      --   password = nil,
      --   password_file = nil,
      -- },
      keymap = {
        session_diff = {
          list = {
            -- ['<CR>'] = { 'activate', desc = 'Open file or toggle folder' },
            -- ['gf'] = { 'open_file', desc = 'Open working-tree file in a new tab' },
            -- ['<Tab>'] = { 'next_file', desc = 'Next file' },
            -- ['<S-Tab>'] = { 'prev_file', desc = 'Previous file' },
            -- ['r'] = { 'toggle_range', desc = 'Choose message range', nowait = true },
            -- ['p'] = { 'toggle_view', desc = 'Toggle diff layout' },
            -- ['q'] = { 'close', desc = 'Close diff', nowait = true },
            -- ['g?'] = { 'toggle_help', desc = 'Toggle keymap help' },
          },
          messages = {
            -- ['<CR>'] = { 'activate', desc = 'Review selected range' },
            -- ['r'] = { 'toggle_range', desc = 'Return to files' },
            -- ['f'] = { 'mark_from', desc = 'Mark range start' },
            -- ['t'] = { 'mark_to', desc = 'Mark range end' },
            -- ['K'] = { 'show_message_preview', desc = 'Preview message' },
            -- ['<Esc>'] = { 'toggle_range', desc = 'Return to files' },
            -- ['q'] = { 'toggle_range', desc = 'Return to files', nowait = true },
            -- ['g?'] = { 'toggle_help', desc = 'Toggle keymap help' },
          },
          preview = {
            -- ['gf'] = { 'open_file', desc = 'Open working-tree file in a new tab' },
            -- ['<Tab>'] = { 'next_file', desc = 'Next file' },
            -- ['<S-Tab>'] = { 'prev_file', desc = 'Previous file' },
            -- ['q'] = { 'close', desc = 'Close diff', nowait = true },
            -- ['p'] = { 'toggle_view', desc = 'Toggle diff layout' },
            -- ['g?'] = { 'toggle_help', desc = 'Toggle keymap help' },
            -- ['c'] = { 'add_comment', mode = { 'n', 'x' },  desc = 'Add or edit review comment', nowait = true  },
            -- ['dc'] = { 'delete_comment', desc = 'Delete review comment' },
            -- [']r'] = { 'next_comment', desc = 'Next review comment' },
            -- ['[r'] = { 'prev_comment', desc = 'Previous review comment' },
          },
          comment = {
            -- ['<CR>'] = { 'submit_comment', mode = 'n', desc = 'Save review comment' },
            -- ['<C-s>'] = { 'submit_comment', mode = { 'n', 'i' }, desc = 'Save review comment' },
            -- ['q'] = { 'cancel_comment', desc = 'Cancel review comment', nowait = true },
            -- ['<Esc>'] = { 'cancel_comment', desc = 'Cancel review comment' },
          },
          message_preview = {
            -- ['q'] = { 'hide_message_preview', desc = 'Close message preview', nowait = true },
            -- ['<Esc>'] = { 'hide_message_preview', desc = 'Close message preview' },
            -- ['g?'] = { 'toggle_help', desc = 'Toggle keymap help' },
          },
          help = {
            -- ['g?'] = { 'toggle_help' },
            -- ['q'] = { 'toggle_help', nowait = true },
            -- ['<Esc>'] = { 'toggle_help' },
          },
        },
        editor = {
          ['<leader>aTn'] = { 'open_session_tab', desc = 'AI/[A]gentic/OpenCode: [T]ab: Open [N]ew session tab' },
          ['<leader>aT<C-PageUp>'] = { 'prev_session_tab', desc = 'AI/[A]gentic/OpenCode: [T]ab: Previous session tab' },
          ['<leader>aT<C-PageDown>'] = { 'next_session_tab', desc = 'AI/[A]gentic/OpenCode: [T]ab: Next session tab' },
          ['<leader>saT'] = { 'select_session_tab', desc = '[S]eacrh AI/[A]gentic/OpenCode session [T]ab' },
          ['<leader>aT1'] = { 'select_session_tab', { 1 }, desc = 'AI/[A]gentic/OpenCode: [T]ab: Select session tab 1' },
          ['<leader>aT2'] = { 'select_session_tab', { 2 }, desc = 'AI/[A]gentic/OpenCode: [T]ab: Select session tab 2' },
          ['<leader>aT3'] = { 'select_session_tab', { 3 }, desc = 'AI/[A]gentic/OpenCode: [T]ab: Select session tab 3' },
          ['<leader>aT4'] = { 'select_session_tab', { 4 }, desc = 'AI/[A]gentic/OpenCode: [T]ab: Select session tab 4' },
          ['<leader>aT5'] = { 'select_session_tab', { 5 }, desc = 'AI/[A]gentic/OpenCode: [T]ab: Select session tab 5' },
          ['<leader>aT6'] = { 'select_session_tab', { 6 }, desc = 'AI/[A]gentic/OpenCode: [T]ab: Select session tab 6' },
          ['<leader>aT7'] = { 'select_session_tab', { 7 }, desc = 'AI/[A]gentic/OpenCode: [T]ab: Select session tab 7' },
          ['<leader>aT8'] = { 'select_session_tab', { 8 }, desc = 'AI/[A]gentic/OpenCode: [T]ab: Select session tab 8' },
          ['<leader>aT9'] = { 'select_session_tab', { 9 }, desc = 'AI/[A]gentic/OpenCode: [T]ab: Select session tab 9' },
          ['<leader>aTq'] = { 'close_session_tab', desc = 'AI/[A]gentic/OpenCode: [T]ab: [Q]uit session tab' },
          -- ['<leader>oh'] = { 'select_history', desc = 'Select from history' },
          -- ['<leader>aT'] = { 'timeline', desc = 'AI/[A]gentic/OpenCode: [T]imeline picker', mode = 'n' }, -- Display timeline picker to navigate/undo/redo/fork messages
          -- ['<leader>oS'] = { 'navigate_session_tree', { 'child', 'picker' }, desc = 'Select child session' },
          -- ['<leader>oP'] = { 'navigate_session_tree', { 'parent' }, desc = 'Go to parent session' },
          -- ['<leader>oB'] = { 'navigate_session_tree', { 'sibling', 'picker' }, desc = 'Select sibling session' },
          -- ['<leader>oDu'] = { 'copy_server_url', desc = 'Copy server url' },
          ['<leader>a<cr>'] = { 'quick_chat', desc = 'AI/[A]gentic/OpenCode: select [A]gent', mode = { 'n', 'x' } }, -- Open quick chat input with selection context in visual mode or current line context in normal mode
          ['<leader>aA'] = { function() vim.cmd[[ Opencode agent select ]] end, desc = 'AI/[A]gentic/OpenCode: select [A]gent' },
          ['<leader>aC'] = { function() vim.api.nvim_command('edit ~/.config/opencode/opencode.jsonc') end, desc = 'AI/[A]gentic/OpenCode: edit OpenCode [C]onfig' },
          ['<leader>aR'] = { 'rename_session', desc = 'AI/[A]gentic/OpenCode: [R]ename OpenCode session', mode = 'n' }, -- Rename current session
          ['<leader>a[d'] = { 'diff_prev', desc = 'AI/[A]gentic/OpenCode: previous diff', mode = 'n' }, -- Navigate to previous file diff
          ['<leader>a]d'] = { 'diff_next', desc = 'AI/[A]gentic/OpenCode: next diff', mode = 'n' }, -- Navigate to next file diff
          ['<leader>ac'] = { 'diff_close', desc = 'AI/[A]gentic/OpenCode: [C]lose diff view', mode = 'n' }, -- Close diff view tab and return to normal editing
          ['<leader>ad'] = { 'diff_open', desc = 'AI/[A]gentic/OpenCode: open [D]iff view', mode = 'n' }, -- Opens a diff tab of a modified file since the last OpenCode prompt
          ['<leader>af'] = { 'toggle_focus', desc = 'AI/[A]gentic/OpenCode: [F]ocus OpenCode/last window', mode = 'n' }, -- Toggle focus between OpenCode and last window
          -- ['<leader>ag'] = false,
          ['<leader>ai'] = { 'open_input', desc = 'AI/[A]gentic/OpenCode: open [I]nput window', mode = 'n' }, -- Opens and focuses on input window on insert mode
          ['<leader>am'] = { 'configure_provider', desc = 'AI/[A]gentic/OpenCode: configure provider/[M]odel', mode = 'n' }, -- Quick provider and model switch from predefined list
          ['<leader>aM'] = { 'mcp', desc = 'AI/[A]gentic/OpenCode: configure [M]CP servers', mode = 'n' }, -- MCP picker and with toggle option
          ['<leader>an'] = { 'open_input_new_session', desc = 'AI/[A]gentic/OpenCode: [N]ew OpenCode session', mode = 'n' }, -- Opens and focuses on input window on insert mode. Creates a new session
          ['<leader>ao'] = { 'open_output', desc = 'AI/[A]gentic/OpenCode: open [O]utput window', mode = 'n' }, -- Opens and focuses on output window
          -- ['<leader>ap'] = false,
          ['<leader>apA'] = { function() vim.cmd[[ Opencode permission accept_all ]] end, desc = 'AI/[A]gentic/OpenCode: [P]ermission [A]ccept all', mode = 'n' }, -- Accept all (for current tool)
          ['<leader>apa'] = { function() vim.cmd[[ Opencode permission accept ]] end, desc = 'AI/[A]gentic/OpenCode: [P]ermission [A]ccept once', mode = 'n' }, -- Accept permission request once
          ['<leader>apd'] = { function() vim.cmd[[ Opencode permission deny ]] end, desc = 'AI/[A]gentic/OpenCode: [P]ermission [D]eny', mode = 'n' }, -- Deny permission request once
          ['<leader>aq'] = { 'close', desc = 'AI/[A]gentic/OpenCode: [Q]uit/close OpenCode', mode = 'n' }, -- Close UI windows
          ['<leader>arA'] = { 'diff_revert_all', desc = 'AI/[A]gentic/OpenCode: [R]evert [A]ll changes from session', mode = 'n' }, -- Revert all file changes since the last OpenCode session
          ['<leader>arR'] = { 'diff_restore_snapshot_all', desc = 'AI/[A]gentic/OpenCode: [R]estore snapshot [A]ll files', mode = 'n' }, -- Restore all files to a restore point
          ['<leader>arT'] = { 'diff_revert_this', desc = 'AI/[A]gentic/OpenCode: [R]evert [T]his file from session', mode = 'n' }, -- Revert current file changes since the last OpenCode session
          ['<leader>ara'] = { 'diff_revert_all_last_prompt', desc = 'AI/[A]gentic/OpenCode: [R]evert [A]ll changes from last prompt', mode = 'n' }, -- Revert all file changes since the last OpenCode prompt
          ['<leader>arr'] = { 'diff_restore_snapshot_file', desc = 'AI/[A]gentic/OpenCode: [R]estore snapshot [F]ile', mode = 'n' }, -- Restore a file to a restore point
          ['<leader>art'] = { 'diff_revert_this_last_prompt', desc = 'AI/[A]gentic/OpenCode: [R]evert [T]his file from last prompt', mode = 'n' }, -- Revert current file changes since the last OpenCode prompt
          ['<leader>as'] = { 'select_session', desc = 'AI/[A]gentic/OpenCode: [S]elect OpenCode session', mode = 'n' }, -- Select and load a OpenCode session
          ['<leader>aS'] = { function() vim.cmd[[ Opencode skills ]] end, desc = 'AI/[A]gentic/OpenCode: pick a [S]kill', mode = 'n' }, -- Pick a skill to insert in the input window
          ['<leader>at'] = { 'toggle', desc = 'AI/[A]gentic/OpenCode: [T]oggle OpenCode', mode = 'n' }, -- Open OpenCode. Close if opened
          -- ['<leader>atr'] = { 'toggle_reasoning_output', desc = 'AI/[A]gentic/OpenCode: [T]oggle [R]easoning output', mode = 'n' },
          -- ['<leader>att'] = { 'toggle_tool_output', desc = 'AI/[A]gentic/OpenCode: [T]oggle [T]ool output', mode = 'n' },
          -- ['<leader>atm'] = { 'toggle_max_messages', desc = 'AI/[A]gentic/OpenCode: [T]oggle [M]ax messages', mode = 'n' },
          ['<leader>av'] = { 'configure_variant', desc = 'AI/[A]gentic/OpenCode: configure model [V]ariant', mode = 'n' }, -- Switch model variant for the current model
          ['<leader>aV'] = { 'paste_image', desc = 'AI/[A]gentic/OpenCode: paste image from clipboard', mode = 'n' }, -- Paste image from clipboard into current session
          ['<leader>ax'] = { 'swap_position', desc = 'AI/[A]gentic/OpenCode: e[X]change pane position', mode = 'n' }, -- Swap OpenCode pane left/right
          ['<leader>ay'] = { 'add_visual_selection', desc = 'AI/[A]gentic/OpenCode: insert/[Y]ank visual selection as code block', mode = 'v' }, -- Insert visual selection as code block in the input buffer
          ['<leader>aY'] = { 'add_visual_selection_inline', desc = 'AI/[A]gentic/OpenCode: insert/[Y]ank visual selection as inline code block', mode = 'v' }, -- Insert visual selection as inline code block in the input buffer
          ['<leader>az'] = { 'toggle_zoom', desc = 'AI/[A]gentic/OpenCode: [Z]oom OpenCode windows', mode = 'n' }, -- Zoom in/out on the OpenCode windows
        },
        output_window = {
          -- ['gg'] = { 'first_message', desc = 'Load history and go to the first message' },
          -- [']]'] = { 'next_message', desc = 'Go to next message' },
          -- ['[['] = { 'prev_message', desc = 'Go to previous message' },
          -- ['gr'] = { 'references', desc = 'Browse code references' },
          -- ['gf'] = { 'jump_to_file', desc = 'Jump to file at cursor' },
          -- ['<CR>'] = { 'jump_to_target_at_cursor', desc = 'Jump to target at cursor' },
          -- ['gd'] = { 'jump_to_target_at_cursor', desc = 'Jump to target at cursor' },
          -- ['<M-i>'] = { 'toggle_input', mode = { 'n' }, desc = 'Toggle input window' },
          -- ['<M-r>'] = { 'cycle_variant', mode = { 'n' }, desc = 'Cycle model variants' },
          -- ['<leader>oS'] = { 'navigate_session_tree', { 'child', 'picker' }, desc = 'Select child session' },
          -- ['<leader>oP'] = { 'navigate_session_tree', { 'parent' }, desc = 'Go to parent session' },
          -- ['<leader>oB'] = { 'navigate_session_tree', { 'sibling', 'picker' }, desc = 'Select sibling session' },
          ['<C-c>'] = { 'cancel', desc = 'Cancel OpenCode request', mode = 'n' }, -- Cancel OpenCode request while it is running
          ['<C-d>'] = { 'close', desc = 'Close OpenCode windows', mode = 'n' }, -- Close UI windows
          ['<C-i>'] = { 'focus_input', desc = 'Focus input window', mode = 'n' }, -- Focus on input window and enter insert mode at the end of the input from the output window
          ['<S-tab>'] = { 'toggle_pane', desc = 'Toggle input/output pane', mode = { 'n', 'i' } }, -- Toggle between input and output panes
          ['<esc>'] = false,
          ['<leader>aD'] = false,
          ['<leader>aDm'] = { 'debug_message', desc = 'AI/[A]gentic/OpenCode: [D]ebug [M]essage', mode = 'n' }, -- Open raw message in new buffer for debugging
          ['<leader>aDo'] = { 'debug_output', desc = 'AI/[A]gentic/OpenCode: [D]ebug [O]utput', mode = 'n' }, -- Open raw output in new buffer for debugging
          ['<leader>aDs'] = { 'debug_session', desc = 'AI/[A]gentic/OpenCode: [D]ebug [S]ession', mode = 'n' }, -- Open raw session in new buffer for debugging
          ['<leader>aO'] = false,
          ['<leader>at'] = false,
          ['<leader>at<cr>'] = { 'toggle', desc = 'AI/[A]gentic/OpenCode: [T]oggle OpenCode', mode = 'n' },
          ['<leader>att'] = { 'toggle_tool_output', desc = 'AI/[A]gentic/OpenCode: [T]oggle [T]ool output', mode = 'n' },
          ['<leader>atr'] = { 'toggle_reasoning_output', desc = 'AI/[A]gentic/OpenCode: [T]oggle [R]easoning output', mode = 'n' },
          ['<leader>atm'] = { 'toggle_max_messages', desc = 'AI/[A]gentic/OpenCode: [T]oggle [M]ax messages', mode = 'n' },
          ['<leader>oD'] = false,
          ['<leader>oO'] = false,
          ['<leader>oS'] = false,
          ['<leader>ods'] = false,
          ['<tab>'] = false,
          ['[['] = { 'prev_user_message', desc = 'Previous user message in conversation', mode = 'n' }, -- Navigate to previous user message in the conversation
          [']]'] = { 'next_user_message', desc = 'Next user message in conversation', mode = 'n' }, -- Navigate to next user message in the conversation
          ['i'] = false,
        },
        tab_strip_window = {
          -- ['<LeftMouse>'] =   { 'select_session_tab_target', { 'mouse' },  nowait = true, desc = 'Select tab under mouse' },
          -- ['<2-LeftMouse>'] = { 'select_session_tab_target', { 'mouse' },  nowait = true, desc = 'Select tab under mouse' },
          -- ['<CR>'] =          { 'select_session_tab_target', { 'cursor' }, nowait = true, desc = 'Select tab under cursor' },
        },
        input_window = {
          -- ['<M-r>'] = { 'cycle_variant', mode = { 'n', 'i' }, desc = 'Cycle model variants' },
          -- ['<M-i>'] = { 'toggle_input', mode = { 'n', 'i' }, desc = 'Toggle input window' },
          -- ['gr'] = { 'references', desc = 'Browse code references' },
          -- ['<leader>oS'] = { 'navigate_session_tree', { 'child', 'picker' }, desc = 'Select child session' },
          -- ['<leader>oP'] = { 'navigate_session_tree', { 'parent' }, desc = 'Go to parent session' },
          -- ['<leader>oB'] = { 'navigate_session_tree', { 'sibling', 'picker' }, desc = 'Select sibling session' },
          ['#'] = { 'context_items', desc = 'Manage context items', mode = 'i' }, -- Manage context items (current file, selection, diagnostics, mentioned files)
          ['/'] = { 'slash_commands', desc = 'Slash commands', mode = 'i' }, -- Pick a command to run in the input window
          ['<C-c>'] = { 'cancel', desc = 'Cancel OpenCode request', mode = 'n' }, -- Cancel OpenCode request while it is running
          ['<C-d>'] = { 'close', desc = 'Close OpenCode windows', mode = 'n' }, -- Close UI windows
          ['<C-i>'] = { 'focus_input', desc = 'Focus input window', mode = { 'n', 'i' } }, -- Focus on input window and enter insert mode at the end of the input from the output window
          ['<cr>'] = { 'submit_input_prompt', desc = 'Submit prompt', mode = 'n' }, -- Submit prompt (normal mode and insert mode)
          ['<C-s>'] = { 'submit_input_prompt', desc = 'Submit prompt', mode = { 'n', 'i' } }, -- Submit prompt (normal mode and insert mode)
          ['<M-m>'] = { 'switch_mode', desc = 'Switch mode (build/plan)', mode = 'n' }, -- Switch between modes (build/plan)
          ['<M-v>'] = { 'paste_image', mode = 'i' }, -- Paste image from clipboard as attachment
          ['<S-tab>'] = { 'toggle_pane', desc = 'Toggle input/output pane', mode = { 'n', 'i' } }, -- Toggle between input and output panes
          ['<down>'] = { 'next_prompt_history', desc = 'Next prompt in history', mode = { 'n', 'i' } }, -- Navigate to next prompt in history
          ['<esc>'] = false,
          ['<leader>aDm'] = { 'debug_message', desc = 'AI/[A]gentic/OpenCode: [D]ebug [M]essage', mode = 'n' }, -- Open raw message in new buffer for debugging
          ['<leader>aDo'] = { 'debug_output', desc = 'AI/[A]gentic/OpenCode: [D]ebug [O]utput', mode = 'n' }, -- Open raw output in new buffer for debugging
          ['<leader>aDs'] = { 'debug_session', desc = 'AI/[A]gentic/OpenCode: [D]ebug [S]ession', mode = 'n' }, -- Open raw session in new buffer for debugging
          ['<leader>at<cr>'] = { 'toggle', desc = 'AI/[A]gentic/OpenCode: [T]oggle OpenCode', mode = 'n' },
          ['<leader>att'] = { 'toggle_tool_output', desc = 'AI/[A]gentic/OpenCode: [T]oggle [T]ool output', mode = 'n' },
          ['<leader>atr'] = { 'toggle_reasoning_output', desc = 'AI/[A]gentic/OpenCode: [T]oggle [R]easoning output', mode = 'n' },
          ['<leader>atm'] = { 'toggle_max_messages', desc = 'AI/[A]gentic/OpenCode: [T]oggle [M]ax messages', mode = 'n' },
          ['<leader>aV'] = { 'paste_image', desc = 'AI/[A]gentic/OpenCode: paste image from clipboard', mode = 'n' }, -- Paste image from clipboard into current session
          ['<tab>'] = false,
          ['<up>'] = { 'prev_prompt_history', desc = 'Previous prompt in history', mode = { 'n', 'i' } }, -- Navigate to previous prompt in history
          ['@'] = { 'mention', desc = 'Insert mention', mode = 'i' }, -- Insert mention (file/agent)
          ['~'] = { 'mention_file', desc = 'Mention file', mode = 'i' }, -- Pick a file and add to context. See File Mentions section
        },
        session_picker = {
          rename_session = { '<C-r>', desc = 'Rename selected session' },
          delete_session = { '<C-d>', desc = 'Delete selected sessions' },
          new_session = { '<C-s>', desc = 'Create a new session' },
          open_in_tab = { '<C-t>', desc = 'Open selected session in a new panel tab' },
          fork_session = { '<C-f>', desc = 'Fork selected session' },
          toggle_scope = { '<C-g>', desc = 'Toggle between project/global scope' },
        },
        session_tab_picker = {
          -- new_tab = { '<C-s>', desc = 'Create a new panel tab' },
          -- close_tab = { '<C-d>', desc = 'Close selected panel tab' },
        },
        timeline_picker = {
          undo = { '<C-u>', mode = { 'i', 'n' }, desc = 'Undo to selected message' },
          fork = { '<C-f>', mode = { 'i', 'n' }, desc = 'Fork from selected message' },
        },
        history_picker = {
          delete_entry = { '<C-d>', mode = { 'i', 'n' }, desc = 'Delete selected history entries' },
          clear_all = { '<C-X>', mode = { 'i', 'n' }, desc = 'Clear all history entries' },
        },
        model_picker = {
          toggle_favorite = { '<C-f>', mode = { 'i', 'n' }, desc = 'Toggle model favorite' },
        },
        mcp_picker = {
          toggle_connection = { '<C-t>', mode = { 'i', 'n' }, desc = 'Toggle MCP server connection' },
        },
        quick_chat = {
          -- cancel = { '<C-c>', mode = { 'i', 'n' }, desc = 'Cancel active quick chat requests' },
        },
      },
      ui = {
        -- enable_treesitter_markdown = true,
        -- position = 'right',
        -- input_position = 'bottom',
        -- window_width = 0.40,
        zoom_width = 1.0, -- Zoom width as percentage of editor width
        -- float = {
        --   width = 0.95,
        --   height = 0.9,
        --   row = nil,
        --   col = nil,
        --   border = 'rounded',
        --   gap = 1,
        --   zindex = 40,
        --   opts = {
        --     winblend = 0,
        --   },
        -- },
        -- picker_width = 100,
        -- display_model = true,
        -- display_context_size = true,
        -- display_cost = true,
        -- hide_single_tab = true,
        -- notify_on_background_prompt = true,
        -- window_highlight = 'Normal:OpencodeBackground,FloatBorder:OpencodeBorder',
        -- persist_state = true,
        -- restore_tabs_on_startup = true,
        -- icons = {
        --   preset = 'nerdfonts',
        --   overrides = {},
        -- },
        -- loading_animation = {
        --   frames = { '⠋', '⠙', '⠹', '⠸', '⠼', '⠴', '⠦', '⠧', '⠇', '⠏' },
        -- },
        output = {
          -- filetype = 'opencode_output',
          -- time_format = nil,
          -- compact_assistant_headers = false,
          -- actions = {
          --   open_in_new_tab = false,
          -- },
          -- rendering = {
          --   markdown_debounce_ms = 250,
          --   on_data_rendered = nil,
          --   markdown_on_idle = false,
          --   -- If set to a number, markdown rendering will be deferred while
          --   -- `state.user_message_count[session_id]` is greater than this value.
          --   -- If `nil`, the existing behavior is used (defer while > 0).
          --   markdown_on_idle_threshold = nil,
          --   event_throttle_ms = 40,
          --   event_collapsing = true,
          -- },
          tools = {
            -- show_output = true,
            -- show_reasoning_output = true,
            use_folds = false,
            -- fold_exclude = { { server = 'sequential-thinking', tool = 'sequentialthinking' } },
            -- -- Reduced default threshold to make small tool outputs foldable by default.
            -- -- Users can override this in their config if they prefer the previous value.
            -- folding_threshold = 25,
            -- -- Keep trailing content visible while a folded tool or reasoning part streams; 0 disables.
            -- streaming_preview_lines = 1,
          },
          -- max_messages = nil,
          -- always_scroll_to_bottom = false,
        },
        questions = {
          -- use_vim_ui_select = false, -- If true, render questions with vim.ui.select instead of in the output buffer
          -- inline_other_input = true, -- If true, show an inline floating input for "Other" instead of cmdline prompt
        },
        input = {
          -- min_height = 0.10,
          -- max_height = 0.25,
          text = {
            wrap = true,
          },
          -- -- Auto-hide input window when prompt is submitted or focus switches to output window
          -- auto_hide = false,
          -- -- Window-local options applied to the input window.
          -- -- Any valid Neovim window option can be added here.
          -- -- Users can override these and add any extra option, e.g.:
          -- --   win_options = { signcolumn = 'no', cursorline = true, conceallevel = 2 }
          -- win_options = {
          --   signcolumn = 'yes',
          --   cursorline = false,
          --   number = false,
          --   relativenumber = false,
          -- },
        },
        -- picker = {
        --   snacks_layout = nil,
        -- },
        -- completion = {
        --   file_sources = {
        --     enabled = true,
        --     preferred_cli_tool = 'server',
        --     ignore_patterns = {
        --       '^%.git/',
        --       '^%.svn/',
        --       '^%.hg/',
        --       '^%.jj/',
        --       'node_modules/',
        --       '%.pyc$',
        --       '%.o$',
        --       '%.obj$',
        --       '%.exe$',
        --       '%.dll$',
        --       '%.so$',
        --       '%.dylib$',
        --       '%.class$',
        --       '%.jar$',
        --       '%.war$',
        --       '%.ear$',
        --       'target/',
        --       'build/',
        --       'dist/',
        --       'out/',
        --       'deps/',
        --       '%.tmp$',
        --       '%.temp$',
        --       '%.log$',
        --       '%.cache$',
        --     },
        --     max_files = 10,
        --     max_display_length = 50,
        --   },
        -- },
      },
      -- context = {
      --   enabled = true,
      --   cursor_data = {
      --     enabled = false,
      --     context_lines = 5, -- Number of lines before and after cursor to include in context
      --   },
      --   diagnostics = {
      --     enabled = true,
      --     info = false,
      --     warning = true,
      --     error = true,
      --     only_closest = true, -- Only diagnostics for cursor/selection; disable to include the whole buffer
      --   },
      --   current_file = {
      --     enabled = true,
      --     show_full_path = true,
      --   },
      --   files = {
      --     enabled = true,
      --     show_full_path = true,
      --   },
      --   selection = {
      --     enabled = true,
      --   },
      --   review_comments = {
      --     enabled = true,
      --   },
      --   agents = {
      --     enabled = true,
      --   },
      --   buffer = {
      --     enabled = false, -- Disable entire buffer context by default, only used in quick chat
      --   },
      --   git_diff = {
      --     enabled = false,
      --   },
      --   -- Clipboard backend for image paste: 'auto' (OS/WSL detection), 'wayland' (wl-paste),
      --   -- 'x11' (xclip), 'windows' (powershell.exe, slow) or 'macos' (osascript)
      --   clipboard_image_provider = 'auto',
      -- },
      logging = {
        enabled = false,
        level = 'warn', -- debug, info, warn, error
        outfile = nil,
      },
      -- debug = {
      --   enabled = false,
      --   capture_streamed_events = false,
      --   show_ids = true,
      --   highlight_changed_lines = false,
      --   highlight_changed_lines_timeout_ms = 120,
      --   quick_chat = {
      --     keep_session = false,
      --     set_active_session = false,
      --   },
      -- },
      -- prompt_guard = nil,
      -- child_readonly = true,
      -- snapshot_path = nil,
      -- hooks = {
      --   on_file_edited = nil,
      --   on_session_loaded = nil,
      --   on_done_thinking = nil,
      --   on_permission_requested = nil,
      --   on_question_asked = nil,
      --   on_topbar_render = nil,
      --   on_footer_render = nil,
      -- },
      -- quick_chat = {
      --   default_model = nil,
      --   default_agent = nil,
      --   instructions = nil, -- Use instructions prompt by default
      -- },
    },
    config = function(_, opts)

      require("opencode").setup(opts)
      if false then -- FIXME: Causes 'Error fetching Opencode providers: "No server base url"'
        local model = AI_copilot_agent_model()
        if model then
          require('opencode.state').current_model = 'github-copilot/' .. model
        end
      end

      if autoread then
        vim.o.autoread = true
      end

    end,
    dependencies = {
      "nvim-lua/plenary.nvim",
      -- 'OXY2DEV/markview.nvim', -- or "MeanderingProgrammer/render-markdown.nvim" -- Let plugin load based on filetype
      (
        vim.g.cmp_plugin == 'blink.cmp' and 'Saghen/blink.cmp'
        or vim.g.cmp_plugin == 'nvim-cmp' and 'hrsh7th/nvim-cmp'
        or {}),
      (
        vim.g.picker_plugin == 'fzf-lua' and "ibhagwan/fzf-lua"
        or vim.g.picker_plugin == 'telescope' and "nvim-telescope/telescope.nvim"
        or vim.g.picker_plugin == 'snacks.picker' and "folke/snacks.nvim"
        or vim.g.picker_plugin == 'mini.pick' and "nvim_mini/mini.nvim"
        or {}),
    },

  }
}

-- vim: sw=2 et
