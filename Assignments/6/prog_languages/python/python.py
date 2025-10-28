import math

# Ask user for coefficients
a = float(input("Enter coefficient a: "))
b = float(input("Enter coefficient b: "))
c = float(input("Enter coefficient c: "))

# Check if it's linear (a == 0) or quadratic
if a == 0:
    if b == 0:
        print("No solution" if c != 0 else "Infinite solutions")
    else:
        x = -c / b
        print("Linear solution: x =", x)
else:
    # Calculate discriminant
    D = b**2 - 4*a*c

    if D > 0:
        x1 = (-b + math.sqrt(D)) / (2*a)
        x2 = (-b - math.sqrt(D)) / (2*a)
        print("Two real solutions: x1 =", x1, ", x2 =", x2)
    elif D == 0:
        x = -b / (2*a)
        print("One real solution: x =", x)
    else:
        real = -b / (2*a)
        imag = math.sqrt(-D) / (2*a)
        print("Two complex solutions: x1 =", real, "+", imag, "i , x2 =", real, "-", imag, "i")

