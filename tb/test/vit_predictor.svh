`ifndef IFNDEF_GUARD_vit_predictor
`define IFNDEF_GUARD_vit_predictor


class vit_predictor extends uvm_subscriber #(vit_ddr_item);

    `uvm_component_utils(vit_predictor)

    uvm_analysis_port #(vit_ddr_item) m_pred_item_port;

    vit_ddr_item req_item;
    vit_ddr_item rsp_item = vit_ddr_item::type_id::create("rsp_item");
    vit_ddr_item rsp_clone;

    function new(string name = "vit_predictor", uvm_component parent);
        super.new(name, parent);
    endfunction: new

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        m_pred_item_port = new("m_pred_item_port", this);
    endfunction: build_phase

    virtual function void write(vit_ddr_item t);
        $cast(req_item, t.clone());

        rsp_item.result = req_item.result+1;
        $cast(rsp_clone, rsp_item.clone());
        m_pred_item_port.write(rsp_clone);
    endfunction: write

endclass: vit_predictor

`endif // IFNDEF_GUARD_vit_predictor