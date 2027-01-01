# Day 1: RISC-V ISA and the GNU compiler toolchain

## What this day covers
Taking a C program from source code to a RISC-V executable, looking at the instructions it becomes, and running it on a simulator.

## Key ideas

**ISA.** The instruction set architecture is the agreement between software and hardware: which instructions and registers exist and what they do. RISC-V is an open ISA, so it can be implemented without licence fees.

**Naming.** `RV64I` means the 64-bit base integer set. Letters add extensions: `M` multiply and divide, `A` atomics, `F` and `D` floating point, `C` compressed instructions.

**Registers.** There are 32 integer registers, `x0` to `x31`, and `x0` always reads as zero. Only load and store instructions touch memory.

**Pseudo-instructions.** Shortcuts such as `li`, `mv` and `ret` that the assembler turns into real instructions.

**Build flow.** C source → preprocessor → compiler → assembler → linker → ELF executable. Building on a PC for a RISC-V target is called cross-compilation.

| Tool | Job |
|---|---|
| `riscv64-unknown-elf-gcc` | Builds the RISC-V executable |
| `riscv64-unknown-elf-objdump` | Shows the assembly |
| `spike` with `pk` | Simulates the processor and handles calls such as `printf` |

## Lab 1: Sum of 1 to N with native gcc
Program: [sum1ton.c](sum1ton.c). Run it with `n = 5`, then `n = 100`.

```bash
gcc sum1ton.c -o native && ./native
```

Check with N(N+1)/2: 15 for N = 5 and 5050 for N = 100.

## Lab 2: Same program on RISC-V

```bash
riscv64-unknown-elf-gcc -O1 -mabi=lp64 -march=rv64i -o sum1ton.o sum1ton.c
spike pk sum1ton.o
```

Expected output: 5050, the same as on the PC.

## Lab 3: Comparing -O1 and -Ofast

```bash
riscv64-unknown-elf-objdump -d sum1ton.o | less      # type /<main>
riscv64-unknown-elf-gcc -Ofast -mabi=lp64 -march=rv64i -o sum1ton.o sum1ton.c
riscv64-unknown-elf-objdump -d sum1ton.o | less
```

Compare the number of instructions in `main`. Instructions are 4 bytes each, so count = (start of next function - start of `main`) / 4.

## Lab 4: Debugging in Spike

```bash
spike -d pk sum1ton.o
until pc 0 <address of main>
reg 0 a2
```

Press Enter to step one instruction, check registers such as `a0`, `a2` and `sp`, and type `q` to quit. Take the address of `main` from your own objdump. When `addi sp,sp,-16` runs, `sp` should drop by 16, because the stack grows downwards.

## Lab 5: Integer limits

| Type | Range |
|---|---|
| Unsigned, n bits | 0 to 2^n - 1 |
| Signed, n bits | -2^(n-1) to 2^(n-1) - 1 |

Programs: [unsigned_limits.c](unsigned_limits.c), [signed_limits.c](signed_limits.c)

```bash
riscv64-unknown-elf-gcc -O1 -mabi=lp64 -march=rv64i -o u.o unsigned_limits.c -lm && spike pk u.o
riscv64-unknown-elf-gcc -O1 -mabi=lp64 -march=rv64i -o s.o signed_limits.c -lm && spike pk s.o
```

Expected: 1023 and 18446744073709551615; 2147483647 and -2147483648.

## Results
Screenshots and observations from my own run: to be added.
