# Orca 1.4.312 for Windows - installer for the closed network

Orca desktop v1.4.312 (released 2026-12-16), Windows x64, split into three parts because GitHub refuses single files over 100 MB.
The installer is the unmodified official file from https://github.com/stablyai/orca/releases/tag/v1.4.312.

## Steps (on the Windows PC inside)

1. **Back up your data first.** Close Orca completely, then run
   `powershell -ExecutionPolicy Bypass -File scripts\backup-orca-data.ps1`
   It copies `%APPDATA%\Orca` (project list, tree order, settings, chats, plugin settings) to your user folder.
2. **Join the parts:**
   `powershell -ExecutionPolicy Bypass -File scripts\join.ps1`
   It creates `orca-windows-setup.exe` and checks it against Orca's official SHA-512. If it says MISMATCH, it deletes the file; do not use it.
3. **Run `orca-windows-setup.exe`.** It installs over the old version; no uninstall needed.
4. Open Orca. Check Help -> About shows 1.4.312, and that your projects and tree look right.
5. Set Settings -> General -> Orca Updates to **Off**, so it stops trying to reach the internet.

## If something looks wrong

Close Orca, delete `%APPDATA%\Orca`, copy the backup folder back to `%APPDATA%\Orca`.

## Files

- `installer/` - the three parts, `SHA256SUMS-*.txt`, `RELEASE-MANIFEST.txt` (official size and SHA-512 from the release's `latest.yml`).
- `scripts/` - `join.ps1` (Windows), `join.sh` (Linux/macOS), `backup-orca-data.ps1`.

## Notes

- Not tested on a real Windows PC or against the inside Orca. The join was tested here (checksum OK).
- Plugin picks in the `orca-plugins-inside` repo need Orca 1.4.220 to 1.4.291 by their manifests; check each against 1.4.312. Chat right-to-left support needs 1.4.287 or later.
