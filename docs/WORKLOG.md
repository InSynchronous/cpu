# Development worklog

## When this project was worked on

The timeline below comes from source-file timestamps, Vivado run logs, shell
history, and screenshot timestamps. All times are local (PST, UTC-8).

| When | Evidence |
|------|----------|
| 2026-01-11 09:18-12:52 | Vivado and Digilent board files installed/configured; Vivado GUI launched at 12:52 |
| 2026-01-11 13:08 | ISA/opcode table drawn up (`2026-01-11-130808`) |
| 2026-01-11 13:22-20:48 | RTL and testbench written |
| 2026-01-11 19:11 | First bitstream attempt failed: unconstrained debug ports (DRC UCIO-1) |
| 2026-01-11 20:49-20:52 | Synthesis, implementation, and bitstream generation completed successfully |
| 2026-01-16 22:51-22:53 | Project reopened; testbench recompiled and simulated |
| 2026-01-17 09:38 | Project reopened (Vivado cache updated only) |

Source-file save order on 2026-01-11:

| Time | File |
|------|------|
| 13:22 | `registers.v` |
| 13:41 | `alu.v` |
| 17:15 | `memory_map.v` |
| 18:48 | `tb_cpu_behav.wcfg` |
| 19:05 | `rom.v` |
| 19:44 | `CmodA7_B.xdc` |
| 20:10 | `tb_cpu.v` |
| 20:48 | `cpu.v` |

The RTL was not modified after 2026-01-11. The Jan 16 and Jan 17 sessions only
re-ran simulation and reopened the project.

The earlier FPGA work on Jan 11 (roughly 09:57-11:20) was the separate `blink`
LED demo, not this CPU. Screenshots from Jan 12-18 were reviewed and none show
this project; the Jan 16 session produced no screenshots.

## Screenshots from the work session

These were found in `~/Pictures` and match the Jan 11 build session. They are
copied into `docs/screenshots/` with their original timestamps in the filename.

### ISA design (13:08)

![ISA/opcode table](screenshots/2026-01-11-130808-isa-table.png)

### CPU code and simulation (16:26-19:09)

| | |
|---|---|
| ![cpu.v JNE branch](screenshots/2026-01-11-162615-cpu-jne.png) | ![LED simulation](screenshots/2026-01-11-175624-sim-led.png) |
| ![PC simulation](screenshots/2026-01-11-190538-sim-pc.png) | ![LED and RAM write-enable](screenshots/2026-01-11-190749-sim-led-ram-we.png) |
| ![LED waveform](screenshots/2026-01-11-190906-sim-led.png) | ![Cmod A7 listing](screenshots/2026-01-11-190823-cmod-a7.png) |

### First bitstream attempt and DRC error (19:11)

| | |
|---|---|
| ![Bitstream generation failed](screenshots/2026-01-11-191104-bitstream-failed.png) | ![UCIO-1 DRC error](screenshots/2026-01-11-191134-drc-ucio-1.png) |

The failure was caused by unconstrained debug ports (`pc_out`, `opcode_out`,
`clk`, `reset`). After the debug ports were removed from the top level and the
pin constraints were imported, synthesis and bitstream generation completed at
20:52.
