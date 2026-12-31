class Node:
    def __init__(self,value):
        self.value=value
        self.left=None
        self.right=None
    
def insert(root,val):
    if root is None:
        return Node(val)
    elif root.value>val:
        root.left=insert(root.left,val)
    elif root.value<val:
        root.right=insert(root.right,val)
    return root

def inorder(root):
    if root:
        inorder(root.left)
        print(root.value, end=" ")
        inorder(root.right)

def preorder(root):
    if root:
        print(root.value, end=" ")
        preorder(root.left)
        preorder(root.right)

def postorder(root):
    if root:
        postorder(root.left)
        postorder(root.right)
        print(root.value, end=" ")

def search(root,target):
    if root is None:
        return False
    if root.value == target:
        return True
    if target<root.value:
        return search(root.left,target)
    return search(root.right,target)

root=None
categories=["Python","Cloud","SQL","AI","Java"]

for c in categories:
    root=insert(root,c)

inorder(root)
print()
preorder(root)
print()
postorder(root)
print()
target="AI"
print(search(root,"AI"))
