#include <iostream>
#include "ch02_03.h"

int main()
{
    int rc;
    unsigned int a, count, a_shl, a_shr;

    std::cout << "---- Results for ch02_03 ----\n\n";

    a = 3119;
    count = 6;
    rc = ShiftU32_a(&a_shl, &a_shr, a, count);
    DisplayResults("Shift test #1", rc, a, count, a_shl, a_shr);

    return 0;
}
