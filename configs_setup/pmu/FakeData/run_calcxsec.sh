
CONFIGNAME="config_CalcXSec_FakeData_MuonP.yaml"
ntoys=100000

elements="with2SB_asimov"
#elements="with2SB_asimov_statonly"
#elements="with2SB_asimov_totminusG4"
#elements="with2SB_noRESinSignal"
#elements="with2SB_LowQ2SuppressionFD"

inputfitterfilename="test_muonP_fit_${elements}.root"
#inputfitter="output_files/fitter/same_true_reco_bin/${inputfitterfilename}"
inputfitter="output_files/fitter/same_true_reco_bin/nofluxstddv_for_unconxsec/${inputfitterfilename}"

#outfilename="test_muonP_xsec_bfforclosure_${elements}.root"
outfilename="test_muonP_xsec_${elements}_newsetting.root"

#outxsecfile="output_files/xsec/use_bf_for_closure/same_true_reco_bin/${outfilename}"
#outxsecfile="output_files/xsec/same_true_reco_bin/${outfilename}"
outxsecfile="output_files/xsec/same_true_reco_bin/nofluxstddv_for_unconxsec/${outfilename}"


#gundamCalcXsec -c ${CONFIGNAME} -f ${inputfitter} -o ${outxsecfile} -n ${ntoys} --use-bf-as-xsec
#gundamCalcXsec -c ${CONFIGNAME} -f ${inputfitter} -o ${outxsecfile} -n ${ntoys}

gundamCalcXsec -c ${CONFIGNAME} -f ${inputfitter} -o ${outxsecfile} -n ${ntoys} --TurnRecoOnlyOff

#gundamCalcXsec -c config_CalcXSec_FakeData_MuonP.yaml -f output_files/fitter/test_muonP_fit_withBothSB_asimov.root -o output_files/xsec/use_bf_for_closure/test_muonP_xsec_bfforclosure_withBothSB_asimov.root -n 1000 --use-bf-as-xsec



