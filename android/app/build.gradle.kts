import java.util.Properties
import java.io.FileInputStream


plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
    id("com.google.gms.google-services")

}

android {
    namespace = "com.germaniatek.kktc"
    compileSdk = 35
    ndkVersion = "27.0.12077973"

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
        isCoreLibraryDesugaringEnabled = true

    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.germaniatek.kktc"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = 23
        targetSdk = 35
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    // Load keystore properties
    val keystorePropertiesFile = rootProject.file("app/release_mod/key.properties")
    val keystoreProperties = Properties().apply {
        if (keystorePropertiesFile.exists()) {
            load(FileInputStream(keystorePropertiesFile))
        }
    }

    signingConfigs {
        create("release") {
            storeFile = keystoreProperties["storeFile"]?.let { file(it) }
            storePassword = keystoreProperties["storePassword"] as String?
            keyAlias = keystoreProperties["keyAlias"] as String?
            keyPassword = keystoreProperties["keyPassword"] as String?
        }
    }


    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("release")
            isMinifyEnabled = true
            isShrinkResources = true
            proguardFiles(getDefaultProguardFile("proguard-android-optimize.txt"), "proguard-rules.pro")
            // تمكين إنشاء ملفات الرموز
            // after making release build make sure to upload symbols to google console
            // انتقل إلى Google Play Console → إدارة الإصدارات → تتبع الأعطال (Crashes & ANRs).
            /// \build\app\intermediates\merged_native_libs\release\mergeReleaseNativeLibs\out\lib
            ndk {
                debugSymbolLevel = "FULL"
//                debugSymbolLevel = "symbol_table"
            }

        }
    }
//    lintOptions {
//        checkReleaseBuilds false
//    }

}


flutter {
    source = "../.."
}


dependencies {
//    // أحدث إصدار من Kotlin stdlib (راجع https://kotlinlang.org)
//    implementation("org.jetbrains.kotlin:kotlin-stdlib:1.9.10")

    // تحديث Firebase BOM (يدير نسخ مكتبات Firebase – تحقق من أحدث إصدار)
    implementation(platform("com.google.firebase:firebase-bom:33.0.0"))

    // إصدار Firebase Messaging سيُستمد من الـ BOM
    implementation("com.google.firebase:firebase-messaging")

    // إصدار Firebase Analytics (أيضاً تدار عبر الـ BOM)
    implementation("com.google.firebase:firebase-analytics")

    // تحديث لمكتبة Transcoder – راجع أحدث إصدار عبر https://maven.otaliastudios.com
    implementation("com.otaliastudios:transcoder:0.11.2")

    // تحديث لمكتبة Billing Client – تأكد دائمًا من توافقها مع إعدادات الـ compileSdk
    implementation("com.android.billingclient:billing:7.1.1")

    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.5")

}
