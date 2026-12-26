
CONFIGNAME="config_ToyGenerator_RealData_MuonPionCosth.yaml"
ntoys=100000


elements="with2SB"

inputfitter="output_files/fitter/same_true_reco_bin/test_muonpionCosth_fit_${elements}.root"
fitmodes=("prefit" "postfit")


len=${#fitmodes[@]}

for ((i=0; i<len; i++))
do
  echo "-- running toy gen --"
  fitype=${fitmodes[${i}]}
  echo "this is "${fitype}
  echo "Fitter input : "${inputfitter}

  outfilename="output_files/toy_gen/${fitype}/same_true_reco_bin/test_muonpionCosth_toygen_${fitype}_${elements}.root"

  if [[ $i -eq 0 ]]; then
	  gundamToyGenerator -c ${CONFIGNAME} -f ${inputfitter} -o ${outfilename} -s 1 -t 8 --use-prefit -n ${ntoys}
  else 
	  gundamToyGenerator -c ${CONFIGNAME} -f ${inputfitter} -o ${outfilename} -s 1 -t 8 --use-bf -n ${ntoys}
  fi

  echo " -- done with the toy fitter -- "

done





