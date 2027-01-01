# Day 1: From C program to RISC-V

## Aim
Compile a C program that adds the numbers from 1 to n, first for the host machine and then for RISC-V.

## Commands

```bash
gcc sum1ton.c -o native && ./native
riscv64-unknown-elf-gcc -O1 -mabi=lp64 -march=rv64i -o sum1ton.o sum1ton.c
spike pk sum1ton.o
riscv64-unknown-elf-objdump -d sum1ton.o | less
```

- `-O1`: basic optimisation
- `-mabi=lp64`: `long` and pointers are 64 bits
- `-march=rv64i`: use the 64-bit base integer instruction set
- `spike pk`: run the program on the RISC-V simulator with the proxy kernel
- `objdump -d`: show the assembly (type `/<main>` to find `main`)

## Results
Screenshots from my own run will be added in `images/`.
