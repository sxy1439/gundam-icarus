
// these are multisigma type knobs

// Instead of throwing random values, GENIE shifts a parameter by a fixed number of sigmas: +1σ, -1σ, etc.
// It’s a deterministic shift
// A single weight per sigma shift for each event (not multiple universes).
// Usually: one weight for +1σ, one for -1σ.

inline std::vector<std::string> GetGENIEMultisigmaKnobNames(){

  return {
"ZExpA1CCQE",
"ZExpA2CCQE",
"ZExpA3CCQE",
"ZExpA4CCQE",
//"ZExpPCA_multisigma_b1",
//"ZExpPCA_multisigma_b2",
//"ZExpPCA_multisigma_b3",
//"ZExpPCA_multisigma_b4",
"VecFFCCQEshape",    // new
"RPA_CCQE",
"CoulombCCQE",
"NormCCMEC",
"NormNCMEC",
"DecayAngMEC",     // new
"MaNCEL",
"EtaNCEL",
"MaCCRES",
"MvCCRES",
"MaNCRES",
"MvNCRES",
"NonRESBGvpCC1pi",
"NonRESBGvpCC2pi",
"NonRESBGvpNC1pi",
"NonRESBGvpNC2pi",   // could see untill here
"NonRESBGvnCC1pi",
"NonRESBGvnCC2pi",
"NonRESBGvnNC1pi",
"NonRESBGvnNC2pi",
"NonRESBGvbarpCC1pi",
"NonRESBGvbarpCC2pi",
"NonRESBGvbarpNC1pi",
"NonRESBGvbarpNC2pi",
"NonRESBGvbarnCC1pi",
"NonRESBGvbarnCC2pi",
"NonRESBGvbarnNC1pi",
"NonRESBGvbarnNC2pi",
"RDecBR1gamma",
"RDecBR1eta",
"NormCCCOH",
"NormNCCOH",
"AhtBY",
"BhtBY",
"CV1uBY",
"CV2uBY",
"MFP_pi",
"FrCEx_pi",
"FrInel_pi",
"FrAbs_pi",
"FrPiProd_pi",
"MFP_N",
"FrCEx_N",
"FrInel_N",
"FrAbs_N",
"FrPiProd_N",
"Theta_Delta2Npi",
//"ThetaDelta2NRad",
  };

}


// these are the multisim ones (need N univerese throws)
// simulates the effect of parameter uncertainty by randomly throwing values for the parameter
//according to its probability distribution (usually Gaussian).

// For each throw (i.e., each "universe"), GENIE reweights the event.
// A vector of N weights per variation, one for each universe.
// Building covariance matrices to propagate full uncertainties
//For each throw (i.e., each "universe"), GENIE reweights the event.



inline std::vector<std::string> GetGENIEDependentKnobNames(){   
  return {
    "ZExpAVariationResponse",
    "NCELVariationResponse",
    "CCRESVariationResponse",
    "NCRESVariationResponse",
    "DISBYVariationResponse",
    "FSI_pi_VariationResponse",
    "COHVariationResponse",
    "FSI_N_VariationResponse",
    "RPA_CCQE",
    "CoulombCCQE",
    "NormCCMEC",
    "NormNCMEC",
    "NonRESBGvpCC1pi",
    "NonRESBGvpCC2pi",
    "NonRESBGvpNC1pi",
    "NonRESBGvpNC2pi",
    "NonRESBGvnCC1pi",
    "NonRESBGvnCC2pi",
    "NonRESBGvnNC1pi",
    "NonRESBGvnNC2pi",
    "NonRESBGvbarpCC1pi",
    "NonRESBGvbarpCC2pi",
    "NonRESBGvbarpNC1pi",
    "NonRESBGvbarpNC2pi",
    "NonRESBGvbarnCC1pi",
    "NonRESBGvbarnCC2pi",
    "NonRESBGvbarnNC1pi",
    "NonRESBGvbarnNC2pi",
  }; 
}



inline std::vector<std::string> GetBNBFluxKnobNames(){
  return {
    "expskin_Flux",
    "horncurrent_Flux",
    "nucleoninexsec_Flux",
    "nucleonqexsec_Flux",
    "nucleontotxsec_Flux",
    "pioninexsec_Flux",
    "pionqexsec_Flux",
    "piontotxsec_Flux",
    "piplus_Flux",
    "piminus_Flux",
    "kplus_Flux",
    "kminus_Flux",
    "kzero_Flux",
  };
}


inline std::vector<std::string> GetNuMIHadProdFluxKnobNames(){
  return {
    "att",
    "mesinc",
    "nCpi",
    "nuAlFe",
    "nua",
    "others",
    "pCnu",
    "pCpi",
  };
}


