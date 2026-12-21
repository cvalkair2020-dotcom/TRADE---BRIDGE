plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
}

android {
    namespace = "com.tradebridge.app"
    compileSdk = 35

    defaultConfig {
        applicationId = "com.tradebridge.app"
        minSdk = 23
        targetSdk = 35
        versionCode = 2
        versionName = "1.0.1"
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = "17"
    }

    buildTypes {
        getByName("release") {
            // Signed with the standard debug key for direct testing/sideloading.
            // A private release key is required before publishing to Google Play.
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}
