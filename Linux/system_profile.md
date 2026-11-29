# System Profile

| Component | Specification |
| :--- | :--- |
| CPU Model Name | Intel(R) Core(TM) i7-8665U CPU @ 1.90GHz |
| Number of Cores (vCPUs) | 3 |
| Total RAM | 3.3Gi |
| Available RAM | 2.4Gi |
| Primary Storage Size and Type | 35G virtual disk (sda; reported as rotational/HDD in VM `ROTA=1`) |
| Operating System Name | Ubuntu 26.04.1 LTS |
| Kernel Version | 7.0.0-38-generic |

## Binary Number Representation

### Decimal 75 to Binary (Repeated Division by 2)
- `75 ÷ 2 = 37` remainder `1` (LSB)
- `37 ÷ 2 = 18` remainder `1`
- `18 ÷ 2 = 9` remainder `0`
- `9 ÷ 2 = 4` remainder `1`
- `4 ÷ 2 = 2` remainder `0`
- `2 ÷ 2 = 1` remainder `0`
- `1 ÷ 2 = 0` remainder `1` (MSB)

Reading remainders from bottom to top gives `1001011`, so **75₁₀ = 1001011₂**.

### Binary 110101 to Decimal (Positional Weight Method)
- `1 × 2⁵ = 1 × 32 = 32`
- `1 × 2⁴ = 1 × 16 = 16`
- `0 × 2³ = 0 × 8 = 0`
- `1 × 2² = 1 × 4 = 4`
- `0 × 2¹ = 0 × 2 = 0`
- `1 × 2⁰ = 1 × 1 = 1`

Adding the values: `32 + 16 + 0 + 4 + 0 + 1 = 53`, so **110101₂ = 53₁₀**.

Computers use binary internally because electronic circuits and logic gates reliably distinguish between two distinct voltage states—representing `1` and `0`—with high noise immunity and simple hardware design.
