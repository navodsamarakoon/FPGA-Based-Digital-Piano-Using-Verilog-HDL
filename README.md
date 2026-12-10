# FPGA-Based Digital Piano Using Verilog HDL

An FPGA-based digital piano implemented using **Verilog HDL** and the **Digilent Nexys A7-100T (Artix-7) FPGA development board**.

## 1. Project Overview

This project demonstrates how to generate musical tones using digital logic implemented on an FPGA. Eight external push buttons are used to play eight different musical notes.

### Features
- 8 external push buttons for musical notes.
- Frequency-based tone generation.
- Real-time audio output.
- Verilog HDL-based digital design.
- Hardware testing using the Nexys A7-100T board.

## 2. Hardware and Software Requirements

### Hardware
| Component | Description |
|---|---|
| FPGA Board | Digilent Nexys A7-100T |
| FPGA Device | Artix-7 XC7A100T |
| Push Buttons | 8 tactile push buttons |
| Audio Output | Board audio interface |
| Breadboard | External button connections |
| Jumper Wires | Hardware connections |

### Software
- Xilinx Vivado Design Suite
- Verilog HDL
- Vivado Simulator

## 3. Project Architecture

```text
8 External Push Buttons
          |
          v
  digital_piano_top
          |
          v
    tone_generator
          |
          v
       audio_out
          |
          v
    Audio Interface
          |
          v
        Speaker
```

## 4. Project Files

| File | Description |
|---|---|
| `digital_piano_top.v` | Top-level module |
| `tone_generator.v` | Musical tone generation |
| `digital_piano.xdc` | FPGA pin constraints |
| `tb_digital_piano.v` | Simulation testbench |
| `FPGA_Digital_Piano.xpr` | Vivado project file |

## 5. Musical Note Mapping

| Button | Note | Frequency |
|---|---|---:|
| 1 | C4 | 261.63 Hz |
| 2 | D4 | 293.66 Hz |
| 3 | E4 | 329.63 Hz |
| 4 | F4 | 349.23 Hz |
| 5 | G4 | 392.00 Hz |
| 6 | A4 | 440.00 Hz |
| 7 | B4 | 493.88 Hz |
| 8 | C5 | 523.25 Hz |

## 6. FPGA Pin Assignments

| Signal | FPGA Pin |
|---|---|
| Clock | E3 |
| Reset | N17 |
| Button 1 | C17 |
| Button 2 | D18 |
| Button 3 | E18 |
| Button 4 | G17 |
| Button 5 | D17 |
| Button 6 | E17 |
| Button 7 | F18 |
| Button 8 | G18 |
| Audio Output | A11 |
| Audio Enable | D12 |

Pin assignments are configured in `digital_piano.xdc`.

Example:

```tcl
set_property -dict { PACKAGE_PIN E3 IOSTANDARD LVCMOS33 } [get_ports { clk }]

set_property -dict { PACKAGE_PIN C17 IOSTANDARD LVCMOS33 PULLUP TRUE } [get_ports { buttons[0] }]

set_property -dict { PACKAGE_PIN A11 IOSTANDARD LVCMOS33 } [get_ports { audio_out }]
```

## 7. Implementation Using Xilinx Vivado

### Step 1: Create a Project
1. Open Xilinx Vivado.
2. Select Create Project.
3. Choose RTL Project.
4. Select Verilog as the target language.
5. Select FPGA part: `xc7a100tcsg324-1`.

### Step 2: Add Source Files
Add `digital_piano_top.v` and `tone_generator.v` under Design Sources. Add `tb_digital_piano.v` under Simulation Sources.

### Step 3: Write HDL Code
Implement the top-level module and tone generator using Verilog HDL.

Example frequency selection logic:

```verilog
always @(*) begin
    if      (keys[0]) frequency_count = 191110;
    else if (keys[1]) frequency_count = 170648;
    else if (keys[2]) frequency_count = 151686;
    else if (keys[3]) frequency_count = 143172;
    else if (keys[4]) frequency_count = 127551;
    else if (keys[5]) frequency_count = 113636;
    else if (keys[6]) frequency_count = 101215;
    else if (keys[7]) frequency_count = 95420;
    else              frequency_count = 0;
end
```

### Step 4: Assign I/O Pins
Open `digital_piano.xdc`, configure the clock, reset, button and audio pins, then save the constraints.

### Step 5: Synthesis and Implementation
1. Select Run Synthesis.
2. Review synthesis results.
3. Select Run Implementation.
4. Review the timing summary.

### Step 6: Generate Bitstream
Select Generate Bitstream and wait for successful completion.

### Step 7: Program the FPGA
1. Connect the Nexys A7 board to the computer.
2. Open Hardware Manager.
3. Select Open Target → Auto Connect.
4. Select Program Device.
5. Choose the generated `.bit` file.
6. Click Program.

## 8. Hardware Connections

The eight push buttons are connected to the JA Pmod connector using a breadboard and jumper wires.

The button inputs use pull-up configuration. The top-level module inverts the active-low button inputs to obtain active-high key signals.

The audio output is connected through the board's audio interface.

**Safety:** Do not connect a passive speaker directly to an FPGA I/O pin.

## 9. Testing and Verification

### Testing Procedure
1. Power on the FPGA board.
2. Press each external push button individually.
3. Verify the corresponding musical note.
4. Release the button and confirm that the tone stops.
5. Play a sequence of notes to demonstrate the piano.

### Verification Results

| Test | Expected Result | Status |
|---|---|---|
| Button 1–8 | Eight different musical notes | Passed |
| Audio output | Sound through speaker | Passed |
| Button release | Tone stops | Passed |
| Hardware programming | FPGA programmed successfully | Passed |

## 10. Screenshots

Add actual project screenshots to a `screenshots` folder.

Suggested files:

- `project_overview.png`
- `design_sources.png`
- `top_module.png`
- `tone_generator.png`
- `xdc_constraints.png`
- `synthesis_completed.png`
- `implementation_timing.png`
- `bitstream_completed.png`
- `hardware_testing.png`

Example:

```markdown
![Project Overview](screenshots/project_overview.png)

![Hardware Testing](screenshots/hardware_testing.png)
```

## 11. Demonstration Video

Add the link to the actual FPGA Digital Piano demonstration video here.

## 12. Conclusion

This project demonstrates the implementation of a simple digital piano using Verilog HDL on the Digilent Nexys A7-100T FPGA board.

It provides practical experience in RTL design, tone generation, I/O pin assignment, synthesis, implementation, FPGA programming and hardware verification.

## Technologies

`Verilog HDL` `Xilinx Vivado` `Artix-7 FPGA` `Digital System Design` `Hardware Verification`
