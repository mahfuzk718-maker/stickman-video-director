
#!/usr/bin/env bash
set -euo pipefail

echo "== Runtime checks =="

for cmd in node npm python ffmpeg git; do
  if command -v "$cmd" >/dev/null 2>&1; then
    echo "$cmd: $(command -v "$cmd")"
  else
    echo "MISSING: $cmd"
    exit 1
  fi
done

node --version
npm --version
python --version
ffmpeg -version | head -n 1

python - <<'PY'
import PIL
import numpy
print("Pillow:", PIL.__version__)
print("NumPy:", numpy.__version__)
PY

echo "Environment check passed."
