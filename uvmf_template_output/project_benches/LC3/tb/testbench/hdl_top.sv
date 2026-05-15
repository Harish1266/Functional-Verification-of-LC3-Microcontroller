//----------------------------------------------------------------------
// Created with uvmf_gen version 2023.4_2
//----------------------------------------------------------------------
// pragma uvmf custom header begin
// pragma uvmf custom header end
//----------------------------------------------------------------------
//----------------------------------------------------------------------                     
//               
// Description: This top level module instantiates all synthesizable
//    static content.  This and tb_top.sv are the two top level modules
//    of the simulation.  
//
//    This module instantiates the following:
//        DUT: The Design Under Test
//        Interfaces:  Signal bundles that contain signals connected to DUT
//        Driver BFM's: BFM's that actively drive interface signals
//        Monitor BFM's: BFM's that passively monitor interface signals
//
//----------------------------------------------------------------------

//----------------------------------------------------------------------
//

module hdl_top;

import LC3_parameters_pkg::*;
import uvmf_base_pkg_hdl::*;

  // pragma attribute hdl_top partition_module_xrtl                                            
// pragma uvmf custom clock_generator begin
  bit clk;
  // Instantiate a clk driver 
  // tbx clkgen
  initial begin
    clk = 0;
    #9ns;
    forever begin
      clk = ~clk;
      #5ns;
    end
  end
// pragma uvmf custom clock_generator end

// pragma uvmf custom reset_generator begin
  bit rst;
  // Instantiate a rst driver
  // tbx clkgen
  initial begin
    rst = 1; 
    #200ns;
    rst = 0; 
  end
