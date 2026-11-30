.class public final Lcom/android/server/healthconnect/onboarding/OnboardingNotificationSender;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field static final CONNECT_MORE_APPS_NOTIFICATION_CONTENT:Ljava/lang/String; = "one_app_onboarding_notification_summary"

.field static final CONNECT_MORE_APPS_NOTIFICATION_TITLE:Ljava/lang/String; = "one_app_onboarding_notification_title"

.field static final START_USING_HC_NOTIFICATION_CONTENT:Ljava/lang/String; = "zero_apps_onboarding_notification_summary"

.field static final START_USING_HC_NOTIFICATION_TITLE:Ljava/lang/String; = "zero_apps_onboarding_notification_title"


# instance fields
.field public mAppIcon:Ljava/util/Optional;

.field public mContext:Landroid/content/Context;

.field public mHealthConnectNotificationSender:Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;

.field public mNotificationStateManager:Lcom/android/server/healthconnect/onboarding/OnboardingNotificationStateManager;

.field public mNotificationStatsLogger:Lcom/android/server/healthconnect/notifications/NotificationStatsLogger;

.field public mNotificationUtils:Lcom/android/server/healthconnect/notifications/NotificationUtils;

.field public mResContext:Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;


# virtual methods
.method public final createNotification(ILjava/lang/String;Ljava/lang/String;)Landroid/app/Notification;
    .registers 8

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/onboarding/OnboardingNotificationSender;->mNotificationUtils:Lcom/android/server/healthconnect/notifications/NotificationUtils;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/onboarding/OnboardingNotificationSender;->mAppIcon:Ljava/util/Optional;

    .line 4
    .line 5
    invoke-virtual {v1}, Ljava/util/Optional;->isEmpty()Z

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    if-eqz v1, :cond_1d

    .line 10
    .line 11
    iget-object v1, p0, Lcom/android/server/healthconnect/onboarding/OnboardingNotificationSender;->mResContext:Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;

    .line 12
    .line 13
    invoke-virtual {v1}, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->getIconByDrawableName()Landroid/graphics/drawable/Icon;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    if-nez v1, :cond_17

    .line 18
    .line 19
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    .line 20
    .line 21
    .line 22
    move-result-object v1

    .line 23
    goto :goto_1b

    .line 24
    :cond_17
    invoke-static {v1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    .line 25
    .line 26
    .line 27
    move-result-object v1

    .line 28
    :goto_1b
    iput-object v1, p0, Lcom/android/server/healthconnect/onboarding/OnboardingNotificationSender;->mAppIcon:Ljava/util/Optional;

    .line 29
    .line 30
    :cond_1d
    iget-object v1, p0, Lcom/android/server/healthconnect/onboarding/OnboardingNotificationSender;->mAppIcon:Ljava/util/Optional;

    .line 31
    .line 32
    const/4 v2, 0x0

    .line 33
    invoke-virtual {v1, v2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    move-result-object v1

    .line 37
    check-cast v1, Landroid/graphics/drawable/Icon;

    .line 38
    .line 39
    invoke-virtual {v0, p2, p3, v1}, Lcom/android/server/healthconnect/notifications/NotificationUtils;->createNotificationTitleAndBodyText(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Icon;)Landroid/app/Notification$Builder;

    .line 40
    .line 41
    .line 42
    move-result-object p2

    .line 43
    new-instance p3, Landroid/content/Intent;

    .line 44
    .line 45
    const-string v0, "android.health.connect.action.ONBOARDING_NOTIFICATION_CLICKED"

    .line 46
    .line 47
    invoke-direct {p3, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 48
    .line 49
    .line 50
    const-string v0, "android.health.connect.extra.ONBOARDING_STATE"

    .line 51
    .line 52
    invoke-virtual {p3, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 53
    .line 54
    .line 55
    iget-object v1, p0, Lcom/android/server/healthconnect/onboarding/OnboardingNotificationSender;->mContext:Landroid/content/Context;

    .line 56
    .line 57
    const/4 v2, 0x0

    .line 58
    const/high16 v3, 0xc000000

    .line 59
    .line 60
    invoke-static {v1, v2, p3, v3}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    .line 61
    .line 62
    .line 63
    move-result-object p3

    .line 64
    invoke-virtual {p2, p3}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    .line 65
    .line 66
    .line 67
    move-result-object p2

    .line 68
    new-instance p3, Landroid/content/Intent;

    .line 69
    .line 70
    const-string v1, "android.health.connect.action.ONBOARDING_NOTIFICATION_DISMISSED"

    .line 71
    .line 72
    invoke-direct {p3, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 73
    .line 74
    .line 75
    invoke-virtual {p3, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 76
    .line 77
    .line 78
    iget-object p0, p0, Lcom/android/server/healthconnect/onboarding/OnboardingNotificationSender;->mContext:Landroid/content/Context;

    .line 79
    .line 80
    invoke-static {p0, v2, p3, v3}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    .line 81
    .line 82
    .line 83
    move-result-object p0

    .line 84
    invoke-virtual {p2, p0}, Landroid/app/Notification$Builder;->setDeleteIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    .line 85
    .line 86
    .line 87
    move-result-object p0

    .line 88
    const/4 p1, 0x1

    .line 89
    invoke-virtual {p0, p1}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    .line 90
    .line 91
    .line 92
    move-result-object p0

    .line 93
    invoke-virtual {p0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    .line 94
    .line 95
    .line 96
    move-result-object p0

    .line 97
    return-object p0
.end method

.method public final sendNotification(Landroid/os/UserHandle;Landroid/app/Notification;II)V
    .registers 8

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/onboarding/OnboardingNotificationSender;->mNotificationStatsLogger:Lcom/android/server/healthconnect/notifications/NotificationStatsLogger;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/onboarding/OnboardingNotificationSender;->mHealthConnectNotificationSender:Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;

    .line 4
    .line 5
    invoke-virtual {v1, p2, p1}, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;->sendNotificationAsUser(Landroid/app/Notification;Landroid/os/UserHandle;)Z

    .line 6
    .line 7
    .line 8
    move-result p1

    .line 9
    const/16 p2, 0x451

    .line 10
    .line 11
    if-eqz p1, :cond_65

    .line 12
    .line 13
    iget-object p0, p0, Lcom/android/server/healthconnect/onboarding/OnboardingNotificationSender;->mNotificationStateManager:Lcom/android/server/healthconnect/onboarding/OnboardingNotificationStateManager;

    .line 14
    .line 15
    invoke-virtual {p0}, Lcom/android/server/healthconnect/onboarding/OnboardingNotificationStateManager;->getOnboardingNotificationState()I

    .line 16
    .line 17
    .line 18
    move-result p1

    .line 19
    and-int v1, p1, p3

    .line 20
    .line 21
    if-nez v1, :cond_17

    .line 22
    .line 23
    goto :goto_4f

    .line 24
    :cond_17
    not-int p3, p3

    .line 25
    and-int/2addr p1, p3

    .line 26
    invoke-virtual {p0}, Lcom/android/server/healthconnect/onboarding/OnboardingNotificationStateManager;->getOnboardingNotificationState()I

    .line 27
    .line 28
    .line 29
    move-result p3

    .line 30
    if-ne p1, p3, :cond_20

    .line 31
    .line 32
    goto :goto_4f

    .line 33
    :cond_20
    iget-object p3, p0, Lcom/android/server/healthconnect/onboarding/OnboardingNotificationStateManager;->mStatesLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 34
    .line 35
    invoke-virtual {p3}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    .line 36
    .line 37
    .line 38
    move-result-object p3

    .line 39
    invoke-virtual {p3}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->lock()V

    .line 40
    .line 41
    .line 42
    :try_start_29
    iget-object p3, p0, Lcom/android/server/healthconnect/onboarding/OnboardingNotificationStateManager;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 43
    .line 44
    new-instance v1, Ljava/lang/StringBuilder;

    .line 45
    .line 46
    const-string v2, "onboarding_notification_state_"

    .line 47
    .line 48
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    iget-object v2, p0, Lcom/android/server/healthconnect/onboarding/OnboardingNotificationStateManager;->mUserHandle:Landroid/os/UserHandle;

    .line 52
    .line 53
    invoke-virtual {v2}, Landroid/os/UserHandle;->getIdentifier()I

    .line 54
    .line 55
    .line 56
    move-result v2

    .line 57
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 58
    .line 59
    .line 60
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 61
    .line 62
    .line 63
    move-result-object v1

    .line 64
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 65
    .line 66
    .line 67
    move-result-object p1

    .line 68
    invoke-virtual {p3, v1, p1}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->insertOrReplacePreference(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_46
    .catchall {:try_start_29 .. :try_end_46} :catchall_5a

    .line 69
    .line 70
    .line 71
    iget-object p0, p0, Lcom/android/server/healthconnect/onboarding/OnboardingNotificationStateManager;->mStatesLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 72
    .line 73
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    .line 74
    .line 75
    .line 76
    move-result-object p0

    .line 77
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 78
    .line 79
    .line 80
    :goto_4f
    iget-object p0, v0, Lcom/android/server/healthconnect/notifications/NotificationStatsLogger;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 81
    .line 82
    invoke-static {p4}, Lcom/android/server/healthconnect/notifications/NotificationStatsLogger;->onboardingStateToNotificationId(I)I

    .line 83
    .line 84
    .line 85
    move-result p1

    .line 86
    const/4 p3, 0x1

    .line 87
    invoke-virtual {p0, p2, p1, p3}, Landroid/health/HealthFitnessStatsLog;->write(III)V

    .line 88
    .line 89
    .line 90
    return-void

    .line 91
    :catchall_5a
    move-exception p1

    .line 92
    iget-object p0, p0, Lcom/android/server/healthconnect/onboarding/OnboardingNotificationStateManager;->mStatesLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 93
    .line 94
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    .line 95
    .line 96
    .line 97
    move-result-object p0

    .line 98
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 99
    .line 100
    .line 101
    throw p1

    .line 102
    :cond_65
    iget-object p0, v0, Lcom/android/server/healthconnect/notifications/NotificationStatsLogger;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 103
    .line 104
    invoke-static {p4}, Lcom/android/server/healthconnect/notifications/NotificationStatsLogger;->onboardingStateToNotificationId(I)I

    .line 105
    .line 106
    .line 107
    move-result p1

    .line 108
    const/4 p3, 0x4

    .line 109
    invoke-virtual {p0, p2, p1, p3}, Landroid/health/HealthFitnessStatsLog;->write(III)V

    .line 110
    .line 111
    .line 112
    return-void
.end method

.method public setNotificationSenderForTesting(Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;)V
    .registers 2

    .line 1
    iput-object p1, p0, Lcom/android/server/healthconnect/onboarding/OnboardingNotificationSender;->mHealthConnectNotificationSender:Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;

    .line 2
    .line 3
    return-void
.end method
