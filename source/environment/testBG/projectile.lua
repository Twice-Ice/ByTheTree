local pd <const> = playdate
local gfx <const> = pd.graphics

class('Projectile').extends(gfx.sprite)

function Projectile:init(x, y, speed)
    self:moveTo(x, y)
    local projectileImage = gfx.image.new("environment/environmentImages/groundTile")
    self:setImage(projectileImage)
    self.speed = speed
end

function Projectile:edgeCheck()
    if self.y <= 0 then
        self:moveBy(0, 239)
    elseif self.y >= 240 then
        self:moveBy(0, -239)
    end
end

function Projectile:update()
    self:edgeCheck()
    if self.x <= 0 then
        self:remove()
    end
    Projectile.super.update(self)
    print(self.x)
    self:moveBy(-self.speed, 0)
end