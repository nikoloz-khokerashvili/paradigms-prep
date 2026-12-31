########## YOUR CODE STARTS HERE ##########
DoWork:
#  short DoWork(Work *w) {
#    return (((Work*)&((Work*)&w->c[5])->s)->k + w)->k;
#  }
########## implement DoWork here ##########
    ...


ProcessAll:
#  int ProcessAll(Work* w, int n, DoWorkFn work_fn) {
#    if (n == 0) {
#        return 1;
#    }
#    return work_fn(&w[n-1]) + ProcessAll(w, n-1, work_fn);
#  }
########## implement ProcessAll here ##########
    ...

########## YOUR CODE ENDS   HERE ##########