
class Programs:

    # Method 1
    def addition(self):
        a = 10
        b = 20
        print("Addition:", a + b)

    # Method 2
    def subtraction(self):
        a = 30
        b = 10
        print("Subtraction:", a - b)

    # Method 3
    def multiplication(self):
        a = 5
        b = 4
        print("Multiplication:", a * b)

    # Method 4
    def division(self):
        a = 20
        b = 5
        print("Division:", a / b)

    # Method 5
    def even_odd(self):
        num = 10
        if num % 2 == 0:
            print("Even Number")
        else:
            print("Odd Number")


# Creating object
p = Programs()

# Calling methods
p.addition()
p.subtraction()
p.multiplication()
p.division()
p.even_odd()
