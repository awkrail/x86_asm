#include <iostream>
#include <iomanip>
#include <cstddef>
#include <cstdint>
#include <vector>

extern "C" bool CalcMeanF64_avx(double* mean, const double* x, size_t n);

int main()
{
  constexpr int n = 5;
  std::vector<double> x_v(n);
  x_v[0] = 0.0;
  x_v[1] = 1.0;
  x_v[2] = 2.0;
  x_v[3] = 3.0;
  x_v[4] = 4.0;
  double mean;
  CalcMeanF64_avx(&mean, x_v.data(), 5);
  printf("%.f\n", mean);
  return 0;
}
