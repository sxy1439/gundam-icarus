import os

DetKnobPrefix="detector_"

#VarName="_mucosth"
VarName="_muonprimtrkp"
NuMIDetKnobNames = "NuMIDetKnobNames" + VarName

NuMIDetKnobNames = [
DetKnobPrefix + "cathodeBend" + VarName,
DetKnobPrefix + "cohNoise" + VarName,
DetKnobPrefix + "gain" + VarName,
DetKnobPrefix + "intNoise" + VarName,
DetKnobPrefix + "recomod" + VarName,
DetKnobPrefix + "wireGap" + VarName,
DetKnobPrefix + "LT" + VarName,
]