inline std::vector<std::string> GetDetSystknobs(){
  return {
    "cv",
    "det_gainhigh",
    "det_gainlow",
    "det_recomod",
    //"det_scint", 
    "det_intNoisehigh",
    "det_intNoiselow",
    "det_cohNoisehigh",
    "det_cohNoiselow",
    //"det_LThigh",
    //"det_LTlow",
    "det_LT",
    "det_cathodeBend",
    "det_wireGap",
    "det_yznonunif",
  };
}

static const std::vector<std::pair<std::string,std::string>> kDetSystPairs = {
    {"det_gainhigh",     "det_gainlow"},
    {"det_intNoisehigh", "det_intNoiselow"},
    {"det_cohNoisehigh", "det_cohNoiselow"},
    {"det_LThigh",       "det_LTlow"}
  };



/*
inline std::vector<std::string> GetNuMIBeamlineFluxKnobNames(){ // read all these names from L159 for beam and L137 for statistical uncertainty (https://github.com/SBNSoftware/sbnana/blob/c3a6c32b3f42435dc1527c389b51f17bfa33bf21/sbnana/CAFAna/Systs/NuMIFluxSysts.cxx#L159)
  return {
    "stat",
    "beam_div",
    "beam_power",
    "beam_shift_y_minus",
    "beam_shift_y_plus",
    "beam_shift_x",
    "beam_spot",
    "horn1_x",
    "horn1_y",
    "horn_current_plus",
    "water_layer"
  };
}
*/


inline std::vector<std::string> GetNuMIBeamlineFluxKnobNames(){ 
  return {
    "Beam_shift_x_m1mm",
    "Beam_shift_x_p1mm",
    "Beam_shift_y_m1mm",
    "Beam_shift_y_p1mm",
    "Beam_spot_1_3mm",
    "Beam_spot_1_7mm",
    "Horn1_x_m3mm",
    "Horn1_x_p3mm",
    "Horn1_y_m3mm",
    "Horn1_y_p3mm",
    "Horn2_x_m3mm",
    "Horn2_x_p3mm",
    "Horn2_y_m3mm",
    "Horn2_y_p3mm",
    "Horn_m2kA",
    "Horn_p2kA",
    "Horns_0mm_water",
    "Horns_2mm_water",
    "Target_z_m7mm",
    "Target_z_p7mm"
  };
}

inline std::vector<std::string> GetNuMIBeamlineFluxKnobNamesPlot(){ 
  return {
    "Beam_shift_x_p1mm",
    "Beam_shift_y_p1mm",
    "Beam_spot_1_7mm",
    "Horn1_x_p3mm",
    "Horn1_y_p3mm",
    "Horn2_x_p3mm",
    "Horn2_y_p3mm",
    "Horn_p2kA",
    "Horns_2mm_water",
    "Target_z_p7mm"
  };
}


inline std::vector<std::string> GetNuMIPCAHadFluxKnobNames(){
  return {
    "pca_0",
    "pca_1",
    "pca_2",
    "pca_3",
    "pca_4",
    "pca_5",
    "pca_6",
    "pca_7",
    "pca_8",
    "pca_9",
    "pca_10",
    "pca_11",
    "pca_12",
    "pca_13",
    "pca_14",
  };
}

inline std::vector<std::string> GetNuMIPCAHadFluxKnobNames_pcswrongnamedV(){
  return {
    "pcs_0",
    "pcs_1",
    "pcs_2",
    "pcs_3",
    "pcs_4",
    "pcs_5",
    "pcs_6",
    "pcs_7",
    "pcs_8",
    "pcs_9",
    "pcs_10",
    "pcs_11",
    "pcs_12",
    "pcs_13",
    "pcs_14",
  };
}



inline std::vector<std::string> GetNuMIFluxSystknobs(){
  return {
    "cv",
    "allflux_0",
    "allflux_1",
    "allflux_2",
    "allflux_3",
    "allflux_4",
    "allflux_5",
    "allflux_6",
    "allflux_7",
    "allflux_8",
    "allflux_9",
  };
}

inline std::vector<std::string> GetNuMIG4SystknobNames(){
  return {
    "reinteractions_kplus_Geant4",
    "reinteractions_kminus_Geant4",
    "reinteractions_piplus_Geant4",
    "reinteractions_piminus_Geant4",
    "reinteractions_proton_Geant4",
    "reinteractions_neutron_Geant4",
  };
}





inline std::vector<std::string> GetGENIEMorphKnobNames(){
  return {
"VecFFCCQEshape",
"DecayAngMEC",
"Theta_Delta2Npi",
"ThetaDelta2NRad",
  };
}
  


