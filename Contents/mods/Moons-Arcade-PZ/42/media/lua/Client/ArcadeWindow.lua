--- Class Definition
require "ISUI/ISPanel"
require "ISUI/ISButton"

local ArcadeWindow = ISPanel:derive("Moons-Arcade-PZ/ArcadeWindow")

--- Allows creation of child elements
function ArcadeWindow:initialise()

    local button = ISButton:new(0, 40, 50, 20, "Click me!", self, function(parent)
        print("Hello world!")
        parent:close()
    end)
    self:addChild(button)

    ISPanel.initialise(self)
end

--- Not entirely sure
function ArcadeWindow:prerender()
    ISPanel.prerender(self)
end

--- Render Call
function ArcadeWindow:render()
    self:drawText("Hello, World!", 0, 0, 1, 1, 1, 1, UIFont.Small)
end

--- Used to instantiate UI
function ArcadeWindow:new(x, y, width, height)
    local object = ISPanel.new(self, x, y, width, height)
    object.backgroundColor = {r=1, g=0.25, b=0.25, a=0.5}
    print("Created Window")
    return object
end

return ArcadeWindow