
## 100 MHz Clock
set_property -dict { PACKAGE_PIN E3 IOSTANDARD LVCMOS33 } [get_ports { clk }]
create_clock -add -name sys_clk_pin -period 10.00 -waveform {0 5} [get_ports { clk }]

## Reset - Center Button
set_property -dict { PACKAGE_PIN N17 IOSTANDARD LVCMOS33 } [get_ports { reset }]

## External Piano Buttons - JA Pmod

set_property -dict { PACKAGE_PIN C17 IOSTANDARD LVCMOS33 PULLUP TRUE } [get_ports { buttons[0] }]
set_property -dict { PACKAGE_PIN D18 IOSTANDARD LVCMOS33 PULLUP TRUE } [get_ports { buttons[1] }]
set_property -dict { PACKAGE_PIN E18 IOSTANDARD LVCMOS33 PULLUP TRUE } [get_ports { buttons[2] }]
set_property -dict { PACKAGE_PIN G17 IOSTANDARD LVCMOS33 PULLUP TRUE } [get_ports { buttons[3] }]
set_property -dict { PACKAGE_PIN D17 IOSTANDARD LVCMOS33 PULLUP TRUE } [get_ports { buttons[4] }]
set_property -dict { PACKAGE_PIN E17 IOSTANDARD LVCMOS33 PULLUP TRUE } [get_ports { buttons[5] }]
set_property -dict { PACKAGE_PIN F18 IOSTANDARD LVCMOS33 PULLUP TRUE } [get_ports { buttons[6] }]
set_property -dict { PACKAGE_PIN G18 IOSTANDARD LVCMOS33 PULLUP TRUE } [get_ports { buttons[7] }]

## Audio PWM Output
set_property -dict { PACKAGE_PIN A11 IOSTANDARD LVCMOS33 } [get_ports { audio_out }]

## Audio Amplifier Enable
set_property -dict { PACKAGE_PIN D12 IOSTANDARD LVCMOS33 } [get_ports { audio_sd }]
