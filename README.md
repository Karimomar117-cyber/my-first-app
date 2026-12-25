# MyApp — build an iPhone app from Windows

Starter project. The Xcode project is generated on GitHub's macOS runner, so you never need a Mac.

## Files

- `MyApp/` — the app source (SwiftUI)
- `project.yml` — XcodeGen description of the Xcode project
- `.github/workflows/build.yml` — the pipeline that builds `MyApp.ipa`

## Steps

1. Create a new **public** repository on GitHub, e.g. `my-first-app`.
   Public matters: macOS runner minutes are free on public repos.
2. Add the files. Easiest way: `Add file` → `Upload files`, then drag everything
   in this folder (including the `.github` folder) and commit.
   If `.github` won't upload, use `Add file` → `Create new file`, type
   `.github/workflows/build.yml` as the name, paste the workflow, commit.
3. Open the **Actions** tab → `Build IPA` → `Run workflow` → `Run workflow`.
4. Wait 5–10 minutes. Open the finished run and download the `MyApp-ipa` artifact.
   Unzip it and you have `MyApp.ipa`.
5. Install it with **Sideloadly** on your Windows PC:
   - Plug in the iPhone, open Sideloadly, drop `MyApp.ipa` in.
   - Enter your Apple ID (a free one works), press Start.
   - On the iPhone: Settings → General → VPN & Device Management → trust your developer certificate.
   - To open the app: Settings → Privacy & Security → Developer Mode → on.

## Changing the app

- App name / bundle id: `project.yml` (`PRODUCT_BUNDLE_IDENTIFIER`).
- Screens: `MyApp/ContentView.swift`.

Every push to `main` rebuilds the IPA.
