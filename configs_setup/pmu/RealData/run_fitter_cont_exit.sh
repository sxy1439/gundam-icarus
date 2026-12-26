
CONFIGNAME="config_Fitter_RealData_MuonP_Contained.yaml"
#CONFIGNAME="config_Fitter_RealData_MuonP_Exiting.yaml"


#elements="with2SB"
elements="with2SB_contained"
#elements="test_withdetgain_graph_with2SB"

outfilename="output_files/fitter/same_true_reco_bin/test_muonP_fit_${elements}.root"

#gundamFitter -c ${CONFIGNAME} -o ${outfilename} -a
gundamFitter -c ${CONFIGNAME} -o ${outfilename}



