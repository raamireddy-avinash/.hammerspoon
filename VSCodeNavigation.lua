-- ============================================================================
-- VSCODE MOUSE NAVIGATION
-- ============================================================================

-- Configuration for mouse navigation
local navigationConfig = {
    targetApps = {
        "Visual Studio Code",
        "Code",
        "VSCode",
        "com.microsoft.VSCode",
        "VSCode - Insiders",
        "Visual Studio Code - Insiders"
    }
}

-- Helper function to check if current app is VS Code
function isVSCodeActive()
    local frontApp = hs.application.frontmostApplication()
    if not frontApp then return false end

    local appName = frontApp:name()
    local bundleID = frontApp:bundleID()

    -- Check both app name and bundle ID
    for _, targetApp in ipairs(navigationConfig.targetApps) do
        if appName == targetApp or bundleID == targetApp then
            return true
        end
    end

    -- Also check if bundle ID contains vscode or microsoft (for VS Code variants)
    if bundleID and (bundleID:lower():find("vscode") or bundleID:lower():find("microsoft")) then
        return true
    end

    return false
end

-- Helper function to check modifiers (supports single modifier or hyperkey)
function checkModifiers(flags, requiredModifiers)
    if type(requiredModifiers) == "string" then
        -- Single modifier
        return flags[requiredModifiers]
    elseif type(requiredModifiers) == "table" then
        -- Multiple modifiers (hyperkey)
        for _, modifier in ipairs(requiredModifiers) do
            if not flags[modifier] then
                return false
            end
        end
        return true
    end
    return false
end

-- Mouse button event tap
local mouseTap = nil

-- Function to handle mouse button events
function handleMouseButtons(event)
    -- Only activate for VS Code
    if not isVSCodeActive() then
        return false
    end

    local eventType = event:getType()
    local buttonNumber = event:getProperty(hs.eventtap.event.properties.mouseEventButtonNumber)
    local flags = event:getFlags()

    -- Log for debugging
    print("VS Code Event - Type: " .. eventType .. ", Button: " .. buttonNumber)

    -- Check for mouse button 4 and 5 (if they exist)
    if eventType == hs.eventtap.event.types.otherMouseDown then
        if buttonNumber == 3 then  -- Mouse button 4 = Back
            hs.eventtap.keyStroke({"ctrl"}, "-", 0)  -- VS Code back shortcut
            hs.alert.show("VS Code: Go Back", 0.5)
            return true
        elseif buttonNumber == 4 then  -- Mouse button 5 = Forward
            hs.eventtap.keyStroke({"ctrl", "shift"}, "-", 0)  -- VS Code forward shortcut
            hs.alert.show("VS Code: Go Forward", 0.5)
            return true
        end
    end

    -- Left click + configured modifier = Go Back
    if eventType == hs.eventtap.event.types.leftMouseDown and buttonNumber == 0 then
        if flags[navigationConfig.leftClickModifier] then
            hs.eventtap.keyStroke({"ctrl"}, "-", 0)  -- VS Code back shortcut
            hs.alert.show("VS Code: Go Back (Ctrl+LeftClick)", 0.5)
            return true
        end
    end

    -- Right click + configured modifier = Go Forward
    if eventType == hs.eventtap.event.types.rightMouseDown and buttonNumber == 1 then
        if flags[navigationConfig.rightClickModifier] then
            hs.eventtap.keyStroke({"ctrl", "shift"}, "-", 0)  -- VS Code forward shortcut
            hs.alert.show("VS Code: Go Forward (Ctrl+RightClick)", 0.5)
            return true
        end
    end

    return false  -- Let other events pass through
end

-- Setup VS Code mouse navigation
function setupVSCodeNavigation(config)
    -- Apply custom configuration if provided
    if config then
        if config.leftClickModifier then navigationConfig.leftClickModifier = config.leftClickModifier end
        if config.rightClickModifier then navigationConfig.rightClickModifier = config.rightClickModifier end
    end

    -- Stop any existing tap first
    if mouseTap then
        mouseTap:stop()
    end

    -- Create event tap for mouse events
    mouseTap = hs.eventtap.new({
        hs.eventtap.event.types.leftMouseDown,
        hs.eventtap.event.types.rightMouseDown,
        hs.eventtap.event.types.otherMouseDown
    }, handleMouseButtons)

    if mouseTap then
        mouseTap:start()
        print("VS Code mouse navigation started")
        hs.alert.show("VS Code navigation enabled:" ..
                      "\n• Buttons 4/5 (if available)" ..
                      "\n• Ctrl+LeftClick = Back" ..
                      "\n• Ctrl+RightClick = Forward", 3)
    else
        print("Failed to create mouse tap")
        hs.alert.show("Failed to setup VS Code navigation", 2)
    end
end

-- Function to stop the navigation (if needed)
function stopVSCodeNavigation()
    if mouseTap then
        mouseTap:stop()
        mouseTap = nil
        hs.alert.show("VS Code navigation disabled", 1)
    end
end

-- End of file - Call setupVSCodeNavigation() from init.lua with your config
