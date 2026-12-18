
function love.load()
ram = love.graphics.newImage("assets/ram-small.png")
end

function love.draw()
love.graphics.draw(ram, 200, 150)
love.graphics.print("*ram noises*", 400, 130)
end