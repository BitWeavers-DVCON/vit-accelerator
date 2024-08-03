`timescale 1ns / 1ps
//-----------------------------------------------------------------
// (c) Copyright 1984 - 2018 Xilinx, Inc. All rights reserved.	
//							
// This file contains confidential and proprietary information
// of Xilinx, Inc. and is protected under U.S. and
// international copyright and other intellectual property
// laws.							
//-----------------------------------------------------------------							 
// DISCLAIMER							
// This disclaimer is not a license and does not grant any	 
// rights to the materials distributed herewith. Except as	 
// otherwise provided in a valid license issued to you by	
// Xilinx, and to the maximum extent permitted by applicable
// law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
// WITH ALL FAULTS, AND XILINX HEREBY DISCLAIMS ALL WARRANTIES
// AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
// BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-	 
// INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and	 
// (2) Xilinx shall not be liable (whether in contract or tort,	
// including negligence, or under any other theory of
// liability) for any loss or damage of any kind or nature 
// related to, arising under or in connection with these	 
// materials, including for any direct, or any indirect,	
// special, incidental, or consequential loss or damage		 
// (including loss of data, profits, goodwill, or any type of	
// loss or damage suffered as a result of any action brought	
// by a third party) even if such damage or loss was		 
// reasonably foreseeable or Xilinx had been advised of the	 
// possibility of the same.					 
//								 
// CRITICAL APPLICATIONS					 
// Xilinx products are not designed or intended to be fail-	 
// safe, or for use in any application requiring fail-safe	 
// performance, such as life-support or safety devices or	 
// systems, Class III medical devices, nuclear facilities,	 
// applications related to the deployment of airbags, or any	 
// other applications that could lead to death, personal	 
// injury, or severe property or environmental damage		 
// (individually and collectively, "Critical			 
// Applications"). Customer assumes the sole risk and		 
// liability of any use of Xilinx products in Critical		 
// Applications, subject only to applicable laws and		 
// regulations governing limitations on product liability.	 
//								 
// THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS	 
// PART OF THIS FILE AT ALL TIMES. 				 
//-----------------------------------------------------------------
// ************************************************************************
//
//-----------------------------------------------------------------------------
// Filename:        AXI_GPIO_tb.sv
// Version:         v1.0
// Description:     Simulation test bench for the AXI Basics Series 3
//                  
//-----------------------------------------------------------------------------
//Step 2 - Import two required packages: axi_vip_pkg and <component_name>_pkg.
import axi_vip_pkg::*;
import design_1_axi_vip_0_0_pkg::*;

//////////////////////////////////////////////////////////////////////////////////
// Test Bench Signals
//////////////////////////////////////////////////////////////////////////////////
// Clock and Reset
bit aclk = 0, reset = 1;
//AXI4-Lite signals
xil_axi_resp_t 	resp;
bit[31:0]  addr, base_addr = 32'h7600_0000;
bit  [15:0][31:0] data;

module vip_tb( );

    design_1 UUT
(
    .clk_100MHz     (aclk),
    .config_out_0   (),
    .reset_rtl_0    (reset)
);

// Generate the clock : 50 MHz    
always #10ns aclk = ~aclk;

//////////////////////////////////////////////////////////////////////////////////
// Main Process
//////////////////////////////////////////////////////////////////////////////////
//
initial begin
    //Assert the reset
    reset = 1;
    #340ns
    // Release the reset
    reset = 0;
end
//
//////////////////////////////////////////////////////////////////////////////////
// The following part controls the AXI VIP. 
//It follows the "Usefull Coding Guidelines and Examples" section from PG267
//////////////////////////////////////////////////////////////////////////////////
//
// Step 3 - Declare the agent for the master VIP
design_1_axi_vip_0_0_mst_t      master_agent;
//
initial begin    

    // Step 4 - Create a new agent
    master_agent = new("master vip agent",  UUT.axi_vip_0.inst.IF);
    
    // Step 5 - Start the agent
    master_agent.start_master();
    
    //Wait for the reset to be released
    wait (reset == 1'b0);
    
    //Send 0x1 to the AXI GPIO Data register 1
    #500ns
    data[0] = 32'h0000_000F;
    data[1] = 32'h0000_000E;
    data[2] = 32'h0000_0003;
    data[3] = 32'h0000_0004;
    data[4] = 32'h0000_0005;
    data[5] = 32'h0000_0006;
    data[6] = 32'h0000_0007;
    data[7] = 32'h0000_0008;

    master_agent.AXI4_WRITE_BURST(
        .id(0),
        .addr(base_addr + 4),
        .len(7),
        .size(2),
        .burst(1),
        .cache(3),
        .lock(0),
        .prot(0),
        .qos(0),
        .region(0),
        .awuser(0),
        .wuser(0),
        .data(data),
        .resp(resp)
    );

    data[0] = 32'h0000_0001;
    master_agent.AXI4_WRITE_BURST(
        .id(0),
        .addr(base_addr),
        .len(0),
        .size(2),
        .burst(1),
        .cache(3),
        .lock(0),
        .prot(0),
        .qos(0),
        .region(0),
        .awuser(0),
        .wuser(0),
        .data(data),
        .resp(resp)
    );
		
end

endmodule