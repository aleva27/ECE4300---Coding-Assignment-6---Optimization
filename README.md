# Coding Assignment 6 — MIPS Pipeline Optimization
<!--
Replace every item in square brackets before submitting.
Keep this README focused on what the design does, how it is used, and how it was
verified.
-->
## Design Scope and Assumptions
- **In scope:** Implementation and further optimization of a five-stage MIPS pipeline that combines the individual pipeline stages into one integrated design. Data forwarding control unit is added to the existing MIPS pipeline.
- **Out of scope:** Advanced pipeline optimizations such as branch prediction, instruction/data caching, speculative execution, and complete handling of all possible data and control hazards.
- **Assumptions:** The processor uses a standard five-stage MIPS architecture: IF, ID, EX, MEM and WB. Instructions execute in a sequential pipeline. Pipeline stages communicate through intermediate pipeline registers. Register values and instruction memory are initialized before simulation. Register values and instruction memory are initialized before simulation. The processor operates using the clock and reset signals defined in the implementation. Data forwarding modules exist before the Execute stage in order to forward data directly to ALU.
- **Limitations:** Current implementation does not handle load-use hazards, branch instructions are not fully supported, and only supports the five stage MIPS pipeline that we defined.
  
## Requirements
| Requirement | Description | Verification Method |
|---|---|---|
| REQ-01 | Continue to implement requirements from original full pipeline | waveform |
| REQ-02 | Implement data forwarding to optimize the system| waveform |


## Architecture
### Visual Diagrams & MIPS Timing Diagram
![Data Forwarding Diagram](images/DataForwardingDiagram.png)
![MIPS Diagram](images/fullPipeline.png)
![MIPS Timing Diagram](images/Optimization-FullPipeline.png)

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
- We chose to implement data forwarding in an attempt to reduce wasted clock cycles with NOPs.
- We focus only on ALU to ALU dependencies.
  
## Verification
### Verification Strategy
The design is verified using **simulation**.
Verification covers:
- Normal operating case for our full MIPS pipeline
- 3 special test cases for verifying our data forwarding
- Specifically 'Add' dependency chains
### Testbench and Waveform
Save screenshots and waveform images in the repository's `images/` folder.
![Testbench or waveform](images/ForwardingWaveform.png)
The testbench source is available [*here*](tb/mips_pipeline_tb.v).
### Results
| Test Case | Expected Result | Observed Result | Status |
|---|---|---|---|
| TC-01 — [Back-to-Back ALU Data-Hazard] | [Results immediately used without waiting for WB] | [forward_a/forwarded_rdata1 match ex_mem_alu_result] | Pass |

