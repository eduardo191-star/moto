.class public final Lcom/android/server/healthconnect/migration/MigrationUiStateManager;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public mContext:Landroid/content/Context;

.field public mMigrationNotificationSender:Lcom/android/server/healthconnect/migration/notification/MigrationNotificationSender;

.field public mMigrationStateManager:Lcom/android/server/healthconnect/migration/MigrationStateManager;

.field public volatile mUserHandle:Landroid/os/UserHandle;


# virtual methods
.method public final getHealthConnectMigrationUiState()I
    .registers 9

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/migration/MigrationUiStateManager;->mMigrationStateManager:Lcom/android/server/healthconnect/migration/MigrationStateManager;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->getMigrationState()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const/4 v1, 0x0

    .line 8
    if-eqz v0, :cond_b9

    .line 9
    .line 10
    const/4 v2, 0x1

    .line 11
    if-eq v0, v2, :cond_b7

    .line 12
    .line 13
    const/4 v3, 0x2

    .line 14
    if-eq v0, v3, :cond_b5

    .line 15
    .line 16
    const/4 v4, 0x5

    .line 17
    const/4 v5, 0x3

    .line 18
    if-eq v0, v5, :cond_b4

    .line 19
    .line 20
    const/4 v6, 0x4

    .line 21
    if-eq v0, v6, :cond_41

    .line 22
    .line 23
    if-ne v0, v4, :cond_3a

    .line 24
    .line 25
    iget-object p0, p0, Lcom/android/server/healthconnect/migration/MigrationUiStateManager;->mMigrationStateManager:Lcom/android/server/healthconnect/migration/MigrationStateManager;

    .line 26
    .line 27
    iget-object v2, p0, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mLock:Ljava/lang/Object;

    .line 28
    .line 29
    monitor-enter v2

    .line 30
    :try_start_1d
    iget-object p0, p0, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 31
    .line 32
    const-string v0, "idle_timeout_reached_key"

    .line 33
    .line 34
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->getPreference(Ljava/lang/String;)Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object p0

    .line 38
    if-eqz p0, :cond_2f

    .line 39
    .line 40
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    .line 41
    .line 42
    .line 43
    move-result v1

    .line 44
    monitor-exit v2

    .line 45
    goto :goto_30

    .line 46
    :catchall_2d
    move-exception p0

    .line 47
    goto :goto_38

    .line 48
    :cond_2f
    monitor-exit v2

    .line 49
    :goto_30
    if-eqz v1, :cond_35

    .line 50
    .line 51
    const/16 p0, 0x9

    .line 52
    .line 53
    return p0

    .line 54
    :cond_35
    const/16 p0, 0x8

    .line 55
    .line 56
    return p0

    .line 57
    :goto_38
    monitor-exit v2
    :try_end_39
    .catchall {:try_start_1d .. :try_end_39} :catchall_2d

    .line 58
    throw p0

    .line 59
    :cond_3a
    const-string p0, "Cannot compute migration UI state. Unknown migration state: "

    .line 60
    .line 61
    invoke-static {p0, v0}, Lcom/android/server/healthconnect/migration/MigrationStateManager$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    .line 62
    .line 63
    .line 64
    const/4 p0, 0x0

    .line 65
    return p0

    .line 66
    :cond_41
    iget-object v0, p0, Lcom/android/server/healthconnect/migration/MigrationUiStateManager;->mMigrationStateManager:Lcom/android/server/healthconnect/migration/MigrationStateManager;

    .line 67
    .line 68
    invoke-virtual {v0}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->getMigrationStartsCount()I

    .line 69
    .line 70
    .line 71
    move-result v4

    .line 72
    iget-object v7, p0, Lcom/android/server/healthconnect/migration/MigrationUiStateManager;->mContext:Landroid/content/Context;

    .line 73
    .line 74
    invoke-static {v7}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->existsMigrationAwarePackage(Landroid/content/Context;)Z

    .line 75
    .line 76
    .line 77
    move-result v7

    .line 78
    if-eqz v7, :cond_59

    .line 79
    .line 80
    iget-object v7, p0, Lcom/android/server/healthconnect/migration/MigrationUiStateManager;->mContext:Landroid/content/Context;

    .line 81
    .line 82
    invoke-virtual {v0, v7}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->existsMigratorPackage(Landroid/content/Context;)Z

    .line 83
    .line 84
    .line 85
    move-result v0

    .line 86
    if-eqz v0, :cond_59

    .line 87
    .line 88
    move v0, v2

    .line 89
    goto :goto_5a

    .line 90
    :cond_59
    move v0, v1

    .line 91
    :goto_5a
    iget-object v7, p0, Lcom/android/server/healthconnect/migration/MigrationUiStateManager;->mContext:Landroid/content/Context;

    .line 92
    .line 93
    invoke-static {v7}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->doesMigratorHandleInfoIntent(Landroid/content/Context;)Z

    .line 94
    .line 95
    .line 96
    move-result v7

    .line 97
    if-nez v4, :cond_68

    .line 98
    .line 99
    if-eqz v0, :cond_68

    .line 100
    .line 101
    if-eqz v7, :cond_68

    .line 102
    .line 103
    move v0, v2

    .line 104
    goto :goto_69

    .line 105
    :cond_68
    move v0, v1

    .line 106
    :goto_69
    if-eqz v0, :cond_6c

    .line 107
    .line 108
    return v3

    .line 109
    :cond_6c
    iget-object v0, p0, Lcom/android/server/healthconnect/migration/MigrationUiStateManager;->mMigrationStateManager:Lcom/android/server/healthconnect/migration/MigrationStateManager;

    .line 110
    .line 111
    invoke-virtual {v0}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->getMigrationStartsCount()I

    .line 112
    .line 113
    .line 114
    move-result v0

    .line 115
    iget-object v3, p0, Lcom/android/server/healthconnect/migration/MigrationUiStateManager;->mContext:Landroid/content/Context;

    .line 116
    .line 117
    invoke-static {v3}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->doesMigratorHandleInfoIntent(Landroid/content/Context;)Z

    .line 118
    .line 119
    .line 120
    move-result v3

    .line 121
    if-lez v0, :cond_7e

    .line 122
    .line 123
    if-nez v3, :cond_7e

    .line 124
    .line 125
    move v0, v2

    .line 126
    goto :goto_7f

    .line 127
    :cond_7e
    move v0, v1

    .line 128
    :goto_7f
    if-eqz v0, :cond_82

    .line 129
    .line 130
    return v6

    .line 131
    :cond_82
    iget-object v0, p0, Lcom/android/server/healthconnect/migration/MigrationUiStateManager;->mMigrationStateManager:Lcom/android/server/healthconnect/migration/MigrationStateManager;

    .line 132
    .line 133
    invoke-virtual {v0}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->getMigrationStartsCount()I

    .line 134
    .line 135
    .line 136
    move-result v0

    .line 137
    iget-object v3, p0, Lcom/android/server/healthconnect/migration/MigrationUiStateManager;->mContext:Landroid/content/Context;

    .line 138
    .line 139
    invoke-static {v3}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->doesMigratorHandleInfoIntent(Landroid/content/Context;)Z

    .line 140
    .line 141
    .line 142
    move-result v3

    .line 143
    iget-object p0, p0, Lcom/android/server/healthconnect/migration/MigrationUiStateManager;->mMigrationStateManager:Lcom/android/server/healthconnect/migration/MigrationStateManager;

    .line 144
    .line 145
    iget-object v6, p0, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mLock:Ljava/lang/Object;

    .line 146
    .line 147
    monitor-enter v6

    .line 148
    :try_start_93
    iget-object p0, p0, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 149
    .line 150
    const-string v4, "in_progress_timeout_reached_key"

    .line 151
    .line 152
    invoke-virtual {p0, v4}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->getPreference(Ljava/lang/String;)Ljava/lang/String;

    .line 153
    .line 154
    .line 155
    move-result-object p0

    .line 156
    if-eqz p0, :cond_a5

    .line 157
    .line 158
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    .line 159
    .line 160
    .line 161
    move-result p0

    .line 162
    monitor-exit v6

    .line 163
    goto :goto_a7

    .line 164
    :catchall_a3
    move-exception p0

    .line 165
    goto :goto_b2

    .line 166
    :cond_a5
    monitor-exit v6

    .line 167
    move p0, v1

    .line 168
    :goto_a7
    if-lez v0, :cond_ae

    .line 169
    .line 170
    if-eqz v3, :cond_ae

    .line 171
    .line 172
    if-eqz p0, :cond_ae

    .line 173
    .line 174
    move v1, v2

    .line 175
    :cond_ae
    if-eqz v1, :cond_b1

    .line 176
    .line 177
    return v5

    .line 178
    :cond_b1
    return v2

    .line 179
    :goto_b2
    monitor-exit v6
    :try_end_b3
    .catchall {:try_start_93 .. :try_end_b3} :catchall_a3

    .line 180
    throw p0

    .line 181
    :cond_b4
    return v4

    .line 182
    :cond_b5
    const/4 p0, 0x7

    .line 183
    return p0

    .line 184
    :cond_b7
    const/4 p0, 0x6

    .line 185
    return p0

    .line 186
    :cond_b9
    return v1
.end method
