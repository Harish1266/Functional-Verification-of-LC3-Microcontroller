make clean
rm -rf transcripts
rm -rf ./.ucdb
mkdir transcripts

make cli TEST_NAME=alu_test TEST_SEED=193456 UVMF_SIM_FLAGS="-uvm_set_verbosity=,UVM_LOW -enable_trlog -use_vis_uvm" \
2>&1 | tee run.log
cp run.log transcripts/alu_transcript

make run_cli TEST_NAME=mem_test TEST_SEED=193457 UVMF_SIM_FLAGS="-uvm_set_verbosity=,UVM_LOW -enable_trlog -use_vis_uvm" \
2>&1 | tee run.log
cp run.log transcripts/mem_transcript

make run_cli TEST_NAME=control_test TEST_SEED=193458 UVMF_SIM_FLAGS="-uvm_set_verbosity=,UVM_LOW -enable_trlog -use_vis_uvm" \
2>&1 | tee run.log
cp run.log transcripts/ctrl_transcript

xml2ucdb -format Excel ./lc3_test_plan.xml ./lc3_test_plan.ucdb
vcover merge -stats=none -strip 0 -totals sim_and_testplan_merged.ucdb ./*.ucdb
visualizer -viewcov ./sim_and_testplan_merged.ucdb