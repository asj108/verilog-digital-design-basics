#!/usr/bin/env bash
# Compiles and runs every testbench, then runs the self-checking verification.
# Exits non-zero if anything fails to compile, run, or verify.
# Usage: bash scripts/run_all.sh   (needs Icarus Verilog: iverilog + vvp)
set -u
cd "$(dirname "$0")/.."
mkdir -p build
fail=0

run_tb() {   # run_tb <name> <files...>
    local name=$1; shift
    if ! iverilog -g2012 -o "build/$name.vvp" "$@" 2> "build/$name.compile.log"; then
        echo "FAIL  $name (compile)"; sed 's/^/      /' "build/$name.compile.log"; fail=1; return
    fi
    if ! timeout 60 vvp -n "build/$name.vvp" > "build/$name.log" 2>&1; then
        echo "FAIL  $name (simulation)"; fail=1; return
    fi
    echo "ok    $name"
}

echo "== Testbenches"
run_tb logic_gates     01-logic-gates/*.v
run_tb mux4x1          02-multiplexers/mux4x1_*.v 02-multiplexers/tb_mux4x1.v
run_tb mux8x1          02-multiplexers/mux2x1.v 02-multiplexers/mux4x1_dataflow.v 02-multiplexers/mux8x1.v 02-multiplexers/tb_mux8x1.v
run_tb half_adder      03-adders/half_adder.v 03-adders/tb_half_adder.v
run_tb full_adder      03-adders/full_adder.v 03-adders/tb_full_adder.v
run_tb subtractors     04-subtractors/*.v
run_tb decoder_2to4    05-decoders/decoders.v 05-decoders/tb_decoder_2to4.v
run_tb decoder_3to8    05-decoders/decoders.v 05-decoders/tb_decoder_3to8.v
run_tb encoder_8to3    06-encoder/*.v
run_tb comparator      07-magnitude-comparator/*.v
run_tb parity          08-parity/*.v
run_tb flip_flops      09-flip-flops/*.v
run_tb shift_register  10-shift-register/*.v
run_tb serial_adder    11-serial-adder/*.v

DESIGNS_COMB="01-logic-gates/logic_gates.v 02-multiplexers/mux2x1.v 02-multiplexers/mux4x1_behavioral.v
  02-multiplexers/mux4x1_dataflow.v 02-multiplexers/mux4x1_gate_level.v 02-multiplexers/mux8x1.v
  03-adders/half_adder.v 03-adders/full_adder.v 04-subtractors/subtractors.v 05-decoders/decoders.v
  06-encoder/encoder_8to3.v 07-magnitude-comparator/magnitude_comparator_2bit.v 08-parity/parity_generator_checker.v"
DESIGNS_SEQ="09-flip-flops/flip_flops.v 10-shift-register/universal_shift_register_16bit.v 11-serial-adder/serial_adder.v"

echo "== Self-checking verification"
for v in combinational sequential; do
    if [ $v = combinational ]; then files=$DESIGNS_COMB; else files=$DESIGNS_SEQ; fi
    # shellcheck disable=SC2086
    if iverilog -g2012 -o "build/verify_$v.vvp" "verify/verify_$v.v" $files && vvp -n "build/verify_$v.vvp" > "build/verify_$v.log"; then
        grep -E "checks|MISMATCH" "build/verify_$v.log"
        grep -q "RESULT: PASS" "build/verify_$v.log" || fail=1
    else
        echo "FAIL  verify_$v"; fail=1
    fi
done

echo
if [ $fail -eq 0 ]; then echo "ALL PASSED"; else echo "SOME CHECKS FAILED"; fi
exit $fail
