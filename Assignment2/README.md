# Assignment 2: Student-ID-Based Pipelined Arithmetic in TL-Verilog

**Name:** A. Rupesh
**Student ID:** 24eg104e34

## 1. Operands
The ID contains letters, so the last five digits of the ID are used: **10434** (d1=1, d2=0, d3=4, d4=3, d5=4).

| Operand | Rule | Value |
|---|---|---|
| A | 10·d1 + d2 | 10 |
| B | d3 | 4 |
| C | 10·d4 + d5 | 34 |
| D | sum of the five digits | 12 |

## 2. Assigned parameters
| Parameter | ID digit | Result |
|---|---|---|
| Operation | last = 4 | Y = (A+B) × C + D |
| Pipeline depth | second-last = 3 | 3 stages |
| Valid condition | first = 1 (of 10434) | accept input every cycle |

## 3. Expected result
(10 + 4) × 34 + 12 = 14 × 34 + 12 = 476 + 12 = **488** (0x1E8)

## 4. Source code
[pipeline.tlv](pipeline.tlv)

## 5. Pipeline partitioning
| Stage | Work | Signal (width) |
|---|---|---|
| @1 | A + B | `$sum` (8 bits) |
| @2 | sum × C | `$prod` (15 bits) |
| @3 | product + D | `$y` (15 bits) |

Each stage does one arithmetic operation, in the order the expression needs them. The multiplier, which is usually the slowest part, has a stage to itself. The widths are large enough for the biggest possible operands, so nothing overflows.

## 6. Data and valid propagation
Cycle 0 is the first cycle after reset.

| Cycle | @1 | @2 | @3 | valid_out |
|---|---|---|---|---|
| 0 | input 1: sum = 14 | - | - | 0 |
| 1 | input 2: sum = 14 | input 1: prod = 476 | - | 0 |
| 2 | input 3: sum = 14 | input 2: prod = 476 | input 1: y = 488 | 1 |
| 3 | input 4: sum = 14 | input 3: prod = 476 | input 2: y = 488 | 1 |

The first result appears two clock cycles after its input. After that there is one result every cycle. TL-Verilog adds the flip-flops that carry `$c`, `$d` and `$valid_in` to later stages, so data and valid stay aligned. `$y` is meaningful only when `$valid_out` = 1.

## 7. Waveform and simulation
![Makerchip waveform](images/waveform.png)

Values in the waveform are in hexadecimal.

| Signal | Waveform | Decimal | Calculated |
|---|---|---|---|
| `$a`, `$b`, `$c`, `$d` | a, 4, 22, c | 10, 4, 34, 12 | same |
| `$sum` | e | 14 | 14, from cycle 0 |
| `$prod` | 1dc | 476 | 476, from cycle 1 |
| `$y` | 1e8 | 488 | 488, from cycle 2 |

`$valid_out` goes high at cycle 2, two cycles after the first input following reset, and stays high. This matches the table in section 6.

**The short pulse before cycle 0:** in the very first simulation cycle, reset is not yet asserted, so `$valid_in` is 1 for that cycle. This one input moves through the pipeline and appears as a single `$valid_out` pulse two cycles later, while reset is high. After that, `$valid_out` stays 0 until the first input following reset reaches stage 3.
