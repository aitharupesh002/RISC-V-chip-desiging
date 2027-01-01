#include <stdio.h>
#include <math.h>

int main() {
    int highest = (int)(pow(2, 31) - 1);
    int lowest  = (int)(-pow(2, 31));
    printf("Highest 32-bit signed value = %d\n", highest);
    printf("Lowest 32-bit signed value  = %d\n", lowest);
    return 0;
}
