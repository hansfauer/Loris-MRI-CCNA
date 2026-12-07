#!/bin/bash

LOG="/data/cbigr/bin/mri/tools/MCMA/imaging_upload_EXISTING_UPLOAD_ID_$(date +%Y%m%d_%H%M%S).log.txt"


printf '%s N %s\n' \
  '/data/incoming/MCMA0000000_135930_MRI01.zip' \
  'MCMA0000000_135930_MRI01' \
  > /tmp/mcma_mri01_scans.txt

cd /data/cbigr/bin/mri || exit 1
perl ./batch_uploads_imageuploader.pl -profile prod < /tmp/mcma_mri01_scans.txt >> "$LOG"