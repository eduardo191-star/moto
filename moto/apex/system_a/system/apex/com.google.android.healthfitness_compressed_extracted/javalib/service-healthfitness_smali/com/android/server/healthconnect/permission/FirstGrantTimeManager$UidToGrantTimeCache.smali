.class public final Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$UidToGrantTimeCache;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public mUidToGrantTime:Ljava/util/Map;

.field public synthetic this$0:Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;


# virtual methods
.method public final extractUserGrantTimeStateUseSharedNames(Landroid/os/UserHandle;)Lcom/android/server/healthconnect/permission/UserGrantTimeState;
    .registers 19

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget-object v2, v0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$UidToGrantTimeCache;->this$0:Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;

    .line 6
    .line 7
    iget-object v3, v2, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mPackageInfoHelper:Lcom/android/server/healthconnect/permission/PackageInfoUtils;

    .line 8
    .line 9
    new-instance v4, Landroid/util/ArrayMap;

    .line 10
    .line 11
    invoke-direct {v4}, Landroid/util/ArrayMap;-><init>()V

    .line 12
    .line 13
    .line 14
    new-instance v5, Landroid/util/ArrayMap;

    .line 15
    .line 16
    invoke-direct {v5}, Landroid/util/ArrayMap;-><init>()V

    .line 17
    .line 18
    .line 19
    iget-object v0, v0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$UidToGrantTimeCache;->mUidToGrantTime:Ljava/util/Map;

    .line 20
    .line 21
    check-cast v0, Landroid/util/ArrayMap;

    .line 22
    .line 23
    invoke-virtual {v0}, Landroid/util/ArrayMap;->entrySet()Ljava/util/Set;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    :cond_1e
    :goto_1e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 32
    .line 33
    .line 34
    move-result v6

    .line 35
    const/4 v7, 0x1

    .line 36
    if-eqz v6, :cond_c2

    .line 37
    .line 38
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object v6

    .line 42
    check-cast v6, Ljava/util/Map$Entry;

    .line 43
    .line 44
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 45
    .line 46
    .line 47
    move-result-object v8

    .line 48
    check-cast v8, Ljava/lang/Integer;

    .line 49
    .line 50
    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 51
    .line 52
    .line 53
    move-result-object v6

    .line 54
    check-cast v6, Ljava/time/Instant;

    .line 55
    .line 56
    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    .line 57
    .line 58
    .line 59
    move-result v9

    .line 60
    invoke-static {v9}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    .line 61
    .line 62
    .line 63
    move-result-object v9

    .line 64
    invoke-virtual {v9, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 65
    .line 66
    .line 67
    move-result v9

    .line 68
    if-nez v9, :cond_46

    .line 69
    .line 70
    goto :goto_1e

    .line 71
    :cond_46
    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    .line 72
    .line 73
    .line 74
    move-result v9

    .line 75
    iget-object v10, v2, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mContext:Landroid/content/Context;

    .line 76
    .line 77
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 78
    .line 79
    .line 80
    invoke-static {v9}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    .line 81
    .line 82
    .line 83
    move-result-object v11

    .line 84
    invoke-static {v10, v11}, Lcom/android/server/healthconnect/permission/PackageInfoUtils;->getPackageManagerAsUser(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/pm/PackageManager;

    .line 85
    .line 86
    .line 87
    move-result-object v10

    .line 88
    invoke-virtual {v10, v9}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    .line 89
    .line 90
    .line 91
    move-result-object v11

    .line 92
    const/4 v12, 0x0

    .line 93
    const/4 v13, 0x0

    .line 94
    const-string v14, "HCPackageInfoUtils"

    .line 95
    .line 96
    if-eqz v11, :cond_8d

    .line 97
    .line 98
    array-length v15, v11

    .line 99
    if-nez v15, :cond_65

    .line 100
    .line 101
    goto :goto_8d

    .line 102
    :cond_65
    :try_start_65
    aget-object v9, v11, v12

    .line 103
    .line 104
    const-wide/16 v15, 0x0

    .line 105
    .line 106
    invoke-static/range {v15 .. v16}, Landroid/content/pm/PackageManager$PackageInfoFlags;->of(J)Landroid/content/pm/PackageManager$PackageInfoFlags;

    .line 107
    .line 108
    .line 109
    move-result-object v15

    .line 110
    invoke-virtual {v10, v9, v15}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;Landroid/content/pm/PackageManager$PackageInfoFlags;)Landroid/content/pm/PackageInfo;

    .line 111
    .line 112
    .line 113
    move-result-object v9

    .line 114
    iget-object v13, v9, Landroid/content/pm/PackageInfo;->sharedUserId:Ljava/lang/String;
    :try_end_73
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_65 .. :try_end_73} :catch_74

    .line 115
    .line 116
    goto :goto_9e

    .line 117
    :catch_74
    new-instance v9, Ljava/lang/StringBuilder;

    .line 118
    .line 119
    const-string v10, "Package "

    .line 120
    .line 121
    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 122
    .line 123
    .line 124
    aget-object v10, v11, v12

    .line 125
    .line 126
    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 127
    .line 128
    .line 129
    const-string v10, " not found."

    .line 130
    .line 131
    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 132
    .line 133
    .line 134
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 135
    .line 136
    .line 137
    move-result-object v9

    .line 138
    invoke-static {v14, v9}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 139
    .line 140
    .line 141
    goto :goto_9e

    .line 142
    :cond_8d
    :goto_8d
    new-instance v10, Ljava/lang/StringBuilder;

    .line 143
    .line 144
    const-string v11, "Can\'t get package names for UID: "

    .line 145
    .line 146
    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 147
    .line 148
    .line 149
    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 150
    .line 151
    .line 152
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 153
    .line 154
    .line 155
    move-result-object v9

    .line 156
    invoke-static {v14, v9}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 157
    .line 158
    .line 159
    :goto_9e
    if-eqz v13, :cond_a5

    .line 160
    .line 161
    invoke-virtual {v4, v13, v6}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 162
    .line 163
    .line 164
    goto/16 :goto_1e

    .line 165
    .line 166
    :cond_a5
    iget-object v9, v2, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mContext:Landroid/content/Context;

    .line 167
    .line 168
    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    .line 169
    .line 170
    .line 171
    move-result v8

    .line 172
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 173
    .line 174
    .line 175
    invoke-static {v9, v1}, Lcom/android/server/healthconnect/permission/PackageInfoUtils;->getPackageManagerAsUser(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/pm/PackageManager;

    .line 176
    .line 177
    .line 178
    move-result-object v9

    .line 179
    invoke-virtual {v9, v8}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    .line 180
    .line 181
    .line 182
    move-result-object v8

    .line 183
    if-eqz v8, :cond_1e

    .line 184
    .line 185
    array-length v9, v8

    .line 186
    if-ne v9, v7, :cond_1e

    .line 187
    .line 188
    aget-object v7, v8, v12

    .line 189
    .line 190
    invoke-virtual {v5, v7, v6}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 191
    .line 192
    .line 193
    goto/16 :goto_1e

    .line 194
    .line 195
    :cond_c2
    new-instance v0, Lcom/android/server/healthconnect/permission/UserGrantTimeState;

    .line 196
    .line 197
    invoke-direct {v0, v5, v4, v7}, Lcom/android/server/healthconnect/permission/UserGrantTimeState;-><init>(Ljava/util/Map;Ljava/util/Map;I)V

    .line 198
    .line 199
    .line 200
    return-object v0
.end method

.method public final populateFromUserGrantTimeState(Lcom/android/server/healthconnect/permission/UserGrantTimeState;Ljava/util/Map;Landroid/os/UserHandle;)V
    .registers 9

    .line 1
    iget-object v0, p1, Lcom/android/server/healthconnect/permission/UserGrantTimeState;->mSharedUserPermissions:Ljava/util/Map;

    .line 2
    .line 3
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    :cond_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    if-eqz v1, :cond_4d

    .line 16
    .line 17
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    check-cast v1, Ljava/util/Map$Entry;

    .line 22
    .line 23
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object v2

    .line 27
    check-cast v2, Ljava/lang/String;

    .line 28
    .line 29
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    move-result-object v1

    .line 33
    check-cast v1, Ljava/time/Instant;

    .line 34
    .line 35
    move-object v3, p2

    .line 36
    check-cast v3, Landroid/util/ArrayMap;

    .line 37
    .line 38
    invoke-virtual {v3, v2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object v4

    .line 42
    if-nez v4, :cond_2c

    .line 43
    .line 44
    goto :goto_a

    .line 45
    :cond_2c
    invoke-virtual {v3, v2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    move-result-object v2

    .line 49
    check-cast v2, Ljava/util/Set;

    .line 50
    .line 51
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 52
    .line 53
    .line 54
    move-result-object v2

    .line 55
    :goto_36
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 56
    .line 57
    .line 58
    move-result v3

    .line 59
    if-eqz v3, :cond_a

    .line 60
    .line 61
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 62
    .line 63
    .line 64
    move-result-object v3

    .line 65
    check-cast v3, Ljava/lang/Integer;

    .line 66
    .line 67
    iget-object v4, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$UidToGrantTimeCache;->mUidToGrantTime:Ljava/util/Map;

    .line 68
    .line 69
    check-cast v4, Landroid/util/ArrayMap;

    .line 70
    .line 71
    invoke-virtual {v4, v3, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 72
    .line 73
    .line 74
    move-result-object v3

    .line 75
    check-cast v3, Ljava/time/Instant;

    .line 76
    .line 77
    goto :goto_36

    .line 78
    :cond_4d
    iget-object p1, p1, Lcom/android/server/healthconnect/permission/UserGrantTimeState;->mPackagePermissions:Ljava/util/Map;

    .line 79
    .line 80
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 81
    .line 82
    .line 83
    move-result-object p1

    .line 84
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 85
    .line 86
    .line 87
    move-result-object p1

    .line 88
    :cond_57
    :goto_57
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 89
    .line 90
    .line 91
    move-result p2

    .line 92
    if-eqz p2, :cond_89

    .line 93
    .line 94
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 95
    .line 96
    .line 97
    move-result-object p2

    .line 98
    check-cast p2, Ljava/util/Map$Entry;

    .line 99
    .line 100
    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 101
    .line 102
    .line 103
    move-result-object v0

    .line 104
    check-cast v0, Ljava/lang/String;

    .line 105
    .line 106
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 107
    .line 108
    .line 109
    move-result-object p2

    .line 110
    check-cast p2, Ljava/time/Instant;

    .line 111
    .line 112
    iget-object v1, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$UidToGrantTimeCache;->this$0:Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;

    .line 113
    .line 114
    iget-object v2, v1, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mPackageInfoHelper:Lcom/android/server/healthconnect/permission/PackageInfoUtils;

    .line 115
    .line 116
    iget-object v1, v1, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mContext:Landroid/content/Context;

    .line 117
    .line 118
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 119
    .line 120
    .line 121
    invoke-static {v0, p3, v1}, Lcom/android/server/healthconnect/permission/PackageInfoUtils;->getPackageUid(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/lang/Integer;

    .line 122
    .line 123
    .line 124
    move-result-object v0

    .line 125
    if-eqz v0, :cond_57

    .line 126
    .line 127
    iget-object v1, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$UidToGrantTimeCache;->mUidToGrantTime:Ljava/util/Map;

    .line 128
    .line 129
    check-cast v1, Landroid/util/ArrayMap;

    .line 130
    .line 131
    invoke-virtual {v1, v0, p2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 132
    .line 133
    .line 134
    move-result-object p2

    .line 135
    check-cast p2, Ljava/time/Instant;

    .line 136
    .line 137
    goto :goto_57

    .line 138
    :cond_89
    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$UidToGrantTimeCache;->mUidToGrantTime:Ljava/util/Map;

    .line 2
    .line 3
    check-cast p0, Landroid/util/ArrayMap;

    .line 4
    .line 5
    invoke-virtual {p0}, Landroid/util/ArrayMap;->toString()Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0
.end method
