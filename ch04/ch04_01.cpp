#include <cstddef>
#include <cstdint>
#include <iostream>
#include <iomanip>

extern "C" int64_t SumElementsI32_a(const int32_t *x, size_t n);

int main()
{
  constexpr size_t n = 20;
  int32_t x[n];
  
  for (int i = 0; i < n; i++)
  {
    x[i] = i;
  }

  int64_t sum1 = SumElementsI32_a(x, n);
  printf("sum = %ld\n", sum1);
  return 0;
}
