# X HARD PANEL — iOS SwiftUI starter

This is an editable native iOS app project. It is a standalone companion UI, not a Free Fire modification.

## Open and run
1. You need a Mac with Xcode installed.
2. Unzip this folder and open `XHardPanel.xcodeproj`.
3. Select the `XHardPanel` target.
4. Open **Signing & Capabilities** and choose your Apple developer team.
5. Connect your iPhone, select it as the run destination, then press **Run**.

## Modify the app
- Open `XHardPanel/ContentView.swift`.
- Change the title in the header where it says `X HARD` and `PANEL`.
- Change the red theme in `private let red = Color(...)`.
- Change the default sensitivity values at the `@AppStorage` declarations.
- Add or rename navigation tabs in `PanelTab`.
- Add page content in the `switch tab` section and the corresponding page view.

## Notes
- The settings are local to this app and do not change Free Fire.
- This starter has no account login, online server, paid licence, cheat, injector, ESP, aim-lock, or game-file modification.
- This is source code, not a compiled IPA. Building and signing for iPhone requires Xcode on a Mac.
