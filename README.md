# CARWIN – Horaires de bus (Flutter)

Application 100 % hors connexion : lignes 14, 25 et 24, horaires, profil local et rappels 15 min avant le départ.

## Installation
```bash
# 1) Dans ce dossier, générer les dossiers android/ et ios/
flutter create --org com.carwin --project-name carwin .
# 2) Installer les dépendances
flutter pub get
# 3) Lancer
flutter run
```
(`flutter create .` ne remplace pas lib/, pubspec.yaml ni assets/. Si besoin, recopiez-les après.)

## Configuration Android (obligatoire pour les notifications)

**android/app/build.gradle(.kts)** – activer le desugaring :
```gradle
android {
    compileOptions {
        coreLibraryDesugaringEnabled true
        sourceCompatibility JavaVersion.VERSION_1_8
        targetCompatibility JavaVersion.VERSION_1_8
    }
}
dependencies {
    coreLibraryDesugaring 'com.android.tools:desugar_jdk_libs:2.0.4'
}
```
(En Kotlin DSL : `isCoreLibraryDesugaringEnabled = true` et `coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.0.4")`.)

**android/app/src/main/AndroidManifest.xml** – avant `<application>` :
```xml
<uses-permission android:name="android.permission.POST_NOTIFICATIONS"/>
<uses-permission android:name="android.permission.RECEIVE_BOOT_COMPLETED"/>
<queries>
    <intent>
        <action android:name="android.intent.action.VIEW" />
        <data android:scheme="https" />
    </intent>
</queries>
```
Et dans `<application>` :
```xml
<receiver android:exported="false"
    android:name="com.dexterous.flutterlocalnotifications.ScheduledNotificationReceiver" />
<receiver android:exported="false"
    android:name="com.dexterous.flutterlocalnotifications.ScheduledNotificationBootReceiver">
    <intent-filter>
        <action android:name="android.intent.action.BOOT_COMPLETED"/>
        <action android:name="android.intent.action.MY_PACKAGE_REPLACED"/>
    </intent-filter>
</receiver>
```

## À personnaliser
- `lib/data/schedules_data.dart` : horaires d'EXEMPLE à remplacer par les vrais.
- `assets/images/logo.png` : votre logo.