## Reproduction Instructions
### Tools and Versions
- **Simulator / synthesis tool:** AMD Vivado/VS Code
- **Language / standard:** Verilog/SystemVerilog
- **Operating system:** Windows
- **Additional dependencies:** N/A
### Build and Run
```bash
[cmd] C:\iverilog\bin\iverilog.exe -o
c:\ece4300CodingAssignment5-20261204T095438Z-1-001\.run-verilog\mips_pipeline_tb-39ce9a0c\simulation.vvp 
```
Expected output:
```text
From Data Memory (data.mem):
	DMEM[0] = 0
	DMEM[1] = 1
	DMEM[2] = 2
	DMEM[3] = 3
	DMEM[4] = 4
	DMEM[5] = 5
VCD info: dumpfile mips_pipeline.vcd opened for output.
cyc  1 | PC=  0 IF/ID=80000000 | ALU=0 | WB: we=0 $0 <= 0 | $1=0 $2=0 $3=0
cyc  2 | PC=  4 IF/ID=8c010001 | ALU=0 | WB: we=0 $0 <= 0 | $1=0 $2=0 $3=0
cyc  3 | PC=  8 IF/ID=8c020002 | ALU=1 | WB: we=0 $0 <= 0 | $1=0 $2=0 $3=0
cyc  4 | PC= 12 IF/ID=8c030003 | ALU=2 | WB: we=0 $0 <= 0 | $1=0 $2=0 $3=0
cyc  5 | PC= 16 IF/ID=80000000 | ALU=3 | WB: we=1 $1 <= 1 | $1=0 $2=0 $3=0
cyc  6 | PC= 20 IF/ID=80000000 | ALU=0 | WB: we=1 $2 <= 2 | $1=1 $2=0 $3=0
cyc  7 | PC= 24 IF/ID=00220820 | ALU=0 | WB: we=1 $3 <= 3 | $1=1 $2=2 $3=0
cyc  8 | PC= 28 IF/ID=80000000 | ALU=3 | WB: we=0 $0 <= 0 | $1=1 $2=2 $3=3
cyc  9 | PC= 32 IF/ID=80000000 | ALU=0 | WB: we=0 $0 <= 0 | $1=1 $2=2 $3=3
cyc 10 | PC= 36 IF/ID=80000000 | ALU=0 | WB: we=1 $1 <= 3 | $1=1 $2=2 $3=3
cyc 11 | PC= 40 IF/ID=00230820 | ALU=0 | WB: we=0 $0 <= 0 | $1=3 $2=2 $3=3
cyc 12 | PC= 44 IF/ID=80000000 | ALU=6 | WB: we=0 $0 <= 0 | $1=3 $2=2 $3=3
cyc 13 | PC= 48 IF/ID=80000000 | ALU=0 | WB: we=0 $0 <= 0 | $1=3 $2=2 $3=3
cyc 14 | PC= 52 IF/ID=80000000 | ALU=0 | WB: we=1 $1 <= 6 | $1=3 $2=2 $3=3
cyc 15 | PC= 56 IF/ID=00210820 | ALU=0 | WB: we=0 $0 <= 0 | $1=6 $2=2 $3=3
cyc 16 | PC= 60 IF/ID=80000000 | ALU=12 | WB: we=0 $0 <= 0 | $1=6 $2=2 $3=3
cyc 17 | PC= 64 IF/ID=80000000 | ALU=0 | WB: we=0 $0 <= 0 | $1=6 $2=2 $3=3
cyc 18 | PC= 68 IF/ID=80000000 | ALU=0 | WB: we=1 $1 <= 12 | $1=6 $2=2 $3=3
cyc 19 | PC= 72 IF/ID=80000000 | ALU=0 | WB: we=0 $0 <= 0 | $1=12 $2=2 $3=3
cyc 20 | PC= 76 IF/ID=00200820 | ALU=0 | WB: we=0 $0 <= 0 | $1=12 $2=2 $3=3
cyc 21 | PC= 80 IF/ID=80000000 | ALU=12 | WB: we=0 $0 <= 0 | $1=12 $2=2 $3=3
cyc 22 | PC= 84 IF/ID=80000000 | ALU=0 | WB: we=0 $0 <= 0 | $1=12 $2=2 $3=3
cyc 23 | PC= 88 IF/ID=80000000 | ALU=0 | WB: we=1 $1 <= 12 | $1=12 $2=2 $3=3
cyc 24 | PC= 92 IF/ID=80000000 | ALU=0 | WB: we=0 $0 <= 0 | $1=12 $2=2 $3=3
cyc 25 | PC= 96 IF/ID=80000000 | ALU=0 | WB: we=0 $0 <= 0 | $1=12 $2=2 $3=3
cyc 26 | PC=100 IF/ID=00222020 | ALU=0 | WB: we=0 $0 <= 0 | $1=12 $2=2 $3=3
cyc 27 | PC=104 IF/ID=00832820 | ALU=14 | WB: we=0 $0 <= 0 | $1=12 $2=2 $3=3
cyc 28 | PC=108 IF/ID=00a13020 | ALU=17 | WB: we=0 $0 <= 0 | $1=12 $2=2 $3=3
cyc 29 | PC=112 IF/ID=80000000 | ALU=29 | WB: we=1 $4 <= 14 | $1=12 $2=2 $3=3
cyc 30 | PC=116 IF/ID=80000000 | ALU=0 | WB: we=1 $5 <= 17 | $1=12 $2=2 $3=3

Final register file (non-zero registers):
	$1 = 12
	$2 = 2
	$3 = 3
	$4 = 14
	$5 = 17
	$6 = 29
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
