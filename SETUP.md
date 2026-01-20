# Setting Up ANCHR

## Quick Start

To view and run the application, you need to create an Xcode project. Choose one of the options below.

---

## Option 1: Create Xcode Project Manually (Easiest)

1. **Open Xcode**
2. **Create New Project**:
   - File → New → Project (or `Cmd + Shift + N`)
   - Choose "macOS" → "App"
   - Click "Next"
   - Product Name: `ANCHR`
   - Interface: `SwiftUI`
   - Language: `Swift`
   - Storage: `None` (we're using file-based storage)
   - Minimum deployment: `macOS 13.0`
   - Click "Next"
   - **Important**: Save it **inside** the `/Users/dabanaryan/ANCHR/` directory

3. **Add Existing Files**:
   - Delete the auto-generated `ContentView.swift` and `ANCHRApp.swift` files from the project (or replace their contents)
   - Right-click on the project name in the left Navigator → "Add Files to ANCHR..."
   - Navigate to and select:
     - `Models/` folder
     - `Views/` folder
     - `ViewModels/` folder
     - `Persistence/` folder
     - `ANCHRApp.swift` file
   - **Make sure "Copy items if needed" is UNCHECKED** (files are already in the right place)
   - Click "Add"

4. **Build and Run**:
   - Press `Cmd + R` or click the Play button (▶️)
   - The app should launch and show an empty timeline
   - Try typing a note in the text field and clicking "Add"

---

## Option 2: Use XcodeGen (Automated)

If you have XcodeGen installed, run:

```bash
cd /Users/dabanaryan/ANCHR
xcodegen generate
open ANCHR.xcodeproj
```

Then press `Cmd + R` to build and run.

To install XcodeGen:
```bash
brew install xcodegen
```

---

## Option 3: Create Project via Command Line

If you prefer the command line, you can create a basic Xcode project template and add the files manually in Xcode.

---

## Troubleshooting

- **Build errors?** Make sure all files are added to the target (check Target Membership in File Inspector)
- **Can't find files?** Verify they're in the correct directories under `/Users/dabanaryan/ANCHR/`
- **App won't launch?** Check the console for errors and ensure macOS 13.0+ is set as minimum deployment target
