# Coding Assignment 6 — MIPS Pipeline Optimization
<!--
Replace every item in square brackets before submitting.
Keep this README focused on what the design does, how it is used, and how it was
verified.
-->
## Design Scope and Assumptions
- **In scope:** Implementation of a five-stage MIPS pipeline that combines the individual pipeline stages into one integrated design. The processor supports instruction fetching, decoding, execution, memory access, and register writeback. Pipeline registers transfer instruction data and control signals between stages.
- **Out of scope:** Advanced pipeline optimizations such as branch prediction, instruction/data caching, speculative execution, and complete handling of all possible data and control hazards.
- **Assumptions:** The processor uses a standard five-stage MIPS architecture: IF, ID, EX, MEM and WB. Instructions execute in a sequential pipeline. Pipeline stages communicate through intermediate pipeline registers. Register values and instruction memory are initialized before simulation. Register values and instruction memory are initialized before simulation. The processor operates using the clock and reset signals defined in the implementation.
- **Limitations:** Data dependencies may require NOP instructions or stalls to maintain correct execution. Load-use hazards require additional hazard detection and handling. Branch and other control hazards are not fully optimized.
  
## Requirements
| Requirement | Description | Verification Method |
|---|---|---|
| REQ-01 | Continue to implement requirements from original full pipeline | waveform |
| REQ-02 | Implement forwarding to optimise the system| waveform |


## Architecture
### Timing or Behavioral Summary
Save diagrams in the repository's `images/` folder. Use relative paths so they
display on GitHub.
![Timing Diagram](images/fullPipeline.png)

## Implementation
### Source Code
| File | Description |
|---|---|
| [`[module].v`](LINK_TO_IMPLEMENTATION_CODE) | [Primary implementation module] |
| [`[component].v`](LINK_TO_COMPONENT_CODE) | [Supporting component] |
| [`[testbench].v`](LINK_TO_TESTBENCH_CODE) | [Verification testbench] |
### Implementation Notes
- [Explain one important design decision.]
- [Identify any parameterization, reusable module, or interface convention.]
- [Document any deliberate simplification made for this lab.]
  
## Verification
### Verification Strategy
The design is verified using **[simulation, formal checks, hardware testing, or
another method]**.
Verification covers:
- [Normal operating case]
- [Boundary or maximum-value case]
- [Reset or initialization case]
- [Invalid, stalled, or exceptional case, if applicable]
### Testbench and Waveform
Save screenshots and waveform images in the repository's `images/` folder.
![Testbench or waveform](images/[testbench-screenshot-filename].png)
The testbench source is available [*here*](LINK_TO_TESTBENCH_CODE).
### Results
| Test Case | Expected Result | Observed Result | Status |
|---|---|---|---|
| TC-01 — [Name] | [Expected behavior] | [Observed behavior] | Pass / Fail |
| TC-02 — [Name] | [Expected behavior] | [Observed behavior] | Pass / Fail |
| TC-03 — [Name] | [Expected behavior] | [Observed behavior] | Pass / Fail |

## Reproduction Instructions
### Tools and Versions
- **Simulator / synthesis tool:** [Name and version]
- **Language / standard:** [Verilog/SystemVerilog version]
- **Operating system:** [macOS, Windows, Linux, or other]
- **Additional dependencies:** [List any required tools or libraries]
### Build and Run
```bash
# Replace these commands with the commands required for this lab.
[compile-command]
[run-command]
```
Expected output:
```text
[Paste a short representative output or result here.]
```

## Repository Organization
```text
.
├── README.md
├── data/
│   ├── data.mem
│   └── instr.mem
├── images/
│   └── fullPipeline.png
├── src/
│   ├── decode/
│   │   ├── control.v
│   │   ├── decode.v
│   │   ├── idExLatch.v
│   │   ├── regFile.v
│   │   └── signExt.v
│   ├── execute/
│   │   ├── adder.v
│   │   ├── alu.v
│   │   ├── alu_control.v
│   │   ├── bottom_mux.v
│   │   ├── ex_mem.v
│   │   ├── execute.v
│   │   ├── forwarding_mux.v
│   │   ├── forwarding_unit.v
│   │   └── top_mux.v
│   ├── fetch/
│   │   ├── adder.v
│   │   ├── fetch.v
│   │   ├── if_id_latch.v
│   │   ├── mem.v
│   │   ├── mux.v
│   │   └── pc.v
│   ├── memory_writeback/
│   │   ├── and.v
│   │   ├── data_memory.v
│   │   ├── mem_wb_latch.v
│   │   ├── memory.v
│   │   └── writeback.v
│   └── mips_pipeline.v
└── tb/
    └── mips_pipeline_tb.v
```

## Known Issues and Future Improvements
- [Document any known issue, unverified behavior, or technical debt.]
- [Describe a realistic improve
