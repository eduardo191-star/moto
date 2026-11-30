.class public final Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId$Builder;
.super Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;
.source "SafetyCenterIssueActionId.java"

# interfaces
.implements Lcom/android/permission/jarjar/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 269
    invoke-static {}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;->-$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public setSafetyCenterIssueKey(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId$Builder;
    .registers 3

    .line 384
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 385
    iget-object v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;

    invoke-static {v0, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;->-$$Nest$msetSafetyCenterIssueKey(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)V

    return-object p0
.end method

.method public setSafetySourceIssueActionId(Ljava/lang/String;)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId$Builder;
    .registers 3

    .line 321
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 322
    iget-object v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;

    invoke-static {v0, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;->-$$Nest$msetSafetySourceIssueActionId(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;Ljava/lang/String;)V

    return-object p0
.end method
