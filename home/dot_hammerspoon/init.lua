-- Terminal.app only: Cmd+Shift+/ => F6, Cmd+Shift+B => F7.
-- Enable Hammerspoon Accessibility permission, then Reload Config.
local bindings = {
  hs.hotkey.new({ "cmd", "shift" }, "/", function()
    hs.eventtap.keyStroke({}, "f6", 0, hs.application.frontmostApplication())
  end),
  hs.hotkey.new({ "cmd", "shift" }, "b", function()
    hs.eventtap.keyStroke({}, "f7", 0, hs.application.frontmostApplication())
  end),
}

local function updateBindings()
  local app = hs.application.frontmostApplication()
  local isTerminal = app and app:bundleID() == "com.apple.Terminal"
  for _, binding in ipairs(bindings) do
    if isTerminal then
      binding:enable()
    else
      binding:disable()
    end
  end
end

-- Keep the watcher and hotkeys alive for the lifetime of the config.
dotfilesTerminal = {
  bindings = bindings,
  watcher = hs.application.watcher.new(updateBindings):start(),
}
updateBindings()
