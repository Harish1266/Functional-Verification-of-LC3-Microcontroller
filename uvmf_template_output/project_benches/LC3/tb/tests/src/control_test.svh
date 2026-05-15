//----------------------------------------------------------------------
// Created with uvmf_gen version 2023.4_2
//----------------------------------------------------------------------
// pragma uvmf custom header begin
// pragma uvmf custom header end
//----------------------------------------------------------------------
//----------------------------------------------------------------------
//                                          
// DESCRIPTION: This test extends test_top and makes 
//    changes to test_top using the UVM factory type_override:
//
//    Test scenario: 
//      This test generates control instructions (BR and JMP) for coverage.
//
//----------------------------------------------------------------------
//----------------------------------------------------------------------
//
class control_test extends test_top;
  `uvm_component_utils( control_test );
  
  function new( string name = "", uvm_component parent = null );
    super.new( name, parent );
  endfunction
  
  control_test_seq_lc3 control_seq;
  
  virtual function void build_phase(uvm_phase phase);
    // The factory override below replaces the LC3_bench_sequence_base 
    // sequence with the control_test_seq_lc3 sequence.
    LC3_bench_sequence_base::type_id::set_type_override(control_test_seq_lc3::get_type());
    // Execute the build_phase of test_top AFTER all factory overrides have been created.
    super.build_phase(phase);
    // pragma uvmf custom configuration_settings_post_randomize begin
    // UVMF_CHANGE_ME Test specific configuration values can be set here.  
    // The configuration structure has already been randomized.
    // pragma uvmf custom configuration_settings_post_randomize end
  endfunction
  
endclass

// pragma uvmf custom external begin
// pragma uvmf custom external end