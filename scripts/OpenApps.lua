-- Configure alerts to appear at bottom edge
hs.alert.defaultStyle.atScreenEdge = 2  -- Bottom edge
hs.alert.defaultStyle.fillColor = {white = 0, alpha = 0.75}
hs.alert.defaultStyle.strokeColor = {white = 1, alpha = 1}
hs.alert.defaultStyle.strokeWidth = 2
hs.alert.defaultStyle.radius = 8

-- Helper function to check if we have multiple screens
function hasMultipleScreens()
  return #hs.screen.allScreens() > 1
end

function open(name)
  return function()
    hs.application.launchOrFocus(name)
  end
end

function openWithCursorFocus(name)
  return function()
    openAppAndMoveCursor(name)
  end
end

-- Generic function to open any app and move cursor to its center
function openAppAndMoveCursor(name)
  -- Launch or focus the application
  hs.application.launchOrFocus(name)

  -- Only proceed with cursor movement and alerts if we have multiple screens
  if not hasMultipleScreens() then
    return
  end

  -- Always move cursor, regardless of whether app was already open
  hs.timer.doAfter(0.1, function()
    -- Try different ways to find the app (some apps have different internal names)
    local appObj = hs.application.find(name)

    -- Enhanced VSCode detection
    if not appObj and (name == "Visual Studio Code" or name:lower():find("code")) then
      -- Try common VSCode identifiers
      local vscodeNames = {
        "com.microsoft.VSCode",
        "Visual Studio Code",
        "Code",
        "VSCode",
        "Visual Studio Code - Insiders"
      }

      for _, vscodeName in ipairs(vscodeNames) do
        appObj = hs.application.find(vscodeName)
        if appObj then break end
      end

      -- If still not found, search through all running apps
      if not appObj then
        local allApps = hs.application.runningApplications()
        for _, app in ipairs(allApps) do
          local appName = app:name()
          if appName and (appName:lower():find("code") or appName:lower():find("visual")) then
            appObj = app
            break
          end
        end
      end
    end

    if appObj then
      -- Get all windows of the application
      local allWindows = appObj:allWindows()
      local mainWindow = appObj:mainWindow()

      -- Try to get a visible window
      local targetWindow = mainWindow
      if not targetWindow or not targetWindow:isVisible() then
        -- Find the first visible window
        for _, window in ipairs(allWindows) do
          if window:isVisible() then
            targetWindow = window
            break
          end
        end
      end

      if targetWindow then
        -- Bring the window to front
        targetWindow:focus()

        -- Get the frame (position and size) of the window
        local frame = targetWindow:frame()

        -- Calculate the center point of the window
        local centerX = frame.x + (frame.w / 2)
        local centerY = frame.y + (frame.h / 2)

        -- Move the cursor to the center of the window
        hs.mouse.setAbsolutePosition({x = centerX, y = centerY})

        -- Brief confirmation
        hs.alert.show("↗ " .. appObj:name(), 0.5)
      else
        -- Important: No visible window found
        hs.alert.show("⚠ " .. appObj:name() .. " - no window", 1)
      end
    else
      -- Important: App not found
      hs.alert.show("❌ App not found: " .. name, 1)
    end
  end)
end

-- Open apps
function openAllApps(modifier)
  bind(modifier, "S", open("Safari"))
  bind(modifier, "E", open("Google Chrome"))
  
  -- bind(modifier, "F", open("Firefox"))
  bind(modifier, "G", open("GitHub Desktop"))
  bind(modifier, "N", open("Notes"))
  bind(modifier, "L", open("Openlens"))
  bind(modifier, "T", open("Microsoft Teams"))
  bind(modifier, "O", open("Microsoft Outlook"))
  bind(modifier, "V", open("Visual Studio Code"))
  -- bind(modifier, "W", open("Slack"))
  -- bind(modifier, "X", open("Xcode"))
  -- bind(modifier, "B", open("Notepadnext"))
  bind(modifier, "C", open("Citrix Viewer"))
end

-- Open apps with cursor focus (for testing)
function openAllAppsWithFocus(modifier)
  bind(modifier, "S", openWithCursorFocus("Safari"))
  bind(modifier, "E", openWithCursorFocus("Google Chrome"))
  bind(modifier, "C", openWithCursorFocus("Citrix Viewer"))
  -- bind(modifier, "F", openWithCursorFocus("Firefox"))
  bind(modifier, "G", openWithCursorFocus("GitHub Desktop"))
  bind(modifier, "N", openWithCursorFocus("Notes"))
  bind(modifier, "L", openWithCursorFocus("Openlens"))
  bind(modifier, "T", openWithCursorFocus("Microsoft Teams"))
  bind(modifier, "O", open("Microsoft Outlook"))
  bind(modifier, "V", openWithCursorFocus("Visual Studio Code"))
  -- bind(modifier, "W", openWithCursorFocus("Slack"))
  -- bind(modifier, "X", openWithCursorFocus("Xcode"))
  -- bind(modifier, "B", openWithCursorFocus("Notepadnext"))
end
