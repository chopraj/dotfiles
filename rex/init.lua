-- Themes live in the Mac app's preferences, not here. To import the Kanagawa
-- themes in themes/ (copied from Ghostty), run each in its appearance:
--   rex -C <client> do client.appearance.switch_mode mode=light
--   rex -C <client> do client.theme.import path="$HOME/.config/rex/themes/Kanagawa Lotus"
--   rex -C <client> do client.appearance.switch_mode mode=dark
--   rex -C <client> do client.theme.import path="$HOME/.config/rex/themes/Kanagawa Wave"
--   rex -C <client> do client.theme.import path="$HOME/.config/rex/themes/GitHub Dark High Contrast"

-- Switches the dark theme between Kanagawa Wave and GitHub Dark High Contrast.
-- Lua can't read client settings, so this asks macOS for the app's current dark
-- theme and looks up its name. Each Mac gives an imported theme its own ID, so
-- the name is the only thing that matches on every Mac.
local dark_theme_name_script = [[
ObjC.import("Foundation");
const prefs = $.NSUserDefaults.alloc.initWithSuiteName("com.superlogical.rex");
const id = ObjC.unwrap(prefs.stringForKey("Workspace.darkThemeID"));
const data = prefs.dataForKey("Workspace.customThemes");
const json = data.isNil() ? "[]" : ObjC.unwrap($.NSString.alloc.initWithDataEncoding(data, $.NSUTF8StringEncoding));
const theme = JSON.parse(json).find(t => t.id === id);
theme ? theme.name : (id || "");
]]

rex.action{
  name = "dark_theme_toggle",
  title = "Toggle Dark Theme",
  description = "Switches between Kanagawa Wave and GitHub Dark High Contrast.",
  category = "View",
  keywords = "theme kanagawa wave github high contrast dark colour color",
  run = function(ctx, args)
    local r, err = rex.exec(
      { "osascript", "-l", "JavaScript", "-e", dark_theme_name_script },
      { timeout = 5 })
    if r == nil then error(err, 0) end
    local current = r.stdout:gsub("%s+$", "")
    local next_theme = current == "Kanagawa Wave"
      and "GitHub Dark High Contrast"
      or "Kanagawa Wave"
    rex.client.queue("client.setting.themes.dark.palette", { value = next_theme })
  end,
}

-- tmux-style bindings behind the ctrl+b prefix. A Rex tab is a tmux window.
-- Shifted keys are written unshifted: % is shift+5, R is shift+r.

rex.bind("ctrl+b>w", "session.switch")
rex.bind("ctrl+b>s", "session.switch")
rex.bind("ctrl+b>shift+9", "session.previous") -- (
rex.bind("ctrl+b>shift+0", "session.next") -- )
rex.bind("ctrl+b>shift+s", "session.rename")

rex.bind("ctrl+b>c", "client.tab.new")
rex.bind("ctrl+b>shift+7", "client.tab.close") -- &
rex.bind("ctrl+b>n", "client.tab.next")
rex.bind("ctrl+b>p", "client.tab.previous")
rex.bind("ctrl+b>r", "client.tab.rename")
rex.bind("ctrl+b>shift+r", "client.tab.rename")
-- tmux counts windows from 0 and Rex counts tabs from 1
for n = 0, 9 do
  rex.bind("ctrl+b>" .. n, "client.tab.goto", { index = n + 1 })
end

rex.bind("ctrl+b>shift+5", "pane.split.right") -- %
rex.bind("ctrl+b>shift+'", "pane.split.down") -- "
rex.bind("ctrl+b>z", "pane.zoom")
rex.bind("ctrl+b>x", "pane.close")
rex.bind("ctrl+b>o", "pane.focus_next")
rex.bind("ctrl+b>;", "pane.focus_previous")
for key, direction in pairs({
  h = "left", j = "down", k = "up", l = "right",
  left = "left", down = "down", up = "up", right = "right",
}) do
  rex.bind("ctrl+b>" .. key, "pane.focus", { direction = direction, wrap = true })
end

rex.bind("ctrl+b>shift+;", "client.palette.toggle") -- :
rex.bind("ctrl+b>shift+t", "client.tab_style.toggle")
rex.bind("ctrl+b>t", "dark_theme_toggle")
rex.bind("cmd+b", "client.sidebar.toggle")

-- Copied from Rex Settings > Shortcuts, which saves to this Mac only.
rex.bind("cmd+i", "client.sidebar.activity.toggle")
rex.bind("cmd+n", "client.window.new")
rex.bind("shift+cmd+n", "session.new")
rex.bind("alt+shift+cmd+n", "session.new.on_host")
rex.unbind("alt+cmd+n")

-- Like tmux send-prefix: ctrl+b twice sends one ctrl+b to the terminal
rex.bind("ctrl+b>ctrl+b", "pane.send_key", { key = "ctrl+b" })
