
CONFIGNAME="config_Fitter_RealData_PionCosth.yaml"

elements="with2SB"

outfilename="output_files/fitter/same_true_reco_bin/test_pionCosth_fit_${elements}.root"

#gundamFitter -c ${CONFIGNAME} -o ${outfilename} -a
gundamFitter -c ${CONFIGNAME} -o ${outfilename}



