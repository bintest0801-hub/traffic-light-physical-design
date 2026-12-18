# 1. CLOCK DEFINITION
create_clock -name clk -period 10.0 [get_ports clk]

# Clock Uncertainty, Transition & Latency
set_clock_uncertainty 0.2 [get_clocks clk]
set_clock_transition 0.1 [get_clocks clk]
set_clock_latency 0.3 [get_clocks clk]

# 2. PORT COLLECTIONS
# Đổi rst_n thành tên reset thật của design
set rst_port [get_ports rst_n]
set all_in_except_clk [remove_from_collection [all_inputs] [get_ports clk]]
set all_in_except_clk_rst [remove_from_collection $all_in_except_clk $rst_port]

# 3. INPUT / OUTPUT DELAYS
set_input_delay -max 2.0 -clock clk $all_in_except_clk_rst
set_input_delay -min 0.2 -clock clk $all_in_except_clk_rst
set_output_delay -max 2.0 -clock clk [all_outputs]
set_output_delay -min 0.2 -clock clk [all_outputs]

# 4. ENVIRONMENTAL CONSTRAINTS
# Nếu có thư viện, có thể dùng:
# set_driving_cell -lib_cell BUFX2 $all_in_except_clk_rst
set_input_transition -max 0.2 $all_in_except_clk
set_input_transition -min 0.05 $all_in_except_clk

# Tải đầu ra
set_load 0.05 [all_outputs]

# 5. DESIGN RULE CONSTRAINTS (DRC)
set_max_fanout 5.0 [current_design]
set_max_transition 0.5 [current_design]
set_max_capacitance 0.3 [current_design]

# 6. TIMING EXCEPTIONS
# False path cho reset
set_false_path -from $rst_port
