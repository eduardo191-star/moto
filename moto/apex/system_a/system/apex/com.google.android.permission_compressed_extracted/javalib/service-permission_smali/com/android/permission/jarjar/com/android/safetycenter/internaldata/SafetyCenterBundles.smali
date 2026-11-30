.class public abstract Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterBundles;
.super Ljava/lang/Object;
.source "SafetyCenterBundles.java"


# direct methods
.method public static toBundleKey(Landroid/safetycenter/SafetyCenterStaticEntry;)Ljava/lang/String;
    .registers 3

    .line 92
    invoke-static {}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey;->newBuilder()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey$Builder;

    move-result-object v0

    .line 93
    invoke-virtual {p0}, Landroid/safetycenter/SafetyCenterStaticEntry;->getTitle()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey$Builder;->setTitle(Ljava/lang/String;)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey$Builder;

    move-result-object v0

    .line 94
    invoke-virtual {p0}, Landroid/safetycenter/SafetyCenterStaticEntry;->getSummary()Ljava/lang/CharSequence;

    move-result-object p0

    if-eqz p0, :cond_1d

    .line 96
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey$Builder;->setSummary(Ljava/lang/String;)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey$Builder;

    .line 98
    :cond_1d
    invoke-virtual {v0}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    invoke-static {p0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIds;->encodeToString(Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
