
function love.load()
    ram = love.graphics.newImage("assets/ram-small.png")
    value1 = 0;
    value1_reverse = false;
    value2 = 100;
    value2_reverse = true;
end

function love.update(dt)
    if(not value1_reverse) then
        value1 = value1 + 1;
        if(value1 == 100) then
            value1_reverse = true;
        end
    else
        value1 = value1 - 1;
        if(value1 == 0) then
            value1_reverse = false;
        end
    end

    if(value2_reverse) then
        value2 = value2 - 1;
        if(value2 == 0) then
            value2_reverse = false;
        end
    else
        value2 = value2 + 1;
        if(value2 == 100) then
            value2_reverse = true;
        end
    end
end

function love.draw()
    love.graphics.draw(ram, 200, 150)
    love.graphics.print(value1, 300, 110)
    love.graphics.print(value2, 500, 110)
    love.graphics.print("*ram noises*", 400, 130)
end