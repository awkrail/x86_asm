#include <cstddef>
#include <cstdint>
#include <iostream>

extern "C" void CalcMat2dSquares_a(int32_t *y, const int32_t *x, size_t m, size_t n);

int main()
{
  constexpr size_t m = 6;
  constexpr size_t n = 3;
  constexpr int32_t x[n][m]
  {
    { 1, 2, 3, 4, 5, 6 },
    { 7, 8, 9, 10, 11, 12},
    { 13, 14, 15, 16, 17, 18},
  };

  int32_t y[m][n] = { 0 };
  CalcMat2dSquares_a(&y[0][0], &x[0][0], m, n);
  
  for (int i = 0; i < m; i++) {
    for (int j = 0; j < n; j++) {
      printf("%d, ", y[i][j]);
    }
    printf("\n");
  }

  return 0;
}

