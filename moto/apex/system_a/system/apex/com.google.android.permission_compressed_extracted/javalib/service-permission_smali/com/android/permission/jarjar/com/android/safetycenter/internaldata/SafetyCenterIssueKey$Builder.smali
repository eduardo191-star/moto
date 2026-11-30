.class public final Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;
.super Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;
.source "SafetyCenterIssueKey.java"

# interfaces
.implements Lcom/android/permission/jarjar/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 331
    invoke-static {}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->-$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public setSafetySourceId(Ljava/lang/String;)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;
    .registers 3

    .line 383
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 384
    iget-object v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    invoke-static {v0, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->-$$Nest$msetSafetySourceId(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;Ljava/lang/String;)V

    return-object p0
.end method

.method public setSafetySourceIssueId(Ljava/lang/String;)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;
    .registers 3

    .line 464
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 465
    iget-object v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    invoke-static {v0, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->-$$Nest$msetSafetySourceIssueId(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;Ljava/lang/String;)V

    return-object p0
.end method

.method public setUserId(I)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;
    .registers 3

    .line 531
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 532
    iget-object v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    invoke-static {v0, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->-$$Nest$msetUserId(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;I)V

    return-object p0
.end method
