#!/bin/bash
# re-upload rsfMRI data for MCMA0000000_135930_MRI01 after first failure 
# upload ID for the previous failed upload
uploadID=1193
cd /data/cbigr/bin/mri || exit 1
set -o pipefail

LOG="/data/cbigr/bin/mri/tools/MCMA/imaging_upload_EXISTING_UPLOAD_ID_$(date +%Y%m%d_%H%M%S).log.txt"

perl uploadNeuroDB/imaging_upload_file.pl \
  -profile prod \
  -upload_id "$uploadID" \
  /data/incoming/MCMA0000000_135930_MRI01.zip \
  -verbose 2>&1 | tee "$LOG"


## final run 
cd /data/cbigr/bin/mri || exit 1
./python/scripts/run_dicom_archive_loader.py \
  -p database_config.py \
  -u "$uploadID" \
  -v  >> /data/cbigr/bin/mri/tools/MCMA/imaging_upload_EXISTING_UPLOAD_ID_$(date +%Y%m%d_%H%M%S).log.txt