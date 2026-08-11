#!/bin/bash
set -e

export PATH="$HOME/flutter/bin:$PATH"
flutter build web --release
