`ifndef IFNDEF_GUARD_vit_axi4_item
`define IFNDEF_GUARD_vit_axi4_item

class  vit_axi4_item extends uvm_sequence_item;

    `uvm_object_utils(vit_axi4_item)

    rand bit default_values;
    
    rand int m_data;

    constraint c_default_values_data {
        m_data inside {[1:10]};
    }

    function new (string name = "vit_axi4_item");
        super.new(name);
    endfunction : new

    // HINT UVM field macros don't work with unions and structs, you may have to override vit_axi4_item.do_copy().
    virtual function void do_copy(uvm_object rhs);
        super.do_copy(rhs);
    endfunction : do_copy

    // HINT UVM field macros don't work with unions and structs, you may have to override vit_axi4_item.do_pack().
    virtual function void do_pack(uvm_packer packer);
        super.do_pack(packer);
    endfunction : do_pack

    // HINT UVM field macros don't work with unions and structs, you may have to override vit_axi4_item.do_unpack().
    virtual function void do_unpack(uvm_packer packer);
        super.do_unpack(packer);
    endfunction : do_unpack

    // HINT UVM field macros don't work with unions and structs, you may have to override vit_axi4_item.do_print().
    virtual function void do_print(uvm_printer printer);
        super.do_print(printer);
    endfunction : do_print

endclass :  vit_axi4_item

`endif // IFNDEF_GUARD_vit_axi4_item