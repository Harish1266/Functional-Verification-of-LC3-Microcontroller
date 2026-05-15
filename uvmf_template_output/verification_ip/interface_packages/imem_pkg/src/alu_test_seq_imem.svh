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
class alu_test_seq_imem 
  extends imem_responder_sequence ;
  `uvm_object_utils( alu_test_seq_imem )
  // pragma uvmf custom class_item_additional begin
  // pragma uvmf custom class_item_additional end
  function new(string name = "alu_test_seq_imem");
    super.new(name);
  endfunction
  task body();


    // Initial dummy instruction
      bit [15:0] instr;
      instr[15:12] = 4'b0001;     // ADD opcode
      instr[11:0]  = 0;
      req.Instr_dout = instr;
      req.complete_instr = 1;
      start_item(req);
      finish_item(req);
      `uvm_info("SEQ",$sformatf("Processed txn: %s",req.convert2string()),UVM_HIGH)

    // LOAD
    for (int dr = 0; dr < 8; dr++)
    for (int pcoffset9 = 0; pcoffset9 < 512; pcoffset9++) begin
      bit [15:0] instr;
      instr[15:12] = 4'b0010;     // LD opcode
      instr[11:9]  = dr;
      instr[8:0]   = pcoffset9;
      req.Instr_dout = instr;
      req.complete_instr = 1;
      start_item(req);
      finish_item(req);
      `uvm_info("SEQ",$sformatf("Processed txn: %s",req.convert2string()),UVM_HIGH)
    end

    // ADD REG-REG
    for (int dr = 0; dr < 8; dr++)
    for (int sr1 = 0; sr1 < 8; sr1++)
    for (int sr2 = 0; sr2 < 8; sr2++) begin
      bit [15:0] instr;
      instr[15:12] = 4'b0001;     // ADD opcode
      instr[11:9]  = dr;
      instr[8:6]   = sr1;
      instr[5]     = 1'b0;        // register mode
      instr[4:3]   = 2'b00;
      instr[2:0]   = sr2;
      req.Instr_dout = instr;
      req.complete_instr = 1;
      start_item(req);
      finish_item(req);
      `uvm_info("SEQ",$sformatf("Processed txn: %s",req.convert2string()),UVM_HIGH)
    end

    // ADD REG-IMM
    for (int dr = 0; dr < 8; dr++)
    for (int sr1 = 0; sr1 < 8; sr1++)
    for (int imm5 = 0; imm5 < 32; imm5++) begin
      bit [15:0] instr;
      instr[15:12] = 4'b0001;     // ADD opcode
      instr[11:9]  = dr;
      instr[8:6]   = sr1;
      instr[5]     = 1'b1;        // immediate mode
      instr[4:0]   = imm5;
      req.Instr_dout = instr;
      req.complete_instr = 1;
      start_item(req);
      finish_item(req);
      `uvm_info("SEQ",$sformatf("Processed txn: %s",req.convert2string()),UVM_HIGH)
    end

    // AND REG-REG
    for (int dr = 0; dr < 8; dr++)
    for (int sr1 = 0; sr1 < 8; sr1++)
    for (int sr2 = 0; sr2 < 8; sr2++) begin
      bit [15:0] instr;
      instr[15:12] = 4'b0101;     // AND opcode
      instr[11:9]  = dr;
      instr[8:6]   = sr1;
      instr[5]     = 1'b0;        // register mode
      instr[4:3]   = 2'b00;
      instr[2:0]   = sr2;
      req.Instr_dout = instr;
      req.complete_instr = 1;
      start_item(req);
      finish_item(req);
      `uvm_info("SEQ",$sformatf("Processed txn: %s",req.convert2string()),UVM_HIGH)
    end

    // AND REG-IMM
    for (int dr = 0; dr < 8; dr++)
    for (int sr1 = 0; sr1 < 8; sr1++)
    for (int imm5 = 0; imm5 < 32; imm5++) begin
      bit [15:0] instr;
      instr[15:12] = 4'b0101;     // AND opcode
      instr[11:9]  = dr;
      instr[8:6]   = sr1;
      instr[5]     = 1'b1;        // immediate mode
      instr[4:0]   = imm5;
      req.Instr_dout = instr;
      req.complete_instr = 1;
      start_item(req);
      finish_item(req);
      `uvm_info("SEQ",$sformatf("Processed txn: %s",req.convert2string()),UVM_HIGH)
    end

    // NOT
    for (int dr = 0; dr < 8; dr++)
    for (int sr1 = 0; sr1 < 8; sr1++) begin
      bit [15:0] instr;
      instr[15:12] = 4'b1001;     // NOT opcode
      instr[11:9]  = dr;
      instr[8:6]   = sr1;
      instr[5:0]   = 6'b111111;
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
