.class public final Lcom/android/server/healthconnect/migration/MigratorPackageChangesReceiver;
.super Landroid/content/BroadcastReceiver;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final sPackageFilter:Landroid/content/IntentFilter;


# instance fields
.field public mMigrationStateManager:Lcom/android/server/healthconnect/migration/MigrationStateManager;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Landroid/content/IntentFilter;

    .line 2
    .line 3
    const-string v1, "android.intent.action.PACKAGE_REPLACED"

    .line 4
    .line 5
    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    const-string v1, "android.intent.action.PACKAGE_ADDED"

    .line 9
    .line 10
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    const-string v1, "android.intent.action.PACKAGE_CHANGED"

    .line 14
    .line 15
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    const-string v1, "android.intent.action.PACKAGE_REMOVED"

    .line 19
    .line 20
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    const-string v1, "package"

    .line 24
    .line 25
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 26
    .line 27
    .line 28
    sput-object v0, Lcom/android/server/healthconnect/migration/MigratorPackageChangesReceiver;->sPackageFilter:Landroid/content/IntentFilter;

    .line 29
    .line 30
    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 1
    :try_start_0
    invoke-virtual {p0, p1, p2}, Lcom/android/server/healthconnect/migration/MigratorPackageChangesReceiver;->onReceiveInternal(Landroid/content/Context;Landroid/content/Intent;)V
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_3} :catch_4

    .line 2
    .line 3
    .line 4
    return-void

    .line 5
    :catch_4
    move-exception p0

    .line 6
    new-instance p1, Ljava/lang/StringBuilder;

    .line 7
    .line 8
    const-string v0, "Failed to handle intent: "

    .line 9
    .line 10
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 14
    .line 15
    .line 16
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object p1

    .line 20
    const-string p2, "MigratorPackageChangesReceiver"

    .line 21
    .line 22
    invoke-static {p2, p1, p0}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 23
    .line 24
    .line 25
    return-void
.end method

