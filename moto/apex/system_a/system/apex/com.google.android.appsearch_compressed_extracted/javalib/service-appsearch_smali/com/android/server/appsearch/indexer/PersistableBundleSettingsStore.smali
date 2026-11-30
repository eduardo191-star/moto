.class public final Lcom/android/server/appsearch/indexer/PersistableBundleSettingsStore;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public mBaseDir:Ljava/io/File;


# direct methods
.method public static getFileName(Ljava/lang/Class;)Ljava/lang/String;
    .registers 3

    .line 1
    const-class v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;

    .line 2
    .line 3
    if-ne p0, v0, :cond_7

    .line 4
    .line 5
    const-string p0, "contacts_indexer_settings.pb"

    .line 6
    .line 7
    return-object p0

    .line 8
    :cond_7
    const-class v0, Lcom/android/server/appsearch/appsindexer/AppsIndexerSettings;

    .line 9
    .line 10
    if-ne p0, v0, :cond_e

    .line 11
    .line 12
    const-string p0, "apps_indexer_settings.pb"

    .line 13
    .line 14
    return-object p0

    .line 15
    :cond_e
    const-class v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerSettings;

    .line 16
    .line 17
    if-ne p0, v0, :cond_15

    .line 18
    .line 19
    const-string p0, "app_open_event_indexer_settings.pb"

    .line 20
    .line 21
    return-object p0

    .line 22
    :cond_15
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 23
    .line 24
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    const-string v1, "Unsupported settings class: "

    .line 29
    .line 30
    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object p0

    .line 34
    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 35
    .line 36
    .line 37
    throw v0
.end method

.method public static readBundle(Ljava/io/File;)Landroid/os/PersistableBundle;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    new-instance v0, Landroid/util/AtomicFile;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0}, Landroid/util/AtomicFile;->openRead()Ljava/io/FileInputStream;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    :try_start_9
    invoke-static {p0}, Landroid/os/PersistableBundle;->readFromStream(Ljava/io/InputStream;)Landroid/os/PersistableBundle;

    .line 11
    .line 12
    .line 13
    move-result-object v0
    :try_end_d
    .catchall {:try_start_9 .. :try_end_d} :catchall_13

    .line 14
    if-eqz p0, :cond_12

    .line 15
    .line 16
    invoke-virtual {p0}, Ljava/io/FileInputStream;->close()V

    .line 17
    .line 18
    .line 19
    :cond_12
    return-object v0

    .line 20
    :catchall_13
    move-exception v0

    .line 21
    if-eqz p0, :cond_1e

    .line 22
    .line 23
    :try_start_16
    invoke-virtual {p0}, Ljava/io/FileInputStream;->close()V
    :try_end_19
    .catchall {:try_start_16 .. :try_end_19} :catchall_1a

    .line 24
    .line 25
    .line 26
    goto :goto_1e

    .line 27
    :catchall_1a
    move-exception p0

    .line 28
    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 29
    .line 30
    .line 31
    :cond_1e
    :goto_1e
    throw v0
.end method

.method public static writeBundle(Ljava/io/File;Landroid/os/PersistableBundle;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    new-instance v0, Landroid/util/AtomicFile;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    .line 4
    .line 5
    .line 6
    :try_start_5
    invoke-virtual {v0}, Landroid/util/AtomicFile;->startWrite()Ljava/io/FileOutputStream;

    .line 7
    .line 8
    .line 9
    move-result-object p0
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_9} :catch_12

    .line 10
    :try_start_9
    invoke-virtual {p1, p0}, Landroid/os/PersistableBundle;->writeToStream(Ljava/io/OutputStream;)V

    .line 11
    .line 12
    .line 13
    invoke-virtual {v0, p0}, Landroid/util/AtomicFile;->finishWrite(Ljava/io/FileOutputStream;)V
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_f} :catch_10

    .line 14
    .line 15
    .line 16
    return-void

    .line 17
    :catch_10
    move-exception p1

    .line 18
    goto :goto_14

    .line 19
    :catch_12
    move-exception p1

    .line 20
    const/4 p0, 0x0

    .line 21
    :goto_14
    if-eqz p0, :cond_19

    .line 22
    .line 23
    invoke-virtual {v0, p0}, Landroid/util/AtomicFile;->failWrite(Ljava/io/FileOutputStream;)V

    .line 24
    .line 25
    .line 26
    :cond_19
    throw p1
