.class public final Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId$Builder;
.super Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;
.source "SafetyCenterEntryId.java"

# interfaces
.implements Lcom/android/permission/jarjar/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 251
    invoke-static {}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;->-$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public setSafetySourceId(Ljava/lang/String;)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId$Builder;
    .registers 3

    .line 303
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 304
    iget-object v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;

    invoke-static {v0, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;->-$$Nest$msetSafetySourceId(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;Ljava/lang/String;)V

    return-object p0
.end method

.method public setUserId(I)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId$Builder;
    .registers 3

    .line 370
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 371
    iget-object v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;

    invoke-static {v0, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;->-$$Nest$msetUserId(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;I)V

    return-object p0
.end method
