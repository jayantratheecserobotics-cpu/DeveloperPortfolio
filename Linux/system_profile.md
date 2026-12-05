# System Profile

| Component | Specification |
|-----------|---------------|
| CPU Model | 12th Gen Intel(R) Core(TM) i7-12700H |
| CPU Cores | 20 |
| Total RAM | 7.6Gi |
| Available RAM | 7.0Gi |
| Primary Storage | 512 GB 9M SSD (NVMesda) |
| Operating System | Ubuntu 26.04.1 LTS |
| Kernel Version | 6.18.58.1-microsoft-standard-WSL2 |

## Binary Number Representation

### Decimal 75 to binary (repeated division by 2)

| Division | Quotient | Remainder |
|----------|----------|-----------|
| 75 ÷ 2 | 37 | 1 |
| 37 ÷ 2 | 18 | 1 |
| 18 ÷ 2 | 9 | 0 |
| 9 ÷ 2 | 4 | 1 |
| 4 ÷ 2 | 2 | 0 |
| 2 ÷ 2 | 1 | 0 |
| 1 ÷ 2 | 0 | 1 |

Reading the remainders from bottom to top: **75 = 1001011₂**

Check: 64 + 8 + 2 + 1 = 75

### Binary 110101 to decimal (positional weights)

| Bit | 1 | 1 | 0 | 1 | 0 | 1 |
|-----|---|---|---|---|---|---|
| Weight | 2⁵=32 | 2⁴=16 | 2³=8 | 2²=4 | 2¹=2 | 2⁰=1 |
| Value | 32 | 16 | 0 | 4 | 0 | 1 |

32 + 16 + 0 + 4 + 0 + 1 = **53**

### Why binary?
Computers use binary because electronic circuits reliably have two states (on/off), which map directly to 1 and 0.
