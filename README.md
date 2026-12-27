# Digital Controller (simulated) - Verilog

## Logic
out = (NOT reset) AND enable AND input_a AND input_b

## Files
- controller.v: synthesizable design (input: 4 one-bit signals, output: out)
- tb_controller.v: self-checking testbench

## Tools and steps
1. Open EDA Playground (edaplayground.com).
2. Paste tb_controller.v in the testbench pane and controller.v in the design pane.
3. Select Icarus Verilog, tick "Open EPWave after run", and click Run.

## Assumptions and decisions
- Reset is active high and overrides all other inputs.
- The design is combinational (no clock), as the supplied cases have no clock or stored state.
- Test data is synthetic.

## Validation
| ID | Case | Input (reset, enable, a, b) | Expected | Observed | Result |
|----|------|-----------------------------|----------|----------|--------|
| T01 | Normal input | 0 1 1 1 | 1 | 1 | PASS |
| T02 | Missing input_a | 0 1 z 1 | x | x | PASS |
| T03 | Constraint violation (reset with enable) | 1 1 1 1 | 0 | 0 | PASS |

These IDs are for the validation sheet; the testbench numbers its 16 cases separately.
Result on Icarus Verilog 12.0 (EDA Playground): 16 cases and the missing-input test passed, Errors: 0. See the log and waveform screenshots.

## Limitations
- Simulation only; not synthesized or tested on hardware.
- Timing delays are not modelled.
- A missing input is only shown as unknown (x); the design does not detect it.

## Input and output files
- Input: practice-data.csv (supplied by SWYNEX, synthetic, 16 cases)
- Output: controller.v (design), simulation console log and waveform

## Original-to-output workflow
1. Read practice-data.csv; expected_output is 1 only for T08.
2. Derived the logic: out = ~reset & enable & input_a & input_b.
3. Wrote controller.v.
4. Wrote tb_controller.v, which generates the same 16 input combinations (it does not read the CSV).
5. Added one synthetic case not in the CSV: input_a unconnected (z).
6. Simulated and recorded observed results.

## Relation to Task 1
The logic matches logic_controller.v from Task 1. In Task 2 the module is named controller and the output is named out (previously logic_controller and y).
