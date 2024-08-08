`ifndef IFNDEF_GUARD_vit_ddr_item
`define IFNDEF_GUARD_vit_ddr_item

class vit_ddr_item extends uvm_sequence_item;

    `uvm_object_utils(vit_ddr_item)

    bit        [31:0]                  result;

    function new (string name = "vit_ddr_item");
        super.new(name);
    endfunction : new

    // HINT UVM field macros don't work with unions and structs, you may have to override vit_ddr_item.do_copy().
    virtual function void do_copy(uvm_object rhs);
        vit_ddr_item rhs_;

        if(!$cast(rhs_, rhs)) begin
            uvm_report_error("do_copy:", "Cast failed");
            return;
        end

        super.do_copy(rhs);
        result = rhs_.result;
    endfunction : do_copy

    virtual function bit do_compare(uvm_object rhs, uvm_comparer comparer);
        vit_ddr_item rhs_;
        
        if(!$cast(rhs_, rhs)) begin
            uvm_report_error("do_compare:", "Cast failed");
            return 0;
        end

        return (super.do_compare(rhs, comparer) && (result[15:0] == rhs_.result[15:0]));
    endfunction : do_compare

    // HINT UVM field macros don't work with unions and structs, you may have to override vit_ddr_item.do_pack().
    virtual function void do_pack(uvm_packer packer);
        super.do_pack(packer);
    endfunction : do_pack

    // HINT UVM field macros don't work with unions and structs, you may have to override vit_ddr_item.do_unpack().
    virtual function void do_unpack(uvm_packer packer);
        super.do_unpack(packer);
    endfunction : do_unpack

    // HINT UVM field macros don't work with unions and structs, you may have to override vit_ddr_item.do_print().
    virtual function void do_print(uvm_printer printer);
        super.do_print(printer);
    endfunction : do_print

    function string convert2string();
        string s;
        s = super.convert2string();

        $sformat(s, "%s\n result \t%0h\n", s, result[15:0]);
        return s;
    endfunction: convert2string

endclass :  vit_ddr_item

`endif // IFNDEF_GUARD_vit_ddr_item