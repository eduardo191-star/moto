.class public final Lcom/android/server/healthconnect/migration/notification/MigrationNotificationFactory;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field static final APP_ICON_DRAWABLE_NAME:Ljava/lang/String; = "health_connect_logo"

.field public static final FALLBACK_INTENT:Landroid/content/Intent;


# instance fields
.field public mAppIcon:Landroid/graphics/drawable/Icon;

.field public mContext:Landroid/content/Context;

.field public mResContext:Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Landroid/content/Intent;

    .line 2
    .line 3
    const-string v1, "android.settings.SETTINGS"

    .line 4
    .line 5
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    sput-object v0, Lcom/android/server/healthconnect/migration/notification/MigrationNotificationFactory;->FALLBACK_INTENT:Landroid/content/Intent;

    .line 9
    .line 10
    return-void
.end method

.method public static getNotificationStringResources()[Ljava/lang/String;
    .registers 4

    .line 1
    const-string v0, "migration_paused_notification_title"

    .line 2
    .line 3
    const-string v1, "migration_paused_notification_content"

    .line 4
    .line 5
    const-string v2, "migration_module_update_needed_notification_title"

    .line 6
    .line 7
    const-string v3, "migration_update_needed_notification_content"

    .line 8
    .line 9
    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    return-object v0
.end method


# virtual methods
.method public final createNotification(I)Landroid/app/Notification;
    .registers 8

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/migration/notification/MigrationNotificationFactory;->mResContext:Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;

    .line 2
    .line 3
    const/4 v1, 0x3

    .line 4
    const-string v2, "healthconnect-channel"

    .line 5
    .line 6
    const/4 v3, 0x1

    .line 7
    const/4 v4, 0x0

    .line 8
    if-eq p1, v1, :cond_62

    .line 9
    .line 10
    const/4 v1, 0x5

    .line 11
    if-ne p1, v1, :cond_5a

    .line 12
    .line 13
    new-instance p1, Landroid/content/Intent;

    .line 14
    .line 15
    const-string v1, "android.health.connect.action.SHOW_MIGRATION_INFO"

    .line 16
    .line 17
    invoke-direct {p1, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    iget-object v1, p0, Lcom/android/server/healthconnect/migration/notification/MigrationNotificationFactory;->mContext:Landroid/content/Context;

    .line 21
    .line 22
    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    invoke-virtual {v1, p1, v4}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    .line 27
    .line 28
    .line 29
    move-result-object v1

    .line 30
    if-nez v1, :cond_26

    .line 31
    .line 32
    sget-object p1, Lcom/android/server/healthconnect/migration/notification/MigrationNotificationFactory;->FALLBACK_INTENT:Landroid/content/Intent;

    .line 33
    .line 34
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/migration/notification/MigrationNotificationFactory;->getPendingIntent(Landroid/content/Intent;)Landroid/app/PendingIntent;

    .line 35
    .line 36
    .line 37
    move-result-object p1

    .line 38
    goto :goto_2a

    .line 39
    :cond_26
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/migration/notification/MigrationNotificationFactory;->getPendingIntent(Landroid/content/Intent;)Landroid/app/PendingIntent;

    .line 40
    .line 41
    .line 42
    move-result-object p1

    .line 43
    :goto_2a
    const-string v1, "migration_paused_notification_title"

    .line 44
    .line 45
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->getStringByName(Ljava/lang/String;)Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object v1

    .line 49
    const-string v4, "migration_paused_notification_content"

    .line 50
    .line 51
    invoke-virtual {v0, v4}, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->getStringByName(Ljava/lang/String;)Ljava/lang/String;

    .line 52
    .line 53
    .line 54
    move-result-object v0

    .line 55
    new-instance v4, Landroid/app/Notification$Builder;

    .line 56
    .line 57
    iget-object v5, p0, Lcom/android/server/healthconnect/migration/notification/MigrationNotificationFactory;->mContext:Landroid/content/Context;

    .line 58
    .line 59
    invoke-direct {v4, v5, v2}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 60
    .line 61
    .line 62
    invoke-virtual {p0}, Lcom/android/server/healthconnect/migration/notification/MigrationNotificationFactory;->getAppIcon()Landroid/graphics/drawable/Icon;

    .line 63
    .line 64
    .line 65
    move-result-object p0

    .line 66
    invoke-virtual {v4, p0}, Landroid/app/Notification$Builder;->setSmallIcon(Landroid/graphics/drawable/Icon;)Landroid/app/Notification$Builder;

    .line 67
    .line 68
    .line 69
    move-result-object p0

    .line 70
    invoke-virtual {p0, v1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 71
    .line 72
    .line 73
    move-result-object p0

    .line 74
    invoke-virtual {p0, v0}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 75
    .line 76
    .line 77
    move-result-object p0

    .line 78
    invoke-virtual {p0, p1}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    .line 79
    .line 80
    .line 81
    move-result-object p0

    .line 82
    invoke-virtual {p0, v3}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    .line 83
    .line 84
    .line 85
    move-result-object p0

    .line 86
    invoke-virtual {p0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    .line 87
    .line 88
    .line 89
    move-result-object p0

    .line 90
    return-object p0

    .line 91
    :cond_5a
    new-instance p0, Lcom/android/server/healthconnect/migration/notification/MigrationNotificationFactory$IllegalMigrationNotificationStateException;

    .line 92
    .line 93
    const-string p1, "Notification type not supported"

    .line 94
    .line 95
    invoke-direct {p0, p1}, Lcom/android/server/healthconnect/migration/notification/MigrationNotificationFactory$IllegalMigrationNotificationStateException;-><init>(Ljava/lang/String;)V

    .line 96
    .line 97
    .line 98
    throw p0

    .line 99
    :cond_62
    new-instance p1, Landroid/content/Intent;

    .line 100
    .line 101
    const-string v1, "android.settings.SYSTEM_UPDATE_SETTINGS"

    .line 102
    .line 103
    invoke-direct {p1, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 104
    .line 105
    .line 106
    iget-object v1, p0, Lcom/android/server/healthconnect/migration/notification/MigrationNotificationFactory;->mContext:Landroid/content/Context;

    .line 107
    .line 108
    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 109
    .line 110
    .line 111
    move-result-object v1

    .line 112
    invoke-virtual {v1, p1, v4}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    .line 113
    .line 114
    .line 115
    move-result-object v1

    .line 116
    if-nez v1, :cond_7c

    .line 117
    .line 118
    sget-object p1, Lcom/android/server/healthconnect/migration/notification/MigrationNotificationFactory;->FALLBACK_INTENT:Landroid/content/Intent;

    .line 119
    .line 120
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/migration/notification/MigrationNotificationFactory;->getPendingIntent(Landroid/content/Intent;)Landroid/app/PendingIntent;

    .line 121
    .line 122
    .line 123
    move-result-object p1

    .line 124
    goto :goto_80

    .line 125
    :cond_7c
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/migration/notification/MigrationNotificationFactory;->getPendingIntent(Landroid/content/Intent;)Landroid/app/PendingIntent;

    .line 126
    .line 127
    .line 128
    move-result-object p1

    .line 129
    :goto_80
    const-string v1, "migration_module_update_needed_notification_title"

    .line 130
    .line 131
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->getStringByName(Ljava/lang/String;)Ljava/lang/String;

    .line 132
    .line 133
    .line 134
    move-result-object v1

    .line 135
    const-string v4, "migration_update_needed_notification_content"

    .line 136
    .line 137
    invoke-virtual {v0, v4}, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->getStringByName(Ljava/lang/String;)Ljava/lang/String;

    .line 138
    .line 139
    .line 140
    move-result-object v0

    .line 141
    new-instance v4, Landroid/app/Notification$Builder;

    .line 142
    .line 143
    iget-object v5, p0, Lcom/android/server/healthconnect/migration/notification/MigrationNotificationFactory;->mContext:Landroid/content/Context;

    .line 144
    .line 145
    invoke-direct {v4, v5, v2}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 146
    .line 147
    .line 148
    invoke-virtual {p0}, Lcom/android/server/healthconnect/migration/notification/MigrationNotificationFactory;->getAppIcon()Landroid/graphics/drawable/Icon;

    .line 149
    .line 150
    .line 151
    move-result-object p0

    .line 152
    invoke-virtual {v4, p0}, Landroid/app/Notification$Builder;->setSmallIcon(Landroid/graphics/drawable/Icon;)Landroid/app/Notification$Builder;

    .line 153
    .line 154
    .line 155
    move-result-object p0

    .line 156
    invoke-virtual {p0, v1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 157
    .line 158
    .line 159
    move-result-object p0

    .line 160
    invoke-virtual {p0, v0}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 161
    .line 162
    .line 163
    move-result-object p0

    .line 164
    invoke-virtual {p0, p1}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    .line 165
    .line 166
    .line 167
    move-result-object p0

    .line 168
    invoke-virtual {p0, v3}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    .line 169
    .line 170
    .line 171
    move-result-object p0

    .line 172
    invoke-virtual {p0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    .line 173
    .line 174
    .line 175
    move-result-object p0

    .line 176
    return-object p0
.end method

.method public getAppIcon()Landroid/graphics/drawable/Icon;
    .registers 2

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/migration/notification/MigrationNotificationFactory;->mAppIcon:Landroid/graphics/drawable/Icon;

    .line 2
    .line 3
    if-nez v0, :cond_c

    .line 4
    .line 5
    iget-object v0, p0, Lcom/android/server/healthconnect/migration/notification/MigrationNotificationFactory;->mResContext:Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;

    .line 6
    .line 7
    invoke-virtual {v0}, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->getIconByDrawableName()Landroid/graphics/drawable/Icon;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    iput-object v0, p0, Lcom/android/server/healthconnect/migration/notification/MigrationNotificationFactory;->mAppIcon:Landroid/graphics/drawable/Icon;

    .line 12
    .line 13
    :cond_c
    iget-object p0, p0, Lcom/android/server/healthconnect/migration/notification/MigrationNotificationFactory;->mAppIcon:Landroid/graphics/drawable/Icon;

    .line 14
    .line 15
    return-object p0
.end method

.method public final getPendingIntent(Landroid/content/Intent;)Landroid/app/PendingIntent;
    .registers 6

    .line 1
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    :try_start_4
    iget-object p0, p0, Lcom/android/server/healthconnect/migration/notification/MigrationNotificationFactory;->mContext:Landroid/content/Context;

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    const/high16 v3, 0x4000000

    .line 9
    .line 10
    invoke-static {p0, v2, p1, v3}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    .line 11
    .line 12
    .line 13
    move-result-object p0
    :try_end_d
    .catchall {:try_start_4 .. :try_end_d} :catchall_11

    .line 14
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 15
    .line 16
    .line 17
    return-object p0

    .line 18
    :catchall_11
    move-exception p0

    .line 19
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 20
    .line 21
    .line 22
    throw p0
.end method
