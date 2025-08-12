import 'dart:io';

//Node class representing each node in the BST
class Node {
  int value;
  Node? left;
  Node? right;
  Node(this.value); //Constructor to initialize a node with a specific value
}

//BST class representing the Structure of BST
class BST {
  Node? root;

  //Method to insert a value into the BST, ensuring no duplicates
  void insert(int value) {
    root = _insertRecursively(root, value);
  }

  //Recursive function to insert value while maintaining BST properties
  Node? _insertRecursively(Node? node, int value) {
    if (node == null) {
      //If the node is null, create a new node with given value
      return Node(value);
    }
    if (value < node.value) {
      //If the value is less, insert it into the left subtree
      node.left = _insertRecursively(node.left, value);
    } else if (value > node.value) {
      //If the value is greater, insert it into the right subtree
      node.right = _insertRecursively(node.right, value);
    }
    //Return the node to maintain the link in the tree
    return node;
  }
  //This function gets the elements in ascending order
  void inOrderTraversal(Node? node, List<int> result) {
    if (node != null) {
      inOrderTraversal(node.left, result);
      result.add(node.value);
      inOrderTraversal(node.right, result);
    }
  }
//Get all elements in the BST in sorted order.
  List<int> getSortedElements() {
    List<int> result = [];
    inOrderTraversal(root, result);
    return result;
  }
//Method to create a deep copy of the BST, ensuring no shared structure.
  BST deepCopy() {
    BST newTree = BST();
    _deepCopyNodes(root, newTree);
    return newTree;
  }
//Helper function to copy nodes recursively
  void _deepCopyNodes(Node? node, BST tree) {
    if (node != null) {
      tree.insert(node.value);
      _deepCopyNodes(node.left, tree);
      _deepCopyNodes(node.right, tree);
    }
  }

// This function adds elements from another BST to this BST
  void union(BST other) {
    _unionNodes(other.root);
  }
//This helper function add elements recursively from another BST
  void _unionNodes(Node? node) {
    if (node != null) {
      insert(node.value);
      _unionNodes(node.left);
      _unionNodes(node.right);
    }
  }
  //Returns a new BST containing common elements
  BST intersection(BST other) {
    BST result = BST();
    _intersectionNodes(root, other, result);
    return result;
  }
//Helper function
  void _intersectionNodes(Node? node, BST other, BST result) {
    if (node != null) {
      if (other.contains(node.value)) {
        //If the value exists in the other BST, it will add it to the results
        result.insert(node.value);
      }
      _intersectionNodes(node.left, other, result);
      _intersectionNodes(node.right, other, result);
    }
  }

  //Method to check if a value exists in the BST
  bool contains(int value) {
    //Use recursive search.
    return _containsRecursively(root, value);
  }

  bool _containsRecursively(Node? node, int value) {
    if (node == null) return false;
    if (value < node.value) return _containsRecursively(node.left, value);
    if (value > node.value) return _containsRecursively(node.right, value);
    return true;
  }
// Clear the BST by setting root to null
  void clear() {
    root = null;
  }
}

//Main function to process user inputs and execute commands on the BST sets
void main() {
  BST setX = BST(); // Initialize set X as a BST
  BST setY = BST(); // Initialize set Y as a BST
  BST setZ = BST(); // Initialize set Z as a BST

  while (true) {
    stdout.write('Enter command: ');
    String? input = stdin.readLineSync(); // Read user input

    if (input == null) continue; //Skip if the input is null.

    List<String> parts = input.split(' '); //Split the input into command and arguments
    String command = parts[0]; //The command is the first part of the input

    switch (command) {
      case 'X':
      case 'Y':
      case 'Z':
        if (parts.length > 1) {
          List<int> values = parts[1].split(',').map(int.parse).toList();
          if (command == 'X') {
            setX.clear(); //Clear set X before adding new values
            for (int value in values) {
              setX.insert(value); //Insert each value into set X
            }
          } else if (command == 'Y') {
            setY.clear(); //Clear set Y before adding new values
            for (int value in values) {
              setY.insert(value);//Insert each value into set Y
            }
          } else if (command == 'Z') {
            setZ.clear(); //Clear set Z before adding new values
            for (int value in values) {
              setZ.insert(value); //Insert each value into set Z
            }
          }
        } else {
          print('Invalid command format. Usage: X values, Y values, Z values.');
        }
        break;

      case 'a':
        if (parts.length == 2) {
          int value = int.parse(parts[1]);
          setX.insert(value); //Insert each value into set X
        } else {
          print('Invalid command format. Usage: a value.');
        }
        break;

    //Rotate the contents of the sets
      case 'r':
        BST temp = setX;
        setX = setZ;
        setZ = setY;
        setY = temp;
        break;

      case 's':
      //Swap the contents of set X and Y
        BST tempSet = setX;
        setX = setY;
        setY = tempSet;
        break;

      case 'u':
      //Perform union of X and Y, store the result in X
        setX.union(setY);
        break;

      case 'i':
      //Perform intersection of X and Y, store the result in X
        setX = setX.intersection(setY);
        break;

      case 'c':
      //Deep copy set x into set Y
        setY = setX.deepCopy();
        break;

      case 'q':
      //Quit the program
        return;

      default:
        print('Invalid command.');
        continue;
    }
    //Print the contents of the sets after each command
    print('Set X: ${setX.getSortedElements()}');
    print('Set Y: ${setY.getSortedElements()}');
    print('Set Z: ${setZ.getSortedElements()}');
  }
}




