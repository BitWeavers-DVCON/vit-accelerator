`ifndef IFNDEF_GUARD_vit_ddr_agent
`define IFNDEF_GUARD_vit_ddr_agent

class vit_ddr_agent extends uvm_agent;

    `uvm_component_utils(vit_ddr_agent)

    vit_ddr_monitor m_monitor;

    function new (string name, uvm_component parent);
        super.new(name, parent);
    endfunction : new

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        m_monitor = vit_ddr_monitor::type_id::create("m_monitor", this);

    endfunction : build_phase

    virtual function void connect_phase(uvm_phase phase);

        // m_monitor.m_collected_item_port.connect(m_coverage_collector.m_monitor_port);


    endfunction : connect_phase

endclass : vit_ddr_agent

`endif // IFNDEF_GUARD_vit_ddr_agent