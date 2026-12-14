"""soc-edge end-to-end Bluesim self-check."""
import pathlib
import sys

here = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(here.parent.parent / "mcu/htest"))
src = (here.parent.parent / "mcu/htest/tbskel.py").read_text(encoding="utf-8")

IMPORTS = "\n".join([
    "import GpioGen::*;",
    "import Timer::*;",
    "import Pwm::*;",
    "import Spi::*;",
])

PINS = "\n".join([
    "    soc.plat_gpio0_pins.pin_in(0);",
    "    soc.plat_timer0_pins.capt(0);",
    "    soc.pwm0_pins.fault_in(0);",
    "    soc.pwm0_pins.cap_in(0);",
    "    soc.spi0_pins.io_i(0);",
    "",
])

def swap(old: str, new: str) -> None:
    global src
    if old not in src:
        raise SystemExit(f"missing block: {old.strip()[:40]}")
    src = src.replace(old, new)

swap('    "  sw   t3, 0x7F8(a0)",\n',
     '    "  sw   t3, 0x7F8(a0)",\n'
     '    "  lui  a2, 0x02020",\n'
     '    "  addi t4, zero, 0x1A5",\n'
     '    "  sw   t4, 0x18(a2)",\n'
     '    "  lw   t5, 0x18(a2)",\n'
     '    "  sw   t5, 0x7E8(a0)",\n')
swap("EXPECT = [(RES, 42),", "EXPECT = [(RES - 8, 0x1A5), (RES, 42),")
swap("soc.plic0_pins.src(0);\n", PINS)
swap("import Plic::*;", IMPORTS)
swap("SocLinux", "SocEdge")

exec(compile(src, str(here / "tbskel.py"), "exec"), {"__file__": str(here / "mkedgetb.py")})
