onbreak {quit -f}
onerror {quit -f}

vsim -t 1ps -lib xil_defaultlib pcie_opt

do {wave.do}

view wave
view structure
view signals

do {pcie.udo}

run -all

quit -force
