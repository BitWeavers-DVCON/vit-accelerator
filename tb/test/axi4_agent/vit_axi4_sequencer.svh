`ifndef IFNDEF_GUARD_vit_sequencer
`define IFNDEF_GUARD_vit_sequencer

class vit_axi4_sequencer extends uvm_sequencer #(vit_axi4_item);
    
    `uvm_component_utils(vit_axi4_sequencer)

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction : new

endclass : vit_axi4_sequencer

`endif // IFNDEF_GUARD_vit_sequencer