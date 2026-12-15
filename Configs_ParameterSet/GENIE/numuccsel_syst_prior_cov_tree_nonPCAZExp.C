
#include "../genie_reweight_utils.h"

#include "TFile.h"
#include "TTree.h"
#include "TObjString.h"

void numuccsel_syst_prior_cov_tree_nonPCAZExp(std::string out_file, std::string syst_type){

  std::vector<std::string> GENIEMultisigmaKnobNames = GetGENIEMultisigmaKnobNames();
  //std::vector<std::string> genieMorphNames = GetGENIEMorphKnobNames();
  std::vector<std::string> FluxNuMIKnobNames = GetNuMIBeamlineFluxKnobNames();
  std::vector<std::string> PCAHadProdFluxNuMIKnobNames = GetNuMIPCAHadFluxKnobNames();

  
  std::vector<std::string> KnobNames;
  if(syst_type == "xsec") KnobNames.insert(KnobNames.end(), GENIEMultisigmaKnobNames.begin(), GENIEMultisigmaKnobNames.end());
  else if(syst_type == "flux"){
    KnobNames.insert(KnobNames.end(), FluxNuMIKnobNames.begin(), FluxNuMIKnobNames.end());
    KnobNames.insert(KnobNames.end(), PCAHadProdFluxNuMIKnobNames.begin(), PCAHadProdFluxNuMIKnobNames.end());
  } else {
    KnobNames.insert(KnobNames.end(), GENIEMultisigmaKnobNames.begin(), GENIEMultisigmaKnobNames.end());
    KnobNames.insert(KnobNames.end(), FluxNuMIKnobNames.begin(), FluxNuMIKnobNames.end());
    KnobNames.insert(KnobNames.end(), PCAHadProdFluxNuMIKnobNames.begin(), PCAHadProdFluxNuMIKnobNames.end());
  }
  const int NKnob = KnobNames.size();

  std::cout<<"nkobs : "<<NKnob<<std::endl;
 
  // Make the covariance matrix: ((0,1), (1,0))
  TFile *file = new TFile(out_file.c_str(),"RECREATE");
  file->cd();

  std::cout << "@@ Prefit error by covariance matrix" << std::endl;
  TMatrixTSym<double> xsec_cov(NKnob);
  for (int i = 0; i < NKnob; i++) {

    std::string this_knobname = KnobNames[i];

    double this_prefit_err = 1.0;

    if(syst_type != "flux"){
      if(i<GENIEMultisigmaKnobNames.size()){
	this_prefit_err = 1.0;
      } else{
	this_prefit_err = 1.0;
      }
    }

    std::cout << this_knobname << "\t" << this_prefit_err << std::endl;

    xsec_cov(i, i) = this_prefit_err*this_prefit_err;

  }

  // Z-exp
  double ZExpCorr[4][4];
  if(syst_type != "flux"){
    ZExpCorr[0][0] = 1.000000;
    ZExpCorr[0][1] = 0.350000;
    ZExpCorr[0][2] = -0.678000;
    ZExpCorr[0][3] = 0.611000;
    ZExpCorr[1][0] = 0.350000;
    ZExpCorr[1][1] = 1.000000;
    ZExpCorr[1][2] = -0.898000;
    ZExpCorr[1][3] = 0.367000;
    ZExpCorr[2][0] = -0.678000;
    ZExpCorr[2][1] = -0.898000;
    ZExpCorr[2][2] = 1.000000;
    ZExpCorr[2][3] = -0.685000;
    ZExpCorr[3][0] = 0.611000;
    ZExpCorr[3][1] = 0.367000;
    ZExpCorr[3][2] = -0.685000;
    ZExpCorr[3][3] = 1.000000;
    for (int i = 0; i < 4; i++) {
      for (int j = 0; j < 4; j++) {
	xsec_cov(i,j) = ZExpCorr[i][j];
      }
    }
  }

  xsec_cov.Write("xsec_cov");

  TObjArray xsec_param_names;
  /*
  for(const auto& name: genieMultisigmaNames){
    xsec_param_names.Add( new TObjString(name.c_str()) );
    std::cout << "@@ Writting " << name << std::endl;
  }
  for(const auto& name: genieMorphNames){
    xsec_param_names.Add( new TObjString(name.c_str()) );
    std::cout << "@@ Writting " << name << std::endl;
  }
  */
  for(const auto& name: KnobNames){
    xsec_param_names.Add( new TObjString(name.c_str()) );
    std::cout << "@@ Writting " << name << std::endl;
  }
  file->WriteObjectAny( &xsec_param_names, "TObjArray", "xsec_param_names" );

  TVectorD xsec_param_prior(NKnob);
  TVectorD xsec_param_lb(NKnob);
  TVectorD xsec_param_ub(NKnob);
  /*
  for(int i=0; i<NKnob; i++){
    if(i<genieMultisigmaNames.size()){
      xsec_param_prior[i] = 0.;
      xsec_param_lb[i] = -3.;
      xsec_param_ub[i] = +3.;
    }
    else if(i==genieMultisigmaNames.size()){   // this seems to be the prior for first geniemorph knob (i.e., VecFFCCQEshape)
      xsec_param_prior[i] = 0.005;
      xsec_param_lb[i] = -3;
      xsec_param_ub[i] = 3.;
    }
    else{
      xsec_param_prior[i] = 0.;
      xsec_param_lb[i] = -3;
      xsec_param_ub[i] = 3.;
    }
  }
  */

/*  
  for(int i=0; i<NKnob; i++){
    xsec_param_prior[i] = 0.;
    xsec_param_lb[i] = -3.;
    xsec_param_ub[i] = +3.;
  }
*/

  for(int i=0; i<NKnob; i++){
    if(KnobNames[i] == "Theta_Delta2Npi" || KnobNames[i] == "ThetaDelta2NRad" || KnobNames[i] == "DecayAngMEC" || KnobNames[i] == "VecFFCCQEshape"){
      xsec_param_prior[i] = 0.;
      xsec_param_lb[i] = -3.;
      xsec_param_ub[i] = +3.;
    } else {
    xsec_param_prior[i] = 0.;
    xsec_param_lb[i] = -3.;
    xsec_param_ub[i] = +3.;
    }
  }
  xsec_param_prior.Write("xsec_param_prior");
  xsec_param_lb.Write("xsec_param_lb");
  xsec_param_ub.Write("xsec_param_ub");

  file->Close();
}

