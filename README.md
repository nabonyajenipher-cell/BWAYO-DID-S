# BWAYO DID'S

A blue-and-white public profile and link directory, with an Android WebView wrapper.

## Download the Android app

**[Download BWAYO-DIDS.apk](https://github.com/nabonyajenipher-cell/BWAYO-DID-S/raw/refs/heads/main/BWAYO-DIDS.apk)**

The APK is stored in this repository's main branch. On Android, download the file and open it to install. Android may ask you to allow installation from your browser or file manager.

## Included
- Responsive public directory and profile search
- Profile cards, categories, descriptions and optional photo URLs
- Add, edit and delete profile interface
- Link buttons and profile sharing
- Rotating photo backgrounds
- Android APK build workflow

## Important prototype limitations
The first version stores profile data in each visitor's browser using localStorage. Profiles do not yet synchronize between visitors or devices. The admin prompt is only a demonstration and is NOT secure authentication; the admin code is visible in the website source. Do not publish confidential data or rely on it to restrict access.

Before public production use, connect a server-side database (for example Supabase), enforce admin permissions with server-side authentication and row-level security, and move profile records out of localStorage.

## Website publishing
The GitHub Pages workflow is configured, but GitHub Pages has not deployed successfully yet because the repository's Pages site is not enabled for Actions deployment. The site URL, once Pages is enabled and deployment succeeds, is:

https://nabonyajenipher-cell.github.io/BWAYO-DID-S/

## APK builds
Every push to `main` starts the **Build BWAYO DID'S APK** workflow. The latest successful build is also copied into the repository as `BWAYO-DIDS.apk`.

The Android app loads the website, so an internet connection is required for the online directory.

## Build locally
Requires JDK 17 and Gradle 8.9:
```bash
gradle assembleDebug
```
APK output: `app/build/outputs/apk/debug/app-debug.apk`
