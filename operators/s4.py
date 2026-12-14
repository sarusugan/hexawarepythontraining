
fruits = ["Apple", "Banana", "Mango", "Orange", "Grapes"]

fruit = input("Enter fruit name to search: ")

if fruit in fruits:
    print(fruit, "is available")
else:
    print(fruit, "is not available")
