.class abstract Lcom/android/safetycenter/data/SafetySourceDataOverrides;
.super Ljava/lang/Object;
.source "SafetySourceDataOverrides.java"


# direct methods
.method static copyDataToBuilderWithoutIssues(Landroid/safetycenter/SafetySourceData;)Landroid/safetycenter/SafetySourceData$Builder;
    .registers 2

    .line 30
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 31
    new-instance v0, Landroid/safetycenter/SafetySourceData$Builder;

    invoke-direct {v0, p0}, Landroid/safetycenter/SafetySourceData$Builder;-><init>(Landroid/safetycenter/SafetySourceData;)V

    invoke-virtual {v0}, Landroid/safetycenter/SafetySourceData$Builder;->clearIssues()Landroid/safetycenter/SafetySourceData$Builder;

    move-result-object p0

    return-object p0

    .line 35
    :cond_10
    new-instance v0, Landroid/safetycenter/SafetySourceData$Builder;

    invoke-direct {v0}, Landroid/safetycenter/SafetySourceData$Builder;-><init>()V

    invoke-virtual {p0}, Landroid/safetycenter/SafetySourceData;->getStatus()Landroid/safetycenter/SafetySourceStatus;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/safetycenter/SafetySourceData$Builder;->setStatus(Landroid/safetycenter/SafetySourceStatus;)Landroid/safetycenter/SafetySourceData$Builder;

    move-result-object p0

    return-object p0
.end method

.method static copyIssueToBuilderWithoutActions(Landroid/safetycenter/SafetySourceIssue;)Landroid/safetycenter/SafetySourceIssue$Builder;
    .registers 7

    .line 52
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 53
    new-instance v0, Landroid/safetycenter/SafetySourceIssue$Builder;

    invoke-direct {v0, p0}, Landroid/safetycenter/SafetySourceIssue$Builder;-><init>(Landroid/safetycenter/SafetySourceIssue;)V

    invoke-virtual {v0}, Landroid/safetycenter/SafetySourceIssue$Builder;->clearActions()Landroid/safetycenter/SafetySourceIssue$Builder;

    move-result-object p0

    return-object p0

    .line 57
    :cond_10
    new-instance v0, Landroid/safetycenter/SafetySourceIssue$Builder;

    .line 58
    invoke-virtual {p0}, Landroid/safetycenter/SafetySourceIssue;->getId()Ljava/lang/String;

    move-result-object v1

    .line 59
    invoke-virtual {p0}, Landroid/safetycenter/SafetySourceIssue;->getTitle()Ljava/lang/CharSequence;

    move-result-object v2

    .line 60
    invoke-virtual {p0}, Landroid/safetycenter/SafetySourceIssue;->getSummary()Ljava/lang/CharSequence;

    move-result-object v3

    .line 61
    invoke-virtual {p0}, Landroid/safetycenter/SafetySourceIssue;->getSeverityLevel()I

    move-result v4

    .line 62
    invoke-virtual {p0}, Landroid/safetycenter/SafetySourceIssue;->getIssueTypeId()Ljava/lang/String;

    move-result-object v5

    invoke-direct/range {v0 .. v5}, Landroid/safetycenter/SafetySourceIssue$Builder;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/String;)V

    .line 63
    invoke-virtual {p0}, Landroid/safetycenter/SafetySourceIssue;->getIssueCategory()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/safetycenter/SafetySourceIssue$Builder;->setIssueCategory(I)Landroid/safetycenter/SafetySourceIssue$Builder;

    move-result-object v0

    .line 64
    invoke-virtual {p0}, Landroid/safetycenter/SafetySourceIssue;->getSubtitle()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/safetycenter/SafetySourceIssue$Builder;->setSubtitle(Ljava/lang/CharSequence;)Landroid/safetycenter/SafetySourceIssue$Builder;

    move-result-object v0

    .line 65
    invoke-virtual {p0}, Landroid/safetycenter/SafetySourceIssue;->getOnDismissPendingIntent()Landroid/app/PendingIntent;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/safetycenter/SafetySourceIssue$Builder;->setOnDismissPendingIntent(Landroid/app/PendingIntent;)Landroid/safetycenter/SafetySourceIssue$Builder;

    move-result-object p0

    return-object p0
