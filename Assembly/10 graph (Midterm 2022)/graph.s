########## YOUR CODE STARTS HERE ##########
Traverse:
#  int Traverse(Node* from, Node* to, FindNeighbours find) {
#    if (from == to) {
#        return 0;
#    }
#    Node* next = find(from);
#    return next->weight + Traverse((Node*)&((Node*)(&next[3].name))->weight, to, find);
#  }
########## implement Traverse here ##########
    ...

########## YOUR CODE ENDS   HERE ##########