# Keep JavaScript bridge methods intact when R8 minification is enabled
-keepclassmembers class com.alomwifi.hisab.MainActivity$AndroidBridge {
    @android.webkit.JavascriptInterface <methods>;
}
-keepattributes *Annotation*
