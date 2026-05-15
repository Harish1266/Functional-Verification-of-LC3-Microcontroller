//----------------------------------------------------------------------
// Created with uvmf_gen version 2023.4_2
//----------------------------------------------------------------------
// pragma uvmf custom header begin
// pragma uvmf custom header end
//----------------------------------------------------------------------
//----------------------------------------------------------------------
//     
// DESCRIPTION: This class can be used to provide stimulus when an interface
//              has been configured to run in a responder mode. It
//              will never finish by default, always going back to the driver
//              and driver BFM for the next transaction with which to respond.
//
//----------------------------------------------------------------------
//----------------------------------------------------------------------
//
class control_test_seq_imem 
  extends imem_responder_sequence ;
  `uvm_object_utils( control_test_seq_imem )
  // pragma uvmf custom class_item_additional begin
  // pragma uvmf custom class_item_additional end
  function new(string name = "control_test_seq_imem");
    super.new(name);
  endfunction
  task body();


    // Initial dummy instruction
      bit [15:0] instr;
      instr[15:12] = 4'b0000;     // BR opcode
      instr[11:0]  = 0;
      req.Instr_dout = instr;
      req.complete_instr = 1;
      start_item(req);
      finish_item(req);
      `uvm_info("SEQ",$sformatf("Processed txn: %s",req.convert2string()),UVM_HIGH)

    //BR Instructions
    for (int nzp = 1; nzp <= 7; nzp++)
    for (int pcoffset9 = 0; pcoffset9 < 512; pcoffset9++) begin
      bit [15:0] instr;
      instr[15:12] = 4'b0000;     // BR opcode
      instr[11:9]  = nzp;         // N, Z, P flags
      instr[8:0]   = pcoffset9;   // PCoffset9
      req.Instr_dout = instr;
      req.complete_instr = 1;
      start_item(req);
      finish_item(req);
      
      `uvm_info("SEQ",$sformatf("Processed txn: %s",req.convert2string()),UVM_HIGH)
    end
    
    // Generate JMP instructions
    for (int baser = 0; baser < 8; baser++) begin
      bit [15:0] instr;
      instr[15:12] = 4'b1100;     // JMP opcode
      instr[11:9]  = 3'b000;      // Reserved
      instr[8:6]   = baser;       // BaseR
      instr[5:0]   = 6'b000000;   // Reserved
      req.Instr_dout = instr;
      req.complete_instr = 1;
      start_item(req);
      finish_item(req);
      
      `uvm_info("SEQ",$sformatf("Processed txn: %s",req.convert2string()),UVM_HIGH)
    end
  endtask
endclass
// pragma uvmf custom external begin
// pragma uvmf custom external end