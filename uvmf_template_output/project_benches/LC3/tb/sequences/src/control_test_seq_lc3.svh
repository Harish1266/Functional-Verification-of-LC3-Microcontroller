//----------------------------------------------------------------------
// Created with uvmf_gen version 2023.4_2
//----------------------------------------------------------------------
// pragma uvmf custom header begin
// pragma uvmf custom header end
//----------------------------------------------------------------------
//
//----------------------------------------------------------------------
//                                          
// DESCRIPTION: This file contains the top level sequence used in control_test.
// It is an example of a sequence that is extended from LC3_bench_sequence_base
// and can override LC3_bench_sequence_base.
//
//----------------------------------------------------------------------
//----------------------------------------------------------------------
//
class control_test_seq_lc3 extends LC3_bench_sequence_base;
  `uvm_object_utils( control_test_seq_lc3 );
  
  function new(string name = "" );
    super.new(name);
  endfunction
    
  virtual task body();
    // pragma uvmf custom body begin
    // Declare sequences
    dmem_responder_sequence d_seq;
    control_test_seq_imem i_seq;
    
    // Create sequences
    d_seq = dmem_responder_sequence::type_id::create("d_seq");
    i_seq = control_test_seq_imem::type_id::create("i_seq");
    
    fork
      memaccess_environment_memaccess_in_agent_config.wait_for_reset();
      memaccess_environment_memaccess_out_agent_config.wait_for_reset();
      fetch_environment_fetch_in_agent_config.wait_for_reset();
      fetch_environment_fetch_out_agent_config.wait_for_reset();
      decode_environment_decode_in_agent_config.wait_for_reset();
      decode_environment_decode_out_agent_config.wait_for_reset();
      controller_environment_controller_in_agent_config.wait_for_reset();
      controller_environment_controller_out_agent_config.wait_for_reset();
      writeback_environment_writeback_in_agent_config.wait_for_reset();
      writeback_environment_writeback_out_agent_config.wait_for_reset();
      execute_environment_execute_in_agent_config.wait_for_reset();
      execute_environment_execute_out_agent_config.wait_for_reset();
      dmem_agent_config.wait_for_reset();
      imem_agent_config.wait_for_reset();
    join
    
    lc3_environment_rm.reset();
    
    // Start RESPONDER sequences here
    fork
      d_seq.start( dmem_agent_sequencer );
      i_seq.start( imem_agent_sequencer );
    join_none
    
    // Wait for clocks
    fork
      memaccess_environment_memaccess_in_agent_config.wait_for_num_clocks(14410);
      memaccess_environment_memaccess_out_agent_config.wait_for_num_clocks(14410);
      fetch_environment_fetch_in_agent_config.wait_for_num_clocks(14410);
      fetch_environment_fetch_out_agent_config.wait_for_num_clocks(14410);
      decode_environment_decode_in_agent_config.wait_for_num_clocks(14410);
      decode_environment_decode_out_agent_config.wait_for_num_clocks(14410);
      controller_environment_controller_in_agent_config.wait_for_num_clocks(14410);
      controller_environment_controller_out_agent_config.wait_for_num_clocks(14410);
      writeback_environment_writeback_in_agent_config.wait_for_num_clocks(14410);
      writeback_environment_writeback_out_agent_config.wait_for_num_clocks(14410);
      execute_environment_execute_in_agent_config.wait_for_num_clocks(14410);
      execute_environment_execute_out_agent_config.wait_for_num_clocks(14410);
      dmem_agent_config.wait_for_num_clocks(14410);
      imem_agent_config.wait_for_num_clocks(14410);
    join
    // pragma uvmf custom body end
  endtask
  
endclass

// pragma uvmf custom external begin
// pragma uvmf custom external end
