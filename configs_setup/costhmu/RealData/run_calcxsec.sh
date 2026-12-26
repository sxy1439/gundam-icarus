
CONFIGNAME="config_CalcXSec_RealData_MuonCosth.yaml"
ntoys=100000

elements="with2SB"

inputfitterfilename="test_muonCosth_fit_${elements}.root"
inputfitter="output_files/fitter/same_true_reco_bin/${inputfitterfilename}"

#outfilename="test_muonCosth_xsec_bfforclosure_${elements}.root"
outfilename="test_muonCosth_xsec_${elements}.root"

#outxsecfile="output_files/xsec/use_bf_for_closure/same_true_reco_bin/${outfilename}"
outxsecfile="output_files/xsec/same_true_reco_bin/${outfilename}"


#gundamCalcXsec -c ${CONFIGNAME} -f ${inputfitter} -o ${outxsecfile} -n ${ntoys} --use-bf-as-xsec
gundamCalcXsec -c ${CONFIGNAME} -f ${inputfitter} -o ${outxsecfile} -n ${ntoys}





