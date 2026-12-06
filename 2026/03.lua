local aoc = require "lib.aoc"
local input = aoc.string.split(aoc.input.getInput(), "\n")
for i = 1, #input do
    input[i] = aoc.string.splitToChar(input[i])
end

local function isSquare(x, y, length)
    if not input[y][x] or input[y][x] ~= "#" then
        return false
    end
    if not input[y][x + length] or input[y][x + length] ~= "#" then
        return false
    end
    if not input[y + length][x] or input[y + length][x] ~= "#" then
        return false
    end
    if not input[y + length][x + length] or input[y + length][x + length] ~= "#" then
        return false
    end
    return true
end

local function countSquares(x, y)
    local ground = input[y][x]
    local total = 0
    for i = y + 1, #input do
        if input[i][x] and input[i][x] == "#" then
            if isSquare(x, y, i - y) then
                total = total + 1
            end
        end
    end
    return total
end

local function answer1()
    local totalSquares = 0
    for y = 1, #input do
        local row = input[y]
        for x = 1, #row do
            local ground = row[x]
            if ground == "#" then
                totalSquares = totalSquares + countSquares(x, y)
            end
        end
    end
    return totalSquares
end

print("Answer 1: " .. answer1())
