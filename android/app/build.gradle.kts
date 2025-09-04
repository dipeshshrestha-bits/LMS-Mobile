plugins {
    id("com.android.application")
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.lms_mobile" 
    compileSdk = 36
    ndkVersion = "27.0.12077973"

    defaultConfig {
        applicationId = "com.example.lms_mobile"
        minSdk = 26
        targetSdk = 36
        versionCode = 1
        versionName = "1.0"
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = "17"
    }

    packagingOptions {
        jniLibs {
            pickFirsts.add("**/libc++_shared.so")
        }
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")
            // Customize your release build signing if needed here
        }
    }
}

dependencies {
    implementation("us.zoom.videosdk:zoomvideosdk-core:2.1.10")
    implementation("us.zoom.videosdk:zoomvideosdk-videoeffects:2.1.10")
    implementation("us.zoom.videosdk:zoomvideosdk-annotation:2.1.10")
}



flutter {
    source = "../.."
}
