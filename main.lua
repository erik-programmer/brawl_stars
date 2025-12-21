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

function love.load()
    love.window.setMode(900, 600)
    background_image = love.graphics.newImage("background.png")
    crow_shooting_image = love.graphics.newImage("crow_shooting.png")
    crow_standing_image = love.graphics.newImage("crow_standing.png")
    crow.image = crow_standing_image
    crow_bullet_image = love.graphics.newImage("crow_bullet.png")
    crow.x = 20
    crow.y = love.graphics.getHeight() / 2 - crow.image:getHeight() / 2
    crow.rotation = 0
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
end

function love.update(dt)
    if crow.x > 0 then
        if love.keyboard.isDown("a") then
            crow.x = crow.x - 1
            crow.rotation = math.pi
        end
    end
    if crow.x + crow.image:getWidth() < love.graphics.getWidth() then
        if love.keyboard.isDown("d") then
            crow.x = crow.x + 1
            crow.rotation = 0
        end
    end
    if crow.y > 0 then
        if love.keyboard.isDown("w") then
            crow.y = crow.y - 1
            crow.rotation = -math.pi / 2
        end
    end
    if crow.y + crow.image:getHeight() < love.graphics.getHeight() then
        if love.keyboard.isDown("s") then
            crow.y = crow.y + 1
            crow.rotation = math.pi / 2
        end
    end
    for index, bullet in ipairs(crow.bullets) do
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
    crow.bullets = table.filter(crow.bullets, function(e)
        return e.ttl < 300
    end)
    crow.time_to_change_image = crow.time_to_change_image + 1
    if crow.time_to_change_image == 20 then
        crow.image = crow_standing_image
        crow.time_to_change_image = 0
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
end
