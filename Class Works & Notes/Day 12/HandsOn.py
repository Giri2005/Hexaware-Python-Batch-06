# print("Hello Python, Let's Celebrate New Year!!!...")
"""
Task 1: Create a Python file and run it from the terminal.
name="Giri N"
city="Salem"
course="CSE"
a=3
b=5
print("Name:",name," City:",city," Course:",course," Sum:",a+b)
"""

"""
Task 2: Use the dis module to inspect bytecode for a simple function.
import dis

def add_num(a,b):
    return a+b

dis.dis(add_num)
"""
"""
Task 3: Create a list and assign it to two different variables. Verify whether both variables refer to the same object using is.
a=[1,2,3]
b=a
print("Is Same:",a is b)
print("A List:",a," B List:",b)
print("ID of A:",id(a)," ID of B:",id(b))
Task 4: Delete one reference and check whether the other reference can still access the list.
del a
print("B is Still Accessable:",b)
"""
"""
Task 5: Import the gc module and check whether garbage collection is enabled.
import gc

print("Is gc Enabled?:",gc.isenabled())
"""

"""
Task 6: Difference between Reference Counting and Cyclic Garbage Collection

Reference Counting is Python's primary cleanup method. Every object keeps a counter of how many variables or 
containers point to it. As soon as that counter reaches 0, Python deletes the object immediately.

Cyclic Garbage Collection is Python's backup cleanup method. Sometimes two or more objects point to each 
other in a closed loop (a circular reference). Even when no external variables point to them, their reference 
counts stay above 0. The cyclic garbage collector periodically scans for these unreachable loops and frees their memory.
"""

"""
def main():
    print("Application Started")

def greet():
    print("Hello Started")

if __name__ == "__main__":
    main()
"""

"""
print("Welcome to Student Information Page")
name="Giri N"
city="Salem"
course="CSE"
training_institute="KIOT"
print("Name:",name," City:",city," Course:",course," Training Institute:",training_institute)
"""

"""
def main():
    print("Welcome to Python Foundation")

if __name__ == "__main__":
    main()
"""

"""
import sys

if len(sys.argv) > 1:
    student_name = " ".join(sys.argv[1:])
    print(f"Welcome to Python Training, {student_name}!")
else:
    print("Please provide a student name. Example: python welcome.py Rahul")
"""
"""
python
Python 3.12.10 (tags/v3.12.10:0cc8128, Apr  8 2025, 12:21:36) [MSC v.1943 64 bit (AMD64)] on win32
Type "help", "copyright", "credits" or "license" for more information.
Ctrl click to launch VS Code Native REPL (https://aka.ms/python-native-repl)
>>> 100+200
300
>>> len("Python")
6
>>> "python".upper()
'PYTHON'
>>> 25*4
100
>>> exit()
"""
#class Student:
#    """Representing a student in a training program"""
#
#    def __init__(self, name, age):
#        self.name = name
#        self.age = age
#
#    def display(self):
#        """Display student information"""
#        print("Name:", self.name)
#        print("Age:", self.age)
#
#s1 = Student("Nishi",22)
#2 = Student("Rishi",29)
#s1.display()
#s2.display()

# Accessing the docstrings
#print(Student.__doc__)
#print(Student.display.__doc__)

import random

# Run 1 with seed(5)
random.seed(5)
print(random.randint(1, 100))  # Always outputs: 80
print(random.randint(1, 100))  # Always outputs: 33

# Run 2 with the exact same seed(5)
random.seed(5)
print(random.randint(1, 100))  # Outputs: 80 again!
print(random.randint(1, 100))  # Outputs: 33 again!






