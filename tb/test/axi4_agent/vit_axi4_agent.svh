`ifndef IFNDEF_GUARD_vit_agent
`define IFNDEF_GUARD_vit_agent

class vit_axi4_agent extends uvm_agent;

    `uvm_component_utils(vit_axi4_agent)

    // Configuration object
    protected vit_config_obj    m_config_obj;

    vit_axi4_driver             m_driver;
    vit_axi4_sequencer          m_sequencer;
    // vit_monitor m_monitor;
    // vit_coverage_collector m_coverage_collector;

    function new (string name, uvm_component parent);
        super.new(name, parent);
    endfunction : new

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        // Get the configuration object
        if(!uvm_config_db#(vit_config_obj)::get(this, "", "m_config_obj", m_config_obj))
            `uvm_fatal("NOCONFIG", {"Config object must be set for: ", get_full_name(), ".m_config_obj"});


        // if(m_config_obj.m_coverage_enable) begin
        //     m_coverage_collector = vit_coverage_collector::type_id::create("m_coverage_collector", this);
        // end

        if(m_config_obj.m_is_active == UVM_ACTIVE) begin
            // Create the driver
            m_driver = vit_axi4_driver::type_id::create("m_driver", this);

            // Create the sequencer
            m_sequencer = vit_axi4_sequencer::type_id::create("m_sequencer", this);
        end
    endfunction : build_phase

    virtual function void connect_phase(uvm_phase phase);
        // if(m_config_obj.m_coverage_enable) begin
        //     m_monitor.m_collected_item_port.connect(m_coverage_collector.m_monitor_port);
        // end

        if(m_config_obj.m_is_active == UVM_ACTIVE) begin
            m_driver.seq_item_port.connect(m_sequencer.seq_item_export);
        end
    endfunction : connect_phase

endclass : vit_axi4_agent

`endif // IFNDEF_GUARD_vit_agent