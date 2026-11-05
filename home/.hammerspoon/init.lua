-- Cmd-V in Ghostty runs copilot-image-paste, which pastes text as normal when the clipboard has no image
local script = os.getenv("HOME") .. "/.local/bin/copilot-image-paste"

local pasteHotkey = hs.hotkey.new({ "cmd" }, "v", function()
  hs.task.new(script, nil):start()
end)

-- Only intercept Cmd-V while Ghostty is frontmost
local watcher = hs.application.watcher.new(function(_, event, app)
  if event ~= hs.application.watcher.activated then return end
  if app:bundleID() == "com.mitchellh.ghostty" then
    pasteHotkey:enable()
  else
    pasteHotkey:disable()
  end
end)
watcher:start()
