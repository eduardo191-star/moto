.class public final Lcom/android/safetycenter/notifications/SafetyCenterNotificationReceiver;
.super Landroid/content/BroadcastReceiver;
.source "SafetyCenterNotificationReceiver.java"


# instance fields
.field private final mApiLock:Lcom/android/safetycenter/ApiLock;

.field private final mSafetyCenterDataChangeNotifier:Lcom/android/safetycenter/SafetyCenterDataChangeNotifier;

.field private final mSafetyCenterDataManager:Lcom/android/safetycenter/data/SafetyCenterDataManager;

.field private final mService:Lcom/android/safetycenter/SafetyCenterService;


# direct methods
.method public constructor <init>(Lcom/android/safetycenter/SafetyCenterService;Lcom/android/safetycenter/data/SafetyCenterDataManager;Lcom/android/safetycenter/SafetyCenterDataChangeNotifier;Lcom/android/safetycenter/ApiLock;)V
    .registers 5

    .line 144
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 145
    iput-object p1, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationReceiver;->mService:Lcom/android/safetycenter/SafetyCenterService;

    .line 146
    iput-object p2, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationReceiver;->mSafetyCenterDataManager:Lcom/android/safetycenter/data/SafetyCenterDataManager;

    .line 147
    iput-object p3, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationReceiver;->mSafetyCenterDataChangeNotifier:Lcom/android/safetycenter/SafetyCenterDataChangeNotifier;

    .line 148
    iput-object p4, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationReceiver;->mApiLock:Lcom/android/safetycenter/ApiLock;

    return-void
.end method

