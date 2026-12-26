
CONFIGNAME="config_Fitter_FakeData_MuonPionCosth.yaml"

elements="with2SB_asimov"
#elements="with2SB_asimov_statonly"

outfilename="output_files/fitter/same_true_reco_bin/test_muonpionCosth_fit_${elements}.root"

gundamFitter -c ${CONFIGNAME} -o ${outfilename} -a
#gundamFitter -c ${CONFIGNAME} -o ${outfilename}


