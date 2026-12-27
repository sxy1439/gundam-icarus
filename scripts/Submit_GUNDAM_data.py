import os

#############################

DoSUBMIT = True

#############################


# base dir
PNFS_GUNDAM_BaseDir = '/pnfs/icarus/scratch/users/promitar/gundam'
OutputBaseDir = f'{PNFS_GUNDAM_BaseDir}/grid_outputs'

# tars
TarBaseDir = f'{PNFS_GUNDAM_BaseDir}/tars'
gundam_Tar = f'{TarBaseDir}/local_gundam.tar'
config_Tar = f'{TarBaseDir}/local_config_2D_dec_v3.tar'

# number of toys
NToys = 1

# Fitting variable
#FitVariableName = 'MuonMom'
#FitVariableName = 'MuonCos'
#FitVariableName = 'Pi0Mom'
FitVariableName = 'MuMom' #cosnumi' #MuMom' #'MuMom' #cosnumi'

# fit config yaml path
#ConfigFileRelPath = f'config_DataFitter_{FitVariableName}.yaml'
ConfigFileRelPath = 'Fitterconfig_2D_sideband_grid.yaml' #Fitterconfig_2D_allcomp.yaml'
# output

#OutputDest = f'{OutputBaseDir}/DataFit/{FitVariableName}_NuSystematics__unblinding_0p5M200k_1k_ano_consvbin'
OutputDest = f'{OutputBaseDir}/DataFit/MuMomCosTheta_2D_unblinding_binopt_dec_correct'
# submission command

MemReq = '4GB'

jobsub_cmd = f'''jobsub_submit \\
-G icarus \\
--role=Analysis \\
--resource-provides="usage_model=DEDICATED,OPPORTUNISTIC" \\
--lines '+FERMIHTC_AutoRelease=True' --lines '+FERMIHTC_GraceMemory=1000' --lines '+FERMIHTC_GraceLifetime=3600' \\
--disk 20GB \\
--memory {MemReq} \\
--expected-lifetime 4h \\
-N {NToys} \\
"file://$(pwd)/grid_executable_data_unblinding.sh" \\
--dest {OutputDest} \\
--gundamTar {gundam_Tar} \\
--configTar {config_Tar} \\
--configPath {ConfigFileRelPath}
'''

print(jobsub_cmd)

if DoSUBMIT:
  os.system(jobsub_cmd)
