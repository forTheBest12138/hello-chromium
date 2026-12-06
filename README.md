# hello-chromium

Pure-patch Chromium fingerprint customization repository, based on `adryfish/fingerprint-chromium` (`148.0.7778.215`).

## Structure

- `VERSION`: Target official Chromium version (`148.0.7778.215`).
- `patches/series`: Ordered list of patches to apply.
- `patches/fingerprint/`: Fingerprint modification `.patch` files.
- `scripts/apply_patches.sh`: Helper script to apply all patches onto a clean Chromium `src/` tree using `git apply --3way`.

## Usage

1. Prepare a clean Chromium `src/` tree matching `VERSION` (e.g. via `fetch chromium` / `git checkout 148.0.7778.215`).
2. Apply patches:

```bash
chmod +x scripts/apply_patches.sh
./scripts/apply_patches.sh /path/to/chromium/src
```

3. Build Chromium as usual with `gn gen` and `autoninja`.
