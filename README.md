# Arithmetic Logic Unit

## Supported operations:
### Unary:
* Bitwise NOT (~)
* Left Shift (<<)

### Binary:
* Add
* Subtract
* Logic AND
* Logic OR
* Logic XOR

## Block diagram

```mermaid
flowchart LR
    A["A [3:0]"] --> OP["Operands A[3:0], B[3:0]"]
    B["B [3:0]"] --> OP
    OP --> AS0["Adder / Subtractor"]
    OP --> LU0["Logic Unit"]
    A --> BU0["Bitwise Unit"]
    AS0 -->|Add| MUX["Output 8:1 MUX"]
    AS0 -->|Subtract| MUX
    LU0 -->|Logic AND| MUX
    LU0 -->|Logic OR| MUX
    LU0 -->|Logic XOR| MUX
    BU0 -->|Bitwise NOT| MUX
    BU0 -->|Left Shift| MUX
    MUX --> Y["Result [3:0]"]
    AS0 --> C0["Carry out (ADD)"]
    AS0 --> C1["Carry out (SUB)"]
    SEL["Select [2:0]"] -.-> MUX
```

## Select Table

| Select Bit | Operation |
| --- | --- |
| 0 | Add |
| 1 | Subtract |
| 2 | Logic AND |
| 3 | Logic OR |
| 4 | Logic XOR |
| 5 | Bitwise NOT |
| 6 | Left Bit Shift |
| 7 | Returns ```4'b0000``` |

## Test/Usage

Install Icarus Verilog and GTKWave if not already installed

#### macOS (Homebrew)
```bash
brew install icarus-verilog
brew install --HEAD randomplum/gtkwave/gtkwave
```

#### Ubuntu / Debian
```bash
sudo apt update
sudo apt install iverilog
sudo apt install gtkwave
```

Then compile and run the testbench:
```bash
iverilog -o alu alu_tb.v
vvp alu
```

Observe the waveform using GTKWave
```bash
gtkwave alu.vcd
```

The testbench tests every possible combination of ```a```, ```b``` with every operation (```opcode```) against the output ```res``` and prints a failure message on the console if the output is not as expected.
