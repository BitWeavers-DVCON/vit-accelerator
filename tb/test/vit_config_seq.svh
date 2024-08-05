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
        vit_axi4_item req_item, rsp_item;
        req_item = vit_axi4_item::type_id::create("req_item");
        rsp_item = vit_axi4_item::type_id::create("rsp_item");

        // Set the configuration registers
        req_item.init(VIT_ACC_BASE_ADDR + 4, WRITE, '{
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
        start_item(req_item);
        finish_item(req_item);

        // Start the accelerator
        req_item.init(VIT_ACC_BASE_ADDR, WRITE, '{32'h1});
        start_item(req_item);
        finish_item(req_item);

        // Wait for the accelerator to finish
        do begin
            req_item.init(VIT_ACC_BASE_ADDR, READ);
            start_item(req_item);
            finish_item(req_item);
            get_response(rsp_item);
        end while (rsp_item.m_data[0] != 0);

    endtask

endclass : vit_config_seq

`endif // IFNDEF_GUARD_vit_config_seq