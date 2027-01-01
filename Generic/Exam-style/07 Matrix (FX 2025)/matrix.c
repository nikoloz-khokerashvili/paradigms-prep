#include "matrix.h"

#include <assert.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void MatrixInit(Matrix* m, int elem_size, int rows, int cols, FreeFn free_fn) {
  // IMPLEMENT
}

void MatrixDestroy(Matrix* m) {
  // IMPLEMENT
}

int MatrixRows(Matrix* m) {
  // IMPLEMENT
  return 0;
}

int MatrixCols(Matrix* m) {
  // IMPLEMENT
  return 0;
}

void* MatrixGet(Matrix* m, int row, int col) {
  // IMPLEMENT
  return NULL;
}

void MatrixSet(Matrix* m, int row, int col, void* elem) {
  // IMPLEMENT
}

void MatrixMap(Matrix* m, MapFn map_fn, void* aux) {
  // IMPLEMENT
}

void MatrixAddRow(Matrix* m) {
  // IMPLEMENT
}

void MatrixAddCol(Matrix* m) {
  // IMPLEMENT
}

void MatrixShiftRowsBy(Matrix* m, int num_rows) {
  // IMPLEMENT
}
