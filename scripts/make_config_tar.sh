#!/bin/bash

set -e

GUNDAM_PARENT=/exp/icarus/app/users/PRoy/Jack_gundam/gundam-icarus
OUTPUT_DIR=${GUNDAM_PARENT}/GUNDAM-1.9.X

echo "@@ Creating ${OUTPUT_DIR}/local_config.tar"

cd "${GUNDAM_PARENT}"

tar -czf "${OUTPUT_DIR}/local_config.tar" \
  configs/Fitterconfig_2D_sideband.yaml \
  configs/Fitterconfig_2D_sideband_grid.yaml \
  configs/config_ToyFitter_2D_sideband.yaml \
  configs/binnings \
  configs/Configs_FitSampleSet \
  configs/Configs_ParameterSet \
  configs/Configs_PlotGenerator \
  configs/Configs_DataSetList \
  configs/Configs_Minimizer \
  configs/Configs_ParameterSetList \
  work

echo "@@ Configuration tarball created successfully"
