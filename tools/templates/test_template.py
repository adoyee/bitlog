"""
cocotb testbench template
DUT: <module_name>
"""

import cocotb
from cocotb.clock import Clock
from cocotb.triggers import RisingEdge, FallingEdge, Timer


async def reset(dut, cycles=2):
    """Apply active-low reset for `cycles` clock cycles."""
    dut.rst_n.value = 0
    for _ in range(cycles):
        await RisingEdge(dut.clk)
    dut.rst_n.value = 1
    await RisingEdge(dut.clk)


@cocotb.test()
async def test_basic(dut):
    """Basic smoke test."""
    # Start a 10 ns clock (100 MHz)
    cocotb.start_soon(Clock(dut.clk, 10, units="ns").start())

    # Reset
    await reset(dut)

    # --- stimulus ---
    dut.i_data.value = 1
    await RisingEdge(dut.clk)

    dut.i_data.value = 0
    await RisingEdge(dut.clk)

    # --- assertion ---
    # assert dut.o_data.value == expected, f"Got {dut.o_data.value}"

    await Timer(20, units="ns")
    dut._log.info("test_basic passed")
