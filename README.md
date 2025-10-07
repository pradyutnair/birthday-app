# CreateApp - Native iOS Swift Application

A modern native iOS application built with Swift and SwiftUI for tracking birthdays and getting AI-powered gift suggestions.

## 🎯 Overview

This is a **pure native Swift iOS app** that replaces the React Native implementation with native iOS code. The app helps users:

- Track birthdays of friends and family
- Get reminders for upcoming birthdays
- Receive AI-powered gift suggestions
- Manage notifications and settings

## ⚠️ Important Notes

### **This is NOT compatible with Expo Go**

This is a **native Swift application** that must be built and run using Xcode. It cannot run on Expo Go, which only supports React Native apps.

### Running the App

You have two options to run this app:

1. **iOS Simulator** (Mac with Xcode required)
2. **Physical iPhone** (Apple Developer account required for device testing)

## 🛠 Prerequisites

- **macOS** (Monterey 12.0 or later)
- **Xcode** 14.0 or later
- **iOS** 16.0+ deployment target
- **Swift** 5.7+

## 📦 Installation

### 1. Clone the Repository

```bash
cd /Users/pradyut.nair/Downloads/create-anything/apps/mobile-swift
```

### 2. Open in Xcode

```bash
open CreateApp.xcodeproj
```

Or simply double-click the `CreateApp.xcodeproj` file.

### 3. Configure Signing & Capabilities

1. In Xcode, select the project in the navigator
2. Select the "CreateApp" target
3. Go to "Signing & Capabilities" tab
4. Select your team from the dropdown
5. Xcode will automatically manage the bundle identifier

### 4. Select Target

- For **Simulator**: Select any iPhone simulator from the device dropdown (e.g., iPhone 15 Pro)
- For **Physical Device**: Connect your iPhone via USB and select it from the device dropdown

### 5. Build and Run

Press `⌘ + R` or click the Play button in Xcode.

## 🏗 Project Structure

```
CreateApp/
├── CreateAppApp.swift           # App entry point
├── ContentView.swift             # Main tab view
├── Info.plist                    # App configuration
│
├── Models/
│   ├── Person.swift              # Person data model
│   └── ChatMessage.swift         # Chat message model
│
├── Views/
│   ├── HomeView.swift            # Home screen with dashboard
│   ├── BirthdaysView.swift       # Birthdays list with search
│   ├── AIAssistantView.swift     # AI chat interface
│   └── SettingsView.swift        # Settings and preferences
│
├── Components/
│   └── AppHeader.swift           # Reusable header component
│
├── Services/
│   └── APIService.swift          # API networking layer
│
├── State/
│   ├── AppState.swift            # App-wide state management
│   └── ThemeManager.swift        # Theme and color management
│
└── Assets.xcassets/
    └── AppIcon.appiconset/       # App icons
```

## 🎨 Features

### 1. Home Screen
- Greeting message with user's name
- Stats cards showing today's birthdays, this week's birthdays, and total contacts
- Quick action buttons for common tasks
- Horizontal scrolling list of upcoming birthdays
- Pull-to-refresh functionality

### 2. Birthdays Screen
- Searchable list of all contacts
- Filter by: All, This Week, This Month, Active
- Person cards with profile pictures
- Days until birthday countdown
- Pull-to-refresh functionality

### 3. AI Assistant Screen
- Person selection interface
- Real-time chat with AI assistant
- Streaming responses
- Gift suggestion recommendations
- Context-aware conversations

### 4. Settings Screen
- User profile display
- Toggle notifications
- Privacy & permissions management
- iCloud sync options
- Data export/import
- App information

## 🎨 Theming

The app supports both Light and Dark modes automatically:

### Light Mode Colors
- Navy: `#0F142B`
- Primary Blue: `#007BFF`
- Status Green: `#17C964`
- Light Grey: `#8F94A2`
- Border Grey: `#EDEFF4`
- White: `#FFFFFF`

### Dark Mode Colors
- Navy: `rgba(255, 255, 255, 0.87)`
- Primary Blue: `#4A9EFF`
- Status Green: `#2DD55B`
- Light Grey: `rgba(255, 255, 255, 0.65)`
- Border Grey: `#2A2A2A`
- Background: `#121212`

## 🔌 API Configuration

Update the API base URL in `APIService.swift`:

```swift
private let baseURL = "http://localhost:3000" // Update with your API URL
```

### API Endpoints

The app expects the following endpoints:

- `GET /api/people?limit=100&search=&filter=` - Fetch people
- `GET /api/people/:id` - Fetch single person
- `POST /api/people` - Create new person
- `POST /api/ai/chat` - Send chat message (streaming)

## 📱 Permissions

The app requests the following permissions:

- **Photos**: For profile pictures
- **Camera**: For taking profile pictures
- **Location**: For finding nearby gift shops
- **Contacts**: For importing birthdays
- **Calendar**: For adding birthday reminders
- **Notifications**: For birthday alerts

Configure these in `Info.plist`.

## 🚀 Building for Release

### 1. Update Version

In Xcode:
1. Select project → Target → General
2. Update "Version" and "Build" numbers

### 2. Configure Release Settings

1. Select project → Target → Build Settings
2. Set "Optimization Level" to "Optimize for Speed"
3. Set "Swift Compilation Mode" to "Optimize for Speed"

### 3. Archive

1. Select "Any iOS Device" from the device dropdown
2. Product → Archive
3. Follow the Xcode Organizer to distribute

## 🧪 Testing

### Unit Tests

Run tests with `⌘ + U` or:

```bash
xcodebuild test -project CreateApp.xcodeproj -scheme CreateApp -destination 'platform=iOS Simulator,name=iPhone 15 Pro'
```

### UI Tests

Enable UI testing in Xcode and run with `⌘ + U`.

## 🐛 Troubleshooting

### "No Development Team Selected"
- Go to Signing & Capabilities
- Select your Apple ID team

### "Failed to Install on Device"
- Ensure device is trusted (Settings → General → Device Management)
- Check cable connection
- Restart Xcode

### Simulator Not Showing
- Xcode → Window → Devices and Simulators
- Add a new simulator if needed

### Build Errors
- Clean build folder: `⌘ + Shift + K`
- Delete derived data: `⌘ + Option + Shift + K`
- Restart Xcode

## 📚 Key Technologies

- **SwiftUI** - Modern declarative UI framework
- **Combine** - Reactive programming framework
- **async/await** - Swift concurrency
- **URLSession** - Networking
- **@StateObject/@EnvironmentObject** - State management
- **AsyncImage** - Image loading

## 🔄 Migrating from React Native

Key differences from the React Native version:

| React Native | Swift/SwiftUI |
|-------------|---------------|
| JSX components | SwiftUI Views |
| useState | @State |
| useEffect | .task / .onAppear |
| Context API | @EnvironmentObject |
| Expo Router | NavigationView/TabView |
| React Query | async/await |

## 👥 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Submit a pull request

## 📄 License

MIT License - See LICENSE file for details

## 🙋‍♂️ Support

For issues or questions:
1. Check the troubleshooting section
2. Review Apple's SwiftUI documentation
3. Open an issue on GitHub

## 🎓 Learning Resources

- [SwiftUI Documentation](https://developer.apple.com/documentation/swiftui/)
- [Swift Language Guide](https://docs.swift.org/swift-book/)
- [Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines/)
- [Xcode Documentation](https://developer.apple.com/xcode/)

---

**Note**: This is a native iOS app and will only run on Apple devices. It cannot be used with Expo Go or any React Native tooling.
