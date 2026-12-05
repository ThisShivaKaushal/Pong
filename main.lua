local W, H = 800, 480
local PADDLE_W, PADDLE_H, PADDLE_SPEED = 12, 80, 380
local p1, p2, ball, score, winner
local BALL_RADIUS, BALL_START, BALL_MAX = 12, 320, 700

local WIN_SCORE = 5
local state = "menu"
local mode = 1

local function resetBall(dir)
    ball = {
        x = W / 2 ,
        y = H / 2 ,
        speed = BALL_START,
    }
    local angle = love.math.random() * 0.8 - 0.4
    ball.vx = math.cos(angle) * dir
    ball.vy = math.sin(angle)
end

local function newGame(m)
    mode = m
    p1 = { x = 20, y = H / 2 - PADDLE_H / 2}
    p2 = { x = W - 20 - PADDLE_W, y = H / 2 - PADDLE_H / 2}
    score = {0, 0}
    winner = nil
    resetBall(love.math.random(2) == 1 and 1 or -1 )
    state = "play"
end

local function clamp(v, lo, hi)
    return math.max(lo, math.min(hi, v))
end

local function hits(p)
    local cx = clamp(ball.x, p.x, p.x + PADDLE_W)
    local cy = clamp(ball.y, p.y, p.y + PADDLE_H)
    local dx, dy = ball.x -cx, ball.y - cy
    return dx * dx + dy * dy < BALL_RADIUS * BALL_RADIUS
end

local function bounce(p, dir)
    local offset = (ball.y - (p.y + PADDLE_H / 2)) / (PADDLE_H / 2)
    local angle = offset * math.rad(60)
    ball.vx = math.cos(angle) * dir
    ball.vy = math.sin(angle)
    ball.speed = math.min(ball.speed * 1.05, BALL_MAX)
end


function love.load()
    love.window.setTitle("Pong")
    love.window.setMode(W, H)
    love.graphics.setFont(love.graphics.newFont(28))
end

function love.update(dt)
    if state ~= "play" then return end

    --player 1 
    if love.keyboard.isDown("w") then p1.y = p1.y - PADDLE_SPEED * dt end
    if love.keyboard.isDown("s") then p1.y = p1.y + PADDLE_SPEED * dt end

    --player 2
    if mode == 2 then
      if love.keyboard.isDown("up") then p2.y = p2.y - PADDLE_SPEED * dt end
      if love.keyboard.isDown("down") then p2.y = p2.y + PADDLE_SPEED * dt end
    else
        local target = ball.y
        local center = p2.y + PADDLE_H / 2
        if target < center - 10 then
            p2.y = p2.y - PADDLE_SPEED * 0.75 * dt
        elseif target > center + 10 then
            p2.y = p2.y + PADDLE_SPEED * 0.75 * dt
        end
    end

    p1.y = clamp(p1.y, 0, H - PADDLE_H)
    p2.y = clamp(p2.y, 0, H - PADDLE_H)



    --ball movement
    ball.x = ball.x + ball.vx * ball.speed * dt
    ball.y = ball.y + ball.vy * ball.speed * dt

    --walls
    if ball.y - BALL_RADIUS < 0 then
        ball.y = BALL_RADIUS
        ball.vy = math.abs(ball.vy)
    elseif ball.y + BALL_RADIUS > H then
        ball.y = H - BALL_RADIUS
        ball.vy = -math.abs(ball.vy)
    end

    if ball.vx < 0 and hits(p1) then 
        ball.x = p1.x + PADDLE_W + BALL_RADIUS
        bounce(p1, 1)
    elseif ball.vx > 0 and hits(p2) then
        ball.x = p2.x - BALL_RADIUS
        bounce(p2, -1)
    end
    --score

    if ball.x + BALL_RADIUS < 0 then 
        score[2] = score[2] + 1
        resetBall(-1)
    elseif ball.x - BALL_RADIUS > W then
        score[1] = score[1] + 1
        resetBall(1)
    end

    -- winner checking

    for i = 1, 2 do
        if score[i] >= WIN_SCORE then
            winner = i
            state = "over"
        end
    end
end

function love.keypressed(key)
    if key == "escape" then 
        love.event.quit() 
    elseif state == "menu" then
        if key == "1" then newGame(1) end
        if key == "2" then newGame(2) end
    elseif state == "over" then
        if key == "space" or key == "return" then state = "menu" end
    end
end

function love.draw()
    love.graphics.setColor(1, 1, 1)

    if state == "menu" then
        love.graphics.printf("PONG", 0  , 120, W, "center")
        love.graphics.printf("Press 1 - Play vs Computer", 0, 220, W, "center")
        love.graphics.printf("Press 2 - Two Players", 0, 260, W, "center")
        love.graphics.printf("P1: W / S   P2: Up / Down", 0, 340,W, "center")
        return
    end

    --line
    for y = 0, H, 30 do
        love.graphics.rectangle("fill", W / 2 - 2, y, 4, 16)
    end

    love.graphics.rectangle("fill", p1.x, p1.y, PADDLE_W, PADDLE_H)
    love.graphics.rectangle("fill", p2.x, p2.y, PADDLE_W, PADDLE_H)
    love.graphics.circle("fill", ball.x, ball.y, BALL_RADIUS, 32)

    --scoring 
    love.graphics.printf(tostring(score[1]), 0, 20, W / 2 - 40, "right")
    love.graphics.printf(tostring(score[2]), W / 2 + 40, 20, W / 2 - 40, "left")

    if state == "over" then
        local who = (mode == 1 and winner == 2) and "Computer" or ("Player " .. winner)
        love.graphics.printf(who .. " wins!", 0, 180, W, "center")
        love.graphics.printf("Press space for menu", 0, 230, W, "center")
    end
end
 
