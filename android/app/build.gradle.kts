plugins {
    id("com.android.application")
    id("kotlin-android")
    // Flutter Gradle Plugin は Android/Kotlin プラグインの後に適用
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.camera"

    // ★ compileSdk と ndkVersion を最新に
    compileSdk = 36
    ndkVersion = "27.0.12077973" // カメラ系プラグインが要求している最新 NDK

    compileOptions {
        // ★ Java 17 に統一（Kotlin と一致させる）
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
        isCoreLibraryDesugaringEnabled = true // flutter_local_notifications が要求
    }

    kotlinOptions {
        // ★ JVM ターゲットも 17 に
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

    defaultConfig {
        applicationId = "com.example.camera"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}

dependencies {
    // core library desugaring 用の依存関係を追加
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.0.4")
}
