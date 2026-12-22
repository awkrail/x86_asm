#include <cstdint>
#include <iostream>
#include <iomanip>
#include <cstring>

extern "C" void ReverseArrayI32_a(int32_t *y, const int32_t *x, int32_t n);

int main()
{
  constexpr int32_t n = 25;
  int32_t y[n], x[n];
  for (int i = 0; i < n; i++) {
    x[i] = i;
  }

  ReverseArrayI32_a(y, x, n);
  for (int i = 0; i < n; i++) {
    printf("%d\n", y[i]);
  }
  
  return 0;
}
