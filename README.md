# AI Cost Guardian - macOS App

A powerful native macOS application for tracking and managing AI API usage across multiple providers. Built with Flutter, this enterprise-grade solution helps you monitor costs, set budgets, and optimize your AI infrastructure spending.

![AI Cost Guardian](https://img.shields.io/badge/Version-1.0.0-blue)
![Platform](https://img.shields.io/badge/Platform-macOS-lightgrey)
![Flutter](https://img.shields.io/badge/Flutter-3.8.1+-blue)
![License](https://img.shields.io/badge/License-MIT-green)

## Features

### 🎯 Core Capabilities

- **Multi-Provider Support**: Track usage across OpenAI, Anthropic, Google Gemini, Grok, and custom providers
- **Real-time Cost Tracking**: Monitor API costs as they happen with automatic calculation
- **Budget Management**: Set project budgets and receive alerts when approaching limits
- **Usage Analytics**: Detailed charts and statistics for usage patterns
- **Secure Storage**: API keys encrypted and stored in macOS Keychain
- **Native macOS UI**: Beautiful interface following Apple's design guidelines
- **Export Functionality**: Export data in CSV, JSON, or PDF formats
- **Notification System**: Real-time alerts for budget overruns and unusual activity

### 📊 Dashboard Features

- Total cost overview with trend indicators
- Token usage statistics
- API request counts
- Average latency monitoring
- Provider breakdown charts
- Cost trend visualization
- Recent activity feed
- Alert notifications

### 🔐 Security Features

- AES-256 encryption for sensitive data
- macOS Keychain integration
- Secure API key storage
- Local database with encryption
- No cloud dependencies - all data stays on your Mac

## Installation

### Prerequisites

- macOS 11.0 or later
- Flutter SDK 3.8.1 or later
- Xcode 14.0 or later
- CocoaPods

### Setup Instructions

1. **Clone the repository**
```bash
cd /Users/Victor/Projects/AI-Cost-Guardian-Mac
```

2. **Install dependencies**
```bash
cd ai_cost_guardian_mac
flutter pub get
```

3. **Run code generation**
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

4. **Install CocoaPods dependencies**
```bash
cd macos
pod install
cd ..
```

5. **Run the application**
```bash
flutter run -d macos
```

## Building for Production

### Create Release Build

```bash
flutter build macos --release
```

The built application will be available at:
```
build/macos/Build/Products/Release/AI Cost Guardian.app
```

### Code Signing (Optional)

For distribution outside the Mac App Store:

```bash
codesign --deep --force --verify --verbose --sign "Developer ID Application: Your Name" "build/macos/Build/Products/Release/AI Cost Guardian.app"
```

## Project Structure

```
ai_cost_guardian_mac/
├── lib/
│   ├── main.dart                 # Application entry point
│   ├── models/                   # Data models
│   │   ├── ai_provider.dart     # Provider configuration
│   │   ├── usage_record.dart    # Usage tracking
│   │   ├── project.dart         # Project management
│   │   └── alert.dart           # Alert system
│   ├── services/                 # Business logic
│   │   ├── database_service.dart     # SQLite database
│   │   ├── secure_storage_service.dart # Keychain integration
│   │   ├── usage_tracking_service.dart # Usage monitoring
│   │   └── notification_service.dart   # macOS notifications
│   ├── providers/                # State management
│   │   └── app_state_provider.dart
│   ├── screens/                  # UI screens
│   │   ├── dashboard_screen.dart
│   │   ├── providers_screen.dart
│   │   ├── usage_screen.dart
│   │   ├── projects_screen.dart
│   │   ├── alerts_screen.dart
│   │   └── settings_screen.dart
│   └── widgets/                  # Reusable components
│       ├── stat_card.dart
│       ├── cost_chart.dart
│       ├── provider_breakdown.dart
│       └── recent_activity.dart
├── macos/                        # macOS-specific configuration
│   └── Runner/
│       ├── DebugProfile.entitlements
│       └── Release.entitlements
└── pubspec.yaml                  # Dependencies
```

## Configuration

### Adding AI Providers

1. Open the app and navigate to the Providers tab
2. Click "Add Provider"
3. Select provider type (OpenAI, Anthropic, etc.)
4. Enter your API key
5. Configure pricing if using custom rates

### Setting Up Projects

1. Go to Projects tab
2. Create a new project
3. Set budget limits
4. Assign providers to projects
5. Track spending per project

## API Integration

The app can track usage through multiple methods:

1. **Manual Entry**: Log API calls manually
2. **Webhook Integration**: Set up webhooks from your AI providers
3. **SDK Integration**: Use provided tracking libraries in your code
4. **Log Parsing**: Import usage logs from CSV/JSON files

## Keyboard Shortcuts

- `⌘1` - Dashboard
- `⌘2` - Providers
- `⌘3` - Usage
- `⌘4` - Projects
- `⌘5` - Alerts
- `⌘E` - Export Data
- `⌘I` - Import Data
- `⌘,` - Settings

## Troubleshooting

### App won't launch
- Ensure you have macOS 11.0 or later
- Check Flutter installation: `flutter doctor`
- Verify Xcode is installed and up to date

### Database errors
- Clear app data: `~/Library/Application Support/AIcostGuardian/`
- Reinstall the application

### API key issues
- Keys are stored in macOS Keychain
- Reset through Settings > Security

## Development

### Running Tests
```bash
flutter test
```

### Code Generation
```bash
flutter pub run build_runner watch --delete-conflicting-outputs
```

### Linting
```bash
flutter analyze
```

## Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Run tests and linting
5. Submit a pull request

## Privacy & Security

- All data is stored locally on your Mac
- API keys are encrypted using AES-256
- No telemetry or usage data is collected
- Network requests only to configured AI providers
- Full control over your data

## License

MIT License - see LICENSE file for details

## Support

For issues, feature requests, or questions:
- GitHub Issues: [Create an issue](https://github.com/yourusername/ai-cost-guardian-mac/issues)
- Email: support@aicostguardian.com

## Roadmap

- [ ] Cloud sync across devices
- [ ] Team collaboration features
- [ ] Advanced analytics and ML-based predictions
- [ ] Integration with more AI providers
- [ ] Automated cost optimization recommendations
- [ ] API usage anomaly detection
- [ ] Custom alerting rules
- [ ] Dark/Light theme customization

## Acknowledgments

Built with:
- Flutter & Dart
- macOS UI package for native look
- FL Chart for beautiful visualizations
- SQLite for local database
- Flutter Secure Storage for Keychain integration

---

**AI Cost Guardian** - Take control of your AI infrastructure costs

Made with ❤️ for the AI community