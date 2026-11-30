.class final Lcom/android/safetycenter/data/DefaultActionOverrideFix;
.super Ljava/lang/Object;
.source "DefaultActionOverrideFix.java"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mPendingIntentFactory:Lcom/android/safetycenter/PendingIntentFactory;

.field private final mSafetyCenterConfigReader:Lcom/android/safetycenter/SafetyCenterConfigReader;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/android/safetycenter/PendingIntentFactory;Lcom/android/safetycenter/SafetyCenterConfigReader;)V
    .registers 4

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    iput-object p1, p0, Lcom/android/safetycenter/data/DefaultActionOverrideFix;->mContext:Landroid/content/Context;

    .line 62
    iput-object p2, p0, Lcom/android/safetycenter/data/DefaultActionOverrideFix;->mPendingIntentFactory:Lcom/android/safetycenter/PendingIntentFactory;

    .line 63
    iput-object p3, p0, Lcom/android/safetycenter/data/DefaultActionOverrideFix;->mSafetyCenterConfigReader:Lcom/android/safetycenter/SafetyCenterConfigReader;

    return-void
.end method

.method private getDefaultIntentForSource(Ljava/lang/String;Ljava/lang/String;I)Landroid/app/PendingIntent;
    .registers 12

    .line 111
    iget-object v0, p0, Lcom/android/safetycenter/data/DefaultActionOverrideFix;->mSafetyCenterConfigReader:Lcom/android/safetycenter/SafetyCenterConfigReader;

    .line 112
    invoke-virtual {v0, p1, p2}, Lcom/android/safetycenter/SafetyCenterConfigReader;->getExternalSafetySource(Ljava/lang/String;Ljava/lang/String;)Lcom/android/safetycenter/SafetyCenterConfigReader$ExternalSafetySource;

    move-result-object v0

    if-nez v0, :cond_a

    const/4 p0, 0x0

    return-object p0

    .line 117
    :cond_a
    iget-object v1, p0, Lcom/android/safetycenter/data/DefaultActionOverrideFix;->mContext:Landroid/content/Context;

    .line 118
    invoke-static {p3, v1}, Lcom/android/permission/util/UserUtils;->isManagedProfile(ILandroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1d

    iget-object v1, p0, Lcom/android/safetycenter/data/DefaultActionOverrideFix;->mContext:Landroid/content/Context;

    .line 119
    invoke-static {p3, v1}, Lcom/android/permission/util/UserUtils;->isProfileRunning(ILandroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_1d

    const/4 v1, 0x1

    :goto_1b
    move v7, v1

    goto :goto_1f

    :cond_1d
    const/4 v1, 0x0

    goto :goto_1b

    .line 121
    :goto_1f
    iget-object v2, p0, Lcom/android/safetycenter/data/DefaultActionOverrideFix;->mPendingIntentFactory:Lcom/android/safetycenter/PendingIntentFactory;

    .line 123
    invoke-virtual {v0}, Lcom/android/safetycenter/SafetyCenterConfigReader$ExternalSafetySource;->getSafetySource()Landroid/safetycenter/config/SafetySource;

    move-result-object p0

    invoke-virtual {p0}, Landroid/safetycenter/config/SafetySource;->getIntentAction()Ljava/lang/String;

    move-result-object v4

    move-object v3, p1

    move-object v5, p2

    move v6, p3

    .line 121
    invoke-virtual/range {v2 .. v7}, Lcom/android/safetycenter/PendingIntentFactory;->getPendingIntent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0
.end method

.method private static maybeOverrideAction(Landroid/safetycenter/SafetySourceIssue$Action;Ljava/util/List;Landroid/app/PendingIntent;)Landroid/safetycenter/SafetySourceIssue$Action;
    .registers 4

    .line 175
    invoke-virtual {p0}, Landroid/safetycenter/SafetySourceIssue$Action;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_e

    .line 176
    invoke-static {p0, p2}, Lcom/android/safetycenter/data/SafetySourceDataOverrides;->overrideActionPendingIntent(Landroid/safetycenter/SafetySourceIssue$Action;Landroid/app/PendingIntent;)Landroid/safetycenter/SafetySourceIssue$Action;

    move-result-object p0

    :cond_e
    return-object p0
.end method

.method private maybeOverrideActionsWithDefaultIntent(Landroid/safetycenter/SafetySourceIssue;Ljava/util/List;Landroid/app/PendingIntent;)Landroid/safetycenter/SafetySourceIssue;
    .registers 7

    .line 132
    invoke-static {p1}, Lcom/android/safetycenter/data/SafetySourceDataOverrides;->copyIssueToBuilderWithoutActions(Landroid/safetycenter/SafetySourceIssue;)Landroid/safetycenter/SafetySourceIssue$Builder;

    move-result-object p0

    .line 134
    invoke-virtual {p1}, Landroid/safetycenter/SafetySourceIssue;->getActions()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    .line 135
    :goto_9
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1f

    .line 137
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/safetycenter/SafetySourceIssue$Action;

    invoke-static {v2, p2, p3}, Lcom/android/safetycenter/data/DefaultActionOverrideFix;->maybeOverrideAction(Landroid/safetycenter/SafetySourceIssue$Action;Ljava/util/List;Landroid/app/PendingIntent;)Landroid/safetycenter/SafetySourceIssue$Action;

    move-result-object v2

    .line 136
    invoke-virtual {p0, v2}, Landroid/safetycenter/SafetySourceIssue$Builder;->addAction(Landroid/safetycenter/SafetySourceIssue$Action;)Landroid/safetycenter/SafetySourceIssue$Builder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 140
    :cond_1f
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-eqz v0, :cond_30

    .line 143
    invoke-virtual {p1}, Landroid/safetycenter/SafetySourceIssue;->getCustomNotification()Landroid/safetycenter/SafetySourceIssue$Notification;

    move-result-object p1

    .line 142
    invoke-static {p1, p2, p3}, Lcom/android/safetycenter/data/DefaultActionOverrideFix;->maybeOverrideNotification(Landroid/safetycenter/SafetySourceIssue$Notification;Ljava/util/List;Landroid/app/PendingIntent;)Landroid/safetycenter/SafetySourceIssue$Notification;

    move-result-object p1

    .line 141
    invoke-virtual {p0, p1}, Landroid/safetycenter/SafetySourceIssue$Builder;->setCustomNotification(Landroid/safetycenter/SafetySourceIssue$Notification;)Landroid/safetycenter/SafetySourceIssue$Builder;

    .line 146
    :cond_30
    invoke-virtual {p0}, Landroid/safetycenter/SafetySourceIssue$Builder;->build()Landroid/safetycenter/SafetySourceIssue;

    move-result-object p0

    return-object p0
.end method

.method private static maybeOverrideNotification(Landroid/safetycenter/SafetySourceIssue$Notification;Ljava/util/List;Landroid/app/PendingIntent;)Landroid/safetycenter/SafetySourceIssue$Notification;
    .registers 6

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 159
    :cond_4
    new-instance v0, Landroid/safetycenter/SafetySourceIssue$Notification$Builder;

    invoke-direct {v0, p0}, Landroid/safetycenter/SafetySourceIssue$Notification$Builder;-><init>(Landroid/safetycenter/SafetySourceIssue$Notification;)V

    .line 160
    invoke-virtual {v0}, Landroid/safetycenter/SafetySourceIssue$Notification$Builder;->clearActions()Landroid/safetycenter/SafetySourceIssue$Notification$Builder;

    move-result-object v0

    .line 162
    invoke-virtual {p0}, Landroid/safetycenter/SafetySourceIssue$Notification;->getActions()Ljava/util/List;

    move-result-object p0

    const/4 v1, 0x0

    .line 163
    :goto_12
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_28

    .line 165
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/safetycenter/SafetySourceIssue$Action;

    invoke-static {v2, p1, p2}, Lcom/android/safetycenter/data/DefaultActionOverrideFix;->maybeOverrideAction(Landroid/safetycenter/SafetySourceIssue$Action;Ljava/util/List;Landroid/app/PendingIntent;)Landroid/safetycenter/SafetySourceIssue$Action;

    move-result-object v2

    .line 164
    invoke-virtual {v0, v2}, Landroid/safetycenter/SafetySourceIssue$Notification$Builder;->addAction(Landroid/safetycenter/SafetySourceIssue$Action;)Landroid/safetycenter/SafetySourceIssue$Notification$Builder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_12

    .line 168
    :cond_28
    invoke-virtual {v0}, Landroid/safetycenter/SafetySourceIssue$Notification$Builder;->build()Landroid/safetycenter/SafetySourceIssue$Notification;

    move-result-object p0

    return-object p0
.end method

.method static shouldApplyFix(Ljava/lang/String;)Z
    .registers 1

    .line 68
    invoke-static {p0}, Lcom/android/safetycenter/SafetyCenterFlags;->getActionsToOverrideWithDefaultIntentForSource(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    .line 69
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method


# virtual methods
.method applyFix(Ljava/lang/String;Landroid/safetycenter/SafetySourceData;Ljava/lang/String;I)Landroid/safetycenter/SafetySourceData;
    .registers 7

    .line 77
    invoke-virtual {p2}, Landroid/safetycenter/SafetySourceData;->getIssues()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_1c

    .line 82
    :cond_b
    invoke-direct {p0, p1, p3, p4}, Lcom/android/safetycenter/data/DefaultActionOverrideFix;->getDefaultIntentForSource(Ljava/lang/String;Ljava/lang/String;I)Landroid/app/PendingIntent;

    move-result-object p3

    if-nez p3, :cond_12

    goto :goto_1c

    .line 89
    :cond_12
    invoke-static {p1}, Lcom/android/safetycenter/SafetyCenterFlags;->getActionsToOverrideWithDefaultIntentForSource(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 90
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p4

    if-eqz p4, :cond_1d

    :goto_1c
    return-object p2

    .line 97
    :cond_1d
    invoke-static {p2}, Lcom/android/safetycenter/data/SafetySourceDataOverrides;->copyDataToBuilderWithoutIssues(Landroid/safetycenter/SafetySourceData;)Landroid/safetycenter/SafetySourceData$Builder;

    move-result-object p4

    .line 98
    invoke-virtual {p2}, Landroid/safetycenter/SafetySourceData;->getIssues()Ljava/util/List;

    move-result-object p2

    const/4 v0, 0x0

    .line 99
    :goto_26
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_3c

    .line 102
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/safetycenter/SafetySourceIssue;

    .line 101
    invoke-direct {p0, v1, p1, p3}, Lcom/android/safetycenter/data/DefaultActionOverrideFix;->maybeOverrideActionsWithDefaultIntent(Landroid/safetycenter/SafetySourceIssue;Ljava/util/List;Landroid/app/PendingIntent;)Landroid/safetycenter/SafetySourceIssue;

    move-result-object v1

    .line 100
    invoke-virtual {p4, v1}, Landroid/safetycenter/SafetySourceData$Builder;->addIssue(Landroid/safetycenter/SafetySourceIssue;)Landroid/safetycenter/SafetySourceData$Builder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_26

    .line 105
    :cond_3c
    invoke-virtual {p4}, Landroid/safetycenter/SafetySourceData$Builder;->build()Landroid/safetycenter/SafetySourceData;

    move-result-object p0

    return-object p0
.end method
