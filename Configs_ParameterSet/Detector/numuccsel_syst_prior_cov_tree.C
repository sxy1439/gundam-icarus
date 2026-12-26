
#include "TFile.h"
#include "TTree.h"
#include "TObjString.h"

std::string DetKnobPrefix="detector";
//std::string VarName="mucosth";
std::string VarName="muonprimtrkp";

std::vector<std::string> GetDetSystknobs();

void numuccsel_syst_prior_cov_tree(std::string out_file){

  std::vector<std::string> DetSystKnobNames = GetDetSystknobs();

  const int NKnob = DetSystKnobNames.size();

  std::cout<<"nkobs : "<<NKnob<<std::endl;
 
  // Make the covariance matrix: ((0,1), (1,0))
  TFile *file = new TFile(out_file.c_str(),"RECREATE");
  file->cd();

  std::cout << "@@ Prefit error by covariance matrix" << std::endl;
  TMatrixTSym<double> det_cov(NKnob);
  for (int i = 0; i < NKnob; i++) {

    std::string this_knobname = DetSystKnobNames[i];

    double this_prefit_err = 1.0;

    std::cout << this_knobname << "\t" << this_prefit_err << std::endl;

    det_cov(i, i) = this_prefit_err*this_prefit_err;

  }
  det_cov.Write("det_cov");

  TObjArray det_param_names;
  for(const auto& name: DetSystKnobNames){
    det_param_names.Add( new TObjString(name.c_str()) );
    std::cout << "@@ Writing " << name << std::endl;
  }
  file->WriteObjectAny( &det_param_names, "TObjArray", "det_param_names" );

  TVectorD det_param_prior(NKnob);
  TVectorD det_param_lb(NKnob);
  TVectorD det_param_ub(NKnob);
  
  for(int i=0; i<NKnob; i++){
    det_param_prior[i] = 0.;
    det_param_lb[i] = -3.;
    det_param_ub[i] = +3.;
  }
  det_param_prior.Write("det_param_prior");
  det_param_lb.Write("det_param_lb");
  det_param_ub.Write("det_param_ub");

  file->Close();
}



std::vector<std::string> GetDetSystknobs(){
  return {
          Form("%s_cathodeBend", DetKnobPrefix.c_str()),
          Form("%s_cohNoise", DetKnobPrefix.c_str()),
          Form("%s_gain", DetKnobPrefix.c_str()),
          Form("%s_intNoise", DetKnobPrefix.c_str()),
          Form("%s_recomod", DetKnobPrefix.c_str()),
          Form("%s_wireGap", DetKnobPrefix.c_str()),
          Form("%s_LTcryo", DetKnobPrefix.c_str()),
          Form("%s_yznonunif", DetKnobPrefix.c_str()),
          /*
	  Form("%s_cathodeBend_%s", DetKnobPrefix.c_str(), VarName.c_str()),
	  Form("%s_cohNoise_%s", DetKnobPrefix.c_str(), VarName.c_str()),
	  Form("%s_gain_%s", DetKnobPrefix.c_str(), VarName.c_str()),
	  Form("%s_intNoise_%s", DetKnobPrefix.c_str(), VarName.c_str()),
	  Form("%s_recomod_%s", DetKnobPrefix.c_str(), VarName.c_str()),
	  Form("%s_wireGap_%s", DetKnobPrefix.c_str(), VarName.c_str()),
          Form("%s_LTcryo_%s", DetKnobPrefix.c_str(), VarName.c_str()),
          Form("%s_yznonunif_%s", DetKnobPrefix.c_str(), VarName.c_str()),
          */
  };
}
