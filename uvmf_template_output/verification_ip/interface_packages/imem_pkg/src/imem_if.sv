//----------------------------------------------------------------------
// Created with uvmf_gen version 2023.4_2
//----------------------------------------------------------------------
// pragma uvmf custom header begin
// pragma uvmf custom header end
//----------------------------------------------------------------------
//----------------------------------------------------------------------
//     
// DESCRIPTION: This interface contains the imem interface signals.
//      It is instantiated once per imem bus.  Bus Functional Models, 
//      BFM's named imem_driver_bfm, are used to drive signals on the bus.
//      BFM's named imem_monitor_bfm are used to monitor signals on the 
//      bus. This interface signal bundle is passed in the port list of
//      the BFM in order to give the BFM access to the signals in this
//      interface.
//
//----------------------------------------------------------------------
//----------------------------------------------------------------------
//
// This template can be used to connect a DUT to these signals
//
// .dut_signal_port(imem_bus.Instr_dout), // Agent input 
// .dut_signal_port(imem_bus.complete_instr), // Agent input 
// .dut_signal_port(imem_bus.PC), // Agent output 
// .dut_signal_port(imem_bus.instrmem_rd), // Agent output 
// .dut_signal_port(imem_bus.I_macc), // Agent output 

import uvmf_base_pkg_hdl::*;
import imem_pkg_hdl::*;

interface  imem_if 

  (
  input tri clk, 
  input tri rst,
  inout tri [15:0] Instr_dout,
  inout tri  complete_instr,
  inout tri [15:0] PC,
  inout tri  instrmem_rd,
  inout tri  I_macc
  );

modport monitor_port 
  (
  input clk,
  input rst,
  input Instr_dout,
  input complete_instr,
  input PC,
  input instrmem_rd,
  input I_macc
  );

modport initiator_port 
  (
  input clk,
  input rst,
  input Instr_dout,
  input complete_instr,
  output PC,
  output instrmem_rd,
  output I_macc
  );

modport responder_port 
  (
  input clk,
  input rst,  
  output Instr_dout,
  output complete_instr,
  input PC,
  input instrmem_rd,
  input I_macc
  );
  

// pragma uvmf custom interface_item_additional begin
// pragma uvmf custom interface_item_additional end

endinterface

// pragma uvmf custom external begin
// pragma uvmf custom external end

