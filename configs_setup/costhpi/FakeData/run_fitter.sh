
CONFIGNAME="config_Fitter_FakeData_PionCosth.yaml"

elements="with2SB_asimov"
#elements="with2SB_asimov_statonly"

outfilename="output_files/fitter/same_true_reco_bin/test_pionCosth_fit_${elements}.root"

gundamFitter -c ${CONFIGNAME} -o ${outfilename} -a
#gundamFitter -c ${CONFIGNAME} -o ${outfilename}