.method public final onReceiveInternal(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 8

    .line 1
    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const/4 v1, 0x0

    .line 6
    if-eqz v0, :cond_c

    .line 7
    .line 8
    invoke-virtual {v0}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    goto :goto_d

    .line 13
    :cond_c
    move-object v0, v1

    .line 14
    :goto_d
    const-string v2, "android.intent.extra.UID"

    .line 15
    .line 16
    const/4 v3, -0x1

    .line 17
    invoke-virtual {p2, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    .line 18
    .line 19
    .line 20
    move-result v2

    .line 21
    if-ltz v2, :cond_1b

    .line 22
    .line 23
    invoke-static {v2}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    .line 24
    .line 25
    .line 26
    move-result-object v1

    .line 27
    goto :goto_22

    .line 28
    :cond_1b
    const-string v2, "MigratorPackageChangesReceiver"

    .line 29
    .line 30
    const-string v3, "UID extra is missing from intent"

    .line 31
    .line 32
    invoke-static {v2, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 33
    .line 34
    .line 35
    :goto_22
    if-eqz v0, :cond_99

    .line 36
    .line 37
    if-nez v1, :cond_28

    .line 38
    .line 39
    goto/16 :goto_99

    .line 40
    .line 41
    :cond_28
    const/4 v2, 0x0

    .line 42
    invoke-virtual {p1, v1, v2}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    .line 43
    .line 44
    .line 45
    move-result-object v1

    .line 46
    const-class v3, Landroid/os/UserManager;

    .line 47
    .line 48
    invoke-virtual {v1, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 49
    .line 50
    .line 51
    move-result-object v1

    .line 52
    check-cast v1, Landroid/os/UserManager;

    .line 53
    .line 54
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    invoke-virtual {v1}, Landroid/os/UserManager;->isUserForeground()Z

    .line 58
    .line 59
    .line 60
    move-result v1

    .line 61
    if-nez v1, :cond_3f

    .line 62
    .line 63
    goto :goto_8b

    .line 64
    :cond_3f
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    .line 65
    .line 66
    .line 67
    move-result-object v1

    .line 68
    const-string v3, "android.intent.action.PACKAGE_REMOVED"

    .line 69
    .line 70
    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 71
    .line 72
    .line 73
    move-result v1

    .line 74
    if-eqz v1, :cond_72

    .line 75
    .line 76
    const-string v1, "android.intent.extra.REPLACING"

    .line 77
    .line 78
    invoke-virtual {p2, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    .line 79
    .line 80
    .line 81
    move-result v1

    .line 82
    if-nez v1, :cond_72

    .line 83
    .line 84
    iget-object v1, p0, Lcom/android/server/healthconnect/migration/MigratorPackageChangesReceiver;->mMigrationStateManager:Lcom/android/server/healthconnect/migration/MigrationStateManager;

    .line 85
    .line 86
    iget-object v2, v1, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mLock:Ljava/lang/Object;

    .line 87
    .line 88
    monitor-enter v2

    .line 89
    :try_start_58
    invoke-static {p1}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->getDataMigratorPackageName(Landroid/content/Context;)Ljava/lang/String;

    .line 90
    .line 91
    .line 92
    move-result-object v3

    .line 93
    invoke-static {v3, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 94
    .line 95
    .line 96
    move-result v3

    .line 97
    if-nez v3, :cond_63

    .line 98
    .line 99
    goto :goto_6d

    .line 100
    :cond_63
    invoke-virtual {v1}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->getMigrationState()I

    .line 101
    .line 102
    .line 103
    move-result v3

    .line 104
    const/4 v4, 0x5

    .line 105
    if-eq v3, v4, :cond_6d

    .line 106
    .line 107
    invoke-virtual {v1, p1, v4}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->updateMigrationState(Landroid/content/Context;I)V

    .line 108
    .line 109
    .line 110
    :cond_6d
    :goto_6d
    monitor-exit v2

    .line 111
    goto :goto_72

    .line 112
    :catchall_6f
    move-exception p0

    .line 113
    monitor-exit v2
    :try_end_71
    .catchall {:try_start_58 .. :try_end_71} :catchall_6f

    .line 114
    throw p0

    .line 115
    :cond_72
    :goto_72
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    .line 116
    .line 117
    .line 118
    move-result-object v1

    .line 119
    const-string v2, "android.intent.action.PACKAGE_CHANGED"

    .line 120
    .line 121
    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 122
    .line 123
    .line 124
    move-result v1

    .line 125
    if-nez v1, :cond_8c

    .line 126
    .line 127
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    .line 128
    .line 129
    .line 130
    move-result-object p2

    .line 131
    const-string v1, "android.intent.action.PACKAGE_ADDED"

    .line 132
    .line 133
    invoke-virtual {p2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 134
    .line 135
    .line 136
    move-result p2

    .line 137
    if-eqz p2, :cond_8b

    .line 138
    .line 139
    goto :goto_8c

    .line 140
    :cond_8b
    :goto_8b
    return-void

    .line 141
    :cond_8c
    :goto_8c
    iget-object p0, p0, Lcom/android/server/healthconnect/migration/MigratorPackageChangesReceiver;->mMigrationStateManager:Lcom/android/server/healthconnect/migration/MigrationStateManager;

    .line 142
    .line 143
    iget-object p2, p0, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mLock:Ljava/lang/Object;

    .line 144
    .line 145
    monitor-enter p2

    .line 146
    :try_start_91
    invoke-virtual {p0, p1, v0}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->onPackageInstalledOrChangedGuarded(Landroid/content/Context;Ljava/lang/String;)V

    .line 147
    .line 148
    .line 149
    monitor-exit p2

    .line 150
    return-void

    .line 151
    :catchall_96
    move-exception p0

    .line 152
    monitor-exit p2
    :try_end_98
    .catchall {:try_start_91 .. :try_end_98} :catchall_96

    .line 153
    throw p0

    .line 154
    :cond_99
    :goto_99
    const-string p0, "MigratorPackageChangesReceiver"

    .line 155
    .line 156
    const-string p1, "Can\'t extract info from the input intent"

    .line 157
    .line 158
    invoke-static {p0, p1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 159
    .line 160
    .line 161
    return-void
.end method
