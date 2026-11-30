.class public final Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;
.super Ljava/lang/Object;
.source "SafetyCenterNotificationSender.java"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mNotificationFactory:Lcom/android/safetycenter/notifications/SafetyCenterNotificationFactory;

.field private final mNotifiedIssues:Landroid/util/ArrayMap;

.field private final mSafetyCenterDataManager:Lcom/android/safetycenter/data/SafetyCenterDataManager;


# direct methods
.method private constructor <init>(Landroid/content/Context;Lcom/android/safetycenter/notifications/SafetyCenterNotificationFactory;Lcom/android/safetycenter/data/SafetyCenterDataManager;)V
    .registers 5

    .line 115
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 109
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->mNotifiedIssues:Landroid/util/ArrayMap;

    .line 116
    iput-object p1, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->mContext:Landroid/content/Context;

    .line 117
    iput-object p2, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->mNotificationFactory:Lcom/android/safetycenter/notifications/SafetyCenterNotificationFactory;

    .line 118
    iput-object p3, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->mSafetyCenterDataManager:Lcom/android/safetycenter/data/SafetyCenterDataManager;

    return-void
.end method

.method private areNotificationsAllowedForSource(Landroid/safetycenter/config/SafetySource;)Z
    .registers 2

    .line 360
    invoke-direct {p0}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->isNotificationControlConfigOnly()Z

    move-result p0

    if-eqz p0, :cond_b

    .line 361
    invoke-virtual {p1}, Landroid/safetycenter/config/SafetySource;->areNotificationsAllowed()Z

    move-result p0

    return p0

    .line 364
    :cond_b
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result p0

    if-eqz p0, :cond_19

    .line 365
    invoke-virtual {p1}, Landroid/safetycenter/config/SafetySource;->areNotificationsAllowed()Z

    move-result p0

    if-eqz p0, :cond_19

    const/4 p0, 0x1

    return p0

    .line 369
    :cond_19
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getNotificationsAllowedSourceIds()Landroid/util/ArraySet;

    move-result-object p0

    invoke-virtual {p1}, Landroid/safetycenter/config/SafetySource;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private canNotifyDelayedIssueNow(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Z
    .registers 4

    .line 380
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getNotificationsMinDelay()Ljava/time/Duration;

    move-result-object v0

    .line 381
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/time/Instant;->minus(Ljava/time/temporal/TemporalAmount;)Ljava/time/Instant;

    move-result-object v0

    .line 382
    iget-object p0, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->mSafetyCenterDataManager:Lcom/android/safetycenter/data/SafetyCenterDataManager;

    invoke-virtual {p0, p1}, Lcom/android/safetycenter/data/SafetyCenterDataManager;->getIssueFirstSeenAt(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Ljava/time/Instant;

    move-result-object p0

    if-eqz p0, :cond_1c

    .line 383
    invoke-virtual {p0, v0}, Ljava/time/Instant;->isBefore(Ljava/time/Instant;)Z

    move-result p0

    if-eqz p0, :cond_1c

    const/4 p0, 0x1

    return p0

    :cond_1c
    const/4 p0, 0x0

    return p0
.end method

.method private cancelNotificationFromSystem(Landroid/app/NotificationManager;Ljava/lang/String;)V
    .registers 5

    .line 472
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    const/16 p0, 0x929

    .line 474
    :try_start_6
    invoke-virtual {p1, p2, p0}, Landroid/app/NotificationManager;->cancel(Ljava/lang/String;I)V
    :try_end_9
    .catchall {:try_start_6 .. :try_end_9} :catchall_d

    .line 478
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_d
    move-exception p0

    .line 476
    :try_start_e
    const-string p1, "SafetyCenterNS"

    const-string p2, "Unable to cancel system notification"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_15
    .catchall {:try_start_e .. :try_end_15} :catchall_19

    .line 478
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_19
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 479
    throw p0
.end method

.method private cancelStaleNotifications(Landroid/app/NotificationManager;ILandroid/util/ArraySet;)V
    .registers 7

    .line 413
    iget-object v0, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->mNotifiedIssues:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_8
    if-ltz v0, :cond_2d

    .line 414
    iget-object v1, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->mNotifiedIssues:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    .line 415
    invoke-virtual {v1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->getUserId()I

    move-result v2

    if-ne v2, p2, :cond_2a

    invoke-virtual {p3, v1}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2a

    .line 416
    invoke-static {v1}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->getNotificationTag(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Ljava/lang/String;

    move-result-object v1

    .line 417
    invoke-direct {p0, p1, v1}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->cancelNotificationFromSystem(Landroid/app/NotificationManager;Ljava/lang/String;)V

    .line 418
    iget-object v1, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->mNotifiedIssues:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->removeAt(I)Ljava/lang/Object;

    :cond_2a
    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    :cond_2d
    return-void
.end method

.method private getBehavior(Landroid/safetycenter/SafetySourceIssue;Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)I
    .registers 6

    .line 328
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-eqz v0, :cond_32

    .line 329
    invoke-virtual {p1}, Landroid/safetycenter/SafetySourceIssue;->getNotificationBehavior()I

    move-result v0

    if-eqz v0, :cond_2d

    const/16 v1, 0x64

    if-eq v0, v1, :cond_2c

    const/16 v1, 0xc8

    if-eq v0, v1, :cond_2c

    const/16 v1, 0x12c

    if-eq v0, v1, :cond_2c

    .line 340
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unexpected SafetySourceIssue.NotificationBehavior: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SafetyCenterNS"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_32

    :cond_2c
    return v1

    .line 338
    :cond_2d
    invoke-direct {p0, p1, p2}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->getBehaviorForIssueWithUnspecifiedBehavior(Landroid/safetycenter/SafetySourceIssue;Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)I

    move-result p0

    return p0

    .line 345
    :cond_32
    :goto_32
    invoke-direct {p0, p1, p2}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->getBehaviorForIssueWithUnspecifiedBehavior(Landroid/safetycenter/SafetySourceIssue;Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)I

    move-result p0

    return p0
.end method

.method private getBehaviorForIssueWithUnspecifiedBehavior(Landroid/safetycenter/SafetySourceIssue;Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)I
    .registers 3

    .line 351
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->getSafetySourceId()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "/"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/safetycenter/SafetySourceIssue;->getIssueTypeId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 352
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getImmediateNotificationBehaviorIssues()Landroid/util/ArraySet;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_29

    const/16 p0, 0x12c

    return p0

    :cond_29
    const/16 p0, 0x64

    return p0
.end method

.method private getIssuesToNotify(I)Landroid/util/ArrayMap;
    .registers 8

    .line 293
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 294
    iget-object v1, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->mSafetyCenterDataManager:Lcom/android/safetycenter/data/SafetyCenterDataManager;

    .line 295
    invoke-virtual {v1, p1}, Lcom/android/safetycenter/data/SafetyCenterDataManager;->getIssuesForUser(I)Ljava/util/List;

    move-result-object p1

    const/4 v1, 0x0

    .line 297
    :goto_c
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_54

    .line 298
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/safetycenter/SafetySourceIssueInfo;

    .line 299
    invoke-virtual {v2}, Lcom/android/safetycenter/SafetySourceIssueInfo;->getSafetyCenterIssueKey()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    move-result-object v3

    .line 300
    invoke-virtual {v2}, Lcom/android/safetycenter/SafetySourceIssueInfo;->getSafetySourceIssue()Landroid/safetycenter/SafetySourceIssue;

    move-result-object v4

    .line 302
    invoke-virtual {v2}, Lcom/android/safetycenter/SafetySourceIssueInfo;->getSafetySource()Landroid/safetycenter/config/SafetySource;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->areNotificationsAllowedForSource(Landroid/safetycenter/config/SafetySource;)Z

    move-result v2

    if-nez v2, :cond_2b

    goto :goto_51

    .line 306
    :cond_2b
    iget-object v2, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->mSafetyCenterDataManager:Lcom/android/safetycenter/data/SafetyCenterDataManager;

    .line 307
    invoke-virtual {v4}, Landroid/safetycenter/SafetySourceIssue;->getSeverityLevel()I

    move-result v5

    .line 306
    invoke-virtual {v2, v3, v5}, Lcom/android/safetycenter/data/SafetyCenterDataManager;->isNotificationDismissedNow(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;I)Z

    move-result v2

    if-eqz v2, :cond_38

    goto :goto_51

    .line 313
    :cond_38
    invoke-direct {p0, v4, v3}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->getBehavior(Landroid/safetycenter/SafetySourceIssue;Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)I

    move-result v2

    const/16 v5, 0x12c

    if-ne v2, v5, :cond_44

    .line 315
    invoke-virtual {v0, v3, v4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_51

    :cond_44
    const/16 v5, 0xc8

    if-ne v2, v5, :cond_51

    .line 317
    invoke-direct {p0, v3}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->canNotifyDelayedIssueNow(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Z

    move-result v2

    if-eqz v2, :cond_51

    .line 318
    invoke-virtual {v0, v3, v4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_51
    :goto_51
    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    :cond_54
    return-object v0
.end method

.method private getNotificationManagerForUser(I)Landroid/app/NotificationManager;
    .registers 2

    .line 431
    iget-object p0, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->mContext:Landroid/content/Context;

    .line 432
    invoke-static {p1}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object p1

    .line 431
    invoke-static {p0, p1}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationChannels;->getNotificationManagerForUser(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/app/NotificationManager;

    move-result-object p0

    return-object p0
.end method

.method private static getNotificationTag(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Ljava/lang/String;
    .registers 1

    .line 425
    invoke-static {p0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIds;->encodeToString(Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private isNotificationControlConfigOnly()Z
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public static newInstance(Landroid/content/Context;Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;Lcom/android/safetycenter/notifications/SafetyCenterNotificationChannels;Lcom/android/safetycenter/data/SafetyCenterDataManager;)Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;
    .registers 6

    .line 126
    new-instance v0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;

    new-instance v1, Lcom/android/safetycenter/notifications/SafetyCenterNotificationFactory;

    invoke-direct {v1, p0, p2, p1}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationFactory;-><init>(Landroid/content/Context;Lcom/android/safetycenter/notifications/SafetyCenterNotificationChannels;Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;)V

    invoke-direct {v0, p0, v1, p3}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;-><init>(Landroid/content/Context;Lcom/android/safetycenter/notifications/SafetyCenterNotificationFactory;Lcom/android/safetycenter/data/SafetyCenterDataManager;)V

    return-object v0
.end method

.method private notifyFromSystem(Landroid/app/NotificationManager;Ljava/lang/String;Landroid/app/Notification;)Z
    .registers 6

    .line 449
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    const/16 p0, 0x929

    .line 452
    :try_start_6
    invoke-virtual {p1, p2, p0, p3}, Landroid/app/NotificationManager;->notify(Ljava/lang/String;ILandroid/app/Notification;)V
    :try_end_9
    .catchall {:try_start_6 .. :try_end_9} :catchall_e

    .line 458
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const/4 p0, 0x1

    return p0

    :catchall_e
    move-exception p0

    .line 455
    :try_start_f
    const-string p1, "SafetyCenterNS"

    const-string p2, "Unable to send system notification"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_16
    .catchall {:try_start_f .. :try_end_16} :catchall_1b

    .line 458
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const/4 p0, 0x0

    return p0

    :catchall_1b
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 459
    throw p0
.end method

.method private postNotificationForIssue(Landroid/app/NotificationManager;Landroid/safetycenter/SafetySourceIssue;Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Z
    .registers 6

    .line 390
    iget-object v0, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->mNotificationFactory:Lcom/android/safetycenter/notifications/SafetyCenterNotificationFactory;

    .line 391
    invoke-virtual {v0, p1, p2, p3}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationFactory;->newNotificationForIssue(Landroid/app/NotificationManager;Landroid/safetycenter/SafetySourceIssue;Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Landroid/app/Notification;

    move-result-object v0

    if-nez v0, :cond_a

    const/4 p0, 0x0

    return p0

    .line 395
    :cond_a
    invoke-static {p3}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->getNotificationTag(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Ljava/lang/String;

    move-result-object v1

    .line 396
    invoke-direct {p0, p1, v1, v0}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->notifyFromSystem(Landroid/app/NotificationManager;Ljava/lang/String;Landroid/app/Notification;)Z

    move-result p1

    if-eqz p1, :cond_32

    .line 398
    iget-object v0, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->mNotifiedIssues:Landroid/util/ArrayMap;

    invoke-virtual {v0, p3, p2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 400
    invoke-virtual {p3}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->getSafetySourceId()Ljava/lang/String;

    move-result-object v0

    .line 401
    invoke-virtual {p3}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->getUserId()I

    move-result p3

    iget-object p0, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->mContext:Landroid/content/Context;

    invoke-static {p3, p0}, Lcom/android/safetycenter/UserProfileGroup;->getProfileTypeOfUser(ILandroid/content/Context;)I

    move-result p0

    .line 402
    invoke-virtual {p2}, Landroid/safetycenter/SafetySourceIssue;->getIssueTypeId()Ljava/lang/String;

    move-result-object p3

    .line 403
    invoke-virtual {p2}, Landroid/safetycenter/SafetySourceIssue;->getSeverityLevel()I

    move-result p2

    .line 399
    invoke-static {v0, p0, p3, p2}, Lcom/android/safetycenter/logging/SafetyCenterStatsdLogger;->writeNotificationPostedEvent(Ljava/lang/String;ILjava/lang/String;I)V

    :cond_32
    return p1
.end method


# virtual methods
.method public cancelAllNotifications()V
    .registers 4

    .line 266
    iget-object v0, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->mNotifiedIssues:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_8
    if-ltz v0, :cond_2c

    .line 267
    iget-object v1, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->mNotifiedIssues:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    .line 268
    invoke-virtual {v1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->getUserId()I

    move-result v2

    .line 269
    invoke-direct {p0, v2}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->getNotificationManagerForUser(I)Landroid/app/NotificationManager;

    move-result-object v2

    if-nez v2, :cond_1d

    goto :goto_29

    .line 273
    :cond_1d
    invoke-static {v1}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->getNotificationTag(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v2, v1}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->cancelNotificationFromSystem(Landroid/app/NotificationManager;Ljava/lang/String;)V

    .line 274
    iget-object v1, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->mNotifiedIssues:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->removeAt(I)Ljava/lang/Object;

    :goto_29
    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    :cond_2c
    return-void
.end method

.method public dump(Ljava/io/PrintWriter;)V
    .registers 8

    .line 280
    iget-object v0, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->mNotifiedIssues:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->size()I

    move-result v0

    .line 281
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "NOTIFICATION SENDER ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " notified issues)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v1, 0x0

    :goto_1d
    if-ge v1, v0, :cond_57

    .line 283
    iget-object v2, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->mNotifiedIssues:Landroid/util/ArrayMap;

    invoke-virtual {v2, v1}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    .line 284
    iget-object v3, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->mNotifiedIssues:Landroid/util/ArrayMap;

    invoke-virtual {v3, v1}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/safetycenter/SafetySourceIssue;

    .line 285
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\t["

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "] "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIds;->toUserFriendlyString(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " -> "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1d

    .line 287
    :cond_57
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    return-void
.end method

.method public notifyActionSuccess(Ljava/lang/String;Landroid/safetycenter/SafetyEvent;I)V
    .registers 8

    .line 148
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getNotificationsEnabled()Z

    move-result v0

    if-nez v0, :cond_8

    goto/16 :goto_86

    .line 154
    :cond_8
    invoke-virtual {p2}, Landroid/safetycenter/SafetyEvent;->getType()I

    move-result v0

    const/16 v1, 0x12c

    const-string v2, "SafetyCenterNS"

    if-eq v0, v1, :cond_18

    .line 155
    const-string p0, "Received safety event of wrong type"

    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 159
    :cond_18
    invoke-virtual {p2}, Landroid/safetycenter/SafetyEvent;->getSafetySourceIssueId()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_24

    .line 161
    const-string p0, "Received safety event without a safety source issue id"

    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 165
    :cond_24
    invoke-virtual {p2}, Landroid/safetycenter/SafetyEvent;->getSafetySourceIssueActionId()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_30

    .line 167
    const-string p0, "Received safety event without a safety source issue action id"

    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 172
    :cond_30
    invoke-static {}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->newBuilder()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;

    move-result-object v1

    .line 173
    invoke-virtual {v1, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;->setSafetySourceId(Ljava/lang/String;)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;

    move-result-object p1

    .line 174
    invoke-virtual {p1, v0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;->setSafetySourceIssueId(Ljava/lang/String;)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;

    move-result-object p1

    .line 175
    invoke-virtual {p1, p3}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;->setUserId(I)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;

    move-result-object p1

    .line 176
    invoke-virtual {p1}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    .line 177
    iget-object v0, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->mNotifiedIssues:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/safetycenter/SafetySourceIssue;

    if-nez v0, :cond_56

    .line 179
    const-string p0, "No notification for this issue"

    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 184
    :cond_56
    invoke-static {v0, p2}, Lcom/android/safetycenter/SafetySourceIssues;->findAction(Landroid/safetycenter/SafetySourceIssue;Ljava/lang/String;)Landroid/safetycenter/SafetySourceIssue$Action;

    move-result-object p2

    if-nez p2, :cond_62

    .line 186
    const-string p0, "Successful action not found"

    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 190
    :cond_62
    invoke-direct {p0, p3}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->getNotificationManagerForUser(I)Landroid/app/NotificationManager;

    move-result-object v1

    if-nez v1, :cond_69

    goto :goto_86

    .line 196
    :cond_69
    iget-object v3, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->mNotificationFactory:Lcom/android/safetycenter/notifications/SafetyCenterNotificationFactory;

    .line 197
    invoke-virtual {v3, v1, v0, p2, p3}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationFactory;->newNotificationForSuccessfulAction(Landroid/app/NotificationManager;Landroid/safetycenter/SafetySourceIssue;Landroid/safetycenter/SafetySourceIssue$Action;I)Landroid/app/Notification;

    move-result-object p2

    if-nez p2, :cond_77

    .line 200
    const-string p0, "Could not create successful action notification"

    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 203
    :cond_77
    invoke-static {p1}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->getNotificationTag(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Ljava/lang/String;

    move-result-object p3

    .line 204
    invoke-direct {p0, v1, p3, p2}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->notifyFromSystem(Landroid/app/NotificationManager;Ljava/lang/String;Landroid/app/Notification;)Z

    move-result p2

    if-eqz p2, :cond_86

    .line 209
    iget-object p0, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->mNotifiedIssues:Landroid/util/ArrayMap;

    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_86
    :goto_86
    return-void
.end method

.method public updateNotifications(I)V
    .registers 9

    .line 226
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getNotificationsEnabled()Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_d

    .line 231
    :cond_7
    invoke-direct {p0, p1}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->getNotificationManagerForUser(I)Landroid/app/NotificationManager;

    move-result-object v0

    if-nez v0, :cond_e

    :goto_d
    return-void

    .line 238
    :cond_e
    invoke-direct {p0, p1}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->getIssuesToNotify(I)Landroid/util/ArrayMap;

    move-result-object v1

    .line 243
    new-instance v2, Landroid/util/ArraySet;

    invoke-direct {v2}, Landroid/util/ArraySet;-><init>()V

    const/4 v3, 0x0

    .line 244
    :goto_18
    invoke-virtual {v1}, Landroid/util/ArrayMap;->size()I

    move-result v4

    if-ge v3, v4, :cond_46

    .line 245
    invoke-virtual {v1, v3}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    .line 246
    invoke-virtual {v1, v3}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/safetycenter/SafetySourceIssue;

    .line 248
    iget-object v6, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->mNotifiedIssues:Landroid/util/ArrayMap;

    invoke-virtual {v6, v4}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/safetycenter/SafetySourceIssue;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3a

    .line 250
    invoke-virtual {v2, v4}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    goto :goto_43

    .line 254
    :cond_3a
    invoke-direct {p0, v0, v5, v4}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->postNotificationForIssue(Landroid/app/NotificationManager;Landroid/safetycenter/SafetySourceIssue;Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Z

    move-result v5

    if-eqz v5, :cond_43

    .line 256
    invoke-virtual {v2, v4}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    :cond_43
    :goto_43
    add-int/lit8 v3, v3, 0x1

    goto :goto_18

    .line 260
    :cond_46
    invoke-direct {p0, v0, p1, v2}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->cancelStaleNotifications(Landroid/app/NotificationManager;ILandroid/util/ArraySet;)V

    return-void
.end method

.method public updateNotifications(Lcom/android/safetycenter/UserProfileGroup;)V
    .registers 4

    .line 215
    invoke-virtual {p1}, Lcom/android/safetycenter/UserProfileGroup;->getAllProfilesUserIds()[I

    move-result-object p1

    const/4 v0, 0x0

    .line 216
    :goto_5
    array-length v1, p1

    if-ge v0, v1, :cond_10

    .line 217
    aget v1, p1, v0

    invoke-virtual {p0, v1}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->updateNotifications(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    :cond_10
    return-void
.end method
