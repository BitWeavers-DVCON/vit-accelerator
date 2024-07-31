`ifndef IFNDEF_GUARD_vit_example_test
`define IFNDEF_GUARD_vit_example_test

class vit_test extends vit_base_test;

    `uvm_component_utils(vit_test)

    function new(string name = "vit_test", uvm_component parent);
        super.new(name, parent);
    endfunction: new

    virtual function void build_phase(uvm_phase phase);
        // Create the env
        super.build_phase(phase);
    endfunction

    task run_phase(uvm_phase phase);
        super.run_phase(phase);

        // Start the test
        begin
            vit_axi4_sequence seq;
            seq = vit_axi4_sequence::type_id::create("seq");
            phase.raise_objection(this);
            `uvm_info(get_type_name(), "Starting test", UVM_LOW)
            seq.start(m_env.m_vit_agent.m_sequencer);
            phase.drop_objection(this);
        end
    endtask

endclass

`endif // IFNDEF_GUARD_vit_example_test