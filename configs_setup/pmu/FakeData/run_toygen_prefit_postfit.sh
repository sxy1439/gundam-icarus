
CONFIGNAME="config_ToyGenerator_FakeData_MuonP.yaml"
ntoys=100000


#elements="with2SB_asimov"
#elements="with2SB_noRESinSignal"
elements="with2SB_DetLTCryoSystFD_withSBspecificDB"

inputfitter="output_files/fitter/same_true_reco_bin/test_muonP_fit_${elements}.root"
fitmodes=("prefit" "postfit")


len=${#fitmodes[@]}

for ((i=0; i<len; i++))
do
  echo "-- running toy gen --"
  fitype=${fitmodes[${i}]}
  echo "this is "${fitype}
  echo "Fitter input : "${inputfitter}

  outfilename="output_files/toy_gen/${fitype}/same_true_reco_bin/test_muonP_toygen_${fitype}_${elements}.root"

  if [[ $i -eq 0 ]]; then
	  #gundamToyGenerator -c ${CONFIGNAME} -f ${inputfitter} -o ${outfilename} -s 1 -t 8 --use-prefit --use-data-entry Asimov -n ${ntoys} 
	  gundamToyGenerator -c ${CONFIGNAME} -f ${inputfitter} -o ${outfilename} -s 1 -t 8 --use-prefit -n ${ntoys}
  else 
	  #gundamToyGenerator -c ${CONFIGNAME} -f ${inputfitter} -o ${outfilename} -s 1 -t 8 --use-bf --use-data-entry Asimov -n ${ntoys}
	  gundamToyGenerator -c ${CONFIGNAME} -f ${inputfitter} -o ${outfilename} -s 1 -t 8 --use-bf -n ${ntoys}
  fi

  echo " -- done with the toy fitter -- "

done


	  
#gundamToyGenerator -c config_ToyGenerator_FakeData_MuonP.yaml -f output_files/fitter/test_muonP_fit_withBothSB_asimov.root -o output_files/toy_gen/prefit/test_muonP_toygen_prefit_withBothSB_asimov.root -s 1 -t 8 --use-prefit --use-data-entry Asimov -n 1000

#gundamToyGenerator -c config_ToyGenerator_FakeData_MuonP.yaml -f output_files/fitter/test_muonP_fit_withBothSB_asimov.root -o output_files/toy_gen/postfit/test_muonP_toygen_postfit_withBothSB_asimov.root -s 1 -t 8 --use-bf --use-data-entry Asimov -n 1000





