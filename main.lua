-- GameStates
local gameState = "menu"
local gameover = false
-- Q/A
local question = "Press the button!"
-- Clicks
local click = 0
-- Timer
local timer = 10
local timelimit = 10

function love.load() --------------------------------------------
  love.window.setMode(800, 600)
  smallfont = love.graphics.newFont("PressStart2P-Regular.ttf", 24)
end

function love.draw() -----------------------------------------------
  -- Button
  love.graphics.setColor(1, 0, 0)
  love.graphics.rectangle("fill", 300, 200, 200, 200)
  -- Timer
  love.graphics.setFont(smallfont)
  love.graphics.setColor(1, 1, 1)
  love.graphics.print("Time: " .. string.format("%.2f", timer), 280, 80)
  -- Questions
  love.graphics.setColor(1, 1, 1)
  love.graphics.printf(question, 50, 520, 700, "center")
end

function love.update(dt) -----------------------------------------------
  if gameState == "playing" and not gameover then
    timer = timer - dt
    if timer <= 0 then
      timer = 0
      gameover = true
      gameState = "gameover"
    end
  end
end

function love.mousepressed(x, y, button) ------------------------------
  if x >= 300 and x <= 500 and y >= 200 and y <= 400 and button == 1 then
    click = click + 1
    print("Button Clicked!")
  end
end
