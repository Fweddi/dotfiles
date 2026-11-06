-- Cmd-V in Ghostty runs copilot-image-paste, which pastes text as normal when the clipboard has no image
local script = os.getenv("HOME") .. "/.local/bin/copilot-image-paste"

local pasteHotkey = hs.hotkey.new({ "cmd" }, "v", function()
  hs.task.new(script, function(code, _, stderr)
    if code ~= 0 then print("copilot-image-paste failed (" .. code .. "): " .. stderr) end
  end):start()
end)

-- Only intercept Cmd-V while Ghostty is frontmost
local function sync(app)
  if app and app:bundleID() == "com.mitchellh.ghostty" then
    pasteHotkey:enable()
  else
    pasteHotkey:disable()
  end
end

watcher = hs.application.watcher.new(function(_, event, app)
  if event == hs.application.watcher.activated then sync(app) end
end)
watcher:start()

-- Ghostty may already be frontmost when the config loads
sync(hs.application.frontmostApplication())
