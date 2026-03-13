cleaningMode = false
cleanEvent = nil

function startCleaning()
    cleaningMode = true
    hs.alert.show("Keyboard Cleaning Mode\nPress ESC to exit")

    cleanEvent = hs.eventtap.new({hs.eventtap.event.types.keyDown}, function(event)
        local key = event:getKeyCode()

        if key == hs.keycodes.map["escape"] then
            stopCleaning()
            return true
        end

        return true -- swallow all keys
    end)

    cleanEvent:start()
end

function stopCleaning()
    cleaningMode = false
    if cleanEvent then
        cleanEvent:stop()
        cleanEvent = nil
    end
    hs.alert.show("Cleaning mode OFF")
end
