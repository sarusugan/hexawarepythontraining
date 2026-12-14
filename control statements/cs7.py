
print("1. Addition")
print("2. Subtraction")
print("3. Multiplication")
print("4. Division")

choice = int(input("Enter your choice (1-4): "))

a = float(input("Enter first number: "))
b = float(input("Enter second number: "))

match choice:
    case 1:
        print("Addition:", a + b)

    case 2:
        print("Subtraction:", a - b)

    case 3:
        print("Multiplication:", a * b)

    case 4:
        if b != 0:
            print("Division:", a / b)
        else:
            print("Cannot divide by zero")

    case _:
        print("Invalid choice")
