# VIT Accelerator

## Building the Vivado Project

### Prerequisites
- Vivado 2023.2

### Steps

#### 1. Clone the repository
    git clone --recurse-submodules git@github.com:BitWeavers-DVCON/vit-accelerator.git

#### 2. Build the Vivado project
    cd vit-accelerator
    chmod +x build.sh
    ./build.sh

#### 3. Build the output products
Right click on the `accelerator` block design and select `Generate Output Products`.

#### 4. Compile simulation libraries
Goes to `Tools -> Compile Simulation Libraries`. Select the following:
- `Simulator`: `Questa Advanced Simulator`
- `Language`: `All`
- `Library`: `Unisim`
- `Family`: `Kintex 7`
- `Compile library location`: let it be the default
- `Simulator executable path`: point to the `vsim` executable
- `GCC executable path`: point to the `gcc` executable (/usr/bin)

Select the `Compile AMD IP` checkbox and click `Compile`.

## Running the simulation

### Prerequisites
- QuestaSim 2021.4

### Steps
#### 1. Run the simulation
    cd tb
    chmod +x sim.sh
    ./sim.sh d

#### 2. View the simulation results
    ./sim.sh v
