# System Profile

| Component | Specification |
| --- | --- |
| CPU Model Name and Cores | Intel Core i7-..., 8 cores |
| Total and Available RAM | Total: 16Gi, Available: 10Gi |
| Primary Storage Size and Type | 512G SSD |
| Operating System and Kernel Version | Ubuntu 24.04 LTS, LINUX 6.8.0-... |

## Binary Number Representation

### Decimal 75 to Binary
* 75 ÷ 2 = 37 remainder 1
* 37 ÷ 2 = 18 remainder 1
* 18 ÷ 2 = 9 remainder 0
* 9 ÷ 2 = 4 remainder 1
* 4 ÷ 2 = 2 remainder 0
* 2 ÷ 2 = 1 remainder 0
* 1 ÷ 2 = 0 remainder 1

Reading the remainders from bottom to top gives **`1001011`**.

### Binary 110101 to Decimal
Using positional weights ($2^n$ from right to left, starting at bit index $0$):
* $(1 \times 2^5) + (1 \times 2^4) + (0 \times 2^3) + (1 \times 2^2) + (0 \times 2^1) + (1 \times 2^0)$
* $= 32 + 16 + 0 + 4 + 0 + 1$
* $= 53$

### Why Computers Use Binary Internally
Computers use binary internally because electronic circuits can reliably distinguish between two states—such as on and off or high and low voltage—making hardware simpler and more resistant to noise than multi-state systems.
