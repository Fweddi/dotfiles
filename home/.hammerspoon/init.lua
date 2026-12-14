-- Cmd-V in Ghostty or VS Code runs copilot-image-paste only when the clipboard holds an image
local script = os.getenv("HOME") .. "/.local/bin/copilot-image-paste"
local apps = { ["com.mitchellh.ghostty"] = true, ["com.microsoft.VSCode"] = true }

local function clipboardHasImage()
  for _, uti in ipairs(hs.pasteboard.contentTypes() or {}) do
    if uti == "public.png" or uti == "public.tiff" then return true end
  end
  return false
end

local pasteHotkey
pasteHotkey = hs.hotkey.new({ "cmd" }, "v", function()
  local app = hs.application.frontmostApplication()
  local bundleID = app:bundleID()

  -- Plain text is pasted natively, because the script reads the clipboard late and tools that
  -- restore it right after pasting (such as Handy) would otherwise paste the old content
  if not clipboardHasImage() then
    pasteHotkey:disable()
    hs.eventtap.keyStroke({ "cmd" }, "v", 0, app)
    pasteHotkey:enable()
    return
  end

  print("copilot-image-paste: clipboard image in " .. bundleID)
  hs.task.new(script, function(code, _, stderr)
    print("copilot-image-paste exited " .. code .. ": " .. stderr)
  end, { bundleID }):start()
end)

-- Only intercept Cmd-V while a supported app is frontmost
local function sync(app)
  if app and apps[app:bundleID()] then
    pasteHotkey:enable()
  else
    pasteHotkey:disable()
  end
end

watcher = hs.application.watcher.new(function(_, event, app)
  if event == hs.application.watcher.activated then sync(app) end
end)
watcher:start()

-- The app may already be frontmost when the config loads
sync(hs.application.frontmostApplication())
