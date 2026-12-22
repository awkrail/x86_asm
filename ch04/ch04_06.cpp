#include <cstddef>
#include <cstdint>
#include <iostream>
#include <cstring>

extern "C" int64_t CopyArrays_a(const int32_t* x, const int32_t* y, int64_t n);

int main()
{
  const int32_t a[] = { 0, 1, 2, 3, 4 };
  const int32_t b[] = { 0, 0, 0, 0, 0 };

  int64_t n = CopyArrays_a(a, b, 5);
  for (int i = 0; i < 5; i++)
  {
    printf("%d\n", a[i]);
  }
  
  return 0;
}
