#!/bin/bash
set -eo pipefail # Exit immediately if a command exits with a non-zero status and fail on pipe errors
# Description: Numpy is used by the gcloud CLI to speed up data transfer performance during 
#               Identity-Aware Proxy (IAP) tunneling (such as gcloud compute ssh or gcloud compute start-iap-tunnel).
# Note: "apt-get install python3-numpy" is not the same. It installs numpy into your system's OS Python (/usr/bin/python3), 
#       whereas your gcloud installation uses its own bundled Python (/usr/lib/google-cloud-sdk/platform/bundledpythonunix/bin/python3).
this_script=$(basename "${0}")
DATE_TIME_STR=$(date +'%Y-%m-%d_%H.%M.%S')
CURR_EXEC_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
#mkdir -p ${CURR_EXEC_DIR}/logs; exec > >(tee ${CURR_EXEC_DIR}/logs/${this_script}_${DATE_TIME_STR}.log) 2>&1
echo "⭐ ============ ${this_script}: ${DATE_TIME_STR} ============"
echo "💲 ./${this_script} $*"

"$(gcloud info --format='value(basic.python_location)')" -m pip install --upgrade pip
"$(gcloud info --format='value(basic.python_location)')" -m pip install numpy
"$(gcloud info --format='value(basic.python_location)')" -c "import numpy; print(numpy.__version__)"

echo "@@@@@@@@@@EEEE ${this_script} 👍 EEEE@@@@@@@@@@"
