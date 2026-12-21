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
