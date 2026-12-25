# ----------------------------------------------------------------------------
# ZedBoard Constraints File for ARM Single-Cycle Processor (XC7Z020-CLG484-1)
# ----------------------------------------------------------------------------

# 100 MHz System Clock (Pin Y9 - Bank 13 = 3.3 V)
set_property PACKAGE_PIN Y9 [get_ports CLK_100M]
set_property IOSTANDARD LVCMOS33 [get_ports CLK_100M]
create_clock -period 10.000 -name clk_100m_pin [get_ports CLK_100M]

# Reset Button (BTNC - Pin P16 - Bank 34 = 1.8 V)
set_property PACKAGE_PIN P16 [get_ports RST_BTN]
set_property IOSTANDARD LVCMOS18 [get_ports RST_BTN]

# 8 User LEDs (LD0..LD7 - Bank 33 = 3.3 V)
set_property PACKAGE_PIN T22 [get_ports {LEDS[0]}]
set_property PACKAGE_PIN T21 [get_ports {LEDS[1]}]
set_property PACKAGE_PIN U22 [get_ports {LEDS[2]}]
set_property PACKAGE_PIN U21 [get_ports {LEDS[3]}]
set_property PACKAGE_PIN V22 [get_ports {LEDS[4]}]
set_property PACKAGE_PIN W22 [get_ports {LEDS[5]}]
set_property PACKAGE_PIN U19 [get_ports {LEDS[6]}]
set_property PACKAGE_PIN U14 [get_ports {LEDS[7]}]
set_property IOSTANDARD LVCMOS33 [get_ports {LEDS[*]}]

# 8 User Slide Switches (SW0..SW7 - Bank 35 = 1.8 V)
set_property PACKAGE_PIN F22 [get_ports {SW[0]}]
set_property PACKAGE_PIN G22 [get_ports {SW[1]}]
set_property PACKAGE_PIN H22 [get_ports {SW[2]}]
set_property PACKAGE_PIN F21 [get_ports {SW[3]}]
set_property PACKAGE_PIN H19 [get_ports {SW[4]}]
set_property PACKAGE_PIN H18 [get_ports {SW[5]}]
set_property PACKAGE_PIN H17 [get_ports {SW[6]}]
set_property PACKAGE_PIN M15 [get_ports {SW[7]}]
set_property IOSTANDARD LVCMOS18 [get_ports {SW[*]}]

# Asynchronous Reset input is not timed against the CPU clock
set_false_path -from [get_ports RST_BTN]
# set_false_path -to   [get_ports {LEDS[*]}]
