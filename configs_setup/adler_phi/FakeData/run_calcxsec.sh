
CONFIGNAME="config_CalcXSec_FakeData_AdlerPhi.yaml"
ntoys=100000

elements="with2SB_asimov"
#elements="with2SB_asimov_statonly"

inputfitterfilename="test_adlerPhi_fit_${elements}.root"
inputfitter="output_files/fitter/same_true_reco_bin/${inputfitterfilename}"

#outfilename="test_adlerPhi_xsec_bfforclosure_${elements}.root"
outfilename="test_adlerPhi_xsec_${elements}.root"

#outxsecfile="output_files/xsec/use_bf_for_closure/same_true_reco_bin/${outfilename}"
outxsecfile="output_files/xsec/same_true_reco_bin/${outfilename}"


#gundamCalcXsec -c ${CONFIGNAME} -f ${inputfitter} -o ${outxsecfile} -n ${ntoys} --use-bf-as-xsec
gundamCalcXsec -c ${CONFIGNAME} -f ${inputfitter} -o ${outxsecfile} -n ${ntoys}





