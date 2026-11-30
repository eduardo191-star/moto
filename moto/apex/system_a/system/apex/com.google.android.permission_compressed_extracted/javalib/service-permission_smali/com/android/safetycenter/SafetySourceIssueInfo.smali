.class public final Lcom/android/safetycenter/SafetySourceIssueInfo;
.super Ljava/lang/Object;
.source "SafetySourceIssueInfo.java"


# instance fields
.field private final mSafetyCenterIssueKey:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

.field private final mSafetySource:Landroid/safetycenter/config/SafetySource;

.field private final mSafetySourceIssue:Landroid/safetycenter/SafetySourceIssue;

.field private final mSafetySourcesGroup:Landroid/safetycenter/config/SafetySourcesGroup;


# direct methods
.method public constructor <init>(Landroid/safetycenter/SafetySourceIssue;Landroid/safetycenter/config/SafetySource;Landroid/safetycenter/config/SafetySourcesGroup;I)V
    .registers 5

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    iput-object p1, p0, Lcom/android/safetycenter/SafetySourceIssueInfo;->mSafetySourceIssue:Landroid/safetycenter/SafetySourceIssue;

    .line 49
    iput-object p2, p0, Lcom/android/safetycenter/SafetySourceIssueInfo;->mSafetySource:Landroid/safetycenter/config/SafetySource;

    .line 50
    iput-object p3, p0, Lcom/android/safetycenter/SafetySourceIssueInfo;->mSafetySourcesGroup:Landroid/safetycenter/config/SafetySourcesGroup;

    .line 52
    invoke-static {}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->newBuilder()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;

    move-result-object p3

    .line 53
    invoke-virtual {p2}, Landroid/safetycenter/config/SafetySource;->getId()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;->setSafetySourceId(Ljava/lang/String;)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;

    move-result-object p2

    .line 54
    invoke-virtual {p1}, Landroid/safetycenter/SafetySourceIssue;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;->setSafetySourceIssueId(Ljava/lang/String;)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;

    move-result-object p1

    .line 55
    invoke-virtual {p1, p4}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;->setUserId(I)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;

    move-result-object p1

    .line 56
    invoke-virtual {p1}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    iput-object p1, p0, Lcom/android/safetycenter/SafetySourceIssueInfo;->mSafetyCenterIssueKey:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 82
    :cond_4
    instance-of v1, p1, Lcom/android/safetycenter/SafetySourceIssueInfo;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 83
    :cond_a
    check-cast p1, Lcom/android/safetycenter/SafetySourceIssueInfo;

    .line 84
    iget-object v1, p0, Lcom/android/safetycenter/SafetySourceIssueInfo;->mSafetySourceIssue:Landroid/safetycenter/SafetySourceIssue;

    iget-object v3, p1, Lcom/android/safetycenter/SafetySourceIssueInfo;->mSafetySourceIssue:Landroid/safetycenter/SafetySourceIssue;

    invoke-virtual {v1, v3}, Landroid/safetycenter/SafetySourceIssue;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_35

    iget-object v1, p0, Lcom/android/safetycenter/SafetySourceIssueInfo;->mSafetySource:Landroid/safetycenter/config/SafetySource;

    iget-object v3, p1, Lcom/android/safetycenter/SafetySourceIssueInfo;->mSafetySource:Landroid/safetycenter/config/SafetySource;

    .line 85
    invoke-virtual {v1, v3}, Landroid/safetycenter/config/SafetySource;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_35

    iget-object v1, p0, Lcom/android/safetycenter/SafetySourceIssueInfo;->mSafetySourcesGroup:Landroid/safetycenter/config/SafetySourcesGroup;

    iget-object v3, p1, Lcom/android/safetycenter/SafetySourceIssueInfo;->mSafetySourcesGroup:Landroid/safetycenter/config/SafetySourcesGroup;

    .line 86
    invoke-virtual {v1, v3}, Landroid/safetycenter/config/SafetySourcesGroup;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_35

    iget-object p0, p0, Lcom/android/safetycenter/SafetySourceIssueInfo;->mSafetyCenterIssueKey:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    iget-object p1, p1, Lcom/android/safetycenter/SafetySourceIssueInfo;->mSafetyCenterIssueKey:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    .line 87
    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_35

    return v0

    :cond_35
    return v2
.end method

.method public getSafetyCenterIssueKey()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;
    .registers 1

    .line 61
    iget-object p0, p0, Lcom/android/safetycenter/SafetySourceIssueInfo;->mSafetyCenterIssueKey:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    return-object p0
.end method

.method public getSafetySource()Landroid/safetycenter/config/SafetySource;
    .registers 1

    .line 71
    iget-object p0, p0, Lcom/android/safetycenter/SafetySourceIssueInfo;->mSafetySource:Landroid/safetycenter/config/SafetySource;

    return-object p0
.end method

.method public getSafetySourceIssue()Landroid/safetycenter/SafetySourceIssue;
    .registers 1

    .line 66
    iget-object p0, p0, Lcom/android/safetycenter/SafetySourceIssueInfo;->mSafetySourceIssue:Landroid/safetycenter/SafetySourceIssue;

    return-object p0
.end method

.method public getSafetySourcesGroup()Landroid/safetycenter/config/SafetySourcesGroup;
    .registers 1

    .line 76
    iget-object p0, p0, Lcom/android/safetycenter/SafetySourceIssueInfo;->mSafetySourcesGroup:Landroid/safetycenter/config/SafetySourcesGroup;

    return-object p0
.end method

.method public hashCode()I
    .registers 4

    .line 92
    iget-object v0, p0, Lcom/android/safetycenter/SafetySourceIssueInfo;->mSafetySourceIssue:Landroid/safetycenter/SafetySourceIssue;

    iget-object v1, p0, Lcom/android/safetycenter/SafetySourceIssueInfo;->mSafetySource:Landroid/safetycenter/config/SafetySource;

    iget-object v2, p0, Lcom/android/safetycenter/SafetySourceIssueInfo;->mSafetySourcesGroup:Landroid/safetycenter/config/SafetySourcesGroup;

    iget-object p0, p0, Lcom/android/safetycenter/SafetySourceIssueInfo;->mSafetyCenterIssueKey:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    filled-new-array {v0, v1, v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 98
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SafetySourceIssueInfo{mSafetySourceIssue="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/safetycenter/SafetySourceIssueInfo;->mSafetySourceIssue:Landroid/safetycenter/SafetySourceIssue;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mSafetySource="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/safetycenter/SafetySourceIssueInfo;->mSafetySource:Landroid/safetycenter/config/SafetySource;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mSafetySourcesGroup="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/safetycenter/SafetySourceIssueInfo;->mSafetySourcesGroup:Landroid/safetycenter/config/SafetySourcesGroup;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mSafetyCenterIssueKey="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/safetycenter/SafetySourceIssueInfo;->mSafetyCenterIssueKey:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    .line 106
    invoke-static {p0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIds;->toUserFriendlyString(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
