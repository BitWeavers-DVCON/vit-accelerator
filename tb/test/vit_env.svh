`ifndef IFNDEF_GUARD_vit_env
`define IFNDEF_GUARD_vit_env

class vit_env extends uvm_env;

    `uvm_component_utils(vit_env)

    vit_axi4_agent  m_vit_agent;
    vit_ddr_agent   m_ddr_agent;
    vit_scoreboard  m_scoreboard;
    vit_predictor   m_predictor;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction : new

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        begin
            m_vit_agent = vit_axi4_agent::type_id::create("m_vit_axi4_agent", this);
            m_ddr_agent = vit_ddr_agent::type_id::create("m_ddr_agent", this);
            m_scoreboard = vit_scoreboard::type_id::create("m_scoreboard", this);
            m_predictor = vit_predictor::type_id::create("m_predictor", this);
        end

    endfunction : build_phase

    virtual function void connect_phase(uvm_phase phase);
        m_ddr_agent.m_monitor.m_collected_item_port.connect(m_predictor.analysis_export);
        m_ddr_agent.m_monitor.m_collected_item_port.connect(m_scoreboard.m_dut_export);
        m_predictor.m_pred_item_port.connect(m_scoreboard.m_pred_export);
    endfunction : connect_phase

endclass : vit_env

`endif // IFNDEF_GUARD_vit_env