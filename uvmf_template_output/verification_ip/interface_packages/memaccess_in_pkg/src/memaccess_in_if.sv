//----------------------------------------------------------------------
// Created with uvmf_gen version 2023.4_2
//----------------------------------------------------------------------
// pragma uvmf custom header begin
// pragma uvmf custom header end
//----------------------------------------------------------------------
//----------------------------------------------------------------------
//     
// DESCRIPTION: This interface contains the memaccess_in interface signals.
//      It is instantiated once per memaccess_in bus.  Bus Functional Models, 
//      BFM's named memaccess_in_driver_bfm, are used to drive signals on the bus.
//      BFM's named memaccess_in_monitor_bfm are used to monitor signals on the 
//      bus. This interface signal bundle is passed in the port list of
//      the BFM in order to give the BFM access to the signals in this
//      interface.
//
//----------------------------------------------------------------------
//----------------------------------------------------------------------
//
// This template can be used to connect a DUT to these signals
//
// .dut_signal_port(memaccess_in_bus.mem_state), // Agent input 
// .dut_signal_port(memaccess_in_bus.M_Control), // Agent input 
// .dut_signal_port(memaccess_in_bus.M_Data), // Agent input 
// .dut_signal_port(memaccess_in_bus.M_addr), // Agent input 
// .dut_signal_port(memaccess_in_bus.DMem_dout), // Agent input 

import uvmf_base_pkg_hdl::*;
import memaccess_in_pkg_hdl::*;

interface  memaccess_in_if 

  (
  input tri clk, 
  input tri rst,
  inout tri [1:0] mem_state,
  inout tri  M_Control,
  inout tri [15:0] M_Data,
  inout tri [15:0] M_addr,
  inout tri [15:0] DMem_dout
  );

modport monitor_port 
  (
  input clk,
  input rst,
  input mem_state,
  input M_Control,
  input M_Data,
  input M_addr,
  input DMem_dout
  );

modport initiator_port 
  (
  input clk,
  input rst,
  input mem_state,
  input M_Control,
  input M_Data,
  input M_addr,
  input DMem_dout
  );

modport responder_port 
  (
  input clk,
  input rst,  
  output mem_state,
  output M_Control,
  output M_Data,
  output M_addr,
  output DMem_dout
  );
  

// pragma uvmf custom interface_item_additional begin
// pragma uvmf custom interface_item_additional end

endinterface

// pragma uvmf custom external begin
// pragma uvmf custom external end

