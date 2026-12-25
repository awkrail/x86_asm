#include <iostream>
#include <iomanip>
#include <cstddef>
#include <cstdint>

extern "C" float ConvertFtoC_avx(float deg_f);

int main()
{
  constexpr int w = 10;
  constexpr float deg_fvals[] = {
    -459.67f, -40.0f, 0.0f, 32.0f, 72.0f, 98.6f, 212.0f
  };
  constexpr size_t n = sizeof(deg_fvals) / sizeof(float);
  for (int i = 0; i < n; ++i) {
    float deg_c = ConvertFtoC_avx(deg_fvals[i]);
    printf("%.4f\n", deg_c);
  }
}
