`ifndef IFNDEF_GUARD_vit_env
`define IFNDEF_GUARD_vit_env

class vit_env extends uvm_env;

    `uvm_component_utils(vit_env)

    vit_axi4_agent  m_vit_agent;
    vit_ddr_agent   m_ddr_agent;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction : new

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        begin
            m_vit_agent = vit_axi4_agent::type_id::create("m_vit_axi4_agent", this);
            m_ddr_agent = vit_ddr_agent::type_id::create("m_ddr_agent", this);
        end

    endfunction : build_phase

endclass : vit_env

`endif // IFNDEF_GUARD_vit_env