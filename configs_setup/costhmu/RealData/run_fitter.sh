
CONFIGNAME="config_Fitter_RealData_MuonCosth.yaml"

#elements="with2SB"

elements="with2SB_noG4_butwithhA2025rwght_onebin"

outfilename="output_files/fitter/same_true_reco_bin/test_muonCosth_fit_${elements}.root"
#outfilename="test_muonCosth_fit_${elements}_overflowbin_tests.root"

#gundamFitter -c ${CONFIGNAME} -o ${outfilename} -a
gundamFitter -c ${CONFIGNAME} -o ${outfilename}



