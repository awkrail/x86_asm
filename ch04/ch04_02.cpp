#include <cstddef>
#include <cstdint>
#include <iostream>
#include <iomanip>
#include <cstring>

extern "C" void CalcArrayVals_a(int64_t *c, const int64_t *a, const int64_t *b, size_t n);

int main()
{
  constexpr size_t n = 20;
  int64_t a[n], b[n], c[n];

  for (int i = 0; i < n; i++) {
    a[i] = i;
    b[i] = i;
  }

  CalcArrayVals_a(c, a, b, n);
  for (int i = 0; i < n; i++) {
    printf("%ld, ", c[i]);
  }

  return 0;
}
