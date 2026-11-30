.class public final Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey$Builder;
.super Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;
.source "SafetyCenterStaticEntryBundleKey.java"

# interfaces
.implements Lcom/android/permission/jarjar/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 281
    invoke-static {}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey;->-$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public setSummary(Ljava/lang/String;)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey$Builder;
    .registers 3

    .line 414
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 415
    iget-object v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey;

    invoke-static {v0, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey;->-$$Nest$msetSummary(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey;Ljava/lang/String;)V

    return-object p0
.end method

.method public setTitle(Ljava/lang/String;)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey$Builder;
    .registers 3

    .line 333
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 334
    iget-object v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey;

    invoke-static {v0, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey;->-$$Nest$msetTitle(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterStaticEntryBundleKey;Ljava/lang/String;)V

    return-object p0
.end method
