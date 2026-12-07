#!/bin/bash
# changes PatientName DICOM tag to the correct PSCID_CandID_VisitLabel
# for MCMA0000000_135930_MRI01
set -o pipefail
find /data/McMaster/Ser3 -type f -print0 |
while IFS= read -r -d '' file; do
  if dcmdump +P 0010,0010 "$file" >/dev/null 2>&1; then
    dcmodify -nb -ma \
      'PatientName=MCMA0000000_135930_MRI01' "$file" || exit 1
  fi
done

## make a zipped file in /data/incoming/ for the loris_mri ingestion process:
cd /data/McMaster/Ser3 || exit 1
zip -r -FS /data/incoming/MCMA0000000_135930_MRI01.zip .
unzip -t /data/incoming/MCMA0000000_135930_MRI01.zip

