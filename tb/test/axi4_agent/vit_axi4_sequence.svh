`ifndef IFNDEF_GUARD_vit_sequence
`define IFNDEF_GUARD_vit_sequence

class vit_axi4_sequence extends uvm_sequence#(vit_axi4_item);

    `uvm_object_utils(vit_axi4_sequence)

    bit     [31:0]      addr;
    bit     [31:0]      data[];

    function new(string name = "vit_axi4_sequence");
        super.new(name);
    endfunction : new

    function void init(bit [31:0] addr = 32'h0, bit [31:0] data[]);
        this.addr = addr;
        this.data = data;
    endfunction : init

    virtual task body();
        vit_axi4_item req_item;
        req_item = vit_axi4_item::type_id::create("req_item");
        req_item.push_address(addr);
        foreach(data[i]) begin
            req_item.push_data(data[i]);
        end
        start_item(req_item);
        finish_item(req_item);
    endtask

endclass : vit_axi4_sequence

`endif // IFNDEF_GUARD_vit_sequence