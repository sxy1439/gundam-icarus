
#include "../genie_reweight_utils.h"

#include "TFile.h"
#include "TTree.h"
#include "TObjString.h"

void numuccsel_syst_prior_cov_tree(std::string out_file){

  std::vector<std::string> FluxNuMIKnobNames = GetNuMIBeamlineFluxKnobNamesPlot();
  std::vector<std::string> PCAHadProdFluxNuMIKnobNames = GetNuMIPCAHadFluxKnobNames();

  
  std::vector<std::string> KnobNames;
  KnobNames.insert(KnobNames.end(), FluxNuMIKnobNames.begin(), FluxNuMIKnobNames.end());
  KnobNames.insert(KnobNames.end(), PCAHadProdFluxNuMIKnobNames.begin(), PCAHadProdFluxNuMIKnobNames.end());
 
  const int NKnob = KnobNames.size();

  std::cout<<"nkobs : "<<NKnob<<std::endl;
 
  // Make the covariance matrix: ((0,1), (1,0))
  TFile *file = new TFile(out_file.c_str(),"RECREATE");
  file->cd();

  std::cout << "@@ Prefit error by covariance matrix" << std::endl;
  TMatrixTSym<double> flux_cov(NKnob);
  for (int i = 0; i < NKnob; i++) {

    std::string this_knobname = KnobNames[i];

    double this_prefit_err = 1.0;

    std::cout << this_knobname << "\t" << this_prefit_err << std::endl;

    flux_cov(i, i) = this_prefit_err*this_prefit_err;

  }
  flux_cov.Write("flux_cov");

  TObjArray flux_param_names;
  for(const auto& name: KnobNames){
    flux_param_names.Add( new TObjString(name.c_str()) );
    std::cout << "@@ Writing " << name << std::endl;
  }
  file->WriteObjectAny( &flux_param_names, "TObjArray", "flux_param_names" );

  TVectorD flux_param_prior(NKnob);
  TVectorD flux_param_lb(NKnob);
  TVectorD flux_param_ub(NKnob);
  
  for(int i=0; i<NKnob; i++){
    flux_param_prior[i] = 0.;
    flux_param_lb[i] = -3.;
    flux_param_ub[i] = +3.;
  }
  flux_param_prior.Write("flux_param_prior");
  flux_param_lb.Write("flux_param_lb");
  flux_param_ub.Write("flux_param_ub");

  file->Close();
}

