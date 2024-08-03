XILINX_GLBL_PATH=/home/dakshina/Tools/Xilinx/Vivado/2023.2/data/verilog/src/glbl.v
TESTNAME="vit_test"

LIB_FILE="libraries.txt"

LIBS=""
while IFS= read -r lib; do
  LIBS+=" -L $lib"
done < "$LIB_FILE"

build_rtl_vhdl(){
    vcom -f rtl_vhdl.f > build.log
    if [ $? -eq 0 ]; then
        echo "RTL VHDL build successful"
    else
        echo "RTL VHDL build failed"
        exit 1
    fi
}

build_rtl_verilog(){
    vlog -incr $XILINX_GLBL_PATH -f rtl_verilog.f >> build.log
    if [ $? -eq 0 ]; then
        echo "RTL Verilog build successful"
    else
        echo "RTL Verilog build failed"
        exit 1
    fi
}

build_sim(){
    vlog -incr -f sim.f >> build.log
    if [ $? -eq 0 ]; then
        echo "Simulation build successful"
    else
        echo "Simulation build failed"
        exit 1
    fi
}

if [ "$1" == "d" ]; then
    echo "Debugging"

    yes | cp ../hw/hw.cache/compile_simlib/questa/modelsim.ini .

    build_rtl_vhdl
    build_rtl_verilog
    build_sim

    yes | cp ../hw/hw.ip_user_files/mem_init_files/accelerator_axi_bram_ctrl_1_bram_0.mif .

    vsim -voptargs="+acc" -c +UVM_TESTNAME="$TESTNAME" $LIBS\
        -lib work work.top work.glbl\
        -do "view wave"\
        -do "view structure"\
        -do "view signals"\
        -do "log -r /*"\
        -do "run -all"
elif [ "$1" == "v" ]; then
    echo "Viewing"
    vsim -view vsim.wlf -do wave.do
elif [ "$1" == "c" ]; then
    echo "Cleaning"
    rm -rf work
    rm -rf *.mif
else
    echo "Invalid option"
    exit 1
fi