.method private static getIssueActionIdExtra(Landroid/content/Intent;)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;
    .registers 4

    .line 117
    const-string v0, "com.android.safetycenter.extra.ISSUE_ACTION_ID"

    invoke-virtual {p0, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    .line 118
    const-string v1, "SafetyCenterNR"

    if-nez p0, :cond_11

    .line 119
    const-string p0, "Received notification action broadcast with null issue action id"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 123
    :cond_11
    :try_start_11
    invoke-static {p0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIds;->issueActionIdFromString(Ljava/lang/String;)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;

    move-result-object p0
    :try_end_15
    .catch Ljava/lang/IllegalArgumentException; {:try_start_11 .. :try_end_15} :catch_16

    return-object p0

    :catch_16
    move-exception p0

    .line 125
    const-string v2, "Could not decode the issue action id"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v0
.end method

.method private static getIssueKeyExtra(Landroid/content/Intent;)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;
    .registers 4

    .line 102
    const-string v0, "com.android.safetycenter.extra.ISSUE_KEY"

    invoke-virtual {p0, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    .line 103
    const-string v1, "SafetyCenterNR"

    if-nez p0, :cond_11

    .line 104
    const-string p0, "Received notification dismissed broadcast with null issue key extra"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 108
    :cond_11
    :try_start_11
    invoke-static {p0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIds;->issueKeyFromString(Ljava/lang/String;)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    move-result-object p0
    :try_end_15
    .catch Ljava/lang/IllegalArgumentException; {:try_start_11 .. :try_end_15} :catch_16

    return-object p0

    :catch_16
    move-exception p0

    .line 110
    const-string v2, "Could not decode the issue key extra"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v0
.end method

.method private logNotificationActionClicked(Landroid/content/Context;Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;)V
    .registers 6

    .line 234
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;->getSafetyCenterIssueKey()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    move-result-object v0

    .line 236
    iget-object v1, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationReceiver;->mApiLock:Lcom/android/safetycenter/ApiLock;

    monitor-enter v1

    .line 237
    :try_start_7
    iget-object p0, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationReceiver;->mSafetyCenterDataManager:Lcom/android/safetycenter/data/SafetyCenterDataManager;

    invoke-virtual {p0, v0}, Lcom/android/safetycenter/data/SafetyCenterDataManager;->getSafetySourceIssue(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Landroid/safetycenter/SafetySourceIssue;

    move-result-object p0

    .line 238
    monitor-exit v1
    :try_end_e
    .catchall {:try_start_7 .. :try_end_e} :catchall_30

    if-eqz p0, :cond_2f

    .line 241
    invoke-virtual {v0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->getSafetySourceId()Ljava/lang/String;

    move-result-object v1

    .line 242
    invoke-virtual {v0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->getUserId()I

    move-result v0

    invoke-static {v0, p1}, Lcom/android/safetycenter/UserProfileGroup;->getProfileTypeOfUser(ILandroid/content/Context;)I

    move-result p1

    .line 243
    invoke-virtual {p0}, Landroid/safetycenter/SafetySourceIssue;->getIssueTypeId()Ljava/lang/String;

    move-result-object v0

    .line 244
    invoke-virtual {p0}, Landroid/safetycenter/SafetySourceIssue;->getSeverityLevel()I

    move-result v2

    .line 246
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;->getSafetySourceIssueActionId()Ljava/lang/String;

    move-result-object p2

    .line 245
    invoke-static {p0, p2}, Lcom/android/safetycenter/SafetySourceIssues;->isPrimaryAction(Landroid/safetycenter/SafetySourceIssue;Ljava/lang/String;)Z

    move-result p0

    .line 240
    invoke-static {v1, p1, v0, v2, p0}, Lcom/android/safetycenter/logging/SafetyCenterStatsdLogger;->writeNotificationActionClickedEvent(Ljava/lang/String;ILjava/lang/String;IZ)V

    :cond_2f
    return-void

    :catchall_30
    move-exception p0

    .line 238
    :try_start_31
    monitor-exit v1
    :try_end_32
    .catchall {:try_start_31 .. :try_end_32} :catchall_30

    throw p0
.end method

.method static newNotificationActionClickedIntent(Landroid/content/Context;Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;)Landroid/app/PendingIntent;
    .registers 4

    .line 91
    invoke-static {p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIds;->encodeToString(Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;)Ljava/lang/String;

    move-result-object p1

    .line 92
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.android.safetycenter.action.NOTIFICATION_ACTION_CLICKED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 93
    const-string v1, "com.android.safetycenter.extra.ISSUE_ACTION_ID"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 94
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setIdentifier(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 p1, 0xc000000

    const/4 v1, 0x0

    .line 96
    invoke-static {p0, v1, v0, p1}, Lcom/android/safetycenter/PendingIntentFactory;->getNonProtectedSystemOnlyBroadcastPendingIntent(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0
.end method

.method static newNotificationDismissedIntent(Landroid/content/Context;Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Landroid/app/PendingIntent;
    .registers 4

    .line 74
    invoke-static {p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIds;->encodeToString(Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;)Ljava/lang/String;

    move-result-object p1

    .line 75
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.android.safetycenter.action.NOTIFICATION_DISMISSED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 76
    const-string v1, "com.android.safetycenter.extra.ISSUE_KEY"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 77
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setIdentifier(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 p1, 0xc000000

    const/4 v1, 0x0

    .line 79
    invoke-static {p0, v1, v0, p1}, Lcom/android/safetycenter/PendingIntentFactory;->getNonProtectedSystemOnlyBroadcastPendingIntent(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0
.end method

.method private onNotificationActionClicked(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 223
    invoke-static {p2}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationReceiver;->getIssueActionIdExtra(Landroid/content/Intent;)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;

    move-result-object p2

    if-nez p2, :cond_7

    return-void

    .line 228
    :cond_7
    iget-object v0, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationReceiver;->mService:Lcom/android/safetycenter/SafetyCenterService;

    invoke-virtual {v0, p2}, Lcom/android/safetycenter/SafetyCenterService;->executeIssueActionInternal(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;)V

    .line 229
    invoke-direct {p0, p1, p2}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationReceiver;->logNotificationActionClicked(Landroid/content/Context;Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;)V

    return-void
.end method

.method private onNotificationDismissed(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 8

    .line 198
    invoke-static {p2}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationReceiver;->getIssueKeyExtra(Landroid/content/Intent;)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    move-result-object p2

    if-nez p2, :cond_7

    goto :goto_38

    .line 203
    :cond_7
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->getUserId()I

    move-result v0

    .line 204
    invoke-static {p1, v0}, Lcom/android/safetycenter/UserProfileGroup;->fromUser(Landroid/content/Context;I)Lcom/android/safetycenter/UserProfileGroup;

    move-result-object v1

    .line 207
    iget-object v2, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationReceiver;->mApiLock:Lcom/android/safetycenter/ApiLock;

    monitor-enter v2

    .line 208
    :try_start_12
    iget-object v3, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationReceiver;->mSafetyCenterDataManager:Lcom/android/safetycenter/data/SafetyCenterDataManager;

    invoke-virtual {v3, p2}, Lcom/android/safetycenter/data/SafetyCenterDataManager;->getSafetySourceIssue(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Landroid/safetycenter/SafetySourceIssue;

    move-result-object v3

    .line 209
    iget-object v4, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationReceiver;->mSafetyCenterDataManager:Lcom/android/safetycenter/data/SafetyCenterDataManager;

    invoke-virtual {v4, p2}, Lcom/android/safetycenter/data/SafetyCenterDataManager;->dismissNotification(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)V

    .line 210
    iget-object p0, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationReceiver;->mSafetyCenterDataChangeNotifier:Lcom/android/safetycenter/SafetyCenterDataChangeNotifier;

    invoke-virtual {p0, v1, v0}, Lcom/android/safetycenter/SafetyCenterDataChangeNotifier;->updateDataConsumers(Lcom/android/safetycenter/UserProfileGroup;I)V

    .line 211
    monitor-exit v2
    :try_end_23
    .catchall {:try_start_12 .. :try_end_23} :catchall_39

    if-eqz v3, :cond_38

    .line 215
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->getSafetySourceId()Ljava/lang/String;

    move-result-object p0

    .line 216
    invoke-static {v0, p1}, Lcom/android/safetycenter/UserProfileGroup;->getProfileTypeOfUser(ILandroid/content/Context;)I

    move-result p1

    .line 217
    invoke-virtual {v3}, Landroid/safetycenter/SafetySourceIssue;->getIssueTypeId()Ljava/lang/String;

    move-result-object p2

    .line 218
    invoke-virtual {v3}, Landroid/safetycenter/SafetySourceIssue;->getSeverityLevel()I

    move-result v0

    .line 214
    invoke-static {p0, p1, p2, v0}, Lcom/android/safetycenter/logging/SafetyCenterStatsdLogger;->writeNotificationDismissedEvent(Ljava/lang/String;ILjava/lang/String;I)V

    :cond_38
    :goto_38
    return-void

    :catchall_39
    move-exception p0

    .line 211
    :try_start_3a
    monitor-exit v2
    :try_end_3b
    .catchall {:try_start_3a .. :try_end_3b} :catchall_39

    throw p0
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 6

    .line 166
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getSafetyCenterEnabled()Z

    move-result v0

    const-string v1, "SafetyCenterNR"

    if-nez v0, :cond_e

    .line 167
    const-string p0, "Received notification broadcast but Safety Center is disabled"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 171
    :cond_e
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getNotificationsEnabled()Z

    move-result v0

    if-nez v0, :cond_1a

    .line 173
    const-string p0, "Received notification broadcast but notifications are disabled"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 177
    :cond_1a
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_26

    .line 179
    const-string p0, "Received broadcast with null action"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 182
    :cond_26
    const-string v2, "Received broadcast with action: "

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 184
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    const-string v2, "com.android.safetycenter.action.NOTIFICATION_DISMISSED"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_50

    const-string v2, "com.android.safetycenter.action.NOTIFICATION_ACTION_CLICKED"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4c

    .line 192
    const-string p0, "Received broadcast with unrecognized action: "

    invoke-virtual {p0, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 189
    :cond_4c
    invoke-direct {p0, p1, p2}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationReceiver;->onNotificationActionClicked(Landroid/content/Context;Landroid/content/Intent;)V

    return-void

    .line 186
    :cond_50
    invoke-direct {p0, p1, p2}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationReceiver;->onNotificationDismissed(Landroid/content/Context;Landroid/content/Intent;)V

    return-void
.end method

.method public register(Landroid/content/Context;)V
    .registers 4

    .line 158
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 159
    const-string v1, "com.android.safetycenter.action.NOTIFICATION_DISMISSED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 160
    const-string v1, "com.android.safetycenter.action.NOTIFICATION_ACTION_CLICKED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const/4 v1, 0x4

    .line 161
    invoke-virtual {p1, p0, v0, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    return-void
.end method
