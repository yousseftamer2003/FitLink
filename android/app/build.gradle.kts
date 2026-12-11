import java.io.FileInputStream
import java.util.Properties

plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
    // Firebase Cloud Messaging reads google-services.json through this plugin.
    id("com.google.gms.google-services")
}

// Google Sign-In only works when the app is signed with a certificate whose SHA-1
// is registered for the Android OAuth client in the Google Cloud project, and
// Android's default debug keystore is generated fresh on every machine. Both build
// types therefore use the project keystore in android/fitlink-signing.jks, whose
// passwords live in android/key.properties (git-ignored). See
// android/README-signing.md.
val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")

if (!keystorePropertiesFile.exists()) {
    throw GradleException(
        "android/key.properties is missing. It holds the passwords for android/fitlink-signing.jks. " +
            "Create it with storePassword=..., keyPassword=..., keyAlias=fitlink (see android/README-signing.md).",
    )
}

keystoreProperties.load(FileInputStream(keystorePropertiesFile))

android {
    namespace = "com.softora.fitlink"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

    signingConfigs {
        create("fitlink") {
            storeFile = rootProject.file("fitlink-signing.jks")
            storePassword = keystoreProperties.getProperty("storePassword")
            keyAlias = keystoreProperties.getProperty("keyAlias")
            keyPassword = keystoreProperties.getProperty("keyPassword")
        }
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.softora.fitlink"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("fitlink")
        }
        debug {
            // `flutter run` and debug builds use the same certificate as release so
            // Google Sign-In works in both.
            signingConfig = signingConfigs.getByName("fitlink")
        }
    }
}

flutter {
    source = "../.."
}
