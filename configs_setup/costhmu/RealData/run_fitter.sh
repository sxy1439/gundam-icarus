
CONFIGNAME="config_Fitter_RealData_MuonCosth.yaml"

elements="with2SB"

outfilename="output_files/fitter/same_true_reco_bin/test_muonCosth_fit_${elements}.root"
#outfilename="test_muonCosth_fit_${elements}_overflowbin_tests.root"

#gundamFitter -c ${CONFIGNAME} -o ${outfilename} -a
gundamFitter -c ${CONFIGNAME} -o ${outfilename}



