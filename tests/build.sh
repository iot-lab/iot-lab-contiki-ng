#!/bin/bash
# Build Contiki-NG examples for an IoT-LAB board with the iotlab platform.
# usage: tests/build.sh <board> [example ...]
# board: m3 or a8-m3; examples: directories relative to contiki-ng/examples
# (default: hello-world, the border router and the RPL and CoAP examples).
# Warnings are errors (WERROR=1, the default of Contiki-NG).
set -eu

ROOT=$(cd "$(dirname "$0")/.." && pwd)
BOARD=$1
shift
EXAMPLES=("$@")
if [ ${#EXAMPLES[@]} -eq 0 ]; then
    EXAMPLES=(hello-world rpl-border-router rpl-udp coap/coap-example-client)
fi

export ARCH_PATH=${ROOT}/arch
for example in "${EXAMPLES[@]}"; do
    dir=${ROOT}/contiki-ng/examples/${example}
    echo "=== ${example} (${BOARD})"
    make -C "${dir}" TARGET=iotlab BOARD="${BOARD}" clean > /dev/null
    make -C "${dir}" -j"$(nproc)" TARGET=iotlab BOARD="${BOARD}"
    arm-none-eabi-size "${dir}"/build/iotlab/"${BOARD}"/*.iotlab
done
