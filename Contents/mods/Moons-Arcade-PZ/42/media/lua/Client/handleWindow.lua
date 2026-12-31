local ArcadeWindow = require("ArcadeWindow")

local arcadeWindow
Events.OnKeyPressed.Add(function(key)
    -- verify the key X is pressed
    if key ~= Keyboard.KEY_X then return end

    -- if the UI exists, we close it
    if arcadeWindow then
        arcadeWindow:setVisible(false)
        arcadeWindow:removeFromUIManager()
        arcadeWindow = nil

    -- else we create a new instance of that UI
    else
        arcadeWindow = ArcadeWindow:new(100, 100, 200, 200)
        arcadeWindow:initialise()
        arcadeWindow:addToUIManager()
    end
end)