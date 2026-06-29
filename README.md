\# Tournament Branch Predictor ASIC using OpenLane 2



<p align="center">

&#x20; <img src="docs/banner.png" alt="Project Banner" width="100%">

</p>



<p align="center">



!\[OpenLane](https://img.shields.io/badge/OpenLane-2.0-blue?style=for-the-badge)

!\[Sky130](https://img.shields.io/badge/Sky130-PDK-success?style=for-the-badge)

!\[Verilog](https://img.shields.io/badge/Verilog-HDL-orange?style=for-the-badge)

!\[RTL-to-GDSII](https://img.shields.io/badge/Flow-RTL--to--GDSII-red?style=for-the-badge)



</p>



\---





A complete \*\*RTL-to-GDSII ASIC implementation\*\* of a \*\*Tournament Branch Predictor\*\* using \*\*OpenLane 2\*\*, \*\*OpenROAD\*\*, \*\*Magic\*\*, \*\*KLayout\*\*, and the \*\*Sky130 PDK\*\*.



The project demonstrates the complete digital ASIC design flow, beginning from RTL written in \*\*Verilog HDL\*\* and ending with a manufacturable \*\*GDSII layout\*\*.



\---



\# Project Highlights



\- Complete RTL-to-GDSII implementation using OpenLane 2

\- Designed in Verilog HDL

\- Implemented using Sky130 PDK

\- Physical design using OpenROAD

\- DRC verification using Magic

\- Layout visualization using KLayout

\- Baseline implementation

&#x20; - FP\_CORE\_UTIL = \*\*45\*\*

&#x20; - PL\_TARGET\_DENSITY = \*\*0.60\*\*

\- Optimized implementation

&#x20; - FP\_CORE\_UTIL = \*\*55\*\*

&#x20; - PL\_TARGET\_DENSITY = \*\*0.65\*\*

\- Final GDSII successfully generated



\---

\## Project Statistics



| Item | Value |

|------|------:|

| RTL Language | Verilog HDL |

| Technology | Sky130 |

| ASIC Flow | OpenLane 2 |

| Clock Period | 10 ns |

| Baseline Configuration | 45 / 0.60 |

| Optimized Configuration | 55 / 0.65 |

| GDSII Generated | ✅ |

| DRC | ✅ 0 Errors |

| LVS | ✅ Passed |

\---



\# Introduction

Modern superscalar processors use branch predictors to reduce pipeline stalls caused by control hazards, thereby improving instruction throughput and overall processor performance.



A \*\*Tournament Branch Predictor\*\* combines predictions from:



\- Local Predictor

\- Global Predictor



using a \*\*Chooser\*\* module that dynamically selects the predictor with better historical accuracy.



This project demonstrates how such a predictor can be transformed from RTL into a complete ASIC layout using the open-source OpenLane RTL-to-GDSII flow.



\---

\# Project Objective



The objective of this project is to demonstrate a complete open-source ASIC implementation of a Tournament Branch Predictor using the OpenLane 2 RTL-to-GDSII flow. The design explores the impact of physical design parameters such as core utilization and placement density while generating a manufacturable GDSII layout using the Sky130 PDK.



\## Table of Contents



\- \[Overview](#tournament-branch-predictor-asic)

\- \[Project Highlights](#project-highlights)

\- \[Architecture](#design-architecture)

\- \[RTL-to-GDSII Flow](#rtl-to-gdsii-flow)

\- \[Repository Structure](#repository-structure)

\- \[RTL Modules](#rtl-modules)

\- \[Tools Used](#tools-used)

\- \[OpenLane Configuration](#openlane-configuration)

\- \[Physical Design Results](#physical-design-results-baseline)

\- \[Verification Summary](#verification-summary)

\- \[Layout Gallery](#layout-gallery)

\- \[Generated Outputs](#generated-outputs)

\- \[Future Improvements](#future-improvements)

\- \[Author](#author)



\---



\# Design Architecture



<p align="center">

<img src="docs/architecture.png" width="80%">

</p>



The architecture consists of:



\- Local Predictor

\- Global Predictor

\- Chooser Logic

\- Final Prediction Unit



The chooser dynamically selects either the local or global prediction based on historical prediction accuracy.



\---



\# RTL-to-GDSII Flow



<p align="center">

<img src="docs/openlane\_flow.png" width="60%">

</p>



The complete implementation flow consists of:



1\. RTL Design

2\. Logic Synthesis

3\. Floorplanning

4\. Placement

5\. Clock Tree Synthesis (CTS)

6\. Routing

7\. Magic DRC

8\. LVS Verification

9\. Final GDSII Generation



\---



\# Repository Structure



```text

tournament-branch-predictor-asic

│

├── docs

│   ├── architecture.png

│   ├── banner.png

│   └── openlane\_flow.png

│

├── layouts

│   ├── tournament\_top.gds

│   ├── tournament\_top.def

│   └── tournament\_top.lef

│

├── openlane

│   └── config.json

│

├── reports

│   └── metrics.csv

│

├── rtl

│   ├── chooser.v

│   ├── global\_predictor.v

│   ├── local\_predictor.v

│   └── tournament\_top.v

│

├── screenshots

│   ├── final\_klayout\_full.png

│   ├── final\_klayout\_zoom.png

│   ├── magic\_layout.png

│   └── optimized\_klayout\_full.png

│

└── README.md

```



\---

\# RTL Modules



The Tournament Branch Predictor is implemented using four Verilog modules.



| Module | Description |

|---------|-------------|

| `local\_predictor.v` | Implements local branch prediction using branch history. |

| `global\_predictor.v` | Implements global branch prediction using global history. |

| `chooser.v` | Selects the better predictor based on historical accuracy. |

| `tournament\_top.v` | Top-level module integrating all predictor blocks. |



\---



\# Tools Used



| Tool | Purpose |

|------|---------|

| Verilog HDL | RTL Design |

| OpenLane 2 | RTL-to-GDSII Flow |

| OpenROAD | Floorplanning, Placement, CTS and Routing |

| Magic | DRC Verification |

| KLayout | GDSII Layout Visualization |

| Sky130 PDK | Standard Cell Library |



\---



\# OpenLane Configuration



The baseline implementation uses the following OpenLane configuration.



| Parameter | Value |

|-----------|-------|

| Technology | Sky130 |

| Standard Cell Library | sky130\_fd\_sc\_hd |

| Clock Period | 10 ns |

| FP\_CORE\_UTIL | 45 |

| PL\_TARGET\_DENSITY | 0.60 |



The optimized implementation uses:



| Parameter | Value |

|-----------|-------|

| Clock Period | 10 ns |

| FP\_CORE\_UTIL | 55 |

| PL\_TARGET\_DENSITY | 0.65 |



\---

\## Baseline `config.json`



```json

{

&#x20;   "DESIGN\_NAME": "tournament\_top",



&#x20;   "VERILOG\_FILES": \[

&#x20;       "dir::src/local\_predictor.v",

&#x20;       "dir::src/global\_predictor.v",

&#x20;       "dir::src/chooser.v",

&#x20;       "dir::src/tournament\_top.v"

&#x20;   ],



&#x20;   "CLOCK\_PORT": "clk",

&#x20;   "CLOCK\_PERIOD": 10,



&#x20;   "FP\_CORE\_UTIL": 45,



&#x20;   "PL\_TARGET\_DENSITY": 0.60

}

```



\## Optimized `config.json`



```json

{

&#x20;   "DESIGN\_NAME": "tournament\_top",



&#x20;   "VERILOG\_FILES": \[

&#x20;       "dir::src/local\_predictor.v",

&#x20;       "dir::src/global\_predictor.v",

&#x20;       "dir::src/chooser.v",

&#x20;       "dir::src/tournament\_top.v"

&#x20;   ],



&#x20;   "CLOCK\_PORT": "clk",

&#x20;   "CLOCK\_PERIOD": 10,



&#x20;   "FP\_CORE\_UTIL": 55,



&#x20;   "PL\_TARGET\_DENSITY": 0.65

}

```



\# Physical Design Results (Baseline)



The following implementation metrics were obtained from the generated `metrics.csv`.



| Metric | Result |

|---------|--------|

| Flow Status | ✅ Flow Completed |

| Total Runtime | 5 min 19 sec |

| Routed Runtime | 4 min 24 sec |

| Technology | Sky130 |

| Synthesized Cells | 842 |

| Total Cells | 2756 |

| Core Utilization | 47.24 % |

| Core Area | 20,888.784 µm² |

| Die Area | 0.0261 mm² |

| Peak Memory Usage | 557.76 MB |

| Wire Length | 22,897 µm |

| Total Vias | 6,908 |

| Critical Path Delay | 2.97 ns |

| Clock Period | 10 ns |

| Clock Frequency | 100 MHz |

| Worst Negative Slack (WNS) | 0.0 ns |

| Total Negative Slack (TNS) | 0.0 ns |



\---



\# Routing Statistics



| Parameter | Value |

|-----------|-------|

| Wire Count | 625 |

| Wire Bits | 745 |

| Public Wires | 89 |

| Public Wire Bits | 206 |

| Routing Layer 2 Usage | 28.21 % |

| Routing Layer 3 Usage | 28.78 % |

| Routing Layer 4 Usage | 1.85 % |

| Routing Layer 5 Usage | 2.48 % |



\---



\# Verification Summary



| Verification | Status |

|--------------|--------|

| RTL Synthesis | ✅ Passed |

| Floorplanning | ✅ Passed |

| Placement | ✅ Passed |

| Clock Tree Synthesis | ✅ Passed |

| Routing | ✅ Passed |

| Timing Closure | ✅ Passed |

| Magic DRC | ✅ 0 Errors |

| LVS | ✅ 0 Errors |

| TritonRoute Violations | ✅ 0 |

| Short Violations | ✅ 0 |

| Metal Spacing Violations | ✅ 0 |

| Off-Grid Violations | ✅ 0 |

| Antenna Violations | ✅ 0 |



\---

\# Layout Gallery



The following figures show the physical implementation generated during the OpenLane RTL-to-GDSII flow.



\---



\## Final KLayout Layout (Baseline Configuration)



\*\*Configuration\*\*

\- FP\_CORE\_UTIL = \*\*45\*\*

\- PL\_TARGET\_DENSITY = \*\*0.60\*\*



<p align="center">

<img src="screenshots/final\_klayout\_full.png" width="90%">

</p>



The baseline implementation demonstrates successful floorplanning, placement, clock tree synthesis, routing, and final layout generation.



\---



\## Zoomed Routing View



<p align="center">

<img src="screenshots/final\_klayout\_zoom.png" width="85%">

</p>



The zoomed view illustrates:



\- Standard cell placement

\- Metal routing

\- Power distribution

\- Via connections

\- Interconnect structure



\---



\## Magic Layout



<p align="center">

<img src="screenshots/magic\_layout.png" width="90%">

</p>



Magic was used to inspect the generated layout and verify the physical implementation.



\---



\## Optimized KLayout Layout



\*\*Configuration\*\*

\- FP\_CORE\_UTIL = \*\*55\*\*

\- PL\_TARGET\_DENSITY = \*\*0.65\*\*



<p align="center">

<img src="screenshots/optimized\_klayout\_full.png" width="90%">

</p>



The optimized implementation increases the target utilization and placement density while successfully completing the OpenLane physical design flow.



\---



\# Baseline vs Optimized Configuration



| Parameter | Baseline | Optimized |

|------------|----------|-----------|

| Clock Period | 10 ns | 10 ns |

| FP\_CORE\_UTIL | 45 | 55 |

| PL\_TARGET\_DENSITY | 0.60 | 0.65 |

| Technology | Sky130 | Sky130 |

| Standard Cell Library | sky130\_fd\_sc\_hd | sky130\_fd\_sc\_hd |



> \*\*Note:\*\* The optimized configuration was implemented to study the impact of higher core utilization and placement density on the physical design flow.



\---



\# Generated Outputs



The OpenLane flow successfully generated the following implementation files.



| File | Description |

|------|-------------|

| GDSII | Final manufacturable layout |

| DEF | Physical placement information |

| LEF | Abstract physical layout |

| Gate-Level Netlist | Synthesized Verilog netlist |

| SPEF | Parasitic extraction |

| SDF | Timing information |

| Liberty (.lib) | Timing model |

| Magic Layout | Physical verification |

| KLayout Layout | Layout visualization |



\---



\# Project Features



\- Complete RTL-to-GDSII implementation

\- Tournament Branch Predictor architecture

\- Modular Verilog RTL design

\- Sky130 standard cell library

\- Automated OpenLane 2 physical design flow

\- KLayout layout visualization

\- Magic physical verification

\- Configurable floorplanning parameters

\- Baseline and optimized implementations



\---



\# Key Achievements



\- Successfully synthesized the RTL design.

\- Completed floorplanning, placement, CTS, and routing.

\- Generated a manufacturable GDSII layout.

\- Achieved successful timing closure.

\- Verified the layout using Magic.

\- Visualized the final layout using KLayout.

\- Evaluated the effect of different utilization and placement density parameters.



\---

\# Running the Project



Clone the repository:



```bash

git clone https://github.com/khushikarangiyakkk/tournament-branch-predictor-asic.git

```



Open the project inside the OpenLane container and execute the flow using the provided `config.json`.



The generated implementation files are available in the `layouts/` directory.



\---



\# Future Improvements



Possible future enhancements include:



\- Power optimization

\- Area optimization

\- Timing optimization

\- Multi-clock support

\- Branch prediction accuracy evaluation

\- Power analysis

\- Clock gating

\- Scan chain insertion

\- Design-for-Test (DFT)

\- ASIC tape-out preparation



\---



\## References



\- OpenLane 2 Documentation: https://openlane2.readthedocs.io/

\- OpenROAD Project: https://github.com/The-OpenROAD-Project/OpenROAD

\- SkyWater SKY130 PDK: https://github.com/google/skywater-pdk

\- Magic VLSI: http://opencircuitdesign.com/magic/

\- KLayout: https://www.klayout.de/

\---



\# Author



\*\*Khushi Karangiya\*\*



Bachelor of Technology (Electronics and Communication Engineering)



\### Skills



\- Digital VLSI Design

\- RTL Design

\- ASIC Physical Design

\- Verilog HDL

\- OpenLane 2

\- OpenROAD

\- KLayout

\- Magic

\- Sky130 PDK



\---



\# Repository



This repository contains the complete RTL-to-GDSII implementation of a Tournament Branch Predictor using the OpenLane 2 ASIC flow.



The project demonstrates the complete digital ASIC design methodology, from RTL development to final GDSII generation.



\---

\# License



This project is licensed under the MIT License.



See the LICENSE file for more information.





\---



\## Acknowledgements



This project was implemented using the open-source ASIC design ecosystem:



\- OpenLane 2

\- OpenROAD

\- SkyWater SKY130 PDK

\- Magic

\- KLayout



Special thanks to the open-source hardware community for making ASIC design accessible for education and research.