.end method


# virtual methods
.method public final loadInto(Lcom/android/server/appsearch/indexer/BaseSettings;)V
    .registers 7

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    invoke-static {v0}, Lcom/android/server/appsearch/indexer/PersistableBundleSettingsStore;->getFileName(Ljava/lang/Class;)Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    new-instance v1, Ljava/io/File;

    .line 13
    .line 14
    iget-object p0, p0, Lcom/android/server/appsearch/indexer/PersistableBundleSettingsStore;->mBaseDir:Ljava/io/File;

    .line 15
    .line 16
    invoke-direct {v1, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 17
    .line 18
    .line 19
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    .line 20
    .line 21
    .line 22
    move-result p0

    .line 23
    if-nez p0, :cond_1a

    .line 24
    .line 25
    goto/16 :goto_a3

    .line 26
    .line 27
    :cond_1a
    invoke-static {v1}, Lcom/android/server/appsearch/indexer/PersistableBundleSettingsStore;->readBundle(Ljava/io/File;)Landroid/os/PersistableBundle;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    const-string v0, "last_update_timestamp_millis"

    .line 32
    .line 33
    const-wide/16 v1, 0x0

    .line 34
    .line 35
    invoke-virtual {p0, v0, v1, v2}, Landroid/os/PersistableBundle;->getLong(Ljava/lang/String;J)J

    .line 36
    .line 37
    .line 38
    move-result-wide v3

    .line 39
    iput-wide v3, p1, Lcom/android/server/appsearch/indexer/BaseSettings;->mLastUpdateTimestampMillis:J

    .line 40
    .line 41
    const-string v0, "last_attempted_update_timestamp_millis"

    .line 42
    .line 43
    invoke-virtual {p0, v0, v1, v2}, Landroid/os/PersistableBundle;->getLong(Ljava/lang/String;J)J

    .line 44
    .line 45
    .line 46
    move-result-wide v3

    .line 47
    iput-wide v3, p1, Lcom/android/server/appsearch/indexer/BaseSettings;->mLastAttemptedUpdateTimestampMillis:J

    .line 48
    .line 49
    const-string v0, "emergency_counter"

    .line 50
    .line 51
    const/4 v3, 0x0

    .line 52
    invoke-virtual {p0, v0, v3}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    .line 53
    .line 54
    .line 55
    move-result v0

    .line 56
    iput v0, p1, Lcom/android/server/appsearch/indexer/BaseSettings;->mIndexerForceUpdateEmergencyCounter:I

    .line 57
    .line 58
    instance-of v0, p1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;

    .line 59
    .line 60
    if-eqz v0, :cond_60

    .line 61
    .line 62
    check-cast p1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;

    .line 63
    .line 64
    const-string v0, "last_full_update_timestamp_millis"

    .line 65
    .line 66
    invoke-virtual {p0, v0, v1, v2}, Landroid/os/PersistableBundle;->getLong(Ljava/lang/String;J)J

    .line 67
    .line 68
    .line 69
    move-result-wide v3

    .line 70
    iput-wide v3, p1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;->mLastFullUpdateTimestampMillis:J

    .line 71
    .line 72
    const-string v0, "last_delta_update_timestamp_key"

    .line 73
    .line 74
    invoke-virtual {p0, v0, v1, v2}, Landroid/os/PersistableBundle;->getLong(Ljava/lang/String;J)J

    .line 75
    .line 76
    .line 77
    move-result-wide v3

    .line 78
    iput-wide v3, p1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;->mLastDeltaUpdateTimestampMillis:J

    .line 79
    .line 80
    const-string v0, "last_delta_update_timestamp_millis"

    .line 81
    .line 82
    invoke-virtual {p0, v0, v1, v2}, Landroid/os/PersistableBundle;->getLong(Ljava/lang/String;J)J

    .line 83
    .line 84
    .line 85
    move-result-wide v3

    .line 86
    iput-wide v3, p1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;->mLastContactUpdateTimestampMillis:J

    .line 87
    .line 88
    const-string v0, "last_delta_delete_timestamp_millis"

    .line 89
    .line 90
    invoke-virtual {p0, v0, v1, v2}, Landroid/os/PersistableBundle;->getLong(Ljava/lang/String;J)J

    .line 91
    .line 92
    .line 93
    move-result-wide v0

    .line 94
    iput-wide v0, p1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;->mLastContactDeleteTimestampMillis:J

    .line 95
    .line 96
    return-void

    .line 97
    :cond_60
    instance-of v0, p1, Lcom/android/server/appsearch/appsindexer/AppsIndexerSettings;

    .line 98
    .line 99
    if-eqz v0, :cond_a4

    .line 100
    .line 101
    check-cast p1, Lcom/android/server/appsearch/appsindexer/AppsIndexerSettings;

    .line 102
    .line 103
    const-string v0, "last_app_update_timestamp_millis"

    .line 104
    .line 105
    invoke-virtual {p0, v0, v1, v2}, Landroid/os/PersistableBundle;->getLong(Ljava/lang/String;J)J

    .line 106
    .line 107
    .line 108
    move-result-wide v0

    .line 109
    iput-wide v0, p1, Lcom/android/server/appsearch/appsindexer/AppsIndexerSettings;->mLastAppUpdateTimestampMillis:J

    .line 110
    .line 111
    const-string v0, "previous_app_indexer_version_code"

    .line 112
    .line 113
    invoke-virtual {p0, v0, v3}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    .line 114
    .line 115
    .line 116
    move-result v0

    .line 117
    iput v0, p1, Lcom/android/server/appsearch/appsindexer/AppsIndexerSettings;->mPreviousIndexerVersionCode:I

    .line 118
    .line 119
    const-string v0, "last_partitions_fingerprint_sorted_by_partition_name"

    .line 120
    .line 121
    invoke-virtual {p0, v0}, Landroid/os/PersistableBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    .line 122
    .line 123
    .line 124
    move-result-object v0

    .line 125
    iput-object v0, p1, Lcom/android/server/appsearch/appsindexer/AppsIndexerSettings;->mLastPartitionFingerprints:[Ljava/lang/String;

    .line 126
    .line 127
    const-string v0, "previous_locale_code"

    .line 128
    .line 129
    const-string v1, ""

    .line 130
    .line 131
    invoke-virtual {p0, v0, v1}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 132
    .line 133
    .line 134
    move-result-object v0

    .line 135
    iput-object v0, p1, Lcom/android/server/appsearch/appsindexer/AppsIndexerSettings;->mPreviousLocaleCode:Ljava/lang/String;

    .line 136
    .line 137
    const-string v0, "log_lines"

    .line 138
    .line 139
    invoke-virtual {p0, v0}, Landroid/os/PersistableBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    .line 140
    .line 141
    .line 142
    move-result-object p0

    .line 143
    if-eqz p0, :cond_a3

    .line 144
    .line 145
    new-instance v0, Ljava/util/ArrayDeque;

    .line 146
    .line 147
    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 148
    .line 149
    .line 150
    move-result-object p0

    .line 151
    invoke-direct {v0, p0}, Ljava/util/ArrayDeque;-><init>(Ljava/util/Collection;)V

    .line 152
    .line 153
    .line 154
    iget-object p0, p1, Lcom/android/server/appsearch/appsindexer/AppsIndexerSettings;->mLogLines:Ljava/util/Deque;

    .line 155
    .line 156
    invoke-interface {p0}, Ljava/util/Deque;->clear()V

    .line 157
    .line 158
    .line 159
    iget-object p0, p1, Lcom/android/server/appsearch/appsindexer/AppsIndexerSettings;->mLogLines:Ljava/util/Deque;

    .line 160
    .line 161
    invoke-interface {p0, v0}, Ljava/util/Deque;->addAll(Ljava/util/Collection;)Z

    .line 162
    .line 163
    .line 164
    :cond_a3
    :goto_a3
    return-void

    .line 165
    :cond_a4
    instance-of p0, p1, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerSettings;

    .line 166
    .line 167
    if-eqz p0, :cond_a9

    .line 168
    .line 169
    return-void

    .line 170
    :cond_a9
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 171
    .line 172
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 173
    .line 174
    .line 175
    move-result-object p1

    .line 176
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 177
    .line 178
    .line 179
    move-result-object p1

    .line 180
    const-string v0, "Unsupported settings object: "

    .line 181
    .line 182
    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 183
    .line 184
    .line 185
    move-result-object p1

    .line 186
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 187
    .line 188
    .line 189
    throw p0
.end method

.method public final persist(Lcom/android/server/appsearch/indexer/BaseSettings;)V
    .registers 7

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    new-instance v0, Landroid/os/PersistableBundle;

    .line 5
    .line 6
    invoke-direct {v0}, Landroid/os/PersistableBundle;-><init>()V

    .line 7
    .line 8
    .line 9
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    invoke-static {v1}, Lcom/android/server/appsearch/indexer/PersistableBundleSettingsStore;->getFileName(Ljava/lang/Class;)Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    const-string v2, "last_update_timestamp_millis"

    .line 18
    .line 19
    iget-wide v3, p1, Lcom/android/server/appsearch/indexer/BaseSettings;->mLastUpdateTimestampMillis:J

    .line 20
    .line 21
    invoke-virtual {v0, v2, v3, v4}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 22
    .line 23
    .line 24
    const-string v2, "last_attempted_update_timestamp_millis"

    .line 25
    .line 26
    iget-wide v3, p1, Lcom/android/server/appsearch/indexer/BaseSettings;->mLastAttemptedUpdateTimestampMillis:J

    .line 27
    .line 28
    invoke-virtual {v0, v2, v3, v4}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 29
    .line 30
    .line 31
    const-string v2, "emergency_counter"

    .line 32
    .line 33
    iget v3, p1, Lcom/android/server/appsearch/indexer/BaseSettings;->mIndexerForceUpdateEmergencyCounter:I

    .line 34
    .line 35
    invoke-virtual {v0, v2, v3}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 36
    .line 37
    .line 38
    instance-of v2, p1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;

    .line 39
    .line 40
    if-eqz v2, :cond_48

    .line 41
    .line 42
    check-cast p1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;

    .line 43
    .line 44
    const-string v2, "last_full_update_timestamp_millis"

    .line 45
    .line 46
    iget-wide v3, p1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;->mLastFullUpdateTimestampMillis:J

    .line 47
    .line 48
    invoke-virtual {v0, v2, v3, v4}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 49
    .line 50
    .line 51
    const-string v2, "last_delta_update_timestamp_key"

    .line 52
    .line 53
    iget-wide v3, p1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;->mLastDeltaUpdateTimestampMillis:J

    .line 54
    .line 55
    invoke-virtual {v0, v2, v3, v4}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 56
    .line 57
    .line 58
    const-string v2, "last_delta_update_timestamp_millis"

    .line 59
    .line 60
    iget-wide v3, p1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;->mLastContactUpdateTimestampMillis:J

    .line 61
    .line 62
    invoke-virtual {v0, v2, v3, v4}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 63
    .line 64
    .line 65
    const-string v2, "last_delta_delete_timestamp_millis"

    .line 66
    .line 67
    iget-wide v3, p1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;->mLastContactDeleteTimestampMillis:J

    .line 68
    .line 69
    invoke-virtual {v0, v2, v3, v4}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 70
    .line 71
    .line 72
    goto :goto_85

    .line 73
    :cond_48
    instance-of v2, p1, Lcom/android/server/appsearch/appsindexer/AppsIndexerSettings;

    .line 74
    .line 75
    if-eqz v2, :cond_81

    .line 76
    .line 77
    check-cast p1, Lcom/android/server/appsearch/appsindexer/AppsIndexerSettings;

    .line 78
    .line 79
    const-string v2, "last_app_update_timestamp_millis"

    .line 80
    .line 81
    iget-wide v3, p1, Lcom/android/server/appsearch/appsindexer/AppsIndexerSettings;->mLastAppUpdateTimestampMillis:J

    .line 82
    .line 83
    invoke-virtual {v0, v2, v3, v4}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 84
    .line 85
    .line 86
    const-string v2, "previous_app_indexer_version_code"

    .line 87
    .line 88
    iget v3, p1, Lcom/android/server/appsearch/appsindexer/AppsIndexerSettings;->mPreviousIndexerVersionCode:I

    .line 89
    .line 90
    invoke-virtual {v0, v2, v3}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 91
    .line 92
    .line 93
    iget-object v2, p1, Lcom/android/server/appsearch/appsindexer/AppsIndexerSettings;->mLastPartitionFingerprints:[Ljava/lang/String;

    .line 94
    .line 95
    if-eqz v2, :cond_65

    .line 96
    .line 97
    const-string v3, "last_partitions_fingerprint_sorted_by_partition_name"

    .line 98
    .line 99
    invoke-virtual {v0, v3, v2}, Landroid/os/PersistableBundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 100
    .line 101
    .line 102
    :cond_65
    const-string v2, "previous_locale_code"

    .line 103
    .line 104
    iget-object v3, p1, Lcom/android/server/appsearch/appsindexer/AppsIndexerSettings;->mPreviousLocaleCode:Ljava/lang/String;

    .line 105
    .line 106
    invoke-virtual {v0, v2, v3}, Landroid/os/PersistableBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 107
    .line 108
    .line 109
    iget-object p1, p1, Lcom/android/server/appsearch/appsindexer/AppsIndexerSettings;->mLogLines:Ljava/util/Deque;

    .line 110
    .line 111
    invoke-static {p1}, Ljava/util/Collections;->unmodifiableCollection(Ljava/util/Collection;)Ljava/util/Collection;

    .line 112
    .line 113
    .line 114
    move-result-object p1

    .line 115
    const/4 v2, 0x0

    .line 116
    new-array v2, v2, [Ljava/lang/String;

    .line 117
    .line 118
    invoke-interface {p1, v2}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 119
    .line 120
    .line 121
    move-result-object p1

    .line 122
    check-cast p1, [Ljava/lang/String;

    .line 123
    .line 124
    const-string v2, "log_lines"

    .line 125
    .line 126
    invoke-virtual {v0, v2, p1}, Landroid/os/PersistableBundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 127
    .line 128
    .line 129
    goto :goto_85

    .line 130
    :cond_81
    instance-of v2, p1, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerSettings;

    .line 131
    .line 132
    if-eqz v2, :cond_90

    .line 133
    .line 134
    :goto_85
    new-instance p1, Ljava/io/File;

    .line 135
    .line 136
    iget-object p0, p0, Lcom/android/server/appsearch/indexer/PersistableBundleSettingsStore;->mBaseDir:Ljava/io/File;

    .line 137
    .line 138
    invoke-direct {p1, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 139
    .line 140
    .line 141
    invoke-static {p1, v0}, Lcom/android/server/appsearch/indexer/PersistableBundleSettingsStore;->writeBundle(Ljava/io/File;Landroid/os/PersistableBundle;)V

    .line 142
    .line 143
    .line 144
    return-void

    .line 145
    :cond_90
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 146
    .line 147
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 148
    .line 149
    .line 150
    move-result-object p1

    .line 151
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 152
    .line 153
    .line 154
    move-result-object p1

    .line 155
    const-string v0, "Unsupported settings object: "

    .line 156
    .line 157
    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 158
    .line 159
    .line 160
    move-result-object p1

    .line 161
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 162
    .line 163
    .line 164
    throw p0
.end method
