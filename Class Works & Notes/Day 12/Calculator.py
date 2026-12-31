def add(a, b):
    return a + b

def subtract(a, b):
    return a - b

def multiply(a, b):
    return a * b

def divide(a, b):
    if b == 0:
        return "Error! Cannot divide by zero."
    return a / b

c = input("Enter choice: ")
num1 = float(input("Enter 1st number: "))
num2 = float(input("Enter 2nd number: "))

if c == '1':
    print("Result:", add(num1, num2))
elif c == '2':
    print("Result:", subtract(num1, num2))
elif c == '3':
    print("Result:", multiply(num1, num2))
elif c == '4':
    print("Result:", divide(num1, num2))
else:
    print("Invalid choice")
