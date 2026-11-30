.class abstract Lcom/android/safetycenter/data/AndroidLockScreenFix;
.super Ljava/lang/Object;
.source "AndroidLockScreenFix.java"


# direct methods
.method static applyFix(Landroid/content/Context;Landroid/safetycenter/SafetySourceData;)Landroid/safetycenter/SafetySourceData;
    .registers 5

    .line 84
    invoke-static {p1}, Lcom/android/safetycenter/data/SafetySourceDataOverrides;->copyDataToBuilderWithoutIssues(Landroid/safetycenter/SafetySourceData;)Landroid/safetycenter/SafetySourceData$Builder;

    move-result-object v0

    .line 86
    invoke-virtual {p1}, Landroid/safetycenter/SafetySourceData;->getStatus()Landroid/safetycenter/SafetySourceStatus;

    move-result-object v1

    if-eqz v1, :cond_11

    .line 88
    invoke-static {p0, v1}, Lcom/android/safetycenter/data/AndroidLockScreenFix;->overrideTiramisuSafetySourceStatus(Landroid/content/Context;Landroid/safetycenter/SafetySourceStatus;)Landroid/safetycenter/SafetySourceStatus;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/safetycenter/SafetySourceData$Builder;->setStatus(Landroid/safetycenter/SafetySourceStatus;)Landroid/safetycenter/SafetySourceData$Builder;

    .line 91
    :cond_11
    invoke-virtual {p1}, Landroid/safetycenter/SafetySourceData;->getIssues()Ljava/util/List;

    move-result-object p1

    const/4 v1, 0x0

    .line 92
    :goto_16
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2c

    .line 93
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/safetycenter/SafetySourceIssue;

    invoke-static {p0, v2}, Lcom/android/safetycenter/data/AndroidLockScreenFix;->overrideTiramisuIssue(Landroid/content/Context;Landroid/safetycenter/SafetySourceIssue;)Landroid/safetycenter/SafetySourceIssue;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/safetycenter/SafetySourceData$Builder;->addIssue(Landroid/safetycenter/SafetySourceIssue;)Landroid/safetycenter/SafetySourceData$Builder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_16

    .line 96
    :cond_2c
    invoke-virtual {v0}, Landroid/safetycenter/SafetySourceData$Builder;->build()Landroid/safetycenter/SafetySourceData;

    move-result-object p0

    return-object p0
.end method

