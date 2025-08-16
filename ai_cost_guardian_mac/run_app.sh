#!/bin/bash

echo "AI Cost Guardian - macOS App Runner"
echo "===================================="
echo ""

# Check for Flutter
if ! command -v flutter &> /dev/null; then
    echo "❌ Flutter is not installed. Please install Flutter first."
    echo "Visit: https://flutter.dev/docs/get-started/install/macos"
    exit 1
fi

# Check for Xcode
if ! command -v xcodebuild &> /dev/null; then
    echo "❌ Xcode is not installed or not configured properly."
    echo "Please install Xcode from the Mac App Store and run:"
    echo "  sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer"
    echo "  sudo xcodebuild -runFirstLaunch"
    exit 1
fi

echo "✅ Prerequisites check passed"
echo ""

# Get dependencies
echo "📦 Installing dependencies..."
flutter pub get

# Generate code
echo "🔨 Generating code..."
flutter pub run build_runner build --delete-conflicting-outputs

# Run the app
echo "🚀 Launching AI Cost Guardian..."
flutter run -d macos

echo ""
echo "App launched successfully!"