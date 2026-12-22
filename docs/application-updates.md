# Updating the ZN-M2 applications

The Wednesday check compares numbered upstream releases, including betas and RCs. It ignores debug builds. Download the proposed patch from Actions if available. Inspect it with `git apply --stat updates.patch` and apply it with `git apply updates.patch`. Alternatively run `python3 scripts/update-apps.py honk` or `python3 scripts/update-apps.py doona` in a clean checkout with GitHub CLI authenticated and Python 3.11+. Review release compatibility and the diff before committing. A package change pushed to main triggers Signed ZN-M2 applications. The manual trigger rebuilds the pinned versions.

Each successful app run publishes a prerelease snapshot with its own packages.adb. The SDK packages static AArch64 Honk, external Doona, and optional LuCI controls. It builds no kernel modules. Use your firmware build's optional APK artifact for missing GeoIP, GeoSite and other dependencies. Never mix kernel modules from different builds.

## Router updates

Keep a backup of /etc/config/honk and /etc/honk including the state database before changing versions. Stop Honk before copying its database. Keep the previous APKs. Download the public key from the trusted repository and confirm its SHA256 before copying it to /etc/apk/keys/znm2-apps.pem. The initial fingerprint is `6ceb575f8268db1b3dbc9daa23f0ff6617c63ba418a56b1cc30ed4d129452af0`. Do not trust a replacement key solely because it accompanies a download.

Copy only the desired signed APKs to a fresh directory on the router. For an existing installation with satisfied dependencies, first simulate the update and then install the same files.

```sh
cd /tmp/app-update
apk add --simulate ./*.apk
apk add ./*.apk
/etc/init.d/honk restart
```

Restart only if the service was previously running. For rollback use the previous snapshot in a separate directory and simulate `apk add --simulate ./*.apk` before applying it. Restore the matching database backup if a migration prevents rollback. An existing database referring to embedded UI needs its native API UI path changed to /usr/share/doona before migrating. Do not replace a working configuration with the example file.
