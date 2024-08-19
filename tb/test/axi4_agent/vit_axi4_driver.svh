`ifndef IFNDEF_GUARD_vit_axi4_driver
`define IFNDEF_GUARD_vit_axi4_driver


class vit_axi4_driver extends uvm_driver #(vit_axi4_item);

    // The virtual interface to HDL signals.
    protected virtual vit_axi4_if m_vit_axi4_vif;

    `uvm_component_utils(vit_axi4_driver)

    function new (string name, uvm_component parent);
        super.new(name, parent);
    endfunction : new

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        // Get the interface
        if(!uvm_config_db#(virtual vit_axi4_if)::get(this, "", "m_vit_axi4_vif", m_vit_axi4_vif))
            `uvm_fatal("NOVIF", {"virtual interface must be set for: ", get_full_name(), ".m_vit_axi4_vif"})

    endfunction: build_phase

    virtual task run_phase(uvm_phase phase);
        get_and_drive();
    endtask : run_phase

    virtual protected task get_and_drive();

        forever begin
            // Don't drive during reset
            while(m_vit_axi4_vif.reset) @(posedge m_vit_axi4_vif.clk);

            // Get the next item from the sequencer
            seq_item_port.get_next_item(req);
            $cast(rsp, req.clone());
            rsp.set_id_info(req);

            if (req.m_type == READ) begin
                // Drive the read request
                m_vit_axi4_vif.read(rsp);
                seq_item_port.put(rsp);
            end
            else begin
                // Drive the write request
                m_vit_axi4_vif.write(req);
            end
            
            seq_item_port.item_done(); // Notify sequencer that the item is done

            // Send item_done and a response to the sequencer
            
        end
    endtask : get_and_drive

endclass : vit_axi4_driver

`endif // IFNDEF_GUARD_vit_axi4_driver