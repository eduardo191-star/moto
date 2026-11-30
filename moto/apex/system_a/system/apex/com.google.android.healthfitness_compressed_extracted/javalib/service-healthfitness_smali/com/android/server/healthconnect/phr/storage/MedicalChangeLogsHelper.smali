.class public final Lcom/android/server/healthconnect/phr/storage/MedicalChangeLogsHelper;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public final mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

.field public final mMedicalDataSourceHelper:Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;

.field public final mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;


# direct methods
.method public constructor <init>(Lcom/android/server/healthconnect/storage/TransactionManager;Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/phr/storage/MedicalChangeLogsHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 5
    .line 6
    iput-object p2, p0, Lcom/android/server/healthconnect/phr/storage/MedicalChangeLogsHelper;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 7
    .line 8
    iput-object p3, p0, Lcom/android/server/healthconnect/phr/storage/MedicalChangeLogsHelper;->mMedicalDataSourceHelper:Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final generateDeletionChangeLogsForMedicalResources(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/ReadTableRequest;Ljava/lang/Long;)V
    .registers 6

    .line 166
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 167
    invoke-virtual {p2}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->getReadCommand()Ljava/lang/String;

    move-result-object p2

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v1}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p2

    .line 168
    :goto_e
    :try_start_e
    invoke-interface {p2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-eqz v1, :cond_1e

    .line 169
    invoke-static {p2}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->getMedicalResource(Landroid/database/Cursor;)Landroid/health/connect/datatypes/MedicalResource;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1b
    .catchall {:try_start_e .. :try_end_1b} :catchall_1c

    goto :goto_e

    :catchall_1c
    move-exception p0

    goto :goto_25

    .line 170
    :cond_1e
    invoke-interface {p2}, Landroid/database/Cursor;->close()V

    .line 171
    invoke-virtual {p0, p1, v0, p3}, Lcom/android/server/healthconnect/phr/storage/MedicalChangeLogsHelper;->generateDeletionChangeLogsForMedicalResources(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/List;Ljava/lang/Long;)V

    return-void

    :goto_25
    if-eqz p2, :cond_2f

    .line 172
    :try_start_27
    invoke-interface {p2}, Landroid/database/Cursor;->close()V
    :try_end_2a
    .catchall {:try_start_27 .. :try_end_2a} :catchall_2b

    goto :goto_2f

    :catchall_2b
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2f
    :goto_2f
    throw p0
.end method

.method public final generateDeletionChangeLogsForMedicalResources(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/List;Ljava/lang/Long;)V
    .registers 8

    .line 1
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    new-instance v1, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests;

    .line 6
    .line 7
    const/4 v2, 0x1

    .line 8
    invoke-direct {v1, v2, v0}, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests;-><init>(ILjava/time/Instant;)V

    .line 9
    .line 10
    .line 11
    if-nez p3, :cond_7d

    .line 12
    .line 13
    invoke-interface {p2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 14
    .line 15
    .line 16
    move-result-object p3

    .line 17
    new-instance v0, Lcom/android/server/healthconnect/phr/storage/MedicalChangeLogsHelper$$ExternalSyntheticLambda0;

    .line 18
    .line 19
    const/4 v3, 0x0

    .line 20
    invoke-direct {v0, v3}, Lcom/android/server/healthconnect/phr/storage/MedicalChangeLogsHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 21
    .line 22
    .line 23
    invoke-interface {p3, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 24
    .line 25
    .line 26
    move-result-object p3

    .line 27
    new-instance v0, Lcom/android/server/healthconnect/phr/storage/MedicalChangeLogsHelper$$ExternalSyntheticLambda0;

    .line 28
    .line 29
    invoke-direct {v0, v2}, Lcom/android/server/healthconnect/phr/storage/MedicalChangeLogsHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 30
    .line 31
    .line 32
    invoke-interface {p3, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 33
    .line 34
    .line 35
    move-result-object p3

    .line 36
    invoke-interface {p3}, Ljava/util/stream/Stream;->distinct()Ljava/util/stream/Stream;

    .line 37
    .line 38
    .line 39
    move-result-object p3

    .line 40
    invoke-interface {p3}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 41
    .line 42
    .line 43
    move-result-object p3

    .line 44
    const/4 v0, 0x0

    .line 45
    invoke-static {p3, v0, v0}, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->getReadQueryForDataSourcesFilterOnIdsAndAppIdsAndResourceTypes(Ljava/util/List;Ljava/util/Set;Ljava/util/Set;)Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object p3

    .line 49
    iget-object v2, p0, Lcom/android/server/healthconnect/phr/storage/MedicalChangeLogsHelper;->mMedicalDataSourceHelper:Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;

    .line 50
    .line 51
    iget-object v2, v2, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 52
    .line 53
    invoke-virtual {v2}, Lcom/android/server/healthconnect/storage/TransactionManager;->getReadableDb()Landroid/database/sqlite/SQLiteDatabase;

    .line 54
    .line 55
    .line 56
    move-result-object v2

    .line 57
    invoke-virtual {v2, p3, v0}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    .line 58
    .line 59
    .line 60
    move-result-object p3

    .line 61
    :try_start_3c
    invoke-static {p3}, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->getMedicalDataSources(Landroid/database/Cursor;)Ljava/util/List;

    .line 62
    .line 63
    .line 64
    move-result-object v0
    :try_end_40
    .catchall {:try_start_3c .. :try_end_40} :catchall_71

    .line 65
    invoke-interface {p3}, Landroid/database/Cursor;->close()V

    .line 66
    .line 67
    .line 68
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 69
    .line 70
    .line 71
    move-result-object p3

    .line 72
    new-instance v0, Lcom/android/server/healthconnect/phr/storage/MedicalChangeLogsHelper$$ExternalSyntheticLambda0;

    .line 73
    .line 74
    const/4 v2, 0x2

    .line 75
    invoke-direct {v0, v2}, Lcom/android/server/healthconnect/phr/storage/MedicalChangeLogsHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 76
    .line 77
    .line 78
    new-instance v2, Lcom/android/server/healthconnect/phr/storage/MedicalChangeLogsHelper$$ExternalSyntheticLambda3;

    .line 79
    .line 80
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 81
    .line 82
    .line 83
    iput-object p0, v2, Lcom/android/server/healthconnect/phr/storage/MedicalChangeLogsHelper$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/healthconnect/phr/storage/MedicalChangeLogsHelper;

    .line 84
    .line 85
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 86
    .line 87
    .line 88
    invoke-static {v0, v2}, Ljava/util/stream/Collectors;->toMap(Ljava/util/function/Function;Ljava/util/function/Function;)Ljava/util/stream/Collector;

    .line 89
    .line 90
    .line 91
    move-result-object p0

    .line 92
    invoke-interface {p3, p0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 93
    .line 94
    .line 95
    move-result-object p0

    .line 96
    check-cast p0, Ljava/util/Map;

    .line 97
    .line 98
    new-instance p3, Lcom/android/server/healthconnect/phr/storage/MedicalChangeLogsHelper$$ExternalSyntheticLambda4;

    .line 99
    .line 100
    invoke-direct {p3, v3}, Lcom/android/server/healthconnect/phr/storage/MedicalChangeLogsHelper$$ExternalSyntheticLambda4;-><init>(I)V

    .line 101
    .line 102
    .line 103
    iput-object p0, p3, Lcom/android/server/healthconnect/phr/storage/MedicalChangeLogsHelper$$ExternalSyntheticLambda4;->f$0:Ljava/lang/Object;

    .line 104
    .line 105
    iput-object v1, p3, Lcom/android/server/healthconnect/phr/storage/MedicalChangeLogsHelper$$ExternalSyntheticLambda4;->f$1:Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests;

    .line 106
    .line 107
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 108
    .line 109
    .line 110
    invoke-interface {p2, p3}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 111
    .line 112
    .line 113
    goto :goto_8c

    .line 114
    :catchall_71
    move-exception p0

    .line 115
    if-eqz p3, :cond_7c

    .line 116
    .line 117
    :try_start_74
    invoke-interface {p3}, Landroid/database/Cursor;->close()V
    :try_end_77
    .catchall {:try_start_74 .. :try_end_77} :catchall_78

    .line 118
    .line 119
    .line 120
    goto :goto_7c

    .line 121
    :catchall_78
    move-exception p1

    .line 122
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 123
    .line 124
    .line 125
    :cond_7c
    :goto_7c
    throw p0

    .line 126
    :cond_7d
    new-instance p0, Lcom/android/server/healthconnect/phr/storage/MedicalChangeLogsHelper$$ExternalSyntheticLambda4;

    .line 127
    .line 128
    invoke-direct {p0, v2}, Lcom/android/server/healthconnect/phr/storage/MedicalChangeLogsHelper$$ExternalSyntheticLambda4;-><init>(I)V

    .line 129
    .line 130
    .line 131
    iput-object v1, p0, Lcom/android/server/healthconnect/phr/storage/MedicalChangeLogsHelper$$ExternalSyntheticLambda4;->f$1:Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests;

    .line 132
    .line 133
    iput-object p3, p0, Lcom/android/server/healthconnect/phr/storage/MedicalChangeLogsHelper$$ExternalSyntheticLambda4;->f$0:Ljava/lang/Object;

    .line 134
    .line 135
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 136
    .line 137
    .line 138
    invoke-interface {p2, p0}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 139
    .line 140
    .line 141
    :goto_8c
    invoke-virtual {v1}, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests;->getUpsertTableRequests()Ljava/util/List;

    .line 142
    .line 143
    .line 144
    move-result-object p0

    .line 145
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 146
    .line 147
    .line 148
    move-result-object p0

    .line 149
    :goto_94
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 150
    .line 151
    .line 152
    move-result p2

    .line 153
    if-eqz p2, :cond_a4

    .line 154
    .line 155
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 156
    .line 157
    .line 158
    move-result-object p2

    .line 159
    check-cast p2, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;

    .line 160
    .line 161
    invoke-static {p1, p2}, Lcom/android/server/healthconnect/storage/TransactionManager;->insertOrThrowOnConflict(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;)J

    .line 162
    .line 163
    .line 164
    goto :goto_94

    .line 165
    :cond_a4
    return-void
.end method
