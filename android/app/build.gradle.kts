plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android") //
    id("dev.flutter.flutter-gradle-plugin")
    id("com.google.gms.google-services") //
}

android {
    namespace = "com.example.littlearabee"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = "27.2.12479018" 

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = "11"
    }

    defaultConfig {
        applicationId = "com.example.littlearabee" 
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug") 
            isMinifyEnabled = false
            isShrinkResources = false
        }
    }
}

flutter {
    source = "../.."
}
