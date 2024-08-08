`ifndef IFNDEF_GUARD_vit_scoreboard
`define IFNDEF_GUARD_vit_scoreboard

class vit_scoreboard extends uvm_scoreboard;
    `uvm_component_utils(vit_scoreboard)

    uvm_analysis_export #(vit_ddr_item) m_dut_export;
    uvm_analysis_export #(vit_ddr_item) m_pred_export;

    uvm_tlm_analysis_fifo #(vit_ddr_item) m_dut_fifo;
    uvm_tlm_analysis_fifo #(vit_ddr_item) m_pred_fifo;


    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction : new

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        m_dut_export    = new("m_dut_export", this);
        m_pred_export   = new("m_pred_export", this);
        m_dut_fifo      = new("m_dut_fifo", this);
        m_pred_fifo     = new("m_pred_fifo", this);
    endfunction : build_phase

    virtual function void connect_phase(uvm_phase phase);
        m_dut_export.connect(m_dut_fifo.analysis_export);
        m_pred_export.connect(m_pred_fifo.analysis_export);
    endfunction : connect_phase

    virtual task run_phase(uvm_phase phase);
        vit_ddr_item dut_item;
        vit_ddr_item pred_item;

        forever begin
            m_dut_fifo.get(dut_item);
            m_pred_fifo.get(pred_item);
            
            // Do the comparison
            if(!dut_item.compare(pred_item)) begin
                `uvm_error(get_full_name(), $sformatf("Mismatch: DUT: %s, Pred: %s", dut_item.convert2string(), pred_item.convert2string()));
            end else begin
                `uvm_info(get_full_name(), $sformatf("Match: DUT: %s, Pred: %s", dut_item.convert2string(), pred_item.convert2string()), UVM_MEDIUM);
            end
        end
    endtask : run_phase

endclass : vit_scoreboard

`endif // IFNDEF_GUARD_vit_scoreboard