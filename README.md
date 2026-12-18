# \# Traffic Light Controller: RTL to Layout (GPDK045, 45 nm)

# 

# Physical implementation of a 3-mode traffic light controller with Cadence Genus

# and Innovus. Course project, Digital IC Layout (FE6154), HaUI. Team of 3.

# RTL reused from the Digital IC course (FE6151).

# 

# \## Design

# \- 2-way intersection (A/B), 3 modes: normal (4 phases), sensor-extended green, night (flashing yellow)

# \- Control Unit–Datapath architecture: 5-state FSM, 3 datapaths, shared down counter

# \- External inputs (`hour`, `sensor`) synchronized with 2 flip-flops; async active-low reset

# \- 9 input pins, 6 output pins

# 

# \## Flow

# RTL → SDC → Genus synthesis → pad ring → Innovus (floorplan, power planning,

# placement, CTS, routing, filler) → geometry/DRC/connectivity checks

# 

# \## Results: synthesis (Genus, 100 MHz)

# | Metric | Result |

# |---|---|

# | Cells | 169 |

# | Total area | 716 µm² (cells 533, nets 183) |

# | Total power | ≈ 113.5 µW |

# | Setup slack | +6.254 ns |

# 

# Reports: `reports/synthesis/`

# 

# \## Results: physical design (Innovus)

# Timing, clock skew and verification results: to be added.

# 

# \## Repository layout

# \- `rtl/`: Verilog source

# \- `constraints/`: SDC and I/O pad placement (`Chip.io`)

# \- `scripts/genus/`: synthesis script

# \- `reports/synthesis/`: Genus area, gate, power and timing reports

# 

# \## My contribution

# \[to be added]

# 

# > GPDK045 library and PDK files, and the synthesized netlist, are not included.

