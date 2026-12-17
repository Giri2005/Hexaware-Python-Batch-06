class Node:
    def __init__(self,value):
        self.value=value
        self.left=None
        self.right=None
    
def insert(root,value):
    if root is None:
        return Node(value)
    elif root.value>value:
        root.left=insert(root.left,value)
    elif root.value<value:
        root.right=insert(root.right,value)
    return root
    
def inorder(root):
    if root:
        inorder(root.left)
        print(root.value,end=" ")
        inorder(root.right)
    
def preorder(root):
    if root:
        print(root.value,end=" ")
        preorder(root.left)
        preorder(root.right)

def postorder(root):
     if root:
        postorder(root.left)
        postorder(root.right)
        print(root.value,end=" ")

def search(root,target):
    if root is None:
        return False
    if root.value == target:
        return True
    if target<root.value:
        return search(root.left,target)
    return search(root.right,target)


root = None
values = [50, 30, 70, 20, 40, 60, 80]

for val in values:
    root = insert(root, val)

print("Inorder Traversal: ", end="")
inorder(root)
print()
print("Preorder Traversal: ", end="")
preorder(root)
print()
print("Postorder Traversal: ", end="")
postorder(root)
print()

print("Search for 40:", search(root, 40))  
print("Search for 90:", search(root, 90))  

