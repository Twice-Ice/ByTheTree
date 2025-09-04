local pd <const> = playdate
local gfx <const> = pd.graphics

class('TestBG').extends(gfx.sprite)

function TestBG:init(x, y, zIndex)
    local BGImage = gfx.image.new("environment/environmentImages/TestBG")
    self:setCenter(0, 0)
    self:moveTo(x, y)
    self:setImage(BGImage)
    self:setZIndex(zIndex)
    self:add()
end

function TestBG:update()
    self:moveTo(camera, 0)
    TestBG.super.update(self)
end