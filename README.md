# Supercomputer

An 8-bit CPU written in Verilog for the Digilent Cmod A7 (Artix-7 XC7A35T).

The design is a small accumulator-style processor with a 16-bit instruction
word, 16 general-purpose 8-bit registers, 128 words of instruction ROM, and a
256-byte RAM that is also used as the stack.

## Architecture

| Field | Width | Description |
|-------|-------|-------------|
| opcode | 4 | operation |
| reg | 4 | source/destination register |
| imm | 8 | immediate value or memory address |

Instruction word: `[15:12] opcode`, `[11:8] register`, `[7:0] immediate`.

- 8-bit program counter
- 16 x 8-bit registers
- 128 x 16-bit instruction ROM
- 256 x 8-bit RAM
- 8-bit stack pointer (grows upward through RAM)
- ALU with add, subtract, AND, OR, XOR, and compare
- Active-high reset
- 12 MHz board clock on the Cmod A7

## ISA

| Opcode | Mnemonic | Operation |
|--------|----------|-----------|
| `0000` | NOP | No operation |
| `0001` | ADD | `Rd = Rd + imm` |
| `0010` | SUB | `Rd = Rd - imm` |
| `0011` | MOV | `Rd = imm` |
| `0100` | LDR | `Rd = RAM[addr]` |
| `0101` | STR | `RAM[imm] = Rd`; address `0xFF` sets `led[0]` |
| `0110` | JMP | `PC = imm` |
| `0111` | PUSH | `RAM[SP] = Rd`, `SP = SP + 1` |
| `1000` | POP | `SP = SP - 1`, `Rd = RAM[SP]` |
| `1001` | CALL | Push `PC + 2`, `PC = imm`, `SP = SP + 1` |
| `1010` | RET | `SP = SP - 1`, `PC = RAM[SP]` |
| `1011` | AND | `Rd = Rd & imm` |
| `1100` | OR | `Rd = Rd \| imm` |
| `1101` | XOR | `Rd = Rd ^ imm` |
| `1110` | CMP | Sets the NE flag when `Rd != imm` |
| `1111` | JNE | `PC = imm` when the NE flag is set |

The default program in `rom.v` moves `1` into `R0`, stores it to `0xFF` (turning
on `led[0]`), and then jumps back to itself.

## Repository layout

```
supercomputer.srcs/sources_1/new/   RTL sources
supercomputer.srcs/sim_1/new/       testbench
supercomputer.srcs/constrs_1/       Cmod A7 pin constraints
tb_cpu_behav.wcfg                   Vivado waveform configuration
scripts/create_project.tcl          regenerates the Vivado project
docs/WORKLOG.md                     development timeline and screenshots
```

## Build

Requires Vivado 2025.2 or newer and a Cmod A7-35T.

```sh
vivado -mode batch -source scripts/create_project.tcl
vivado build/supercomputer.xpr
```

The script can also be sourced from the Vivado Tcl console:

```tcl
source scripts/create_project.tcl
```

It creates a fresh project in `build/` (ignored by git) using the checked-in
sources, constraints, testbench, and waveform configuration.

## Simulation

Open `build/supercomputer.xpr`, select `tb_cpu` as the simulation top, and run
Behavioral Simulation. The program executed by the testbench is defined in
`supercomputer.srcs/sources_1/new/rom.v`.

## Hardware

| Signal | Cmod A7 pin |
|--------|-------------|
| `sysclk` | L17 |
| `reset` | A18 |
| `led[0]` | A17 |
| `led[1]` | C16 |

The design was synthesized, implemented, and converted to a bitstream for
`xc7a35tcpg236-1` on 2026-01-11. See [docs/WORKLOG.md](docs/WORKLOG.md) for the
full development timeline and screenshots from the build session.

## Screenshots

| ISA design | Simulation |
|------------|------------|
| ![ISA table](docs/screenshots/2026-01-11-130808-isa-table.png) | ![Simulation waveform](docs/screenshots/2026-01-11-190906-sim-led.png) |

| Board | First bitstream attempt |
|-------|-------------------------|
| ![Cmod A7](docs/screenshots/2026-01-11-190823-cmod-a7.png) | ![Bitstream failure](docs/screenshots/2026-01-11-191104-bitstream-failed.png) |