.method private static hasFixedSettingsIssue(Landroid/content/Context;)Z
    .registers 4

    .line 201
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 202
    const-string v1, "bool"

    .line 206
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    .line 203
    const-string v2, "config_isSafetyCenterLockScreenPendingIntentFixed"

    invoke-virtual {v0, v2, v1, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    if-eqz p0, :cond_17

    .line 208
    invoke-virtual {v0, p0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0

    return p0

    :cond_17
    const/4 p0, 0x0

    return p0
.end method

.method private static newBaseLockScreenIntent(Ljava/lang/String;)Landroid/content/Intent;
    .registers 5

    .line 214
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MAIN"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    new-instance v1, Landroid/content/ComponentName;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".SubSettings"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 215
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object p0

    const-string v0, ":settings:source_metrics"

    const/16 v1, 0x77d

    .line 218
    invoke-virtual {p0, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p0

    return-object p0
.end method

.method private static newLockScreenIconActionIntent(Ljava/lang/String;)Landroid/content/Intent;
    .registers 3

    .line 230
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".security.screenlock.ScreenLockSettings"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 231
    invoke-static {p0}, Lcom/android/safetycenter/data/AndroidLockScreenFix;->newBaseLockScreenIntent(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    const-string v1, ":settings:show_fragment"

    .line 232
    invoke-virtual {p0, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    const-string v0, "page_transition_type"

    const/4 v1, 0x0

    .line 233
    invoke-virtual {p0, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p0

    return-object p0
.end method

.method private static newLockScreenIntent(Ljava/lang/String;)Landroid/content/Intent;
    .registers 3

    .line 222
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".password.ChooseLockGeneric$ChooseLockGenericFragment"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 224
    invoke-static {p0}, Lcom/android/safetycenter/data/AndroidLockScreenFix;->newBaseLockScreenIntent(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    const-string v1, ":settings:show_fragment"

    .line 225
    invoke-virtual {p0, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    const-string v0, "page_transition_type"

    const/4 v1, 0x1

    .line 226
    invoke-virtual {p0, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p0

    return-object p0
.end method

.method private static overridePendingIntent(Landroid/content/Context;Landroid/app/PendingIntent;Z)Landroid/app/PendingIntent;
    .registers 7

    .line 152
    invoke-virtual {p1}, Landroid/app/PendingIntent;->getCreatorPackage()Ljava/lang/String;

    move-result-object v0

    .line 153
    invoke-virtual {p1}, Landroid/app/PendingIntent;->getCreatorUserHandle()Landroid/os/UserHandle;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v1

    .line 155
    invoke-static {p0, v0, v1}, Lcom/android/safetycenter/PendingIntentFactory;->createPackageContextAsUser(Landroid/content/Context;Ljava/lang/String;I)Landroid/content/Context;

    move-result-object p0

    if-nez p0, :cond_13

    goto :goto_2e

    .line 160
    :cond_13
    invoke-static {p0}, Lcom/android/safetycenter/data/AndroidLockScreenFix;->hasFixedSettingsIssue(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1a

    goto :goto_2e

    .line 167
    :cond_1a
    invoke-static {v0}, Lcom/android/safetycenter/data/AndroidLockScreenFix;->newBaseLockScreenIntent(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const/high16 v2, 0x24000000

    const/4 v3, 0x0

    .line 164
    invoke-static {p0, v3, v1, v2}, Lcom/android/safetycenter/PendingIntentFactory;->getNullableActivityPendingIntent(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    if-nez v1, :cond_28

    goto :goto_2e

    .line 173
    :cond_28
    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2f

    :goto_2e
    return-object p1

    :cond_2f
    const/high16 p1, 0x4000000

    .line 182
    const-string v1, "AndroidLockScreenFix"

    if-eqz p2, :cond_44

    .line 183
    const-string p2, "Replacing AndroidLockScreen icon action pending intent"

    invoke-static {v1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p2, 0x2

    .line 189
    invoke-static {v0}, Lcom/android/safetycenter/data/AndroidLockScreenFix;->newLockScreenIconActionIntent(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 186
    invoke-static {p0, p2, v0, p1}, Lcom/android/safetycenter/PendingIntentFactory;->getActivityPendingIntent(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0

    .line 192
    :cond_44
    const-string p2, "Replacing AndroidLockScreen entry or issue pending intent"

    invoke-static {v1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p2, 0x1

    .line 196
    invoke-static {v0}, Lcom/android/safetycenter/data/AndroidLockScreenFix;->newLockScreenIntent(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 193
    invoke-static {p0, p2, v0, p1}, Lcom/android/safetycenter/PendingIntentFactory;->getActivityPendingIntent(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0
.end method

.method private static overrideTiramisuIconAction(Landroid/content/Context;Landroid/safetycenter/SafetySourceStatus$IconAction;)Landroid/safetycenter/SafetySourceStatus$IconAction;
    .registers 5

    .line 122
    new-instance v0, Landroid/safetycenter/SafetySourceStatus$IconAction;

    .line 123
    invoke-virtual {p1}, Landroid/safetycenter/SafetySourceStatus$IconAction;->getIconType()I

    move-result v1

    .line 125
    invoke-virtual {p1}, Landroid/safetycenter/SafetySourceStatus$IconAction;->getPendingIntent()Landroid/app/PendingIntent;

    move-result-object p1

    const/4 v2, 0x1

    .line 124
    invoke-static {p0, p1, v2}, Lcom/android/safetycenter/data/AndroidLockScreenFix;->overridePendingIntent(Landroid/content/Context;Landroid/app/PendingIntent;Z)Landroid/app/PendingIntent;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Landroid/safetycenter/SafetySourceStatus$IconAction;-><init>(ILandroid/app/PendingIntent;)V

    return-object v0
.end method

.method private static overrideTiramisuIssue(Landroid/content/Context;Landroid/safetycenter/SafetySourceIssue;)Landroid/safetycenter/SafetySourceIssue;
    .registers 5

    .line 131
    invoke-static {p1}, Lcom/android/safetycenter/data/SafetySourceDataOverrides;->copyIssueToBuilderWithoutActions(Landroid/safetycenter/SafetySourceIssue;)Landroid/safetycenter/SafetySourceIssue$Builder;

    move-result-object v0

    .line 133
    invoke-virtual {p1}, Landroid/safetycenter/SafetySourceIssue;->getActions()Ljava/util/List;

    move-result-object p1

    const/4 v1, 0x0

    .line 134
    :goto_9
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1f

    .line 135
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/safetycenter/SafetySourceIssue$Action;

    .line 136
    invoke-static {p0, v2}, Lcom/android/safetycenter/data/AndroidLockScreenFix;->overrideTiramisuIssueAction(Landroid/content/Context;Landroid/safetycenter/SafetySourceIssue$Action;)Landroid/safetycenter/SafetySourceIssue$Action;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/safetycenter/SafetySourceIssue$Builder;->addAction(Landroid/safetycenter/SafetySourceIssue$Action;)Landroid/safetycenter/SafetySourceIssue$Builder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 139
    :cond_1f
    invoke-virtual {v0}, Landroid/safetycenter/SafetySourceIssue$Builder;->build()Landroid/safetycenter/SafetySourceIssue;

    move-result-object p0

    return-object p0
.end method

.method private static overrideTiramisuIssueAction(Landroid/content/Context;Landroid/safetycenter/SafetySourceIssue$Action;)Landroid/safetycenter/SafetySourceIssue$Action;
    .registers 4

    .line 146
    invoke-virtual {p1}, Landroid/safetycenter/SafetySourceIssue$Action;->getPendingIntent()Landroid/app/PendingIntent;

    move-result-object v0

    const/4 v1, 0x0

    .line 145
    invoke-static {p0, v0, v1}, Lcom/android/safetycenter/data/AndroidLockScreenFix;->overridePendingIntent(Landroid/content/Context;Landroid/app/PendingIntent;Z)Landroid/app/PendingIntent;

    move-result-object p0

    .line 147
    invoke-static {p1, p0}, Lcom/android/safetycenter/data/SafetySourceDataOverrides;->overrideActionPendingIntent(Landroid/safetycenter/SafetySourceIssue$Action;Landroid/app/PendingIntent;)Landroid/safetycenter/SafetySourceIssue$Action;

    move-result-object p0

    return-object p0
.end method

.method private static overrideTiramisuSafetySourceStatus(Landroid/content/Context;Landroid/safetycenter/SafetySourceStatus;)Landroid/safetycenter/SafetySourceStatus;
    .registers 5

    .line 102
    invoke-static {p1}, Lcom/android/safetycenter/data/SafetySourceDataOverrides;->copyStatusToBuilder(Landroid/safetycenter/SafetySourceStatus;)Landroid/safetycenter/SafetySourceStatus$Builder;

    move-result-object v0

    .line 104
    invoke-virtual {p1}, Landroid/safetycenter/SafetySourceStatus;->getPendingIntent()Landroid/app/PendingIntent;

    move-result-object v1

    if-eqz v1, :cond_12

    const/4 v2, 0x0

    .line 107
    invoke-static {p0, v1, v2}, Lcom/android/safetycenter/data/AndroidLockScreenFix;->overridePendingIntent(Landroid/content/Context;Landroid/app/PendingIntent;Z)Landroid/app/PendingIntent;

    move-result-object v1

    .line 106
    invoke-virtual {v0, v1}, Landroid/safetycenter/SafetySourceStatus$Builder;->setPendingIntent(Landroid/app/PendingIntent;)Landroid/safetycenter/SafetySourceStatus$Builder;

    .line 111
    :cond_12
    invoke-virtual {p1}, Landroid/safetycenter/SafetySourceStatus;->getIconAction()Landroid/safetycenter/SafetySourceStatus$IconAction;

    move-result-object v1

    if-eqz v1, :cond_23

    .line 114
    invoke-virtual {p1}, Landroid/safetycenter/SafetySourceStatus;->getIconAction()Landroid/safetycenter/SafetySourceStatus$IconAction;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/safetycenter/data/AndroidLockScreenFix;->overrideTiramisuIconAction(Landroid/content/Context;Landroid/safetycenter/SafetySourceStatus$IconAction;)Landroid/safetycenter/SafetySourceStatus$IconAction;

    move-result-object p0

    .line 113
    invoke-virtual {v0, p0}, Landroid/safetycenter/SafetySourceStatus$Builder;->setIconAction(Landroid/safetycenter/SafetySourceStatus$IconAction;)Landroid/safetycenter/SafetySourceStatus$Builder;

    .line 117
    :cond_23
    invoke-virtual {v0}, Landroid/safetycenter/SafetySourceStatus$Builder;->build()Landroid/safetycenter/SafetySourceStatus;

    move-result-object p0

    return-object p0
.end method

.method static shouldApplyFix(Ljava/lang/String;)Z
    .registers 3

    .line 55
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return v1

    .line 61
    :cond_8
    const-string v0, "AndroidLockScreen"

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_11

    return v1

    .line 64
    :cond_11
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getReplaceLockScreenIconAction()Z

    move-result p0

    return p0
.end method
