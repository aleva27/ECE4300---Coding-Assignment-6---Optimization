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
![Data Forwarding Waveform](images/optimizationWaveform.png)
![Timing Diagram](images/fullPipeline.png)

## Implementation
### Source Code
| File | Description |
| File | Description |
|---|---|
| [`mips_pipeline.v`](src/mips_pipeline.v) | Connects all five stages of the MIPS pipeline |
| [`fetch.v`](src/fetch/fetch.v) | Reads instructions and updates the PC |
| [`decode.v`](src/decode/decode.v) | Decodes instructions and reads register values |
| [`execute.v`](src/execute/execute.v) | Performs ALU operations and calculates branch addresses. Here, our forwarding is addressed |
| [`memory.v`](src/memory_writeback/memory.v) | Handles memory access and branch decisions |
| [`data_memory.v`](src/memory_writeback/data_memory.v) | Stores data and handles memory reads and writes |
| [`writeback.v`](src/memory_writeback/writeback.v) | Selects the result to write back to the register file |
| [`mips_pipeline_tb.v`](tb/mips_pipeline_tb.v) | Testbench for the complete MIPS pipeline |
| [`instr.mem`](data/instr.mem) | Contains the instructions used in simulation |
| [`data.mem`](data/data.mem) | Contains the initial data memory values |
| [`forwarding_unit.v`](src/execute/forwarding_unit.v) | Controls forwarding paths into the execute-stage ALU |
| [`forwarding_mux.v`](src/execute/forwarding_mux.v) | Selects the correct value for one ALU input |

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
- **Simulator / synthesis tool:** [AMD Vivado/VS Code]
- **Language / standard:** [Verilog/SystemVerilog version]
- **Operating system:** [Windows]
- **Additional dependencies:** [N/A]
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
- No known issues at this time, although we have only screened for specific test cases.
- We plan to incorporate more test cases beyond the 3 instructions we added to instr.mem.
