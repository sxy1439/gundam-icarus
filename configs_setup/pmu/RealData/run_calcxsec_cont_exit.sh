
CONFIGNAME="config_CalcXSec_RealData_MuonP.yaml"
ntoys=10000

#elements="with2SB"
elements="with2SB_contained"

inputfitterfilename="test_muonP_fit_${elements}.root"
inputfitter="output_files/fitter/same_true_reco_bin/${inputfitterfilename}"

#outfilename="test_muonP_xsec_bfforclosure_${elements}.root"
outfilename="test_muonP_xsec_${elements}.root"

#outxsecfile="output_files/xsec/use_bf_for_closure/same_true_reco_bin/${outfilename}"
outxsecfile="output_files/xsec/same_true_reco_bin/${outfilename}"


#gundamCalcXsec -c ${CONFIGNAME} -f ${inputfitter} -o ${outxsecfile} -n ${ntoys} --use-bf-as-xsec
gundamCalcXsec -c ${CONFIGNAME} -f ${inputfitter} -o ${outxsecfile} -n ${ntoys}





