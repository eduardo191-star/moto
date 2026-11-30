.class public final Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public mChannelGroupId:Ljava/lang/String;

.field public mChannelGroupNameResource:Ljava/lang/String;

.field public mChannelId:Ljava/lang/String;

.field public mChannelNameResource:Ljava/lang/String;

.field public mContext:Landroid/content/Context;

.field public mFixedNotificationId:I

.field public mIsEnabled:Z

.field public mNotificationTag:Ljava/lang/String;

.field public mResourcesContext:Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;


# virtual methods
.method public final createNotificationChannel(Landroid/app/NotificationManager;)V
    .registers 7

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;->mResourcesContext:Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;->mChannelGroupNameResource:Ljava/lang/String;

    .line 4
    .line 5
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->getStringByNameOrThrow(Ljava/lang/String;)Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    iget-object v2, p0, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;->mChannelNameResource:Ljava/lang/String;

    .line 10
    .line 11
    invoke-virtual {v0, v2}, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->getStringByNameOrThrow(Ljava/lang/String;)Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    new-instance v2, Landroid/app/NotificationChannelGroup;

    .line 16
    .line 17
    iget-object v3, p0, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;->mChannelGroupId:Ljava/lang/String;

    .line 18
    .line 19
    invoke-direct {v2, v3, v1}, Landroid/app/NotificationChannelGroup;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;)V

    .line 20
    .line 21
    .line 22
    new-instance v1, Landroid/app/NotificationChannel;

    .line 23
    .line 24
    iget-object p0, p0, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;->mChannelId:Ljava/lang/String;

    .line 25
    .line 26
    const/4 v4, 0x4

    .line 27
    invoke-direct {v1, p0, v0, v4}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 28
    .line 29
    .line 30
    invoke-virtual {v1, v3}, Landroid/app/NotificationChannel;->setGroup(Ljava/lang/String;)V

    .line 31
    .line 32
    .line 33
    const/4 p0, 0x1

    .line 34
    invoke-virtual {v1, p0}, Landroid/app/NotificationChannel;->setBlockable(Z)V

    .line 35
    .line 36
    .line 37
    invoke-virtual {p1, v2}, Landroid/app/NotificationManager;->createNotificationChannelGroup(Landroid/app/NotificationChannelGroup;)V

    .line 38
    .line 39
    .line 40
    invoke-virtual {p1, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 41
    .line 42
    .line 43
    return-void
.end method

.method public final sendNotificationAsUser(Landroid/app/Notification;Landroid/os/UserHandle;)Z
    .registers 9

    .line 1
    const-string v0, "Sending notification as user."

    .line 2
    .line 3
    const-string v1, "HCNotificationSender"

    .line 4
    .line 5
    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 6
    .line 7
    .line 8
    iget-boolean v0, p0, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;->mIsEnabled:Z

    .line 9
    .line 10
    const/4 v2, 0x0

    .line 11
    if-nez v0, :cond_12

    .line 12
    .line 13
    const-string p0, "Notifications have been disabled."

    .line 14
    .line 15
    invoke-static {v1, p0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 16
    .line 17
    .line 18
    return v2

    .line 19
    :cond_12
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    .line 20
    .line 21
    .line 22
    move-result-wide v3

    .line 23
    iget-object v0, p0, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;->mContext:Landroid/content/Context;

    .line 24
    .line 25
    invoke-virtual {v0, p2, v2}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    .line 26
    .line 27
    .line 28
    move-result-object p2

    .line 29
    const-class v0, Landroid/app/NotificationManager;

    .line 30
    .line 31
    invoke-virtual {p2, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object p2

    .line 35
    check-cast p2, Landroid/app/NotificationManager;

    .line 36
    .line 37
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 38
    .line 39
    .line 40
    :try_start_27
    invoke-virtual {p0, p2}, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;->createNotificationChannel(Landroid/app/NotificationManager;)V
    :try_end_2a
    .catchall {:try_start_27 .. :try_end_2a} :catchall_78

    .line 41
    .line 42
    .line 43
    :try_start_2a
    invoke-virtual {p1}, Landroid/app/Notification;->getChannelId()Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    invoke-virtual {p2, v0}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    .line 48
    .line 49
    .line 50
    move-result-object v0

    .line 51
    invoke-virtual {v0}, Landroid/app/NotificationChannel;->getImportance()I

    .line 52
    .line 53
    .line 54
    move-result v5

    .line 55
    if-nez v5, :cond_56

    .line 56
    .line 57
    new-instance p0, Ljava/lang/StringBuilder;

    .line 58
    .line 59
    const-string p1, "Notifications channel "

    .line 60
    .line 61
    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 62
    .line 63
    .line 64
    invoke-virtual {v0}, Landroid/app/NotificationChannel;->getName()Ljava/lang/CharSequence;

    .line 65
    .line 66
    .line 67
    move-result-object p1

    .line 68
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 69
    .line 70
    .line 71
    const-string p1, " is blocked by user"

    .line 72
    .line 73
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 74
    .line 75
    .line 76
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 77
    .line 78
    .line 79
    move-result-object p0

    .line 80
    invoke-static {v1, p0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_52
    .catchall {:try_start_2a .. :try_end_52} :catchall_6e

    .line 81
    .line 82
    .line 83
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 84
    .line 85
    .line 86
    return v2

    .line 87
    :cond_56
    :try_start_56
    iget-object v0, p0, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;->mNotificationTag:Ljava/lang/String;

    .line 88
    .line 89
    iget p0, p0, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;->mFixedNotificationId:I

    .line 90
    .line 91
    invoke-virtual {p2, v0, p0, p1}, Landroid/app/NotificationManager;->notify(Ljava/lang/String;ILandroid/app/Notification;)V
    :try_end_5d
    .catchall {:try_start_56 .. :try_end_5d} :catchall_62

    .line 92
    .line 93
    .line 94
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 95
    .line 96
    .line 97
    const/4 p0, 0x1

    .line 98
    return p0

    .line 99
    :catchall_62
    move-exception p0

    .line 100
    :try_start_63
    const-string p1, "Unable to send system notification"

    .line 101
    .line 102
    invoke-static {v1, p1, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_68
    .catchall {:try_start_63 .. :try_end_68} :catchall_6c

    .line 103
    .line 104
    .line 105
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 106
    .line 107
    .line 108
    return v2

    .line 109
    :catchall_6c
    move-exception p0

    .line 110
    goto :goto_82

    .line 111
    :catchall_6e
    move-exception p0

    .line 112
    :try_start_6f
    const-string p1, "Unable to get notification channel"

    .line 113
    .line 114
    invoke-static {v1, p1, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_74
    .catchall {:try_start_6f .. :try_end_74} :catchall_6c

    .line 115
    .line 116
    .line 117
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 118
    .line 119
    .line 120
    return v2

    .line 121
    :catchall_78
    move-exception p0

    .line 122
    :try_start_79
    const-string p1, "Unable to create notification channel"

    .line 123
    .line 124
    invoke-static {v1, p1, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_7e
    .catchall {:try_start_79 .. :try_end_7e} :catchall_6c

    .line 125
    .line 126
    .line 127
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 128
    .line 129
    .line 130
    return v2

    .line 131
    :goto_82
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 132
    .line 133
    .line 134
    throw p0
.end method
