.class public final Lcom/android/server/healthconnect/migration/MigrationBroadcast;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public mContext:Landroid/content/Context;

.field public mUser:Landroid/os/UserHandle;


# virtual methods
.method public final sendInvocationBroadcast()V
    .registers 9

    .line 1
    const-string v0, "HealthConnectMigrationBroadcast"

    .line 2
    .line 3
    const-string v1, "Calling sendInvocationBroadcast()"

    .line 4
    .line 5
    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 6
    .line 7
    .line 8
    iget-object v0, p0, Lcom/android/server/healthconnect/migration/MigrationBroadcast;->mContext:Landroid/content/Context;

    .line 9
    .line 10
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    .line 15
    .line 16
    .line 17
    move-result-object v1

    .line 18
    const-string v2, "android:string/config_healthConnectMigratorPackageName"

    .line 19
    .line 20
    const/4 v3, 0x0

    .line 21
    invoke-virtual {v1, v2, v3, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    .line 22
    .line 23
    .line 24
    move-result v1

    .line 25
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    iget-object v1, p0, Lcom/android/server/healthconnect/migration/MigrationBroadcast;->mContext:Landroid/content/Context;

    .line 30
    .line 31
    invoke-static {v1}, Lcom/android/server/healthconnect/migration/MigrationUtils;->filterPermissions(Landroid/content/Context;)Ljava/util/List;

    .line 32
    .line 33
    .line 34
    move-result-object v1

    .line 35
    iget-object v2, p0, Lcom/android/server/healthconnect/migration/MigrationBroadcast;->mContext:Landroid/content/Context;

    .line 36
    .line 37
    const/high16 v3, 0x20000

    .line 38
    .line 39
    invoke-static {v2, v1, v3}, Lcom/android/server/healthconnect/migration/MigrationUtils;->filterIntent(Landroid/content/Context;Ljava/util/List;I)Ljava/util/List;

    .line 40
    .line 41
    .line 42
    move-result-object v1

    .line 43
    move-object v2, v1

    .line 44
    check-cast v2, Ljava/util/ArrayList;

    .line 45
    .line 46
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 47
    .line 48
    .line 49
    move-result v3

    .line 50
    if-nez v3, :cond_35

    .line 51
    .line 52
    goto/16 :goto_c4

    .line 53
    .line 54
    :cond_35
    const/4 v4, 0x1

    .line 55
    const/4 v5, 0x0

    .line 56
    if-ne v3, v4, :cond_52

    .line 57
    .line 58
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 59
    .line 60
    .line 61
    move-result-object v1

    .line 62
    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 63
    .line 64
    .line 65
    move-result v0

    .line 66
    if-eqz v0, :cond_4a

    .line 67
    .line 68
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 69
    .line 70
    .line 71
    move-result-object v0

    .line 72
    check-cast v0, Ljava/lang/String;

    .line 73
    .line 74
    goto :goto_58

    .line 75
    :cond_4a
    new-instance p0, Ljava/lang/Exception;

    .line 76
    .line 77
    const-string v0, "Migration aware app is not Health Connect"

    .line 78
    .line 79
    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 80
    .line 81
    .line 82
    throw p0

    .line 83
    :cond_52
    invoke-interface {v1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 84
    .line 85
    .line 86
    move-result v1

    .line 87
    if-eqz v1, :cond_c5

    .line 88
    .line 89
    :goto_58
    iget-object v1, p0, Lcom/android/server/healthconnect/migration/MigrationBroadcast;->mContext:Landroid/content/Context;

    .line 90
    .line 91
    iget-object v2, p0, Lcom/android/server/healthconnect/migration/MigrationBroadcast;->mUser:Landroid/os/UserHandle;

    .line 92
    .line 93
    invoke-virtual {v1, v2, v5}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    .line 94
    .line 95
    .line 96
    move-result-object v1

    .line 97
    :try_start_60
    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 98
    .line 99
    .line 100
    move-result-object v2

    .line 101
    const-wide/16 v6, 0x0

    .line 102
    .line 103
    invoke-static {v6, v7}, Landroid/content/pm/PackageManager$PackageInfoFlags;->of(J)Landroid/content/pm/PackageManager$PackageInfoFlags;

    .line 104
    .line 105
    .line 106
    move-result-object v3

    .line 107
    invoke-virtual {v2, v0, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;Landroid/content/pm/PackageManager$PackageInfoFlags;)Landroid/content/pm/PackageInfo;
    :try_end_6d
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_60 .. :try_end_6d} :catch_c4

    .line 108
    .line 109
    .line 110
    const-class v2, Landroid/os/UserManager;

    .line 111
    .line 112
    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 113
    .line 114
    .line 115
    move-result-object v1

    .line 116
    check-cast v1, Landroid/os/UserManager;

    .line 117
    .line 118
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 119
    .line 120
    .line 121
    move-object v2, v1

    .line 122
    check-cast v2, Landroid/os/UserManager;

    .line 123
    .line 124
    invoke-virtual {v1}, Landroid/os/UserManager;->isUserForeground()Z

    .line 125
    .line 126
    .line 127
    move-result v1

    .line 128
    if-eqz v1, :cond_c4

    .line 129
    .line 130
    new-instance v1, Landroid/content/Intent;

    .line 131
    .line 132
    const-string v2, "android.health.connect.action.HEALTH_CONNECT_MIGRATION_READY"

    .line 133
    .line 134
    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 135
    .line 136
    .line 137
    invoke-virtual {v1, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 138
    .line 139
    .line 140
    move-result-object v0

    .line 141
    iget-object v1, p0, Lcom/android/server/healthconnect/migration/MigrationBroadcast;->mContext:Landroid/content/Context;

    .line 142
    .line 143
    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 144
    .line 145
    .line 146
    move-result-object v1

    .line 147
    const-wide/32 v2, 0x20000

    .line 148
    .line 149
    .line 150
    invoke-static {v2, v3}, Landroid/content/pm/PackageManager$ResolveInfoFlags;->of(J)Landroid/content/pm/PackageManager$ResolveInfoFlags;

    .line 151
    .line 152
    .line 153
    move-result-object v2

    .line 154
    iget-object v3, p0, Lcom/android/server/healthconnect/migration/MigrationBroadcast;->mUser:Landroid/os/UserHandle;

    .line 155
    .line 156
    invoke-virtual {v1, v0, v2, v3}, Landroid/content/pm/PackageManager;->queryBroadcastReceiversAsUser(Landroid/content/Intent;Landroid/content/pm/PackageManager$ResolveInfoFlags;Landroid/os/UserHandle;)Ljava/util/List;

    .line 157
    .line 158
    .line 159
    move-result-object v1

    .line 160
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 161
    .line 162
    .line 163
    move-result v2

    .line 164
    if-ne v2, v4, :cond_bd

    .line 165
    .line 166
    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 167
    .line 168
    .line 169
    move-result-object v1

    .line 170
    check-cast v1, Landroid/content/pm/ResolveInfo;

    .line 171
    .line 172
    iget-object v2, v1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 173
    .line 174
    if-eqz v2, :cond_bd

    .line 175
    .line 176
    new-instance v2, Landroid/content/ComponentName;

    .line 177
    .line 178
    iget-object v1, v1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 179
    .line 180
    iget-object v3, v1, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 181
    .line 182
    iget-object v1, v1, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    .line 183
    .line 184
    invoke-direct {v2, v3, v1}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 185
    .line 186
    .line 187
    invoke-virtual {v0, v2}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 188
    .line 189
    .line 190
    :cond_bd
    iget-object v1, p0, Lcom/android/server/healthconnect/migration/MigrationBroadcast;->mContext:Landroid/content/Context;

    .line 191
    .line 192
    iget-object p0, p0, Lcom/android/server/healthconnect/migration/MigrationBroadcast;->mUser:Landroid/os/UserHandle;

    .line 193
    .line 194
    invoke-virtual {v1, v0, p0}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 195
    .line 196
    .line 197
    :catch_c4
    :cond_c4
    :goto_c4
    return-void

    .line 198
    :cond_c5
    new-instance p0, Ljava/lang/Exception;

    .line 199
    .line 200
    const-string v0, "Multiple packages are migration aware"

    .line 201
    .line 202
    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 203
    .line 204
    .line 205
    throw p0
.end method
