local W, H = 800, 480
local PADDLE_W, PADDLE_H, PADDLE_SPEED = 12, 80, 300
local p1, p2

local function clamp(v, lo, hi)
    return math.max(lo, math.min(hi, v))
end

function love.load()
    love.window.setTitle("Pong")
    love.window.setMode(W, H)
    p1 = { x = 20, y = H / 2 - PADDLE_H / 2}
    p2 = { x = W - 20 - PADDLE_W, y = H / 2 -PADDLE_H / 2}
end

function love.update(dt)
    --player 1 
    if love.keyboard.isDown("w") then p1.y = p1.y - PADDLE_SPEED * dt end
    if love.keyboard.isDown("s") then p1.y = p1.y + PADDLE_SPEED * dt end

    --player 2
    if love.keyboard.isDown("up") then p2.y = p2.y - PADDLE_SPEED * dt end
    if love.keyboard.isDown("down") then p2.y = p2.y + PADDLE_SPEED * dt end

    p1.y = clamp(p1.y, 0, H - PADDLE_H)
    p2.y = clamp(p2.y, 0, H - PADDLE_H)
end

function love.keypressed(key)
    if key == "escape" then love.event.quit() end
end

function love.draw()
    love.graphics.setColor(1, 1, 1)

    for y = 0, H, 30 do
        love.graphics.rectangle("fill", W / 2 - 2, y, 4, 16)
    end

    love.graphics.rectangle("fill", p1.x, p1.y, PADDLE_W, PADDLE_H)
    love.graphics.rectangle("fill", p2.x, p2.y, PADDLE_W, PADDLE_H)
end
 
