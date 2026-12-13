
CONFIGNAME="config_Fitter_FakeData_MuonP.yaml"

#elements="with2SB_asimov"
#elements="with2SB_asimov_statonly"
#elements="with2SB_asimov_totminusFlux"
#elements="with2SB_noRESinSignal"
elements="with2SB_IncreasedQEEvents1"

outfilename="output_files/fitter/same_true_reco_bin/test_muonP_fit_${elements}.root"
#outfilename="output_files/fitter/same_true_reco_bin/nofluxstddv_for_unconxsec/test_muonP_fit_${elements}.root"

#gundamFitter -c ${CONFIGNAME} -o ${outfilename} -a
gundamFitter -c ${CONFIGNAME} -o ${outfilename}


