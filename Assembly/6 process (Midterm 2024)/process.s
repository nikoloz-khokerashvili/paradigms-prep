########## YOUR CODE STARTS HERE ##########
max:
#  int max(int a) {
#    short x = a;
#    short y = *(((short*)&a) + 1);
#    if (x > y) {
#        return x;
#    } else {
#        return y;
#    }
#  }
########## implement max here ##########
    ...


process:
#  int process(int n, Work* w, TransformFN tfn) {
#    int ret = 0;
#    for (int i = 0; i < n; i += 2) {
#        ret += tfn(*(int*)((short*)w[i].c + 1));
#    }
#    return ret;
#  }
########## implement process here ##########
    ...

########## YOUR CODE ENDS   HERE ##########