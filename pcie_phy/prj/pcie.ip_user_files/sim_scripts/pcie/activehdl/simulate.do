onbreak {quit -force}
onerror {quit -force}

asim -t 1ps +access +r +m+pcie -L gtwizard_ultrascale_v1_7_7 -L xil_defaultlib -L unisims_ver -L unimacro_ver -L secureip -O5 xil_defaultlib.pcie xil_defaultlib.glbl

do {wave.do}

view wave
view structure

do {pcie.udo}

run -all

endsim

quit -force
