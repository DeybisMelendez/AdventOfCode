local aoc = require "lib.aoc"
local input = aoc.input.getInput()
local colors = {"r", "o", "y", "g", "b", "v"}

local function answer1()
    local totalDistance = 0
    local position = 1

    for i = 1, #input do
        local color = input:sub(i, i)
        local nextWaypoint = aoc.list.indexOf(colors, color)

        local distance = (nextWaypoint - position) % 6

        if distance == 0 then
            distance = 6
        end

        totalDistance = totalDistance + distance
        position = nextWaypoint
    end

    return totalDistance
end

local function answer2()
    local totalDistance = 0
    local position = 1

    local available = {}

    for _, color in ipairs(colors) do
        available[color] = 0
    end

    for i = 1, #input do
        local color = input:sub(i, i)
        available[color] = available[color] + 1
    end

    for i = 1, #input do
        local bestColor = nil
        local bestDistance = -1

        for _, color in ipairs(colors) do
            if available[color] > 0 then
                local nextWaypoint = aoc.list.indexOf(colors, color)

                local distance = (nextWaypoint - position) % 6

                if distance == 0 then
                    distance = 6
                end

                if distance > bestDistance then
                    bestDistance = distance
                    bestColor = color
                end
            end
        end

        totalDistance = totalDistance + bestDistance
        position = aoc.list.indexOf(colors, bestColor)

        available[bestColor] = available[bestColor] - 1
    end

    return totalDistance
end

print("Answer 1: " .. answer1())
print("Answer 2: " .. answer2())
