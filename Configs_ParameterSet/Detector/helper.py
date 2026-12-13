import os
import knoblist

knobNames = knoblist.NuMIDetKnobNames

for name in knobNames:

  IsEnabled = 'true'

  output = '''- parameterName: "%s"
  isEnabled: %s
  dialSetDefinitions:
    - dialType: Spline
      minimumSplineResponse: 0
      dialLeafName: "%s"
      applyCondition: "[IsData]==0"
'''%(name, IsEnabled, name)
  print(output)
