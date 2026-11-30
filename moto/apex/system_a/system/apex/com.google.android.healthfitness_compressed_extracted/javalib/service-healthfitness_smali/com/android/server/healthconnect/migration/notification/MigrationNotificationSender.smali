.class public final Lcom/android/server/healthconnect/migration/notification/MigrationNotificationSender;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public mContext:Landroid/content/Context;

.field public mNotificationFactory:Lcom/android/server/healthconnect/migration/notification/MigrationNotificationFactory;


# virtual methods
.method public final sendNotification(ILandroid/os/UserHandle;)V
    .registers 11

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/migration/notification/MigrationNotificationSender;->mNotificationFactory:Lcom/android/server/healthconnect/migration/notification/MigrationNotificationFactory;

    .line 2
    .line 3
    const-string v1, "app_label"

    .line 4
    .line 5
    iget-object v2, v0, Lcom/android/server/healthconnect/migration/notification/MigrationNotificationFactory;->mResContext:Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;

    .line 6
    .line 7
    invoke-virtual {v2, v1}, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->getStringByName(Ljava/lang/String;)Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    const-string v2, "health_connect_notification_channel_name"

    .line 12
    .line 13
    iget-object v3, v0, Lcom/android/server/healthconnect/migration/notification/MigrationNotificationFactory;->mResContext:Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;

    .line 14
    .line 15
    invoke-virtual {v3, v2}, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->getStringByName(Ljava/lang/String;)Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v2

    .line 19
    new-instance v3, Landroid/app/NotificationChannelGroup;

    .line 20
    .line 21
    const-string v4, "healthconnect-channel-group"

    .line 22
    .line 23
    invoke-direct {v3, v4, v1}, Landroid/app/NotificationChannelGroup;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;)V

    .line 24
    .line 25
    .line 26
    new-instance v1, Landroid/app/NotificationChannel;

    .line 27
    .line 28
    const-string v5, "healthconnect-channel"

    .line 29
    .line 30
    const/4 v6, 0x4

    .line 31
    invoke-direct {v1, v5, v2, v6}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 32
    .line 33
    .line 34
    invoke-virtual {v1, v4}, Landroid/app/NotificationChannel;->setGroup(Ljava/lang/String;)V

    .line 35
    .line 36
    .line 37
    const/4 v2, 0x1

    .line 38
    invoke-virtual {v1, v2}, Landroid/app/NotificationChannel;->setBlockable(Z)V

    .line 39
    .line 40
    .line 41
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    .line 42
    .line 43
    .line 44
    move-result-wide v4

    .line 45
    iget-object v2, p0, Lcom/android/server/healthconnect/migration/notification/MigrationNotificationSender;->mContext:Landroid/content/Context;

    .line 46
    .line 47
    const/4 v6, 0x0

    .line 48
    invoke-virtual {v2, p2, v6}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    .line 49
    .line 50
    .line 51
    move-result-object v2

    .line 52
    const-class v7, Landroid/app/NotificationManager;

    .line 53
    .line 54
    invoke-virtual {v2, v7}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    move-result-object v2

    .line 58
    check-cast v2, Landroid/app/NotificationManager;

    .line 59
    .line 60
    const-string v7, "HealthConnectNS"

    .line 61
    .line 62
    if-eqz v2, :cond_48

    .line 63
    .line 64
    :try_start_3f
    invoke-virtual {v2, v3}, Landroid/app/NotificationManager;->createNotificationChannelGroup(Landroid/app/NotificationChannelGroup;)V

    .line 65
    .line 66
    .line 67
    invoke-virtual {v2, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 68
    .line 69
    .line 70
    goto :goto_4d

    .line 71
    :catchall_46
    move-exception v1

    .line 72
    goto :goto_51

    .line 73
    :cond_48
    const-string v1, "Unable to get NotificationManager service for user, no channel createdd"

    .line 74
    .line 75
    invoke-static {v7, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4d
    .catchall {:try_start_3f .. :try_end_4d} :catchall_46

    .line 76
    .line 77
    .line 78
    :goto_4d
    invoke-static {v4, v5}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 79
    .line 80
    .line 81
    goto :goto_57

    .line 82
    :goto_51
    :try_start_51
    const-string v2, "Unable to create notification channel"

    .line 83
    .line 84
    invoke-static {v7, v2, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_56
    .catchall {:try_start_51 .. :try_end_56} :catchall_8c

    .line 85
    .line 86
    .line 87
    goto :goto_4d

    .line 88
    :goto_57
    :try_start_57
    invoke-virtual {v0, p1}, Lcom/android/server/healthconnect/migration/notification/MigrationNotificationFactory;->createNotification(I)Landroid/app/Notification;

    .line 89
    .line 90
    .line 91
    move-result-object p1

    .line 92
    iget-object p0, p0, Lcom/android/server/healthconnect/migration/notification/MigrationNotificationSender;->mContext:Landroid/content/Context;

    .line 93
    .line 94
    invoke-virtual {p0, p2, v6}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    .line 95
    .line 96
    .line 97
    move-result-object p0

    .line 98
    const-class p2, Landroid/app/NotificationManager;

    .line 99
    .line 100
    invoke-virtual {p0, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 101
    .line 102
    .line 103
    move-result-object p0

    .line 104
    check-cast p0, Landroid/app/NotificationManager;

    .line 105
    .line 106
    if-eqz p0, :cond_86

    .line 107
    .line 108
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    .line 109
    .line 110
    .line 111
    move-result-wide v0
    :try_end_6f
    .catch Lcom/android/server/healthconnect/migration/notification/MigrationNotificationFactory$IllegalMigrationNotificationStateException; {:try_start_57 .. :try_end_6f} :catch_8b

    .line 112
    :try_start_6f
    const-string p2, "HealthConnectTag"

    .line 113
    .line 114
    const/16 v2, 0x2694

    .line 115
    .line 116
    invoke-virtual {p0, p2, v2, p1}, Landroid/app/NotificationManager;->notify(Ljava/lang/String;ILandroid/app/Notification;)V
    :try_end_76
    .catchall {:try_start_6f .. :try_end_76} :catchall_7a

    .line 117
    .line 118
    .line 119
    :goto_76
    :try_start_76
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V
    :try_end_79
    .catch Lcom/android/server/healthconnect/migration/notification/MigrationNotificationFactory$IllegalMigrationNotificationStateException; {:try_start_76 .. :try_end_79} :catch_8b

    .line 120
    .line 121
    .line 122
    goto :goto_8b

    .line 123
    :catchall_7a
    move-exception p0

    .line 124
    :try_start_7b
    const-string p1, "Unable to send system notification"

    .line 125
    .line 126
    invoke-static {v7, p1, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_80
    .catchall {:try_start_7b .. :try_end_80} :catchall_81

    .line 127
    .line 128
    .line 129
    goto :goto_76

    .line 130
    :catchall_81
    move-exception p0

    .line 131
    :try_start_82
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 132
    .line 133
    .line 134
    throw p0

    .line 135
    :cond_86
    const-string p0, "Unable to get NotificationManager service for user"

    .line 136
    .line 137
    invoke-static {v7, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_8b
    .catch Lcom/android/server/healthconnect/migration/notification/MigrationNotificationFactory$IllegalMigrationNotificationStateException; {:try_start_82 .. :try_end_8b} :catch_8b

    .line 138
    .line 139
    .line 140
    :catch_8b
    :goto_8b
    return-void

    .line 141
    :catchall_8c
    move-exception p0

    .line 142
    invoke-static {v4, v5}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 143
    .line 144
    .line 145
    throw p0
.end method
