# chipwhisperer-trace-gathering
Example code copied over from a ChipWhisperer Lite Cortex-M4 project.

This repository was made to help out with setting up the environment to work with a ChipWhisperer Lite.
Some modifications would need to be made if a different ChipWhisperer is used. 
Incompatibility with ChipWhisperer Nano because some code in assembly would NOT work if the capture board does not have DWT.

# Prerequisites

Install the virtual environment and clone the official ChipWhisperer repository. It comes with useful tutorials that are highly recommended to check out.
https://chipwhisperer.readthedocs.io/en/latest/installation.html
https://github.com/newaetech/chipwhisperer

Make sure that the virtual environment is activated.

Use any code editor you like; personally, I use VSCode for integrated git management, but Jupyter notebook or lab also works well.
I prefer Jupyter Lab over Jupyter Notebook because it makes navigating files easier and has excellent debugging tools.

Clone this repository in the `~/chipwhisperer/firmware/mcu/` directory because the `./makefile` is dependent on the SimpleSerial makefiles present in the mcu directory.

# Usage

- assembly_generator.ipynb is a bespoke file made for modifying the assembly file. Adjust it to your own specifications. 

- simple_capture.ipynb is the main controller for the target. It provides utility functions for compiling the assembly and c file. 
    It imports the assembly_generator.ipynb file, allowing the user to configure tests without jumping between notebooks.
    make_and_program_target() allows the user to easily compile and program the target board in a single function.
    capture_trace_and_data_values() captures and returns the trace and data operands used for the program. By default, the payload is 6 random variables with a Hamming weight of 16 and two null bytes. The null bytes are loaded into register r7 and r8; the former is used for NOPs, and the latter is used as a write sink.

- simple.c is the program file that gets compiled and flashed onto the ChipWhisperer target. For my previous project, I added two simpleSerial write commands, 'p' and 't'. The former receives an 8 * uint32_t payload and writes it onto the target's memory for later use. The latter command is used to execute the assembly file.

- sample_a.S is the assembly file that gets compiled alongside the C file. The makefile is configured to compile both files. The program loads the payload into registers r0-r8, resets the cycle count, triggers high, executes ROI, triggers low, read cycle count.
