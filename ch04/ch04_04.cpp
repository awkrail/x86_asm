#include <iostream>
#include <cstddef>
#include <cstdint>

extern "C" size_t CountChars_a(const char* s, char c);

int main()
{
  const char* test_string = 
  {
    "azure, beige, black, blue, brown\n"
    "cyan, gold, gray, indigo, magenta\n"
    "maroon, orange, pink, purple, red\n"
    "teal, tan, violet, white, yellow\n"
  };

  constexpr char sea_chars[] { 'a', 'e', 'i', 'm', 'o', 'r', 't', 'v', 'w', 'X' };
  constexpr size_t num_sea_chars = sizeof(sea_chars) / sizeof(char);

  for (size_t j = 0; j < num_sea_chars; ++j)
  {
    size_t n = CountChars_a(test_string, sea_chars[j]);
    printf("%ld\n", n);
  }

  return 0;
}
