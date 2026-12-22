#!/usr/bin/env bash
set -euo pipefail
sdk=openwrt-sdk-25.12.0-qualcommax-ipq60xx_gcc-14.3.0_musl.Linux-x86_64.tar.zst
curl --retry 3 -fLsS "https://downloads.openwrt.org/releases/25.12.0/targets/qualcommax/ipq60xx/$sdk" -o sdk.tar.zst
echo '068b9f70a19fa95383be5778cdea5aeeef4ede61022de9e596f14bd4f30a4225  sdk.tar.zst' | sha256sum -c -
mkdir sdk apps
tar --zstd -xf sdk.tar.zst -C sdk --strip-components=1
cp -r package/{doona,honk} sdk/package/
cd sdk
printf '%s\n' CONFIG_PACKAGE_honk=m CONFIG_PACKAGE_luci-app-honk=m CONFIG_PACKAGE_doona=m CONFIG_USE_APK=y > .config
make defconfig
make package/doona/compile package/honk/compile V=s
for name in honk doona luci-app-honk; do
  mapfile -t files < <(find bin -name "$name-[0-9]*.apk" -type f)
  [[ ${#files[@]} == 1 ]] || { echo "Expected one $name APK"; exit 1; }
  cp "${files[0]}" ../apps/
done
