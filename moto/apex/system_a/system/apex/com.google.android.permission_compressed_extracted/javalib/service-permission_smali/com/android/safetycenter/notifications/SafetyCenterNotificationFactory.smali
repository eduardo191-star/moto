.class final Lcom/android/safetycenter/notifications/SafetyCenterNotificationFactory;
.super Ljava/lang/Object;
.source "SafetyCenterNotificationFactory.java"


# static fields
.field private static final SUCCESS_NOTIFICATION_TIMEOUT:Ljava/time/Duration;


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mNotificationChannels:Lcom/android/safetycenter/notifications/SafetyCenterNotificationChannels;

.field private final mSafetyCenterResourcesApk:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-wide/16 v0, 0xa

    .line 61
    invoke-static {v0, v1}, Ljava/time/Duration;->ofSeconds(J)Ljava/time/Duration;

    move-result-object v0

    sput-object v0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationFactory;->SUCCESS_NOTIFICATION_TIMEOUT:Ljava/time/Duration;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/safetycenter/notifications/SafetyCenterNotificationChannels;Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;)V
    .registers 4

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    iput-object p1, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationFactory;->mContext:Landroid/content/Context;

    .line 72
    iput-object p2, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationFactory;->mNotificationChannels:Lcom/android/safetycenter/notifications/SafetyCenterNotificationChannels;

    .line 73
    iput-object p3, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationFactory;->mSafetyCenterResourcesApk:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

    return-void
.end method

.method private getDirectPendingIntentForNonResolvingAction(Landroid/safetycenter/SafetySourceIssue$Action;)Landroid/app/PendingIntent;
    .registers 2

    .line 308
    invoke-virtual {p1}, Landroid/safetycenter/SafetySourceIssue$Action;->getPendingIntent()Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0
.end method

