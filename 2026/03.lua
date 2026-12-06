local aoc = require "lib.aoc"

local input = aoc.string.split(aoc.input.getInput(), "\n")

for i = 1, #input do
    input[i] = aoc.string.splitToChar(input[i])
end

local height = #input
local width = #input[1]

local function isTree(x, y)
    return input[y] and input[y][x] and input[y][x] == "#"
end

local function isSquare(x, y, length)

    return isTree(x, y) and isTree(x + length, y) and isTree(x, y + length) and isTree(x + length, y + length)
end

local function countSquares(x, y)

    local total = 0

    for i = y + 1, height do

        if isTree(x, i) then

            local length = i - y

            if isSquare(x, y, length) then
                total = total + 1
            end

        end
    end

    return total
end

local function answer1()

    local totalSquares = 0

    for y = 1, height do
        for x = 1, width do

            if isTree(x, y) then
                totalSquares = totalSquares + countSquares(x, y)
            end

        end
    end

    return totalSquares
end

local function isRotatedSquare(x, y, dx, dy)

    local x2 = x + dx
    local y2 = y + dy

    local x3 = x - dy
    local y3 = y + dx

    local x4 = x + dx - dy
    local y4 = y + dy + dx

    return isTree(x2, y2) and isTree(x3, y3) and isTree(x4, y4)
end

local function answer2()

    local totalSquares = 0

    for y = 1, height do
        for x = 1, width do

            if isTree(x, y) then

                for dy = -(height - 1), height - 1 do
                    for dx = -(width - 1), width - 1 do

                        if dx ~= 0 or dy ~= 0 then

                            if isRotatedSquare(x, y, dx, dy) then
                                totalSquares = totalSquares + 1
                            end

                        end
                    end
                end

            end
        end
    end

    return totalSquares / 4
end

print("Answer 1: " .. answer1())
print("Answer 2: " .. answer2())
