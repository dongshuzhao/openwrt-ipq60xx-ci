#!/usr/bin/env bash
set -euo pipefail
tree=${1:?build tree}
mkdir -p optional-apks
# Collect all built packages absent from the actual image, including transitive dependencies.
manifest=("$tree"/bin/targets/qualcommax/ipq60xx/*.manifest)
[[ ${#manifest[@]} == 1 && -s ${manifest[0]} ]]
python3 - "$tree/bin" "${manifest[0]}" <<'PY'
from pathlib import Path
import sys, shutil
installed = {line.split()[0] for line in Path(sys.argv[2]).read_text().splitlines() if line.strip()}
for apk in Path(sys.argv[1]).rglob('*.apk'):
    if apk.is_file() and apk.name.rsplit('-',2)[0] not in installed:
        shutil.copy2(apk, 'optional-apks')
PY
cd optional-apks
for pkg in honk doona luci-app-honk v2ray-geoip v2ray-geosite; do
  compgen -G "$pkg-[0-9]*.apk" >/dev/null || { echo "Missing $pkg APK"; exit 1; }
done
sha256sum ./*.apk > SHA256SUMS
