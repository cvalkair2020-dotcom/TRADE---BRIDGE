# TRADE BRIDGE
**Global Business Marketplace** — Android application.

## First preview
- Android application package: `com.tradebridge.app`
- Arabic and English interface
- Blue and white visual identity
- Marketplace category browsing and local product-category search
- Quote request prepared for WhatsApp: +21620368240
- Supplier and buyer onboarding preview

## Build a free test APK
GitHub Actions builds a debug APK on every push to `main`, or manually from **Actions → Build TRADE BRIDGE APK → Run workflow**.

After the workflow succeeds, open its run and download the `TRADE-BRIDGE-debug-APK` artifact. This is a test APK for direct Android installation; it is not a Play Store release.

## Important current limitations
This is the first UI preview. Real accounts, authentication, product publishing, image uploads, supplier directories, chat, quotation storage, moderation and notifications require a secure backend and database. The current quote action opens WhatsApp; it does not save orders to an online database. Do not enter passwords or sensitive information in this preview.

## Build stack
- Kotlin Android activity with a local WebView interface
- Android Gradle Plugin 8.7.3
- Kotlin 2.0.21
- GitHub Actions build workflow


## Free shared backend setup (Supabase)

The Android app currently stores preview listings on the device. To make accounts and listings shared across all users, connect a Supabase project:

1. Create a free project at https://supabase.com (the free tier is sufficient for initial testing; usage limits apply).
2. In the Supabase dashboard, open **SQL Editor** and run `supabase/schema.sql`.
3. Open **Project Settings → API** and copy the Project URL and anon/publishable key.
4. Put those two public values in `app/src/main/assets/backend-config.js`.
5. Never use the `service_role` secret in the Android app or commit it to GitHub.

The schema enables row-level security for profiles, products, and quote requests. Until the project URL and public key are configured, the app remains in local preview mode. A shared backend cannot be activated from this repository alone: it requires a Supabase project owned by the account holder.
