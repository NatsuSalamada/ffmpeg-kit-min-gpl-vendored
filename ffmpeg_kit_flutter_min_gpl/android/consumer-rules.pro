# Keep all ffmpeg-kit classes
-keep class com.arthenica.ffmpegkit.** { *; }

# Keep smart exception classes
-keep class com.arthenica.smartexception.** { *; }

# Keep native methods
-keepclasseswithmembernames class * {
    native <methods>;
}

# Keep classes that are used by native code
-keep class * {
    @com.arthenica.smartexception.java.Ignore <fields>;
}

# Don't warn about missing classes
-dontwarn com.arthenica.ffmpegkit.**
-dontwarn com.arthenica.smartexception.**

# Handle potential Google Play Core conflicts
-dontwarn com.google.android.play.core.**
-keep class com.google.android.play.core.** { *; }

# Handle Flutter deferred components
-dontwarn io.flutter.embedding.engine.deferredcomponents.**
