
CONFIGNAME="config_Fitter_RealData_MuonP.yaml"

elements="with2SB_addedyzG4both_hA2025rwght"
#elements="test_withdetgain_graph_with2SB"

outfilename="output_files/fitter/same_true_reco_bin/test_muonP_fit_${elements}.root"

#gundamFitter -c ${CONFIGNAME} -o ${outfilename} -a
gundamFitter -c ${CONFIGNAME} -o ${outfilename}



