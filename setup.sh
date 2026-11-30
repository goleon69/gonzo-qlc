#!/bin/bash
# One-time setup from source: Python virtual env, libraries, Vosk speech models
# (Italian ~50 MB, English ~40 MB) in ./models/<language>
set -e
cd "$(dirname "$0")"
python3 -m venv .venv
source .venv/bin/activate
pip install --upgrade pip -q
pip install -r requirements.txt
mkdir -p models
get_model() {   # $1 = language folder, $2 = Vosk model name
  if [ ! -d "models/$1" ]; then
    echo "Downloading speech model: $1 ($2)..."
    curl -L --fail -o model.zip "https://alphacephei.com/vosk/models/$2.zip"
    python3 -m zipfile -e model.zip models
    mv "models/$2" "models/$1"
    rm model.zip
  fi
}
get_model it vosk-model-small-it-0.22
get_model en vosk-model-small-en-us-0.15
echo "Setup done. Start with: ./run.sh"
