`ifndef IFNDEF_GUARD_vit_base_test
`define IFNDEF_GUARD_vit_base_test

class vit_base_test extends uvm_test;

    `uvm_component_utils(vit_base_test)

    vit_env m_env;

    function new(string name = "vit_base_test", uvm_component parent=null);
        super.new(name,parent);
    endfunction : new

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        begin
            vit_config_obj config_obj;
            if(!uvm_config_db#(vit_config_obj)::get(this, "", "m_config_obj", config_obj)) begin
                config_obj = vit_config_obj::type_id::create("m_config_obj", this);
                uvm_config_db#(vit_config_obj)::set(this, "*", "m_config_obj", config_obj);
            end

            // Create the env
            m_env = vit_env::type_id::create("m_env", this);
        end

    endfunction : build_phase

    task run_phase(uvm_phase phase);
        super.run_phase(phase);
    endtask : run_phase

endclass : vit_base_test

`endif // IFNDEF_GUARD_vit_base_test