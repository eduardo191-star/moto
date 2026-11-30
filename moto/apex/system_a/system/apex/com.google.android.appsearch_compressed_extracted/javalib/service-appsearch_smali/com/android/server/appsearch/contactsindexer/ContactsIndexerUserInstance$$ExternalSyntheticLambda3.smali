.class public final synthetic Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/util/function/BiFunction;


# instance fields
.field public synthetic f$0:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;

.field public synthetic f$1:Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;

.field public synthetic f$2:J

.field public synthetic f$3:J

.field public synthetic f$4:J


# virtual methods
.method public final apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 13

    .line 1
    iget-object v1, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;

    .line 2
    .line 3
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda3;->f$1:Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;

    .line 4
    .line 5
    iget-wide v2, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda3;->f$2:J

    .line 6
    .line 7
    iget-wide v4, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda3;->f$3:J

    .line 8
    .line 9
    iget-wide v6, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda3;->f$4:J

    .line 10
    .line 11
    check-cast p1, Ljava/lang/Void;

    .line 12
    .line 13
    check-cast p2, Ljava/lang/Throwable;

    .line 14
    .line 15
    const-string p0, "updated timestamps -- lastContactUpdateTimestampMillis: "

    .line 16
    .line 17
    const/4 p1, 0x0

    .line 18
    if-eqz p2, :cond_3f

    .line 19
    .line 20
    :try_start_13
    const-string v8, "ContactsIndexerUserInst"

    .line 21
    .line 22
    const-string v9, "Failed to perform delta update"

    .line 23
    .line 24
    invoke-static {v8, v9, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 25
    .line 26
    .line 27
    iget-object p2, v0, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mUpdateStatuses:Ljava/util/Set;

    .line 28
    .line 29
    check-cast p2, Landroid/util/ArraySet;

    .line 30
    .line 31
    invoke-virtual {p2}, Landroid/util/ArraySet;->isEmpty()Z

    .line 32
    .line 33
    .line 34
    move-result p2

    .line 35
    if-eqz p2, :cond_3f

    .line 36
    .line 37
    iget-object p2, v0, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mDeleteStatuses:Ljava/util/Set;

    .line 38
    .line 39
    check-cast p2, Landroid/util/ArraySet;

    .line 40
    .line 41
    invoke-virtual {p2}, Landroid/util/ArraySet;->isEmpty()Z

    .line 42
    .line 43
    .line 44
    move-result p2

    .line 45
    if-eqz p2, :cond_3f

    .line 46
    .line 47
    iget-object p2, v0, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mUpdateStatuses:Ljava/util/Set;

    .line 48
    .line 49
    const/16 v8, 0x27d8

    .line 50
    .line 51
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 52
    .line 53
    .line 54
    move-result-object v8

    .line 55
    check-cast p2, Landroid/util/ArraySet;

    .line 56
    .line 57
    invoke-virtual {p2, v8}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 58
    .line 59
    .line 60
    goto :goto_3f

    .line 61
    :catchall_3c
    move-exception v0

    .line 62
    move-object p0, v0

    .line 63
    goto :goto_9e

    .line 64
    :cond_3f
    :goto_3f
    sget-boolean p2, Landroid/app/appsearch/util/LogUtil;->DEBUG:Z

    .line 65
    .line 66
    if-eqz p2, :cond_5c

    .line 67
    .line 68
    const-string p2, "ContactsIndexerUserInst"

    .line 69
    .line 70
    new-instance v8, Ljava/lang/StringBuilder;

    .line 71
    .line 72
    invoke-direct {v8, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 73
    .line 74
    .line 75
    invoke-virtual {v8, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 76
    .line 77
    .line 78
    const-string p0, " lastContactDeleteTimestampMillis: "

    .line 79
    .line 80
    invoke-virtual {v8, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 81
    .line 82
    .line 83
    invoke-virtual {v8, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 84
    .line 85
    .line 86
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 87
    .line 88
    .line 89
    move-result-object p0

    .line 90
    invoke-static {p2, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 91
    .line 92
    .line 93
    :cond_5c
    iget-object p0, v1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mSettings:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;

    .line 94
    .line 95
    iput-wide v2, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;->mLastContactUpdateTimestampMillis:J

    .line 96
    .line 97
    iput-wide v4, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;->mLastContactDeleteTimestampMillis:J

    .line 98
    .line 99
    iput-wide v6, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;->mLastDeltaUpdateTimestampMillis:J

    .line 100
    .line 101
    invoke-virtual {v1}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->persistSettings()V

    .line 102
    .line 103
    .line 104
    invoke-virtual {v1, v0}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->logStats(Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;)V

    .line 105
    .line 106
    .line 107
    iget-object p0, v0, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mUpdateStatuses:Ljava/util/Set;

    .line 108
    .line 109
    const/4 p2, 0x5

    .line 110
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 111
    .line 112
    .line 113
    move-result-object p2

    .line 114
    check-cast p0, Landroid/util/ArraySet;

    .line 115
    .line 116
    invoke-virtual {p0, p2}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    .line 117
    .line 118
    .line 119
    move-result p0

    .line 120
    if-eqz p0, :cond_89

    .line 121
    .line 122
    invoke-static {}, Lcom/android/server/appsearch/AppSearchComponentFactory;->getIndexerJobHandlerInstance()Lcom/android/server/appsearch/indexer/FrameworkIndexerJobHandler;

    .line 123
    .line 124
    .line 125
    iget-object v2, v1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mContext:Landroid/content/Context;

    .line 126
    .line 127
    invoke-virtual {v2}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    .line 128
    .line 129
    .line 130
    move-result-object v3

    .line 131
    const/4 v5, 0x0

    .line 132
    const-wide/16 v6, -0x1

    .line 133
    .line 134
    const/4 v4, 0x1

    .line 135
    invoke-static/range {v2 .. v7}, Lcom/android/server/appsearch/indexer/FrameworkIndexerJobHandler;->scheduleUpdateJob(Landroid/content/Context;Landroid/os/UserHandle;IZJ)V
    :try_end_89
    .catchall {:try_start_13 .. :try_end_89} :catchall_3c

    .line 136
    .line 137
    .line 138
    :cond_89
    iget-object p0, v1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mDeltaUpdateLock:Ljava/lang/Object;

    .line 139
    .line 140
    monitor-enter p0

    .line 141
    :try_start_8c
    iput-boolean p1, v1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mDeltaUpdateScheduled:Z

    .line 142
    .line 143
    iget-boolean p1, v1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mCp2ChangePending:Z

    .line 144
    .line 145
    if-eqz p1, :cond_99

    .line 146
    .line 147
    invoke-virtual {v1}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->scheduleDeltaUpdateLocked()V

    .line 148
    .line 149
    .line 150
    goto :goto_99

    .line 151
    :catchall_96
    move-exception v0

    .line 152
    move-object p1, v0

    .line 153
    goto :goto_9c

    .line 154
    :cond_99
    :goto_99
    monitor-exit p0

    .line 155
    const/4 p0, 0x0

    .line 156
    return-object p0

    .line 157
    :goto_9c
    monitor-exit p0
    :try_end_9d
    .catchall {:try_start_8c .. :try_end_9d} :catchall_96

    .line 158
    throw p1

    .line 159
    :goto_9e
    iget-object p2, v1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mDeltaUpdateLock:Ljava/lang/Object;

    .line 160
    .line 161
    monitor-enter p2

    .line 162
    :try_start_a1
    iput-boolean p1, v1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mDeltaUpdateScheduled:Z

    .line 163
    .line 164
    iget-boolean p1, v1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mCp2ChangePending:Z

    .line 165
    .line 166
    if-eqz p1, :cond_ae

    .line 167
    .line 168
    invoke-virtual {v1}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->scheduleDeltaUpdateLocked()V

    .line 169
    .line 170
    .line 171
    goto :goto_ae

    .line 172
    :catchall_ab
    move-exception v0

    .line 173
    move-object p0, v0

    .line 174
    goto :goto_b0

    .line 175
    :cond_ae
    :goto_ae
    monitor-exit p2
    :try_end_af
    .catchall {:try_start_a1 .. :try_end_af} :catchall_ab

    .line 176
    throw p0

    .line 177
    :goto_b0
    :try_start_b0
    monitor-exit p2
    :try_end_b1
    .catchall {:try_start_b0 .. :try_end_b1} :catchall_ab

    .line 178
    throw p0
.end method
