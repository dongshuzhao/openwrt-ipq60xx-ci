"""Prepare reviewed numbered upstream updates. Never select debug/nightly builds."""
import hashlib
import json
from pathlib import Path
import re
import subprocess
import sys
import urllib.request

projects = {
    'honk': ('daeuniverse/honk', 'honk-core-v{}-aarch64-unknown-linux-musl-stock-native-api.tar.gz'),
    'doona': ('Zakkaus/doona', 'doona-{}.tar.gz'),
}


def version(value):
    match = re.fullmatch(r'(\d+)\.(\d+)\.(\d+)(?:-(alpha|beta|rc)\.(\d+))?', value)
    if not match:
        return ()
    major, minor, patch, stage, number = match.groups()
    return (int(major), int(minor), int(patch), ['alpha', 'beta', 'rc', None].index(stage), int(number or 0))


def update(name):
    repo, pattern = projects[name]
    path = Path('package') / name / 'Makefile'
    text = path.read_text()
    key = name.upper() + '_ASSET_VERSION'
    old = re.search('^' + key + ':=(.*)$', text, re.M)[1]
    releases = json.loads(subprocess.check_output(['gh', 'api', f'repos/{repo}/releases?per_page=100']))
    candidates = {r['tag_name'][1:]: r for r in releases if not r['draft'] and r['tag_name'].startswith('v') and version(r['tag_name'][1:])}
    new = max(candidates, key=version)
    if version(new) <= version(old):
        print(f'{name} {old} is current')
        return
    asset = next(a for a in candidates[new]['assets'] if a['name'] == pattern.format(new))
    with urllib.request.urlopen(asset['browser_download_url'], timeout=90) as response:
        digest = hashlib.file_digest(response, 'sha256').hexdigest()
    if asset['digest'] != 'sha256:' + digest:
        raise ValueError('Release digest mismatch')
    apk = re.sub(r'-(alpha|beta|rc)\.', r'_\1', new)
    for field, value in [(key, new), ('PKG_VERSION', apk), ('PKG_RELEASE', '1'), ('PKG_HASH', digest)]:
        text, count = re.subn('^' + field + ':=.*$', field + ':=' + value, text, flags=re.M)
        if count != 1:
            raise ValueError(field)
    path.write_text(text)
    print(f'{name} {old} -> {new} ({digest})')


if __name__ == '__main__':
    for project in sys.argv[1:] or projects:
        update(project)