// pragma uvmf custom reset_generator end

  // pragma uvmf custom module_item_additional begin
  // Signal declarations for DUT top-level connections
  // Use wire for signals that connect to inout ports
  wire complete_instr;
  wire complete_data;
  wire [15:0] Instr_dout;
  wire [15:0] Data_dout;
  wire instrmem_rd;
  wire [15:0] pc;
  wire [15:0] Data_din;
  wire [15:0] Data_addr;
  wire Data_rd;
  
  // Additional signals for memory access tracking
  wire I_macc;
  wire D_macc;
  
  // Assign memory access flags based on read signals
  assign I_macc = instrmem_rd;
  assign D_macc = Data_rd;
  // pragma uvmf custom module_item_additional end

  // Instantiate the signal bundle, monitor bfm and driver bfm for each interface.
  // The signal bundle, _if, contains signals to be connected to the DUT.
  // The monitor, monitor_bfm, observes the bus, _if, and captures transactions.
  // The driver, driver_bfm, drives transactions onto the bus, _if.
  
     
  fetch_in_if  fetch_environment_fetch_in_agent_bus(
     // pragma uvmf custom fetch_environment_fetch_in_agent_bus_connections begin
     .clk(clk), 
     .rst(rst),
     .enable_fetch(dut.enable_fetch),
     .enable_updatePC(dut.enable_updatePC),
     .taddr(dut.pcout),
     .br_taken(dut.br_taken)
     // pragma uvmf custom fetch_environment_fetch_in_agent_bus_connections end
     );
     
  fetch_out_if  fetch_environment_fetch_out_agent_bus(
     // pragma uvmf custom fetch_environment_fetch_out_agent_bus_connections begin
     .clk(clk), 
     .rst(rst),
     .instrmem_rd(instrmem_rd),
     .pc(pc),
     .npc(dut.npc_out_fetch)
     // pragma uvmf custom fetch_environment_fetch_out_agent_bus_connections end
     );
     
  decode_in_if  decode_environment_decode_in_agent_bus(
     // pragma uvmf custom decode_environment_decode_in_agent_bus_connections begin
     .clk(clk), 
     .rst(rst),
     .enable_decode(dut.enable_decode),
     .npc_in(dut.npc_out_fetch),
     .Instr_dout(Instr_dout)
     // pragma uvmf custom decode_environment_decode_in_agent_bus_connections end
     );
     
  decode_out_if  decode_environment_decode_out_agent_bus(
     // pragma uvmf custom decode_environment_decode_out_agent_bus_connections begin
     .clk(clk), 
     .rst(rst),
     .npc_out(dut.npc_out_dec),
     .IR(dut.IR),
     .E_Control(dut.E_Control),
     .Mem_Control(dut.Mem_Control),
     .W_Control(dut.W_Control),
     .enable_decode(dut.enable_decode)
     // pragma uvmf custom decode_environment_decode_out_agent_bus_connections end
     );

     writeback_in_if  writeback_environment_writeback_in_agent_bus(
     // pragma uvmf custom writeback_environment_writeback_in_agent_bus_connections begin
     .clk(clk), 
     .rst(rst),
     .dr(dut.dr),
     .sr2(dut.sr2),
     .sr1(dut.sr1),
     .enable_writeback(dut.enable_writeback),
     .memout(dut.memout),
     .pcout(dut.pcout),
     .aluout(dut.aluout),
     .W_control_in(dut.W_Control_out),
     .npc(dut.npc_out_dec)
     // pragma uvmf custom writeback_environment_writeback_in_agent_bus_connections end
     );
     
  writeback_out_if  writeback_environment_writeback_out_agent_bus(
     // pragma uvmf custom writeback_environment_writeback_out_agent_bus_connections begin
     .clk(clk), 
     .rst(rst),
     .psr(dut.psr),
     .VSR2(dut.VSR2),
     .VSR1(dut.VSR1)
     // pragma uvmf custom writeback_environment_writeback_out_agent_bus_connections end
     );

     memaccess_in_if  memaccess_environment_memaccess_in_agent_bus(
     // pragma uvmf custom memaccess_environment_memaccess_in_agent_bus_connections begin
     .clk(clk), 
     .rst(rst),
     .DMem_dout(Data_dout),
     .M_addr(dut.pcout),
     .M_Data(dut.M_Data),
     .M_Control(dut.Mem_Control_out),
     .mem_state(dut.mem_state)
     // pragma uvmf custom memaccess_environment_memaccess_in_agent_bus_connections end
     );
     
  memaccess_out_if  memaccess_environment_memaccess_out_agent_bus(
     // pragma uvmf custom memaccess_environment_memaccess_out_agent_bus_connections begin
     .clk(clk), 
     .rst(rst),
     .memout(dut.memout),
     .DMem_din(Data_din),
     .DMem_rd(Data_rd),
     .DMem_addr(Data_addr)
     // pragma uvmf custom memaccess_environment_memaccess_out_agent_bus_connections end
     );

     controller_in_if  controller_environment_controller_in_agent_bus(
     // pragma uvmf custom controller_environment_controller_in_agent_bus_connections begin
     .clock(clk), 
     .reset(rst),
     .NZP(dut.NZP),
     .psr(dut.psr),
     .Instr_dout(Instr_dout),
     .IR_Exec(dut.IR_Exec),
     .IR(dut.IR),
     .complete_instr(complete_instr),
     .complete_data(complete_data)
     // pragma uvmf custom controller_environment_controller_in_agent_bus_connections end
     );
     
  controller_out_if  controller_environment_controller_out_agent_bus(
     // pragma uvmf custom controller_environment_controller_out_agent_bus_connections begin
     .clock(clk), 
     .reset(rst),
     .mem_state(dut.mem_state),
     .br_taken(dut.br_taken),
     .enable_updatePC(dut.enable_updatePC),
     .enable_writeback(dut.enable_writeback),
     .enable_execute(dut.enable_execute),
     .enable_decode(dut.enable_decode),
     .enable_fetch(dut.enable_fetch),
     .bypass_mem_2(dut.bypass_mem_2),
     .bypass_mem_1(dut.bypass_mem_1),
     .bypass_alu_2(dut.bypass_alu_2),
     .bypass_alu_1(dut.bypass_alu_1)
     // pragma uvmf custom controller_environment_controller_out_agent_bus_connections end
     );
     
  execute_in_if  execute_environment_execute_in_agent_bus(
     // pragma uvmf custom execute_environment_execute_in_agent_bus_connections begin
     .clk(clk), 
     .rst(rst),
     .Mem_Bypass_Val(dut.memout),
     .enable_execute(dut.enable_execute),
     .Mem_Control_in(dut.Mem_Control),
     .W_Control_in(dut.W_Control),
     .VSR2(dut.VSR2),
     .VSR1(dut.VSR1),
     .bypass_mem_2(dut.bypass_mem_2),
     .bypass_mem_1(dut.bypass_mem_1),
     .bypass_alu_2(dut.bypass_alu_2),
     .bypass_alu_1(dut.bypass_alu_1),
     .npc_in(dut.npc_out_dec),
     .IR(dut.IR),
     .E_control(dut.E_Control)
     // pragma uvmf custom execute_environment_execute_in_agent_bus_connections end
     );
     
  execute_out_if  execute_environment_execute_out_agent_bus(
     // pragma uvmf custom execute_environment_execute_out_agent_bus_connections begin
     .clk(clk), 
     .rst(rst),
     .M_Data(dut.M_Data),
     .NZP(dut.NZP),
     .IR_Exec(dut.IR_Exec),
     .sr2(dut.sr2),
     .sr1(dut.sr1),
     .dr(dut.dr),
     .pcout(dut.pcout),
     .aluout(dut.aluout),
     .Mem_Control_out(dut.Mem_Control_out),
     .W_Control_out(dut.W_Control_out)
     // pragma uvmf custom execute_environment_execute_out_agent_bus_connections end
     );

     imem_if  imem_agent_bus(
     // pragma uvmf custom imem_agent_bus_connections begin
     .clk(clk), 
     .rst(rst),
     .I_macc(I_macc),
     .instrmem_rd(instrmem_rd),
     .PC(pc),
     .complete_instr(complete_instr),
     .Instr_dout(Instr_dout)
     // pragma uvmf custom imem_agent_bus_connections end
     );
     
  dmem_if  dmem_agent_bus(
     // pragma uvmf custom dmem_agent_bus_connections begin
     .clk(clk), 
     .rst(rst),
     .D_macc(D_macc),
     .Data_addr(Data_addr),
     .Data_rd(Data_rd),
     .Data_din(Data_din),
     .Data_dout(Data_dout),
     .complete_data(complete_data)
     // pragma uvmf custom dmem_agent_bus_connections end
     );
     
  memaccess_in_monitor_bfm  memaccess_environment_memaccess_in_agent_mon_bfm(memaccess_environment_memaccess_in_agent_bus);
  memaccess_out_monitor_bfm  memaccess_environment_memaccess_out_agent_mon_bfm(memaccess_environment_memaccess_out_agent_bus);
  fetch_in_monitor_bfm  fetch_environment_fetch_in_agent_mon_bfm(fetch_environment_fetch_in_agent_bus);
  fetch_out_monitor_bfm  fetch_environment_fetch_out_agent_mon_bfm(fetch_environment_fetch_out_agent_bus);
  decode_in_monitor_bfm  decode_environment_decode_in_agent_mon_bfm(decode_environment_decode_in_agent_bus);
  decode_out_monitor_bfm  decode_environment_decode_out_agent_mon_bfm(decode_environment_decode_out_agent_bus);
  controller_in_monitor_bfm  controller_environment_controller_in_agent_mon_bfm(controller_environment_controller_in_agent_bus);
  controller_out_monitor_bfm  controller_environment_controller_out_agent_mon_bfm(controller_environment_controller_out_agent_bus);
  writeback_in_monitor_bfm  writeback_environment_writeback_in_agent_mon_bfm(writeback_environment_writeback_in_agent_bus);
  writeback_out_monitor_bfm  writeback_environment_writeback_out_agent_mon_bfm(writeback_environment_writeback_out_agent_bus);
  execute_in_monitor_bfm  execute_environment_execute_in_agent_mon_bfm(execute_environment_execute_in_agent_bus);
  execute_out_monitor_bfm  execute_environment_execute_out_agent_mon_bfm(execute_environment_execute_out_agent_bus);
  dmem_monitor_bfm  dmem_agent_mon_bfm(dmem_agent_bus);
  imem_monitor_bfm  imem_agent_mon_bfm(imem_agent_bus);
  dmem_driver_bfm  dmem_agent_drv_bfm(dmem_agent_bus);
  imem_driver_bfm  imem_agent_drv_bfm(imem_agent_bus);

  // pragma uvmf custom dut_instantiation begin
  // Instantiate the LC3 DUT
  LC3 dut (
    .clock(clk),
    .reset(rst),
    .complete_instr(complete_instr),
    .complete_data(complete_data),
    .Instr_dout(Instr_dout),
    .Data_dout(Data_dout),
    .instrmem_rd(instrmem_rd),
    .pc(pc),
    .Data_din(Data_din),
    .Data_addr(Data_addr),
    .Data_rd(Data_rd)
  );
  // pragma uvmf custom dut_instantiation end

  initial begin      // tbx vif_binding_block 
    import uvm_pkg::uvm_config_db;
    // The monitor_bfm and driver_bfm for each interface is placed into the uvm_config_db.
    // They are placed into the uvm_config_db using the string names defined in the parameters package.
    // The string names are passed to the agent configurations by test_top through the top level configuration.
    // They are retrieved by the agents configuration class for use by the agent.
    uvm_config_db #( virtual memaccess_in_monitor_bfm  )::set( null , UVMF_VIRTUAL_INTERFACES , memaccess_environment_memaccess_in_agent_BFM , memaccess_environment_memaccess_in_agent_mon_bfm ); 
    uvm_config_db #( virtual memaccess_out_monitor_bfm  )::set( null , UVMF_VIRTUAL_INTERFACES , memaccess_environment_memaccess_out_agent_BFM , memaccess_environment_memaccess_out_agent_mon_bfm ); 
    uvm_config_db #( virtual fetch_in_monitor_bfm  )::set( null , UVMF_VIRTUAL_INTERFACES , fetch_environment_fetch_in_agent_BFM , fetch_environment_fetch_in_agent_mon_bfm ); 
    uvm_config_db #( virtual fetch_out_monitor_bfm  )::set( null , UVMF_VIRTUAL_INTERFACES , fetch_environment_fetch_out_agent_BFM , fetch_environment_fetch_out_agent_mon_bfm ); 
    uvm_config_db #( virtual decode_in_monitor_bfm  )::set( null , UVMF_VIRTUAL_INTERFACES , decode_environment_decode_in_agent_BFM , decode_environment_decode_in_agent_mon_bfm ); 
    uvm_config_db #( virtual decode_out_monitor_bfm  )::set( null , UVMF_VIRTUAL_INTERFACES , decode_environment_decode_out_agent_BFM , decode_environment_decode_out_agent_mon_bfm ); 
    uvm_config_db #( virtual controller_in_monitor_bfm  )::set( null , UVMF_VIRTUAL_INTERFACES , controller_environment_controller_in_agent_BFM , controller_environment_controller_in_agent_mon_bfm ); 
    uvm_config_db #( virtual controller_out_monitor_bfm  )::set( null , UVMF_VIRTUAL_INTERFACES , controller_environment_controller_out_agent_BFM , controller_environment_controller_out_agent_mon_bfm ); 
    uvm_config_db #( virtual writeback_in_monitor_bfm  )::set( null , UVMF_VIRTUAL_INTERFACES , writeback_environment_writeback_in_agent_BFM , writeback_environment_writeback_in_agent_mon_bfm ); 
    uvm_config_db #( virtual writeback_out_monitor_bfm  )::set( null , UVMF_VIRTUAL_INTERFACES , writeback_environment_writeback_out_agent_BFM , writeback_environment_writeback_out_agent_mon_bfm ); 
    uvm_config_db #( virtual execute_in_monitor_bfm  )::set( null , UVMF_VIRTUAL_INTERFACES , execute_environment_execute_in_agent_BFM , execute_environment_execute_in_agent_mon_bfm ); 
    uvm_config_db #( virtual execute_out_monitor_bfm  )::set( null , UVMF_VIRTUAL_INTERFACES , execute_environment_execute_out_agent_BFM , execute_environment_execute_out_agent_mon_bfm ); 
    uvm_config_db #( virtual dmem_monitor_bfm  )::set( null , UVMF_VIRTUAL_INTERFACES , dmem_agent_BFM , dmem_agent_mon_bfm ); 
    uvm_config_db #( virtual imem_monitor_bfm  )::set( null , UVMF_VIRTUAL_INTERFACES , imem_agent_BFM , imem_agent_mon_bfm ); 
    uvm_config_db #( virtual dmem_driver_bfm  )::set( null , UVMF_VIRTUAL_INTERFACES , dmem_agent_BFM , dmem_agent_drv_bfm  );
    uvm_config_db #( virtual imem_driver_bfm  )::set( null , UVMF_VIRTUAL_INTERFACES , imem_agent_BFM , imem_agent_drv_bfm  );
  end

endmodule

// pragma uvmf custom external begin
// pragma uvmf custom external end
