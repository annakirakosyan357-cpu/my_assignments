io.write("a = ")
a = tonumber(io.read())
io.write("b = ")
b = tonumber(io.read())
io.write("c = ")
c = tonumber(io.read())

if a == 0 then
    if b == 0 then
        print(c ~= 0 and "No solution" or "Infinite solutions")
    else
        local x = -c / b
        print("Linear solution: x = "..x)
    end
else
    local D = b*b - 4*a*c
    if D > 0 then
        local x1 = (-b + math.sqrt(D)) / (2*a)
        local x2 = (-b - math.sqrt(D)) / (2*a)
        print("Two real solutions: x1 = "..x1.." , x2 = "..x2)
    elseif D == 0 then
        local x = -b / (2*a)
        print("One real solution: x = "..x)
    else
        local real = -b / (2*a)
        local imag = math.sqrt(-D)/(2*a)
        print("Two complex solutions: x1 = "..real.."+"..imag.."i , x2 = "..real.."-"..imag.."i")
    end
end
