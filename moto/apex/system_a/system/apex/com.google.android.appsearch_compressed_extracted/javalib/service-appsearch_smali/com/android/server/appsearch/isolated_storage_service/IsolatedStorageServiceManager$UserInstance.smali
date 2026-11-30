.class public final Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$UserInstance;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public mEngineLocked:Lcom/android/isolated_storage_service/IIcingSearchEngine;

.field public mLock:Ljava/lang/Object;

.field public mOptions:Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

.field public mRequiresReInitializationLocked:Z

.field public synthetic this$0:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;


# virtual methods
.method public final getEngine()Lcom/android/isolated_storage_service/IIcingSearchEngine;
    .registers 2

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$UserInstance;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$UserInstance;->mEngineLocked:Lcom/android/isolated_storage_service/IIcingSearchEngine;

    .line 5
    .line 6
    monitor-exit v0

    .line 7
    return-object p0

    .line 8
    :catchall_7
    move-exception p0

    .line 9
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    .line 10
    throw p0
.end method

.method public final initializeIcingWithRetryLocked()Z
    .registers 10

    .line 1
    const/4 v0, 0x0

    .line 2
    move v1, v0

    .line 3
    :goto_2
    const/4 v2, 0x3

    .line 4
    const-string v3, "IsolatedStorageServiceM"

    .line 5
    .line 6
    if-ge v1, v2, :cond_76

    .line 7
    .line 8
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$UserInstance;->this$0:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 9
    .line 10
    const-string v4, "failed to initialize icing: "

    .line 11
    .line 12
    const/4 v5, 0x1

    .line 13
    :try_start_c
    invoke-virtual {v2}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityStarts()V

    .line 14
    .line 15
    .line 16
    iget-object v6, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$UserInstance;->mEngineLocked:Lcom/android/isolated_storage_service/IIcingSearchEngine;

    .line 17
    .line 18
    iget-object v7, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$UserInstance;->mOptions:Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 19
    .line 20
    invoke-virtual {v7}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->toByteArray()[B

    .line 21
    .line 22
    .line 23
    move-result-object v7

    .line 24
    check-cast v6, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;

    .line 25
    .line 26
    invoke-virtual {v6, v7}, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;->initialize([B)[B

    .line 27
    .line 28
    .line 29
    move-result-object v6

    .line 30
    invoke-static {v6}, Lcom/android/server/appsearch/icing/proto/InitializeResultProto;->parseFrom([B)Lcom/android/server/appsearch/icing/proto/InitializeResultProto;

    .line 31
    .line 32
    .line 33
    move-result-object v6

    .line 34
    invoke-virtual {v6}, Lcom/android/server/appsearch/icing/proto/InitializeResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 35
    .line 36
    .line 37
    move-result-object v7

    .line 38
    invoke-virtual {v7}, Lcom/android/server/appsearch/icing/proto/StatusProto;->getCode()Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 39
    .line 40
    .line 41
    move-result-object v7

    .line 42
    sget-object v8, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->OK:Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 43
    .line 44
    if-ne v7, v8, :cond_2f

    .line 45
    .line 46
    move v4, v5

    .line 47
    goto :goto_5b

    .line 48
    :cond_2f
    new-instance v7, Ljava/lang/StringBuilder;

    .line 49
    .line 50
    invoke-direct {v7, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 51
    .line 52
    .line 53
    invoke-virtual {v6}, Lcom/android/server/appsearch/icing/proto/InitializeResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 54
    .line 55
    .line 56
    move-result-object v4

    .line 57
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/StatusProto;->getCode()Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 58
    .line 59
    .line 60
    move-result-object v4

    .line 61
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->getNumber()I

    .line 62
    .line 63
    .line 64
    move-result v4

    .line 65
    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 66
    .line 67
    .line 68
    const-string v4, " "

    .line 69
    .line 70
    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 71
    .line 72
    .line 73
    invoke-virtual {v6}, Lcom/android/server/appsearch/icing/proto/InitializeResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 74
    .line 75
    .line 76
    move-result-object v4

    .line 77
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/StatusProto;->getMessage()Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object v4

    .line 81
    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 82
    .line 83
    .line 84
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 85
    .line 86
    .line 87
    move-result-object v4

    .line 88
    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5a
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_5a} :catch_61
    .catchall {:try_start_c .. :try_end_5a} :catchall_5f

    .line 89
    .line 90
    .line 91
    move v4, v0

    .line 92
    :goto_5b
    invoke-virtual {v2}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 93
    .line 94
    .line 95
    goto :goto_6b

    .line 96
    :catchall_5f
    move-exception p0

    .line 97
    goto :goto_72

    .line 98
    :catch_61
    move-exception v4

    .line 99
    :try_start_62
    const-string v6, "failed to initialize icing"

    .line 100
    .line 101
    invoke-static {v3, v6, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_67
    .catchall {:try_start_62 .. :try_end_67} :catchall_5f

    .line 102
    .line 103
    .line 104
    invoke-virtual {v2}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 105
    .line 106
    .line 107
    move v4, v0

    .line 108
    :goto_6b
    if-eqz v4, :cond_6f

    .line 109
    .line 110
    move v0, v5

    .line 111
    goto :goto_76

    .line 112
    :cond_6f
    add-int/lit8 v1, v1, 0x1

    .line 113
    .line 114
    goto :goto_2

    .line 115
    :goto_72
    invoke-virtual {v2}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 116
    .line 117
    .line 118
    throw p0

    .line 119
    :cond_76
    :goto_76
    if-eqz v0, :cond_7e

    .line 120
    .line 121
    const-string p0, "successfully initialized icing instance"

    .line 122
    .line 123
    invoke-static {v3, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 124
    .line 125
    .line 126
    goto :goto_83

    .line 127
    :cond_7e
    const-string p0, "failed to initialize icing after 3 retries"

    .line 128
    .line 129
    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 130
    .line 131
    .line 132
    :goto_83
    return v0
.end method

.method public final reinitializeIfNeeded()V
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$UserInstance;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    iget-boolean v1, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$UserInstance;->mRequiresReInitializationLocked:Z

    .line 5
    .line 6
    if-nez v1, :cond_b

    .line 7
    .line 8
    monitor-exit v0

    .line 9
    return-void

    .line 10
    :catchall_9
    move-exception p0

    .line 11
    goto :goto_29

    .line 12
    :cond_b
    iget-object v1, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$UserInstance;->mEngineLocked:Lcom/android/isolated_storage_service/IIcingSearchEngine;

    .line 13
    .line 14
    if-nez v1, :cond_18

    .line 15
    .line 16
    const-string p0, "IsolatedStorageServiceM"

    .line 17
    .line 18
    const-string v1, "reinitializeIfNeeded: engine is null"

    .line 19
    .line 20
    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 21
    .line 22
    .line 23
    monitor-exit v0

    .line 24
    return-void

    .line 25
    :cond_18
    const-string v1, "IsolatedStorageServiceM"

    .line 26
    .line 27
    const-string v2, "reinitializing icing instance..."

    .line 28
    .line 29
    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 30
    .line 31
    .line 32
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$UserInstance;->initializeIcingWithRetryLocked()Z

    .line 33
    .line 34
    .line 35
    move-result v1

    .line 36
    xor-int/lit8 v1, v1, 0x1

    .line 37
    .line 38
    iput-boolean v1, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$UserInstance;->mRequiresReInitializationLocked:Z

    .line 39
    .line 40
    monitor-exit v0

    .line 41
    return-void

    .line 42
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_3 .. :try_end_2a} :catchall_9

    .line 43
    throw p0
.end method
