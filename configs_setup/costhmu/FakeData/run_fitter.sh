
CONFIGNAME="config_Fitter_FakeData_MuonCosth.yaml"

elements="with2SB_asimov"
#elements="with2SB_asimov_statonly"
#elements="with2SB_asimov_totminusFlux"
#elements="with2SB_DecreasedRESEvents"

outfilename="output_files/fitter/same_true_reco_bin/test_muonCosth_fit_${elements}.root"

gundamFitter -c ${CONFIGNAME} -o ${outfilename} -a
#gundamFitter -c ${CONFIGNAME} -o ${outfilename}


