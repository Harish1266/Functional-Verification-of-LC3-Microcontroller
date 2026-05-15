//----------------------------------------------------------------------
// Created with uvmf_gen version 2023.4_2
//----------------------------------------------------------------------
// pragma uvmf custom header begin
// pragma uvmf custom header end
//----------------------------------------------------------------------
//----------------------------------------------------------------------
//     
// DESCRIPTION: This class records decode_in transaction information using
//       a covergroup named decode_in_transaction_cg.  An instance of this
//       coverage component is instantiated in the uvmf_parameterized_agent
//       if the has_coverage flag is set.
//
//----------------------------------------------------------------------
//----------------------------------------------------------------------
//
class decode_in_transaction_coverage  extends uvm_subscriber #(.T(decode_in_transaction ));

  `uvm_component_utils( decode_in_transaction_coverage )

  T coverage_trans;

  // pragma uvmf custom class_item_additional begin
  // pragma uvmf custom class_item_additional end
  
  // ****************************************************************************
  covergroup decode_in_transaction_cg;
    // pragma uvmf custom covergroup begin
    // UVMF_CHANGE_ME : Add coverage bins, crosses, exclusions, etc. according to coverage needs.
    option.auto_bin_max=1024;
    option.per_instance=1;
    
    opcode: coverpoint coverage_trans.opcode;

    // ADD reg-reg coverpoints
    cp_add_rr_dr: coverpoint coverage_trans.sr
      iff (coverage_trans.opcode == 4'b0001 && coverage_trans.Instr_dout[5:3] == 'b0);
    
    cp_add_rr_sr1: coverpoint coverage_trans.sr1
      iff (coverage_trans.opcode == 4'b0001 && coverage_trans.Instr_dout[5:3] == 'b0);
    
    cp_add_rr_sr2: coverpoint coverage_trans.sr2
      iff (coverage_trans.opcode == 4'b0001 && coverage_trans.Instr_dout[5:3] == 'b0);

    // ADD reg-reg cross
    cr_add_rr_dr_x_sr1_x_sr2: cross cp_add_rr_dr, cp_add_rr_sr1, cp_add_rr_sr2
      iff (coverage_trans.opcode == 4'b0001 && coverage_trans.Instr_dout[5:3] == 'b0);

    // AND reg-reg coverpoints
    cp_and_rr_dr: coverpoint coverage_trans.sr
      iff (coverage_trans.opcode == 4'b0101 && coverage_trans.Instr_dout[5:3] == 'b0);
    
    cp_and_rr_sr1: coverpoint coverage_trans.sr1
      iff (coverage_trans.opcode == 4'b0101 && coverage_trans.Instr_dout[5:3] == 'b0);
    
    cp_and_rr_sr2: coverpoint coverage_trans.sr2
      iff (coverage_trans.opcode == 4'b0101 && coverage_trans.Instr_dout[5:3] == 'b0);

    // AND reg-reg cross
    cr_and_rr_dr_x_sr1_x_sr2: cross cp_and_rr_dr, cp_and_rr_sr1, cp_and_rr_sr2
      iff (coverage_trans.opcode == 4'b0101 && coverage_trans.Instr_dout[5:3] == 'b0);

    // ADD reg-imm coverpoints
    cp_add_imm_dr: coverpoint coverage_trans.sr
      iff (coverage_trans.opcode == 4'b0001 && coverage_trans.Instr_dout[5] == 1'b1);
    
    cp_add_imm_sr1: coverpoint coverage_trans.sr1
      iff (coverage_trans.opcode == 4'b0001 && coverage_trans.Instr_dout[5] == 1'b1);
    
    cp_add_imm_imm5: coverpoint coverage_trans.imm5
      iff (coverage_trans.opcode == 4'b0001 && coverage_trans.Instr_dout[5] == 1'b1);
    
    // ADD reg-imm crosses
    cr_add_imm_dr_x_sr1_x_imm5: cross cp_add_imm_dr, cp_add_imm_sr1, cp_add_imm_imm5
      iff (coverage_trans.opcode == 4'b0001 && coverage_trans.Instr_dout[5] == 1'b1);
    
    // AND reg-imm coverpoints
    cp_and_imm_dr: coverpoint coverage_trans.sr
      iff (coverage_trans.opcode == 4'b0101 && coverage_trans.Instr_dout[5] == 1'b1);
    
    cp_and_imm_sr1: coverpoint coverage_trans.sr1
      iff (coverage_trans.opcode == 4'b0101 && coverage_trans.Instr_dout[5] == 1'b1);
    
    cp_and_imm_imm5: coverpoint coverage_trans.imm5
      iff (coverage_trans.opcode == 4'b0101 && coverage_trans.Instr_dout[5] == 1'b1);
    
    // AND crosses
    cr_and_dr_x_sr1_x_imm5: cross cp_and_imm_dr, cp_and_imm_sr1, cp_and_imm_imm5
      iff (coverage_trans.opcode == 4'b0101 && coverage_trans.Instr_dout[5] == 1'b1);
    
    // LD coverpoints
    cp_ld_dr: coverpoint coverage_trans.sr
      iff (coverage_trans.opcode == 4'b0010);
    
    cp_ld_pcoffset9: coverpoint coverage_trans.pc_offset9
      iff (coverage_trans.opcode == 4'b0010);
    
    // LD cross
    cr_ld_dr_x_pcoffset9: cross cp_ld_dr, cp_ld_pcoffset9
      iff (coverage_trans.opcode == 4'b0010);
    
    // NOT coverpoints
    cp_not_dr: coverpoint coverage_trans.sr
      iff (coverage_trans.opcode == 4'b1001 && coverage_trans.Instr_dout[5:0] == 6'b111111);
    
    cp_not_sr1: coverpoint coverage_trans.sr1
      iff (coverage_trans.opcode == 4'b1001 && coverage_trans.Instr_dout[5:0] == 6'b111111);
    
    // NOT crosses
    cr_not_dr_x_sr1: cross cp_not_dr, cp_not_sr1
      iff (coverage_trans.opcode == 4'b1001 && coverage_trans.Instr_dout[5:0] == 6'b111111);

    //========================================================================
    // BR (Branch) Coverage - Added from execute_in
    //========================================================================
    
    // BR NZP - All valid nzp combinations
    br_nzp_cp: coverpoint coverage_trans.Instr_dout[11:9] iff (coverage_trans.opcode == 4'b0000) {
      bins brn   = {3'b100};
      bins brz   = {3'b010};
      bins brp   = {3'b001};
      bins brnz  = {3'b110};
      bins brnp  = {3'b101};
      bins brzp  = {3'b011};
      bins brnzp = {3'b111};
      illegal_bins no_condition = {3'b000};
    }
    
    // BR PCOFF9 - All valid pc offset values
    br_pcoff9_cp: coverpoint coverage_trans.Instr_dout[8:0] iff (coverage_trans.opcode == 4'b0000);
    
    // BR NZPxPCOFF9 - Cross coverage
    br_nzp_x_pcoff9: cross br_nzp_cp, br_pcoff9_cp;
    
    //========================================================================
    // JMP (Jump) Coverage - Added from execute_in
    //========================================================================
    
    // JMP BaseR - All valid base registers
    jmp_baser_cp: coverpoint coverage_trans.Instr_dout[8:6] 
    iff (coverage_trans.opcode == 4'b1100 && coverage_trans.Instr_dout[11:9] == 'b0 && coverage_trans.Instr_dout[5:0] == 'b0);
    
    //========================================================================
    // ST (Store) Coverage - Added from execute_in
    //========================================================================
    
    // ST SR - All valid source registers
    st_sr_cp: coverpoint coverage_trans.Instr_dout[11:9] iff (coverage_trans.opcode == 4'b0011);
    
    // ST PCOFF9 - All valid pc offset values
    st_pcoff9_cp: coverpoint coverage_trans.Instr_dout[8:0] iff (coverage_trans.opcode == 4'b0011);
    
    // ST SRxPCOFF9 - Cross coverage
    st_sr_x_pcoff9: cross st_sr_cp, st_pcoff9_cp;
    
    //========================================================================
    // STI (Store Indirect) Coverage - Added from execute_in
    //========================================================================
    
    // STI SR - All valid source registers
    sti_sr_cp: coverpoint coverage_trans.Instr_dout[11:9] iff (coverage_trans.opcode == 4'b1011);
    
    // STI PCOFF9 - All valid pc offset values
    sti_pcoff9_cp: coverpoint coverage_trans.Instr_dout[8:0] iff (coverage_trans.opcode == 4'b1011);
    
    // STI SRxPCOFF9 - Cross coverage
    sti_sr_x_pcoff9: cross sti_sr_cp, sti_pcoff9_cp;

    //=======================================================================
    // LDR Coverage
    //=======================================================================

    //LDR DR - All valid destination registers
    ldr_dr_cp: coverpoint (coverage_trans.Instr_dout[11:9]) iff (coverage_trans.opcode == 4'b0110);

    //LDR BaseR - All valid base registers
    ldr_baser_cp: coverpoint (coverage_trans.Instr_dout[8:6]) iff (coverage_trans.opcode == 4'b0110);

    //LDR PCOFFSET6 - All valid pc offset
    ldr_pcoffset6_cp: coverpoint (coverage_trans.Instr_dout[5:0]) iff (coverage_trans.opcode == 4'b0110);

    ldr_dr_x_baser_x_pcoff6: cross ldr_dr_cp, ldr_baser_cp, ldr_pcoffset6_cp;

    //======================================================================
    //LDI COVERAGE
    //======================================================================

    //LDI DR - All valid destination registers
    ldi_dr_cp: coverpoint (coverage_trans.Instr_dout[11:9]) iff (coverage_trans.opcode == 4'b1010);

    //LDI PCOFFSET9 - All valid pc offset values
    ldi_pcoffset9_cp: coverpoint (coverage_trans.Instr_dout[8:0]) iff (coverage_trans.opcode == 4'b1010);

    ldi_dr_x_pcoffset9: cross ldi_dr_cp, ldi_pcoffset9_cp;

    //======================================================================
    //LEA COVERAGE
    //======================================================================

    //LEA DR - All valid destination registers
    lea_dr_cp: coverpoint (coverage_trans.Instr_dout[11:9]) iff (coverage_trans.opcode == 4'b1110);

    //LEA PCOFFSET9 - All valid pc offset values
    lea_pcoffset9_cp: coverpoint (coverage_trans.Instr_dout[8:0]) iff (coverage_trans.opcode == 4'b1110);
	
    lea_dr_x_pcoffset9: cross lea_dr_cp, lea_pcoffset9_cp;    

    //=======================================================================
    // STR Coverage
    //=======================================================================

    //STR SR - All valid source registers
    str_sr_cp: coverpoint (coverage_trans.Instr_dout[11:9]) iff (coverage_trans.opcode == 4'b0111);

    //STR BaseR - All valid base registers
    str_baser_cp: coverpoint (coverage_trans.Instr_dout[8:6]) iff (coverage_trans.opcode == 4'b0111);

    //STR PCOFFSET6 - All valid pc offset
    str_pcoffset6_cp: coverpoint (coverage_trans.Instr_dout[5:0]) iff (coverage_trans.opcode == 4'b0111);

    str_sr_x_baser_x_pcoff6: cross str_sr_cp, str_baser_cp, str_pcoffset6_cp;
    
    // pragma uvmf custom covergroup end
  endgroup

  // ****************************************************************************
  // FUNCTION : new()
  // This function is the standard SystemVerilog constructor.
  //
  function new(string name="", uvm_component parent=null);
    super.new(name,parent);
    decode_in_transaction_cg=new;
    `uvm_warning("COVERAGE_MODEL_REVIEW", "A covergroup has been constructed which may need review because of either generation or re-generation with merging.  Please note that transaction variables added as a result of re-generation and merging are not automatically added to the covergroup.  Remove this warning after the covergroup has been reviewed.")
  endfunction

  // ****************************************************************************
  // FUNCTION : build_phase()
  // This function is the standard UVM build_phase.
  //
  function void build_phase(uvm_phase phase);
    decode_in_transaction_cg.set_inst_name($sformatf("decode_in_transaction_cg_%s",get_full_name()));
  endfunction

  // ****************************************************************************
  // FUNCTION: write (T t)
  // This function is automatically executed when a transaction arrives on the
  // analysis_export.  It copies values from the variables in the transaction 
  // to local variables used to collect functional coverage.  
  //
  virtual function void write (T t);
    `uvm_info("COV","Received transaction",UVM_HIGH);
    coverage_trans = t;
    decode_in_transaction_cg.sample();
  endfunction

endclass

// pragma uvmf custom external begin
// pragma uvmf custom external end
