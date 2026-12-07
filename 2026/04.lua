local aoc = require "lib.aoc"

local input = aoc.string.split(aoc.input.getInput(), "\n")
local input2 = aoc.input.getInput()
input2 = input2:gsub("\n", "")

local function getMinimumInstructions(barcode)

    local length = #barcode

    for period = 1, length do

        local pattern = {}
        local valid = true

        for i = 1, length do

            local color = barcode:sub(i, i)

            if color ~= "?" then

                local position = ((i - 1) % period) + 1

                if pattern[position] then

                    if pattern[position] ~= color then
                        valid = false
                        break
                    end

                else
                    pattern[position] = color
                end

            end
        end

        if valid then
            return period
        end

    end

    return length
end

local function answer1()

    local total = 0

    for _, barcode in ipairs(input) do
        total = total + getMinimumInstructions(barcode)
    end

    return total
end

local function answer2()
    return getMinimumInstructions(input2)
end

print("Answer 1: " .. answer1())
print("Answer 2: " .. answer2())
