package vit_test_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import vit_ddr_pkg::*;

    `include "vit_global_configs.svh"

    typedef enum bit [1:0] {
        READ = 2'b00,
        WRITE = 2'b01,
        READ_INC = 2'b10,
        WRITE_INC = 2'b11
    } vit_axi4_type_e;

    `include "vit_config_obj.svh"
    `include "axi4_agent/vit_axi4_item.svh"
    `include "axi4_agent/vit_axi4_driver.svh"
    `include "axi4_agent/vit_axi4_sequencer.svh"
    `include "axi4_agent/vit_axi4_agent.svh"
    `include "axi4_agent/vit_axi4_sequence.svh"
    `include "vit_config_seq.svh"
    `include "vit_scoreboard.svh"
    `include "vit_predictor.svh"
    `include "vit_env.svh"
    `include "vit_base_test.svh"
    `include "vit_test.svh"

endpackage