.end method

.method static copyStatusToBuilder(Landroid/safetycenter/SafetySourceStatus;)Landroid/safetycenter/SafetySourceStatus$Builder;
    .registers 5

    .line 39
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 40
    new-instance v0, Landroid/safetycenter/SafetySourceStatus$Builder;

    invoke-direct {v0, p0}, Landroid/safetycenter/SafetySourceStatus$Builder;-><init>(Landroid/safetycenter/SafetySourceStatus;)V

    return-object v0

    .line 44
    :cond_c
    new-instance v0, Landroid/safetycenter/SafetySourceStatus$Builder;

    .line 45
    invoke-virtual {p0}, Landroid/safetycenter/SafetySourceStatus;->getTitle()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {p0}, Landroid/safetycenter/SafetySourceStatus;->getSummary()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {p0}, Landroid/safetycenter/SafetySourceStatus;->getSeverityLevel()I

    move-result v3

    invoke-direct {v0, v1, v2, v3}, Landroid/safetycenter/SafetySourceStatus$Builder;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;I)V

    .line 46
    invoke-virtual {p0}, Landroid/safetycenter/SafetySourceStatus;->getPendingIntent()Landroid/app/PendingIntent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/safetycenter/SafetySourceStatus$Builder;->setPendingIntent(Landroid/app/PendingIntent;)Landroid/safetycenter/SafetySourceStatus$Builder;

    move-result-object v0

    .line 47
    invoke-virtual {p0}, Landroid/safetycenter/SafetySourceStatus;->isEnabled()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/safetycenter/SafetySourceStatus$Builder;->setEnabled(Z)Landroid/safetycenter/SafetySourceStatus$Builder;

    move-result-object v0

    .line 48
    invoke-virtual {p0}, Landroid/safetycenter/SafetySourceStatus;->getIconAction()Landroid/safetycenter/SafetySourceStatus$IconAction;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/safetycenter/SafetySourceStatus$Builder;->setIconAction(Landroid/safetycenter/SafetySourceStatus$IconAction;)Landroid/safetycenter/SafetySourceStatus$Builder;

    move-result-object p0

    return-object p0
.end method

.method static overrideActionPendingIntent(Landroid/safetycenter/SafetySourceIssue$Action;Landroid/app/PendingIntent;)Landroid/safetycenter/SafetySourceIssue$Action;
    .registers 5

    .line 75
    new-instance v0, Landroid/safetycenter/SafetySourceIssue$Action$Builder;

    .line 76
    invoke-virtual {p0}, Landroid/safetycenter/SafetySourceIssue$Action;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Landroid/safetycenter/SafetySourceIssue$Action;->getLabel()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-direct {v0, v1, v2, p1}, Landroid/safetycenter/SafetySourceIssue$Action$Builder;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 77
    invoke-virtual {p0}, Landroid/safetycenter/SafetySourceIssue$Action;->willResolve()Z

    move-result p1

    invoke-virtual {v0, p1}, Landroid/safetycenter/SafetySourceIssue$Action$Builder;->setWillResolve(Z)Landroid/safetycenter/SafetySourceIssue$Action$Builder;

    move-result-object p1

    .line 78
    invoke-virtual {p0}, Landroid/safetycenter/SafetySourceIssue$Action;->getSuccessMessage()Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/safetycenter/SafetySourceIssue$Action$Builder;->setSuccessMessage(Ljava/lang/CharSequence;)Landroid/safetycenter/SafetySourceIssue$Action$Builder;

    move-result-object p0

    .line 79
    invoke-virtual {p0}, Landroid/safetycenter/SafetySourceIssue$Action$Builder;->build()Landroid/safetycenter/SafetySourceIssue$Action;

    move-result-object p0

    return-object p0
.end method
