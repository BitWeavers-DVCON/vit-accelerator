`ifndef IFNDEF_GUARD_vit_sequence
`define IFNDEF_GUARD_vit_sequence

class vit_axi4_sequence extends uvm_sequence#(vit_axi4_item);

    `uvm_object_utils(vit_axi4_sequence)

    function new(string name = "vit_axi4_sequence");
        super.new(name);
    endfunction : new

    virtual task body();
        vit_axi4_item req_item;
        req_item = vit_axi4_item::type_id::create("req_item");
        start_item(req_item);
        assert(req_item.randomize() with {m_addr == 32'h0;});
        finish_item(req_item);
    endtask

endclass : vit_axi4_sequence

`endif // IFNDEF_GUARD_vit_sequence