`ifndef IFNDEF_GUARD_vit_config_seq
`define IFNDEF_GUARD_vit_config_seq

class vit_config_seq extends uvm_sequence#(vit_axi4_item);

    `uvm_object_utils(vit_config_seq)

    vit_global_configs m_configs = new();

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
        single_write(m_configs.vit_acc_base_addr + 4, m_configs.mem_d_rd_start_addr);
        `uvm_info("VIT_CONFIG_SEQ", $sformatf("Writing to address %0h", m_configs.vit_acc_base_addr + 4), UVM_LOW)
        single_write(m_configs.vit_acc_base_addr + 8, m_configs.mem_d_wr_start_addr);
        single_write(m_configs.vit_acc_base_addr + 12, m_configs.mem_b_start_addr);
        single_write(m_configs.vit_acc_base_addr + 16, m_configs.mem_w_start_addr);

        // Start the accelerator
        req_item.init(m_configs.vit_acc_base_addr, WRITE, {32'h1});
        start_item(req_item);
        finish_item(req_item);

        // Wait for the accelerator to finish
        do begin
            req_item.init(m_configs.vit_acc_base_addr, READ);
            start_item(req_item);
            finish_item(req_item);
            get_response(rsp_item);
        end while (rsp_item.m_data[0] != 0);

    endtask

    task single_write(bit [63:0] addr, bit [31:0] data);
        vit_axi4_item req_item;
        req_item = vit_axi4_item::type_id::create("req_item");
        if (addr[2] == 0) begin
            req_item.init(addr, WRITE, {32'h0, data});
        end else begin
            req_item.init(addr, WRITE, {data, 32'h0});
        end
        start_item(req_item);
        finish_item(req_item);
    endtask

endclass : vit_config_seq

`endif // IFNDEF_GUARD_vit_config_seq