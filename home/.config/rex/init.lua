-- Rex config. Prefix is ctrl+a (carried over from tmux).

local P = "ctrl+a>"

---------------------------------------------------------------------------
-- Prefix basics
---------------------------------------------------------------------------
rex.bind(P .. "ctrl+a", "client.navigate.back")             -- last-window
rex.bind(P .. "a", "pane.send_key", { key = "ctrl+a" })     -- send-key C-a
rex.bind(P .. "r", "client.config.reload")                  -- source-file
rex.bind(P .. "/", "client.sidebar.toggle")                 -- toggle status

---------------------------------------------------------------------------
-- Panes
---------------------------------------------------------------------------
rex.bind(P .. "shift+=", "pane.zoom")                       -- +
rex.bind(P .. "=", "pane.zoom")
rex.bind(P .. "shift+\\", "pane.split", { direction = "right" }) -- |
rex.bind(P .. "\\", "pane.split", { direction = "right" })
rex.bind(P .. "-", "pane.split", { direction = "down" })
rex.bind(P .. "x", "pane.close")
rex.bind(P .. "shift+w", "pane.move_to_tab")                -- ~ join-pane picker

-- Clear screen / kill line under the prefix (since C-l/C-k navigate panes)
rex.bind(P .. "ctrl+l", "pane.send_key", { key = "ctrl+l" })
rex.bind(P .. "ctrl+k", "pane.send_key", { key = "ctrl+k" })

-- Copy mode (tmux: Escape / Up). Escape cancels a partial sequence in Rex,
-- so only Up is bound.
rex.bind(P .. "up", "pane.copy_mode.enter")

-- prefix h / l: previous / next pane, then keep repeating h / l without the
-- prefix (tmux -r). Leave with Escape or Enter.
rex.mode("panes", { exclusive = true })
rex.bind("panes/h", "pane.focus_previous")
rex.bind("panes/l", "pane.focus_next")
rex.bind("panes/enter", "client.mode.exit")

rex.action{
  name = "pane_cycle_prev",
  title = "Previous Pane (repeatable)",
  run = function()
    rex.client.queue("pane.focus_previous")
    rex.client.queue("client.mode.enter", { name = "panes" })
  end,
}
rex.action{
  name = "pane_cycle_next",
  title = "Next Pane (repeatable)",
  run = function()
    rex.client.queue("pane.focus_next")
    rex.client.queue("client.mode.enter", { name = "panes" })
  end,
}
rex.bind(P .. "h", "pane_cycle_prev")
rex.bind(P .. "l", "pane_cycle_next")

---------------------------------------------------------------------------
-- Vim-aware pane navigation (rex-navigator.nvim)
---------------------------------------------------------------------------
require('rex-navigator').setup()

---------------------------------------------------------------------------
-- Tabs (tmux windows)
---------------------------------------------------------------------------
rex.bind(P .. "u", "client.tab.goto", { index = 1 })
rex.bind(P .. ",", "client.tab.previous")
rex.bind(P .. ".", "client.tab.next")
rex.bind(P .. "shift+,", "client.tab.move.backward")        -- <
rex.bind(P .. "shift+.", "client.tab.move.forward")         -- >
rex.bind(P .. "shift+x", "client.tab.close")
rex.bind(P .. "n", "client.tab.rename")

---------------------------------------------------------------------------
-- Sessions
---------------------------------------------------------------------------
rex.bind(P .. "shift+n", "session.rename")
rex.bind(P .. "q", "session.close")                         -- undoable in Rex
rex.bind(P .. "backspace", "session.previous")              -- switch-client -l
rex.bind(P .. "shift+s", "session.new.on_host")             -- ~ ssh prompt
