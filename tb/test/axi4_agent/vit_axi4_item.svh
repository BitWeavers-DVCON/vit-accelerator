`ifndef IFNDEF_GUARD_vit_axi4_item
`define IFNDEF_GUARD_vit_axi4_item

class vit_axi4_item extends uvm_sequence_item;

    `uvm_object_utils(vit_axi4_item)

    bit             [31:0]                  m_addr;
    bit             [31:0]                  m_data[$];
    vit_axi4_type_e                         m_type;

    function new (string name = "vit_axi4_item");
        super.new(name);
    endfunction : new

    function void init(bit [31:0] m_addr = 32'h0, vit_axi4_type_e m_type = READ, bit [31:0] m_data[] = '{});
        this.m_addr = m_addr;
        this.m_type = m_type;
        this.m_data = m_data;
    endfunction : init

    // HINT UVM field macros don't work with unions and structs, you may have to override vit_axi4_item.do_copy().
    virtual function void do_copy(uvm_object rhs);
        vit_axi4_item rhs_;

        if(!$cast(rhs_, rhs)) begin
            uvm_report_error("do_copy:", "Cast failed");
            return;
        end

        super.do_copy(rhs);
        m_addr = rhs_.m_addr;
        m_data = rhs_.m_data;
        m_type = rhs_.m_type;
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

    function string convert2string();
        string s;
        s = super.convert2string();

        $sformat(s, "%s\n addr \t%0h\n", s, m_addr);
        $sformat(s, "%s type \t%0s\n", s, m_type.name());
        // For an array we need to iterate through the values:
        foreach(m_data[i]) begin
            $sformat(s, "%s data[%0d] \t%0h\n", s, i, m_data[i]);
        end
        return s;
    endfunction: convert2string

endclass :  vit_axi4_item

`endif // IFNDEF_GUARD_vit_axi4_item