.method private getNotificationColor(I)Ljava/lang/Integer;
    .registers 3

    const/16 v0, 0x190

    if-ne p1, v0, :cond_7

    .line 258
    const-string p1, "notification_tint_critical"

    goto :goto_9

    .line 257
    :cond_7
    const-string p1, "notification_tint_normal"

    .line 260
    :goto_9
    iget-object p0, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationFactory;->mSafetyCenterResourcesApk:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getColorByName(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method private getNotificationExtras()Landroid/os/Bundle;
    .registers 3

    .line 264
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 265
    iget-object p0, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationFactory;->mSafetyCenterResourcesApk:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

    const-string v1, "notification_channel_group_name"

    .line 266
    invoke-virtual {p0, v1}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getStringByName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 267
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_18

    .line 268
    const-string v1, "android.substName"

    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_18
    return-object v0
.end method

.method private getNotificationIcon(I)Landroid/graphics/drawable/Icon;
    .registers 3

    const/16 v0, 0x190

    if-ne p1, v0, :cond_7

    .line 242
    const-string p1, "ic_notification_badge_critical"

    goto :goto_9

    .line 241
    :cond_7
    const-string p1, "ic_notification_badge_general"

    .line 244
    :goto_9
    iget-object v0, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationFactory;->mSafetyCenterResourcesApk:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

    invoke-virtual {v0, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getIconByDrawableName(Ljava/lang/String;)Landroid/graphics/drawable/Icon;

    move-result-object p1

    if-nez p1, :cond_1b

    .line 248
    iget-object p0, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationFactory;->mContext:Landroid/content/Context;

    const p1, 0x1080027

    invoke-static {p0, p1}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    move-result-object p0

    return-object p0

    :cond_1b
    return-object p1
.end method

.method private getPendingIntentForAction(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;Landroid/safetycenter/SafetySourceIssue$Action;)Landroid/app/PendingIntent;
    .registers 4

    .line 283
    invoke-virtual {p2}, Landroid/safetycenter/SafetySourceIssue$Action;->willResolve()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 284
    invoke-direct {p0, p1, p2}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationFactory;->getReceiverPendingIntentForResolvingAction(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;Landroid/safetycenter/SafetySourceIssue$Action;)Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0

    .line 286
    :cond_b
    invoke-direct {p0, p2}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationFactory;->getDirectPendingIntentForNonResolvingAction(Landroid/safetycenter/SafetySourceIssue$Action;)Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0
.end method

.method private getReceiverPendingIntentForResolvingAction(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;Landroid/safetycenter/SafetySourceIssue$Action;)Landroid/app/PendingIntent;
    .registers 4

    .line 298
    invoke-static {}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;->newBuilder()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId$Builder;

    move-result-object v0

    .line 299
    invoke-virtual {v0, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId$Builder;->setSafetyCenterIssueKey(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId$Builder;

    move-result-object p1

    .line 300
    invoke-virtual {p2}, Landroid/safetycenter/SafetySourceIssue$Action;->getId()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId$Builder;->setSafetySourceIssueActionId(Ljava/lang/String;)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId$Builder;

    move-result-object p1

    .line 301
    invoke-virtual {p1}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;

    .line 302
    iget-object p0, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationFactory;->mContext:Landroid/content/Context;

    invoke-static {p0, p1}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationReceiver;->newNotificationActionClickedIntent(Landroid/content/Context;Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;)Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0
.end method

.method private static newSafetyCenterIntent()Landroid/content/Intent;
    .registers 3

    .line 233
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.SAFETY_CENTER"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 235
    const-string v1, "navigation_source_intent_extra"

    const-string v2, "NOTIFICATION"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    return-object v0
.end method

.method private newSafetyCenterPendingIntent(I)Landroid/app/PendingIntent;
    .registers 4

    .line 221
    iget-object p0, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationFactory;->mContext:Landroid/content/Context;

    invoke-static {p1}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationChannels;->getContextAsUser(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/Context;

    move-result-object p0

    if-nez p0, :cond_e

    const/4 p0, 0x0

    return-object p0

    .line 228
    :cond_e
    invoke-static {}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationFactory;->newSafetyCenterIntent()Landroid/content/Intent;

    move-result-object p1

    const/high16 v0, 0x4000000

    const/16 v1, 0x4c5

    .line 225
    invoke-static {p0, v1, p1, v0}, Lcom/android/safetycenter/PendingIntentFactory;->getActivityPendingIntent(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0
.end method

.method private newSafetyCenterPendingIntent(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Landroid/app/PendingIntent;
    .registers 6

    .line 197
    invoke-virtual {p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->getUserId()I

    move-result v0

    invoke-static {v0}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v0

    .line 198
    iget-object p0, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationFactory;->mContext:Landroid/content/Context;

    invoke-static {p0, v0}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationChannels;->getContextAsUser(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/Context;

    move-result-object p0

    if-nez p0, :cond_12

    const/4 p0, 0x0

    return-object p0

    .line 203
    :cond_12
    invoke-static {}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationFactory;->newSafetyCenterIntent()Landroid/content/Intent;

    move-result-object v1

    .line 206
    invoke-static {p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIds;->encodeToString(Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setIdentifier(Ljava/lang/String;)Landroid/content/Intent;

    .line 207
    const-string v2, "android.safetycenter.extra.SAFETY_SOURCE_ID"

    invoke-virtual {p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->getSafetySourceId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 208
    const-string v2, "android.safetycenter.extra.SAFETY_SOURCE_ISSUE_ID"

    invoke-virtual {p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->getSafetySourceIssueId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 209
    const-string p1, "android.safetycenter.extra.SAFETY_SOURCE_USER_HANDLE"

    invoke-virtual {v1, p1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const/16 p1, 0x4c5

    const/high16 v0, 0x4000000

    .line 211
    invoke-static {p0, p1, v1, v0}, Lcom/android/safetycenter/PendingIntentFactory;->getActivityPendingIntent(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0
.end method

.method private toNotificationAction(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;Landroid/safetycenter/SafetySourceIssue$Action;)Landroid/app/Notification$Action;
    .registers 4

    .line 275
    invoke-direct {p0, p1, p2}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationFactory;->getPendingIntentForAction(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;Landroid/safetycenter/SafetySourceIssue$Action;)Landroid/app/PendingIntent;

    move-result-object p0

    .line 276
    new-instance p1, Landroid/app/Notification$Action$Builder;

    const/4 v0, 0x0

    .line 277
    invoke-virtual {p2}, Landroid/safetycenter/SafetySourceIssue$Action;->getLabel()Ljava/lang/CharSequence;

    move-result-object p2

    invoke-direct {p1, v0, p2, p0}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 278
    invoke-virtual {p1}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method newNotificationForIssue(Landroid/app/NotificationManager;Landroid/safetycenter/SafetySourceIssue;Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Landroid/app/Notification;
    .registers 10

    .line 134
    iget-object v0, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationFactory;->mNotificationChannels:Lcom/android/safetycenter/notifications/SafetyCenterNotificationChannels;

    invoke-virtual {v0, p1, p2}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationChannels;->getCreatedChannelId(Landroid/app/NotificationManager;Landroid/safetycenter/SafetySourceIssue;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_a

    return-object v0

    .line 139
    :cond_a
    invoke-virtual {p2}, Landroid/safetycenter/SafetySourceIssue;->getTitle()Ljava/lang/CharSequence;

    move-result-object v1

    .line 140
    invoke-virtual {p2}, Landroid/safetycenter/SafetySourceIssue;->getSummary()Ljava/lang/CharSequence;

    move-result-object v2

    .line 141
    invoke-virtual {p2}, Landroid/safetycenter/SafetySourceIssue;->getActions()Ljava/util/List;

    move-result-object v3

    .line 143
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v4

    if-eqz v4, :cond_2e

    .line 144
    invoke-virtual {p2}, Landroid/safetycenter/SafetySourceIssue;->getCustomNotification()Landroid/safetycenter/SafetySourceIssue$Notification;

    move-result-object v4

    if-eqz v4, :cond_2e

    .line 146
    invoke-virtual {v4}, Landroid/safetycenter/SafetySourceIssue$Notification;->getTitle()Ljava/lang/CharSequence;

    move-result-object v1

    .line 147
    invoke-virtual {v4}, Landroid/safetycenter/SafetySourceIssue$Notification;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    .line 148
    invoke-virtual {v4}, Landroid/safetycenter/SafetySourceIssue$Notification;->getActions()Ljava/util/List;

    move-result-object v3

    .line 152
    :cond_2e
    invoke-direct {p0, p3}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationFactory;->newSafetyCenterPendingIntent(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Landroid/app/PendingIntent;

    move-result-object v4

    if-nez v4, :cond_35

    return-object v0

    .line 157
    :cond_35
    new-instance v0, Landroid/app/Notification$Builder;

    iget-object v5, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationFactory;->mContext:Landroid/content/Context;

    invoke-direct {v0, v5, p1}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 159
    invoke-virtual {p2}, Landroid/safetycenter/SafetySourceIssue;->getSeverityLevel()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationFactory;->getNotificationIcon(I)Landroid/graphics/drawable/Icon;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/app/Notification$Builder;->setSmallIcon(Landroid/graphics/drawable/Icon;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 160
    invoke-direct {p0}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationFactory;->getNotificationExtras()Landroid/os/Bundle;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/Notification$Builder;->setExtras(Landroid/os/Bundle;)Landroid/app/Notification$Builder;

    move-result-object p1

    const/4 v0, 0x1

    .line 161
    invoke-virtual {p1, v0}, Landroid/app/Notification$Builder;->setShowWhen(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 162
    invoke-virtual {p1, v1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 163
    invoke-virtual {p1, v2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 164
    invoke-virtual {p1, v4}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p1

    iget-object v1, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationFactory;->mContext:Landroid/content/Context;

    .line 166
    invoke-static {v1, p3}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationReceiver;->newNotificationDismissedIntent(Landroid/content/Context;Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Landroid/app/PendingIntent;

    move-result-object v1

    .line 165
    invoke-virtual {p1, v1}, Landroid/app/Notification$Builder;->setDeleteIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 169
    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v1

    const/16 v4, 0x14

    if-le v1, v4, :cond_7f

    .line 170
    new-instance v1, Landroid/app/Notification$BigTextStyle;

    invoke-direct {v1}, Landroid/app/Notification$BigTextStyle;-><init>()V

    invoke-virtual {v1, v2}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    .line 173
    :cond_7f
    invoke-virtual {p2}, Landroid/safetycenter/SafetySourceIssue;->getSeverityLevel()I

    move-result v1

    invoke-direct {p0, v1}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationFactory;->getNotificationColor(I)Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_90

    .line 175
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/app/Notification$Builder;->setColor(I)Landroid/app/Notification$Builder;

    :cond_90
    const/4 v1, 0x0

    .line 178
    :goto_91
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_a7

    .line 180
    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/safetycenter/SafetySourceIssue$Action;

    invoke-direct {p0, p3, v2}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationFactory;->toNotificationAction(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;Landroid/safetycenter/SafetySourceIssue$Action;)Landroid/app/Notification$Action;

    move-result-object v2

    .line 181
    invoke-virtual {p1, v2}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_91

    .line 184
    :cond_a7
    invoke-virtual {p2}, Landroid/safetycenter/SafetySourceIssue;->getSeverityLevel()I

    move-result p0

    const/16 p2, 0xc8

    if-ne p0, p2, :cond_b2

    .line 185
    invoke-virtual {p1, v0}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    .line 188
    :cond_b2
    invoke-virtual {p1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p0

    return-object p0
.end method

.method newNotificationForSuccessfulAction(Landroid/app/NotificationManager;Landroid/safetycenter/SafetySourceIssue;Landroid/safetycenter/SafetySourceIssue$Action;I)Landroid/app/Notification;
    .registers 7

    .line 89
    invoke-virtual {p3}, Landroid/safetycenter/SafetySourceIssue$Action;->getSuccessMessage()Ljava/lang/CharSequence;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return-object v1

    .line 93
    :cond_8
    iget-object v0, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationFactory;->mNotificationChannels:Lcom/android/safetycenter/notifications/SafetyCenterNotificationChannels;

    invoke-virtual {v0, p1, p2}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationChannels;->getCreatedChannelId(Landroid/app/NotificationManager;Landroid/safetycenter/SafetySourceIssue;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_11

    return-object v1

    .line 98
    :cond_11
    invoke-direct {p0, p4}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationFactory;->newSafetyCenterPendingIntent(I)Landroid/app/PendingIntent;

    move-result-object p2

    if-nez p2, :cond_18

    return-object v1

    .line 103
    :cond_18
    new-instance p4, Landroid/app/Notification$Builder;

    iget-object v0, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationFactory;->mContext:Landroid/content/Context;

    invoke-direct {p4, v0, p1}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const/16 p1, 0xc8

    .line 106
    invoke-direct {p0, p1}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationFactory;->getNotificationIcon(I)Landroid/graphics/drawable/Icon;

    move-result-object v0

    .line 105
    invoke-virtual {p4, v0}, Landroid/app/Notification$Builder;->setSmallIcon(Landroid/graphics/drawable/Icon;)Landroid/app/Notification$Builder;

    move-result-object p4

    .line 107
    invoke-direct {p0}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationFactory;->getNotificationExtras()Landroid/os/Bundle;

    move-result-object v0

    invoke-virtual {p4, v0}, Landroid/app/Notification$Builder;->setExtras(Landroid/os/Bundle;)Landroid/app/Notification$Builder;

    move-result-object p4

    .line 108
    invoke-virtual {p3}, Landroid/safetycenter/SafetySourceIssue$Action;->getSuccessMessage()Ljava/lang/CharSequence;

    move-result-object p3

    invoke-virtual {p4, p3}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p3

    const/4 p4, 0x1

    .line 109
    invoke-virtual {p3, p4}, Landroid/app/Notification$Builder;->setShowWhen(Z)Landroid/app/Notification$Builder;

    move-result-object p3

    sget-object v0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationFactory;->SUCCESS_NOTIFICATION_TIMEOUT:Ljava/time/Duration;

    .line 110
    invoke-virtual {v0}, Ljava/time/Duration;->toMillis()J

    move-result-wide v0

    invoke-virtual {p3, v0, v1}, Landroid/app/Notification$Builder;->setTimeoutAfter(J)Landroid/app/Notification$Builder;

    move-result-object p3

    .line 111
    invoke-virtual {p3, p2}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p2

    .line 112
    invoke-virtual {p2, p4}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object p2

    .line 114
    invoke-direct {p0, p1}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationFactory;->getNotificationColor(I)Ljava/lang/Integer;

    move-result-object p0

    if-eqz p0, :cond_5d

    .line 116
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-virtual {p2, p0}, Landroid/app/Notification$Builder;->setColor(I)Landroid/app/Notification$Builder;

    .line 119
    :cond_5d
    invoke-virtual {p2}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p0

    return-object p0
.end method
