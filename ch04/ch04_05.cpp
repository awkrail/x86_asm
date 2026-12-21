#include <cstddef>
#include <cstdint>
#include <iostream>
#include <cstring>

extern "C" int64_t CompareArrays_a(const int32_t* x, const int32_t* y, int64_t n);

int main()
{
  const int32_t a[] = { 0, 1, 2, 3, 4 };
  const int32_t b[] = { 0, 1, 2, 3, 3 };

  int64_t n = CompareArrays_a(a, b, 5);
  printf("%ld\n", n);
  
  return 0;
}
