`ifndef IFNDEF_GUARD_vit_config_seq
`define IFNDEF_GUARD_vit_config_seq

class vit_config_seq extends uvm_sequence#(vit_axi4_item);

    `uvm_object_utils(vit_config_seq)

    // new - constructor
    function new(string name = "vit_config_seq");
        super.new(name);
    endfunction : new

    // Sequence body
    virtual task body();
        vit_axi4_sequence seq = vit_axi4_sequence::type_id::create("seq");

        // Set the configuration registers
        seq.init(VIT_ACC_BASE_ADDR + 4, '{
                CONFIG_01,
                CONFIG_02,
                CONFIG_03,
                CONFIG_04,
                CONFIG_05,
                CONFIG_06,
                CONFIG_07,
                CONFIG_08,
                CONFIG_09,
                CONFIG_10,
                CONFIG_11,
                CONFIG_12,
                CONFIG_13,
                CONFIG_14,
                CONFIG_15
            });
        seq.start(m_sequencer, this);

        // Start the accelerator
        seq.init(VIT_ACC_BASE_ADDR, '{32'h1});
        seq.start(m_sequencer, this);

    endtask

endclass : vit_config_seq

`endif // IFNDEF_GUARD_vit_config_seq