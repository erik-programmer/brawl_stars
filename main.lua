-- love.graphics.getWidth  - returns width of the whole window
-- love.graphics.getHeight - returns hight of the whole window
-- love.graphics.newImage(some string) - loads image from file with string name
-- love.graphics.draw(what, x, y) - draws an image with position x and y
-- love.graphics.print(text, x, y) - draws a text on position x and y
-- love.keyboard.isDown("left") - returns if left arrow was pressed

package.path = package.path .. ";../table_extensions/table_extensions.lua"
require("table_extensions")
local crow = { time_to_change_image = 0, bullets = {} }
local background_image = nil
local crow_bullet_image = nil
local crow_shooting_image = nil
local crow_standing_image = nil
local el_primo = { time_to_change_image = 0, bullets = {} }
local el_primo_bullet_image = nil
local el_primo_shooting_image = nil
local el_primo_standing_image = nil
function love.load()
    love.window.setMode(900, 600)
    background_image = love.graphics.newImage("background.png")
    crow_shooting_image = love.graphics.newImage("crow_shooting.png")
    crow_standing_image = love.graphics.newImage("crow_standing.png")
    crow.image = crow_standing_image
    crow_bullet_image = love.graphics.newImage("crow_bullet.png")
    crow.x = 50
    crow.y = love.graphics.getHeight() / 2 - crow.image:getHeight() / 2
    crow.rotation = 0
    el_primo_shooting_image = love.graphics.newImage("el_primo_shooting.png")
    el_primo_standing_image = love.graphics.newImage("el_primo_standing.png")
    el_primo.image = el_primo_standing_image
    el_primo_bullet_image = love.graphics.newImage("el_primo_bullet.png")
    el_primo.x = 850
    el_primo.y = love.graphics.getHeight() / 2 - el_primo.image:getHeight() / 2
    el_primo.rotation = math.pi
end

function love.keypressed(key, scancode, isrepeat)
    if key == "q" then
        table.insert(crow.bullets,
            {
                x = crow.x,
                y = crow.y,
                image = crow_bullet_image,
                rotation = crow.rotation,
                ttl = 0
            })
        crow.image = crow_shooting_image
        crow.time_to_change_image = 0
    end
    if key == "space" then
        table.insert(el_primo.bullets,
            {
                x = el_primo.x,
                y = el_primo.y,
                image = el_primo_bullet_image,
                rotation = el_primo.rotation,
                ttl = 0
            })
        el_primo.image = el_primo_shooting_image
        el_primo.time_to_change_image = 0
    end
end

local function update_hero(hero, left, right, up, down)
    if hero.x > 0 then
        if love.keyboard.isDown(left) then
            hero.x = hero.x - 1
            hero.rotation = math.pi
        end
    end
    if hero.x + hero.image:getWidth() < love.graphics.getWidth() then
        if love.keyboard.isDown(right) then
            hero.x = hero.x + 1
            hero.rotation = 0
        end
    end
    if hero.y > 0 then
        if love.keyboard.isDown(up) then
            hero.y = hero.y - 1
            hero.rotation = -math.pi / 2
        end
    end
    if hero.y + hero.image:getHeight() < love.graphics.getHeight() then
        if love.keyboard.isDown(down) then
            hero.y = hero.y + 1
            hero.rotation = math.pi / 2
        end
    end

    for index, bullet in ipairs(hero.bullets) do
        if bullet.rotation == math.pi / 2 then
            bullet.y = bullet.y + 1
        end
        if bullet.rotation == -math.pi / 2 then
            bullet.y = bullet.y - 1
        end
        if bullet.rotation == 0 then
            bullet.x = bullet.x + 1
        end
        if bullet.rotation == math.pi then
            bullet.x = bullet.x - 1
        end
        bullet.ttl = bullet.ttl + 1
    end
    hero.bullets = table.filter(hero.bullets, function(e)
        return e.ttl < 300
    end)
    hero.time_to_change_image = hero.time_to_change_image + 1
end

local function collision_detection(obj1, obj2)
    -- always change x to x-w/2
    -- always change y to y-h/2
end

function love.update(dt)
    update_hero(crow, "a", "d", "w", "s")
    update_hero(el_primo, "left", "right", "up", "down")
    if crow.time_to_change_image == 20 then
        crow.image = crow_standing_image
        crow.time_to_change_image = 0
    end
    if el_primo.time_to_change_image == 20 then
        el_primo.image = el_primo_standing_image
        el_primo.time_to_change_image = 0
    end
end

function love.draw()
    love.graphics.draw(background_image, 0, 0)
    love.graphics.draw(crow.image, crow.x, crow.y, crow.rotation, 1, 1, crow.image:getWidth() / 2,
        crow.image:getHeight() / 2)
    for index, bullet in ipairs(crow.bullets) do
        love.graphics.draw(bullet.image, bullet.x, bullet.y, bullet.rotation, 1, 1, bullet.image:getWidth() / 2,
            bullet.image:getHeight() / 2)
    end
    love.graphics.draw(el_primo.image, el_primo.x, el_primo.y, el_primo.rotation, 1, 1, el_primo.image:getWidth() / 2,
        el_primo.image:getHeight() / 2)
    for index, bullet in ipairs(el_primo.bullets) do
        love.graphics.draw(bullet.image, bullet.x, bullet.y, bullet.rotation, 1, 1, bullet.image:getWidth() / 2,
            bullet.image:getHeight() / 2)
        love.graphics.rectangle("line", bullet.x - bullet.image:getWidth() / 2, bullet.y - bullet.image:getHeight() /
            2, bullet.image:getWidth(),
            bullet.image:getHeight())
    end
    love.graphics.rectangle("line", el_primo.x - el_primo.image:getWidth() / 2, el_primo.y - el_primo.image:getHeight() /
        2, el_primo.image:getWidth(),
        el_primo.image:getHeight())
    love.graphics.rectangle("line", crow.x - crow.image:getWidth() / 2, crow.y - crow.image:getHeight() /
        2, crow.image:getWidth(),
        crow.image:getHeight())
end
