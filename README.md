# BWAYO DID'S

A blue-and-white public profile and link directory, with an Android WebView wrapper.

## Included
- Responsive public directory and profile search
- Profile cards, categories, descriptions and optional photo URLs
- Add, edit and delete profile interface
- Link buttons and profile sharing
- GitHub Pages deployment workflow
- Android debug APK build workflow

## Current prototype limitations
The first version stores profile data in the visitor's browser using localStorage. It does not yet synchronize profiles between visitors or devices. The admin prompt in this prototype is only a demonstration and is NOT secure authentication; the admin code is visible in the website source. Do not publish confidential data or rely on it to restrict access.

Before public production use, connect a server-side database (for example Supabase), enforce admin permissions with server-side authentication and row-level security, and move profile records out of localStorage.

## Website
After enabling GitHub Pages with **Build and deployment: GitHub Actions**, the site should be available at:
https://nabonyajenipher-cell.github.io/BWAYO-DID-S/

## Android APK
Every push to `main` starts the **Build BWAYO DID'S APK** workflow. When it succeeds:
1. Open the repository's **Actions** tab.
2. Open the latest successful **Build BWAYO DID'S APK** run.
3. Download the `BWAYO-DIDS-APK` artifact ZIP.
4. Extract it and install `app-debug.apk` on Android.

The Android app loads the hosted website, so an internet connection is required.

## Build locally
Requires JDK 17 and Gradle 8.9:
```bash
gradle assembleDebug
```
APK output: `app/build/outputs/apk/debug/app-debug.apk`
