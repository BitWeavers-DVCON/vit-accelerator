`ifndef IFNDEF_GUARD_vit_sequence
`define IFNDEF_GUARD_vit_sequence

class vit_axi4_sequence extends uvm_sequence#(vit_axi4_item);

    `uvm_object_utils(vit_axi4_sequence)

    vit_axi4_type_e     m_type;
    bit     [63:0]      m_addr;
    bit     [63:0]      m_data;

    function new(string name = "vit_axi4_sequence");
        super.new(name);
    endfunction : new

    function void init(bit [31:0] m_addr = 63'h0, vit_axi4_type_e m_type, bit [63:0] m_data = 64'h0);
        this.m_addr     = m_addr;
        this.m_data     = m_data;
        this.m_type     = m_type;
    endfunction : init

    virtual task body();
        vit_axi4_item req_item;
        req_item = vit_axi4_item::type_id::create("req_item");

        // req_item.init(m_addr, m_type, m_data);
        // foreach(m_data[i]) begin
        //     req_item.push_data(m_data[i]);
        // end

        start_item(req_item);
        finish_item(req_item);
    endtask

endclass : vit_axi4_sequence

`endif // IFNDEF_GUARD_vit_sequence