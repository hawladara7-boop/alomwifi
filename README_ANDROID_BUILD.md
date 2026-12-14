# ALOM WiFi হিসাব — Android APK ও Google Play AAB বিল্ড নির্দেশিকা

এই `android/` ফোল্ডারটি সরাসরি **Android Studio**-তে খুলে **APK** এবং Google Play Store-এর জন্য **AAB (Android App Bundle)** তৈরি করার উপযোগী করে প্রস্তুত করা হয়েছে।

## ১. ওয়েব অ্যাসেট সিঙ্ক করা (প্রয়োজন হলে)
মূল প্রজেক্ট ফোল্ডারে নিচের কমান্ডটি চালালে `dist/` তৈরি হয়ে স্বয়ংক্রিয়ভাবে `android/app/src/main/assets/www/`-এ কপি হবে:

```bash
npm install
npm run build:android
```

## ২. Android Studio-তে প্রজেক্ট খোলা
1. **Android Studio** খুলুন → **Open** ক্লিক করে এই `android` ফোল্ডারটি সিলেক্ট করুন।
2. Gradle Sync সম্পূর্ণ হওয়া পর্যন্ত অপেক্ষা করুন (AGP 8.7.3 / Gradle 8.9 / Compile SDK 35)।

## ৩. Debug বা Release APK তৈরি করা
- **টেস্ট APK:** মেনু থেকে `Build > Build Bundle(s) / APK(s) > Build APK(s)`।
- **Release APK (ফোনে ইনস্টল করার জন্য):**
  1. `android/keystore.properties.example` ফাইলটি কপি করে `android/keystore.properties` নামে সেভ করুন এবং আপনার Keystore তথ্য দিন।
  2. অথবা `Build > Generate Signed Bundle / APK > APK` নির্বাচন করুন।

## ৪. Google Play Store-এর জন্য Signed AAB তৈরি করা
1. মেনু থেকে `Build > Generate Signed Bundle / APK` নির্বাচন করুন।
2. **Android App Bundle** সিলেক্ট করে Next দিন।
3. **Create new...** বা আপনার বিদ্যমান `.jks` Keystore দিন।
4. **release** বিল্ড ভ্যারিয়েন্ট নির্বাচন করে Finish দিন।
5. আউটপুট ফাইল পাওয়া যাবে: `android/app/release/app-release.aab`।

## ৫. গুরুত্বপূর্ণ তথ্য
- **Package Name (`applicationId`):** `com.alomwifi.hisab` (Play Store-এ আপলোডের আগে চাইলে `android/app/build.gradle.kts`-এ আপনার নিজস্ব ইউনিক আইডি দিতে পারেন)।
- **Offline Storage:** অ্যাপটি `WebViewAssetLoader` ও `domStorageEnabled = true` ব্যবহার করে অফলাইনেই `localStorage` সংরক্ষণ করে।
- **Backup & Restore:** অ্যাপের ভেতর থেকে JSON ব্যাকআপ ফাইল Android-এর Storage Access Framework (`ACTION_CREATE_DOCUMENT`) দিয়ে সরাসরি Downloads বা Google Drive-এ সেভ করা যায়।
