typedef bool(*ReverseIndexFn)(void *);

typedef struct ElemReverse {
  void* elem;
  ReverseIndexFn rfn;
  short index;
} ElemReverse;

void reverse(ElemReverse* elemReverse) {
  short index = (short)(*((signed char*)&elemReverse->index));
  elemReverse->index = index + 1;
  bool res = elemReverse->rfn(elemReverse);
  if (!res) {
    return;
  }
  reverse(elemReverse);
}
