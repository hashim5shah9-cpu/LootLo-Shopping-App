#!/bin/bash
set -e

if [ ! -d "$HOME/flutter" ]; then
  echo "Downloading Flutter SDK..."
  git clone https://github.com/flutter/flutter.git -b stable --depth 1 "$HOME/flutter"
fi

export PATH="$HOME/flutter/bin:$PATH"
flutter --version
flutter pub get
