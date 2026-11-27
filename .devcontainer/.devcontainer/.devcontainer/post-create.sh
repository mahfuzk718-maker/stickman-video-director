
#!/usr/bin/env bash
set -euo pipefail

python -m pip install --user --upgrade pip
python -m pip install --user pillow numpy

echo
echo "Base environment ready. Next run:"
echo "  bash scripts/check_environment.sh"
echo "  npx skills add kaomei/stickman-video-director --skill directing-stickman-videos"
