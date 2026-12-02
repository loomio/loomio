# Keep Kotlinx Serialization models
-keepattributes *Annotation*, InnerClasses
-dontnote kotlinx.serialization.AnnotationsKt
-keepclassmembers class kotlinx.serialization.json.** {
    *** Companion;
}
-keepclasseswithmembers class kotlinx.serialization.json.** {
    kotlinx.serialization.KSerializer serializer(...);
}
-keep,includedescriptorclasses class org.loomio.mobile.model.**$$serializer { *; }
-keepclassmembers class org.loomio.mobile.model.** {
    *** Companion;
}
-keepclasseswithmembers class org.loomio.mobile.model.** {
    kotlinx.serialization.KSerializer serializer(...);
}
