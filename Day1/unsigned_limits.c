#include <stdio.h>
#include <limits.h>
#include <math.h>

int main() {
    unsigned long long small = (unsigned long long)pow(2, 10) - 1;
    printf("2^10 - 1 = %llu\n", small);
    printf("Largest 64-bit unsigned value = %llu\n", ULLONG_MAX);
    return 0;
}
