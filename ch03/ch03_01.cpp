#include <cstdint>
#include <iostream>

extern "C" int32_t SumValsI32_a(int32_t a, int32_t b, int32_t c, int32_t d, int32_t e, int32_t f, int32_t g, int32_t h);

extern "C" uint64_t MulValsU64_a(uint64_t a, uint64_t b, uint64_t c, uint64_t d, uint64_t e, uint64_t f, uint64_t g, uint64_t h);

template <typename T>
void DisplayResults(T a, T b, T c, T d, T e, T f, T g, T h, T result1, T result2)
{
  constexpr char nl = '\n';
  std::cout << "a = " << a << ", b = " << b << ", c = " << c << ", d = " << d << ", e = " << e << ", g = " << g << ", h = " << h << nl;
  std::cout << "result1 = " << result1 << ", result2 = " << result2 << nl;
}

static void StackExample1()
{
  int32_t a = 2, b = -3, c = 8, d = 9;
  int32_t e = 3, f = -7, g = 5, h = -1000000;
  
  int32_t result1 = a + b + c + d + e + f + g + h;
  int32_t result2 = SumValsI32_a(a, b, c, d, e, f, g, h);
  DisplayResults(a, b, c, d, e, f, g, h, result1, result2);
}

static void StackExample2()
{
  uint64_t a = 10, b = 20, c = 30, d = 40;
  uint64_t e = 50, f = 60, g = 70, h = 80;

  uint64_t result1 = a * b * c * d * e * f * g * h;
  uint64_t result2 = MulValsU64_a(a, b, c, d, e, f, g, h);
  DisplayResults(a, b, c, d, e, f, g, h, result1, result2);
}

int main()
{
  StackExample1();
  StackExample2();
}
