# SystemVerilog Digital Design Lab

Small, synthesizable examples for practicing FPGA and digital-design fundamentals:

- Parameterized ALU, enabled register, overlapping sequence-detector FSM, synchronous RAM, and single-clock FIFO.
- Self-checking simulation testbench covering operations, reset, enables, boundaries, and FIFO flow control.
- Vivado timing-constraint and timing-analysis walkthrough.

## Simulate

With Icarus Verilog installed, run from the repository root:

```sh
iverilog -g2012 -s tb_digital_design_lab -o /tmp/digital-design-lab.vvp \
  rtl/alu.sv rtl/register.sv rtl/sequence_detector.sv rtl/sync_ram.sv \
  rtl/sync_fifo.sv tb/tb_digital_design_lab.sv
vvp /tmp/digital-design-lab.vvp
```

The testbench prints `PASS` on success and terminates with `$fatal` on a failed check.

## Vivado timing analysis

Add the RTL files to a Vivado project, select the module intended for implementation as
the project top, and create or import an XDC constraint file. The example
[`constraints/lab_constraints.xdc`](constraints/lab_constraints.xdc) assumes the
selected top exposes a `clk` input and constrains it to a 10 ns period; adjust the
clock name and period for the actual board and design.

Run synthesis and implementation, then inspect **Open Synthesized Design** or
**Open Implemented Design**. In the Tcl console, use `report_timing_summary` and
`report_timing -max_paths 10` to review setup timing, worst negative slack, and
critical paths. A clock constraint is only an example: add board-specific pin,
I/O-delay, and generated-clock constraints before relying on timing results.
