# BWAYO DID'S

A public profile and link directory with a native Android WebView app.

## Website

Open BWAYO DID'S: https://jblgwbisdonkczbwvnya.supabase.co/functions/v1/bwayo-dids

The public site is served by the active Supabase Edge Function bwayo-dids. GitHub Pages remains an optional fallback, not the active host.

## Android app

Download the APK: https://github.com/nabonyajenipher-cell/BWAYO-DID-S/raw/refs/heads/main/BWAYO-DIDS.apk

The APK includes the seven rotating background photos and uses the same online Supabase directory as the website. An internet connection is required for online profiles, admin sign-in, photo uploads and activity tracking.

## Features

- Public searchable directory of profiles, creators and businesses
- Profile photos, categories, descriptions and multiple named links
- Featured and suspended profiles
- Profile sharing, QR codes and downloadable profile details
- Admin dashboard for adding, editing and deleting profiles
- Profile photo uploads to Supabase Storage
- Click and profile activity analytics
- Seven rotating background photos
- Android APK build and automatic publishing workflow

## Backend and access control

The live backend is the dedicated Supabase project BWAYO-DIDS. The client uses a public publishable key; no service-role or secret key is included in the browser or Android app.

- profiles, links, admin_users and click_events have Row Level Security enabled.
- Anonymous visitors can read active public profiles and links and record activity.
- Authenticated users listed in admin_users can manage profiles and links and view analytics.
- The dids-media bucket is public for profile-photo display; only assigned administrators can upload, update or delete its objects.
- The administrator account is confirmed and assigned in admin_users. Existing administrator passwords remain valid; the sign-in form does not impose a new-password minimum. Password reset supports setting a new 12-character password.

Never put a service-role key, database password or other secret in this repository.

## Security follow-up

Supabase security checks currently report that Leaked Password Protection is disabled. Enable it in the Supabase Dashboard under Authentication password/security settings. The database policies are enabled and duplicate permissive policies have been removed.

The public website endpoint does not require a user JWT because it serves the public HTML page. Data access remains protected by Supabase Auth and Row Level Security.

## Build

Every push to main starts the Android build workflow. The published APK is copied to BWAYO-DIDS.apk. Local builds require JDK 17 and Gradle 8.9.

## Source layout

- index.html — website source
- assets/backgrounds-strip.jpg — original photo strip
- app/src/main/assets/index.html — Android bundled website
- supabase/functions/bwayo-dids/index.ts — deployed public website function
- supabase/migrations/ — recent database policy/performance migrations
