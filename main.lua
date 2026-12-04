local W, H = 800, 480
local PADDLE_W, PADDLE_H, PADDLE_SPEED = 12, 80, 300
local p1, p2, ball
local BALL_SIZE, BALL_SPEED = 12, 320
local score = {0, 0}

local function clamp(v, lo, hi)
    return math.max(lo, math.min(hi, v))
end

local function resetBall(dir)
    local angle = love.math.random() * 0.8 - 0.4
    ball = {
        x = W / 2 - BALL_SIZE / 2,
        y = H / 2 - BALL_SIZE / 2, 
        vx = math.cos(angle) * dir,
        vy = math.sin(angle),
    }
end

local function hits(p)
    return ball.x < p.x + PADDLE_W and ball.x + BALL_SIZE > p.x
    and ball.y < p.y + PADDLE_H and ball.y + BALL_SIZE > p.y

end

function love.load()
    love.window.setTitle("Pong")
    love.window.setMode(W, H)
    p1 = { x = 20, y = H / 2 - PADDLE_H / 2}
    p2 = { x = W - 20 - PADDLE_W, y = H / 2 -PADDLE_H / 2}
    resetBall(1)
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

    --ball movement
    ball.x = ball.x + ball.vx * BALL_SPEED * dt
    ball.y = ball.y + ball.vy * BALL_SPEED * dt

    --walls
    if ball.y < 0 then
        ball.y = 0
        ball.vy = math.abs(ball.vy)
    elseif ball.y + BALL_SIZE > H then
        ball.y = H - BALL_SIZE
        ball.vy = -math.abs(ball.vy)
    end

    if ball.vx < 0 and hits(p1) then 
        ball.x = p1.x + PADDLE_W
        ball.vx = -ball.vx
    elseif ball.vx > 0 and hits(p2) then
        ball.x = p2.x - BALL_SIZE
        ball.vx = -ball.vx
    end

    if ball.x + BALL_SIZE < 0 then 
        score[2] = score[2] + 1
        resetBall(-1)
    elseif ball.x > W then
        score[1] = score[1] + 1
        resetBall(1)
    end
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
    love.graphics.rectangle("fill", ball.x, ball.y, BALL_SIZE, BALL_SIZE)

    love.graphics.printf(tostring(score[1]), 0, 20, W / 2 - 40, "right")
    love.graphics.printf(tostring(score[2]), W / 2 + 40, 20, W / 2 - 40, "left")
end
 
