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
class mem_test_seq_imem 
  extends imem_responder_sequence ;

  `uvm_object_utils( mem_test_seq_imem )

  // pragma uvmf custom class_item_additional begin
  // pragma uvmf custom class_item_additional end

  function new(string name = "mem_test_seq_imem");
    super.new(name);
  endfunction

  task body();


    // Initial dummy instructions
      bit [15:0] instr;
      instr[15:12] = 4'b0010;     // LD opcode
      instr[11:0]  = 0;
      req.Instr_dout = instr;
      req.complete_instr = 1;
      start_item(req);
      finish_item(req);
      `uvm_info("SEQ",$sformatf("Processed txn: %s",req.convert2string()),UVM_HIGH)

    // LOAD IMM
    for (int dr = 0; dr < 8; dr++)
    for (int pcoffset9 = 0; pcoffset9 < 512; pcoffset9++) begin
      bit [15:0] instr;
      instr[15:12] = 4'b1010;     // LDI opcode
      instr[11:9]  = dr;
      instr[8:0]   = pcoffset9;
      req.Instr_dout = instr;
      req.complete_instr = 1;
      start_item(req);
      finish_item(req);
      `uvm_info("SEQ",$sformatf("Processed txn: %s",req.convert2string()),UVM_HIGH)
    end

    // LOAD REG
    for (int dr = 0; dr < 8; dr++)
    for (int baser = 0; baser < 8; baser++)
    for (int offset6 = 0; offset6 < 64; offset6++) begin
      bit [15:0] instr;
      instr[15:12] = 4'b0110;     // LDR opcode
      instr[11:9]  = dr;
      instr[8:6]   = baser;
      instr[5:0]   = offset6;
      req.Instr_dout = instr;
      req.complete_instr = 1;
      start_item(req);
      finish_item(req); 
      `uvm_info("SEQ",$sformatf("Processed txn: %s",req.convert2string()),UVM_HIGH)
    end

    // LOAD EFFECTIVE ADDRESS
    for (int dr = 0; dr < 8; dr++)
    for (int pcoffset9 = 0; pcoffset9 < 512; pcoffset9++) begin
      bit [15:0] instr;
      instr[15:12] = 4'b1110;     // LEA opcode
      instr[11:9]  = dr;
      instr[8:0]   = pcoffset9;
      req.Instr_dout = instr;
      req.complete_instr = 1;
      start_item(req);
      finish_item(req);
      `uvm_info("SEQ",$sformatf("Processed txn: %s",req.convert2string()),UVM_HIGH)
    end

    // STORE
    for (int sr = 0; sr < 8; sr++)
    for (int pcoffset9 = 0; pcoffset9 < 512; pcoffset9++) begin
      bit [15:0] instr;
      instr[15:12] = 4'b0011;     // ST opcode
      instr[11:9]  = sr;
      instr[8:0]   = pcoffset9;
      req.Instr_dout = instr;
      req.complete_instr = 1;
      start_item(req);
      finish_item(req); 
      `uvm_info("SEQ",$sformatf("Processed txn: %s",req.convert2string()),UVM_HIGH)
    end

    // STORE IMM
    for (int sr = 0; sr < 8; sr++)
    for (int pcoffset9 = 0; pcoffset9 < 512; pcoffset9++) begin
      bit [15:0] instr;
      instr[15:12] = 4'b1011;     // STI opcode
      instr[11:9]  = sr;
      instr[8:0]   = pcoffset9;
      req.Instr_dout = instr;
      req.complete_instr = 1;
      start_item(req);
      finish_item(req);
      `uvm_info("SEQ",$sformatf("Processed txn: %s",req.convert2string()),UVM_HIGH)
    end

    // STORE REG
    for (int sr = 0; sr < 8; sr++)
    for (int baser = 0; baser < 8; baser++)
    for (int offset6 = 0; offset6 < 64; offset6++) begin
      bit [15:0] instr;
      instr[15:12] = 4'b0111;     // STR opcode
      instr[11:9]  = sr;
      instr[8:6]   = baser;
      instr[5:0]   = offset6;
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
