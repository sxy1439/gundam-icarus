#!/bin/bash

# Parse arguments.

gridWD=$(pwd)

#export GUNDAM_DIR="${gridWD}"
#export GUNDAM_CONFIG_DIR="${GUNDAM_DIR}/configs"
#export INSTALL_DIR="${GUNDAM_DIR}/Install"

OutputDest=""
gundamTar=""
configTar=""
configPath=""
OFFSET=0

while [ $# -gt 0 ]; do
  case "$1" in

    # Output base directory
    --dest )
      if [ $# -gt 1 ]; then
        OutputDest=$2
        shift
      fi
      ;;

    # 
    --gundamTar )
      if [ $# -gt 1 ]; then
        gundamTar=$2
        shift
      fi
      ;;

    # 
    --configTar )
      if [ $# -gt 1 ]; then
        configTar=$2
        shift
      fi
      ;;

    #
    --configPath )
      if [ $# -gt 1 ]; then
        configPath=$2
        shift
      fi
      ;;

    #
    --offset )
      if [ $# -gt 1 ]; then
        OFFSET=$2
        shift
      fi
      ;;

    # Other.
    * )
      echo "Unknown option $1"
      exit 1
  esac
  shift
done

# --------------- argument parsing finished

#nProcess=$PROCESS
nProcess=$((PROCESS + OFFSET))
echo "@@ nProcess: "${nProcess}
echo "@@ cluster and process: ${CLUSTER}.${PROCESS}"
JOBSUBJOBID_array=(${JOBSUBJOBID//@/ })
echo ${JOBSUBJOBID_array[0]}
Schedd=${JOBSUBJOBID_array[1]}
echo "@@ Schedd: ${Schedd}"

echo "@@ pwd"
pwd

echo "@@ ls -alh"
ls -alh

# Base directory

gridWD=`pwd`

# spack

. /cvmfs/larsoft.opensciencegrid.org/spack-v0.22.0-fermi/setup-env.sh

## hljl7gy root@6.28.12%gcc@12.2.0 arch=linux-almalinux9-x86_64_v3
spack load /hljl7gy

spack load gcc@12.2.0

## b2vqwgc ifdhc@2.8.0%gcc@12.2.0 arch=linux-almalinux9-x86_64_v3
spack load /b2vqwgc

spack load xrootd@5.6.9%gcc@12.2.0

# gundam

cd ${gridWD}

export GUNDAM_DIR="$PWD"
export GUNDAM_CONFIG_DIR="${GUNDAM_DIR}/configs"
export INSTALL_DIR="$GUNDAM_DIR/Install/"

#echo "@@ Copying ${gundamTar}"
#ifdh cp ${gundamTar} ${GUNDAM_DIR}/local_gundam.tar
#echo "@@ Untar"
#cd ${CustomProductBaseDir}
#tar xf local_gundam.tar

echo "@@ Copying ${gundamTar}"
ifdh cp "${gundamTar}" "${GUNDAM_DIR}/local_gundam.tar" || exit 1

echo "@@ Extracting GUNDAM tarball"
cd "${GUNDAM_DIR}" || exit 1
tar -xzf local_gundam.tar || exit 1

export GUNDAM_TREE_DIR=root://fndcadoor.fnal.gov:1094/pnfs/fnal.gov/usr/icarus/scratch/users/promitar/gundam/grid_inputs

export CMAKE_PREFIX_PATH=$CMAKE_PREFIX_PATH:${INSTALL_DIR}/yaml-cpp/
export CMAKE_PREFIX_PATH=$CMAKE_PREFIX_PATH:${INSTALL_DIR}/json/
export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:${INSTALL_DIR}/yaml-cpp/lib64/
export LIBRARY_PATH=$LIBRARY_PATH:${INSTALL_DIR}/yaml-cpp/lib64/

export PATH="$INSTALL_DIR/gundam/bin:$PATH"
export LD_LIBRARY_PATH="$INSTALL_DIR/gundam/lib:$LD_LIBRARY_PATH"

# config

cd ${gridWD}

#echo "@@ Copying ${configTar}"
#ifdh cp ${configTar} ${GUNDAM_DIR}/local_config.tar
#echo "@@ Untar"
#tar xf local_config.tar

echo "@@ Copying ${configTar}"
ifdh cp "${configTar}" "${GUNDAM_DIR}/local_config.tar" || exit 1

echo "@@ Extracting configuration tarball"
cd "${GUNDAM_DIR}" || exit 1
tar -xzf local_config.tar || exit 1

# ============================================================
# Copy ROOT input files
# ============================================================

INPUTDIR=/pnfs/icarus/scratch/users/promitar/gundam/grid_inputs

MCFILE=Withcorrectangularvar_Recent_wdetupd_2M_LowlevelVar_Npi0_Tree_wDetVar_w_nusyst_MC_sliceTruth_noG4.root
OFFFILE=CorrectExtraVar_SplitCorrPrescaledTree_off_lowlevel.root
ROCKFILE=CorrectExtraVar_SplitCorrFull200kTree_rock_lowlevel.root
DATAFILE=Unblind_OnBeam_lowlevel.root

echo "@@ Copying ROOT input files"

for file in "$MCFILE" "$OFFFILE" "$ROCKFILE" "$DATAFILE"
do
    echo "@@ Copying ${file}"

    ifdh cp "${INPUTDIR}/${file}" \
      "${GUNDAM_DIR}/${file}" || exit 1

    if [ ! -s "${GUNDAM_DIR}/${file}" ]; then
        echo "@@ ERROR: Missing or empty file ${file}"
        exit 1
    fi
done

# ============================================================
# Output and configuration
# ============================================================

OutputFileName=output_data_${nProcess}.root
OutputFilePath="${gridWD}/${OutputFileName}"

ConfigFile="${GUNDAM_CONFIG_DIR}/${configPath}"

echo "@@ ConfigFile: ${ConfigFile}"
ls -lh "${ConfigFile}" || exit 1

echo "@@ GUNDAM_CONFIG_DIR: ${GUNDAM_CONFIG_DIR}"

# ============================================================
# Check required configuration files
# ============================================================

echo "@@ Checking required config files"

ls -lh \
  "${GUNDAM_CONFIG_DIR}/Configs_Minimizer/default_minimizer.yaml" \
  "${GUNDAM_CONFIG_DIR}/Configs_ParameterSetList/parameterSetList_2D_cosmup_sideband.yaml" \
  "${GUNDAM_CONFIG_DIR}/Configs_FitSampleSet/fitSamples_2Dcostheta_mup_sideband.yaml" \
  "${GUNDAM_CONFIG_DIR}/Configs_DataSetList/Newinput_trees_data_MC_grid.yaml" \
  || exit 1

# ============================================================
# Check copied ROOT files
# ============================================================

echo "@@ Checking copied ROOT input files"

ls -lh \
  "${GUNDAM_DIR}/${MCFILE}" \
  "${GUNDAM_DIR}/${OFFFILE}" \
  "${GUNDAM_DIR}/${ROCKFILE}" \
  "${GUNDAM_DIR}/${DATAFILE}" \
  || exit 1

# run gundam
#echo "@@ Running gundamFitter"

#gundamFitter -c "${ConfigFile}" \
#-o ${OutputFilePath} \
#--toy ${nProcess} | tee log.log

#cat log.log
echo "@@ Running gundamFitter"

gundamFitter \
  -c "${ConfigFile}" \
  -o "${OutputFilePath}" \
  2>&1 | tee log.log

FitExitCode=${PIPESTATUS[0]}

echo "@@ gundamFitter exit code: ${FitExitCode}"

if [ "${FitExitCode}" -ne 0 ]; then
  echo "@@ ERROR: gundamFitter failed"
  exit "${FitExitCode}"
fi

if [ ! -f "${OutputFilePath}" ]; then
  echo "@@ ERROR: expected output file was not created: ${OutputFilePath}"
  ls -alh "${gridWD}"
  exit 1
fi

echo "@@ Output file was created"
ls -lh "${OutputFilePath}"

# Transferring output

echo "@@ OutputDest : "${OutputDest}
echo "@@ ifdh  mkdir_p "${OutputDest}
ifdh mkdir_p ${OutputDest}

Trial=0
while [ "$Trial" -lt 10 ]; do
  echo "@@ Copying the output file; Trail: ${Trial}"
  ifdh cp "${OutputFilePath}" "${OutputDest}/${OutputFileName}"
  CopyExitCode=$?
  if [ "$CopyExitCode" -ne 0 ]; then
    echo "@@ Failed with code: "${CopyExitCode}
    echo "@@ Trying again"
    Trial=$((Trial + 1))
    sleep 10
  else
    echo "@@ Success with code: "${CopyExitCode}
    break
  fi
done

if [ "${CopyExitCode}" -ne 0 ]; then
  echo "@@ ERROR: failed to copy output after 10 attempts"
  exit "${CopyExitCode}"
fi
