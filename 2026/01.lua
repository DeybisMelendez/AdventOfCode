local aoc = require "lib.aoc"
local input = aoc.input.getInput()
input = aoc.string.split(input, "\n")

local function answer1(input)
    local totals = {}
    for _, number in ipairs(input) do
        if totals[number] == nil then
            totals[number] = 1
        else
            totals[number] = totals[number] + 1
        end
    end
    local a, b, c = 0, 0, 0
    local a1, b1, c1 = 0, 0, 0
    for number, total in pairs(totals) do
        if total > a then
            c, c1 = b, b1
            b, b1 = a, a1
            a, a1 = total, tonumber(number)
        elseif total > b then
            c, c1 = b, b1
            b, b1 = total, tonumber(number)
        elseif total > c then
            c, c1 = total, tonumber(number)
        end
    end
    print("a: " .. a1 .. " b: " .. b1 .. " c: " .. c1)
    return a1 * b1 * c1
end

local function answer2(input)
    local totals = {}
    for _, number in ipairs(input) do
        if totals[number] == nil then
            totals[number] = 1
        else
            totals[number] = totals[number] + 1
        end
    end
    local a, b, c = math.huge, math.huge, math.huge
    local a1, b1, c1 = 0, 0, 0
    for number, total in pairs(totals) do
        if total < a then
            c, c1 = b, b1
            b, b1 = a, a1
            a, a1 = total, tonumber(number)
        elseif total < b then
            c, c1 = b, b1
            b, b1 = total, tonumber(number)
        elseif total < c then
            c, c1 = total, tonumber(number)
        end
    end
    print("a: " .. a1 .. " b: " .. b1 .. " c: " .. c1)
    return a1 * b1 * c1
end

print("Answer 1: " .. answer1(input))
print("Answer 2: " .. answer2(input))
