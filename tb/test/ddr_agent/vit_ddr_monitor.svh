`ifndef IFNDEF_GUARD_vit_ddr_monitor
`define IFNDEF_GUARD_vit_ddr_monitor

class vit_ddr_monitor extends uvm_monitor;

    // The virtual interface to HDL signals.
    protected virtual vit_ddr_if m_vit_ddr_vif;

    // Collected item
    protected vit_ddr_item m_collected_item;

    // Collected item is broadcast on this port
    uvm_analysis_port #(vit_ddr_item) m_collected_item_port;

    `uvm_component_utils(vit_ddr_monitor)

    function new (string name, uvm_component parent);
        super.new(name, parent);

        // Allocate collected_item.
        m_collected_item = vit_ddr_item::type_id::create("m_collected_item", this);

        // Allocate collected_item_port.
        m_collected_item_port = new("m_collected_item_port", this);
    endfunction : new

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        // Get the interface
        if(!uvm_config_db#(virtual vit_ddr_if)::get(this, "", "m_vit_ddr_vif", m_vit_ddr_vif))
            `uvm_fatal("NOVIF", {"virtual interface must be set for: ", get_full_name(), ".m_vit_ddr_vif"})

    endfunction: build_phase

    virtual task run_phase(uvm_phase phase);
        collect_items();
    endtask : run_phase

    virtual protected task collect_items();
        forever begin
            while(m_vit_ddr_vif.ddr_mem_rst) @(posedge m_vit_ddr_vif.ddr_mem_clk);

            wait(m_vit_ddr_vif.ddr_mem_we && m_vit_ddr_vif.ddr_mem_en);
            #1;
            m_collected_item.result = m_vit_ddr_vif.ddr_mem_din;

            wait(!m_vit_ddr_vif.ddr_mem_we);
            
            `uvm_info(get_full_name(), $sformatf("Collected item: %s", m_collected_item.convert2string()), UVM_MEDIUM);

            m_collected_item_port.write(m_collected_item);
        end
    endtask : collect_items

endclass : vit_ddr_monitor

`endif // IFNDEF_GUARD_vit_ddr_monitor