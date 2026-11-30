.class public final Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Lcom/google/android/icing/IcingSearchEngineInterface;


# instance fields
.field public mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

.field public mOptions:Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

.field public mUserHandle:Landroid/os/UserHandle;


# direct methods
.method public static getResponseProtoFromRawData([BLcom/android/server/appsearch/protobuf/GeneratedMessageLite;Ljava/util/function/Function;)Lcom/android/server/appsearch/protobuf/MessageLite;
    .registers 5

    .line 1
    if-nez p0, :cond_3

    .line 2
    .line 3
    return-object p1

    .line 4
    :cond_3
    :try_start_3
    invoke-static {p1, p0}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->parseData(Lcom/android/server/appsearch/protobuf/MessageLite;[B)Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 5
    .line 6
    .line 7
    move-result-object p0
    :try_end_7
    .catch Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException; {:try_start_3 .. :try_end_7} :catch_8

    .line 8
    return-object p0

    .line 9
    :catch_8
    move-exception p0

    .line 10
    const-string p1, "IcingSearchEngine"

    .line 11
    .line 12
    const-string v0, "Failed to parse proto data"

    .line 13
    .line 14
    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 15
    .line 16
    .line 17
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    sget-object v0, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->INTERNAL:Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 22
    .line 23
    invoke-virtual {p1, v0}, Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;->setCode$1(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 24
    .line 25
    .line 26
    new-instance v0, Ljava/lang/StringBuilder;

    .line 27
    .line 28
    const-string v1, "failed to parse proto data: "

    .line 29
    .line 30
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 31
    .line 32
    .line 33
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object p0

    .line 37
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 38
    .line 39
    .line 40
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 45
    .line 46
    .line 47
    iget-object v0, p1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 48
    .line 49
    check-cast v0, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 50
    .line 51
    invoke-static {v0, p0}, Lcom/android/server/appsearch/icing/proto/StatusProto;->-$$Nest$msetMessage(Lcom/android/server/appsearch/icing/proto/StatusProto;Ljava/lang/String;)V

    .line 52
    .line 53
    .line 54
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 55
    .line 56
    .line 57
    move-result-object p0

    .line 58
    check-cast p0, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 59
    .line 60
    invoke-interface {p2, p0}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    .line 61
    .line 62
    .line 63
    move-result-object p0

    .line 64
    check-cast p0, Lcom/android/server/appsearch/protobuf/MessageLite;

    .line 65
    .line 66
    return-object p0
.end method

.method public static oomExceptionStatus(Ljava/lang/OutOfMemoryError;)Lcom/android/server/appsearch/icing/proto/StatusProto;
    .registers 4

    .line 1
    const-string v0, "IcingSearchEngine"

    .line 2
    .line 3
    const-string v1, "Encountered OOM in midst of binder transaction"

    .line 4
    .line 5
    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 6
    .line 7
    .line 8
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    sget-object v1, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->UNKNOWN:Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 13
    .line 14
    invoke-virtual {v0, v1}, Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;->setCode$1(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 15
    .line 16
    .line 17
    new-instance v1, Ljava/lang/StringBuilder;

    .line 18
    .line 19
    const-string v2, "Ran out of memory when allocating request: "

    .line 20
    .line 21
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 22
    .line 23
    .line 24
    invoke-virtual {p0}, Ljava/lang/OutOfMemoryError;->getMessage()Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 29
    .line 30
    .line 31
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 36
    .line 37
    .line 38
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 39
    .line 40
    check-cast v1, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 41
    .line 42
    invoke-static {v1, p0}, Lcom/android/server/appsearch/icing/proto/StatusProto;->-$$Nest$msetMessage(Lcom/android/server/appsearch/icing/proto/StatusProto;Ljava/lang/String;)V

    .line 43
    .line 44
    .line 45
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 46
    .line 47
    .line 48
    move-result-object p0

    .line 49
    check-cast p0, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 50
    .line 51
    return-object p0
.end method

.method public static parseData(Lcom/android/server/appsearch/protobuf/MessageLite;[B)Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;
    .registers 4

    .line 1
    check-cast p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 2
    .line 3
    sget-object v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$MethodToInvoke;->GET_PARSER:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$MethodToInvoke;

    .line 4
    .line 5
    invoke-virtual {p0, v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->dynamicMethod(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    check-cast p0, Lcom/android/server/appsearch/protobuf/Parser;

    .line 10
    .line 11
    check-cast p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    .line 12
    .line 13
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 14
    .line 15
    .line 16
    sget-object v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;->EMPTY_REGISTRY:Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;

    .line 17
    .line 18
    array-length v1, p1

    .line 19
    iget-object p0, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;->defaultInstance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 20
    .line 21
    invoke-static {p0, p1, v1, v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->parsePartialFrom(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;[BILcom/android/server/appsearch/protobuf/ExtensionRegistryLite;)Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    if-eqz p0, :cond_34

    .line 26
    .line 27
    const/4 p1, 0x1

    .line 28
    invoke-static {p0, p1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->isInitialized(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;Z)Z

    .line 29
    .line 30
    .line 31
    move-result p1

    .line 32
    if-eqz p1, :cond_22

    .line 33
    .line 34
    goto :goto_34

    .line 35
    :cond_22
    new-instance p1, Lcom/android/server/appsearch/protobuf/UninitializedMessageException;

    .line 36
    .line 37
    invoke-direct {p1}, Lcom/android/server/appsearch/protobuf/UninitializedMessageException;-><init>()V

    .line 38
    .line 39
    .line 40
    new-instance v0, Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;

    .line 41
    .line 42
    invoke-virtual {p1}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    move-result-object p1

    .line 46
    invoke-direct {v0, p1}, Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;-><init>(Ljava/lang/String;)V

    .line 47
    .line 48
    .line 49
    invoke-virtual {v0, p0}, Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;->setUnfinishedMessage(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 50
    .line 51
    .line 52
    throw v0

    .line 53
    :cond_34
    :goto_34
    return-object p0
.end method


# virtual methods
.method public final batchGet(Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;)Lcom/android/server/appsearch/icing/proto/BatchGetResultProto;
    .registers 15

    .line 1
    const/4 v0, 0x0

    .line 2
    :try_start_1
    iget-object v1, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 3
    .line 4
    invoke-virtual {v1}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityStarts()V

    .line 5
    .line 6
    .line 7
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->toBuilder()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    check-cast v1, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto$Builder;

    .line 12
    .line 13
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 14
    .line 15
    .line 16
    iget-object v2, v1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 17
    .line 18
    check-cast v2, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;

    .line 19
    .line 20
    invoke-static {v2}, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->-$$Nest$msetNumTotalDocumentBytesToReturn(Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;)V

    .line 21
    .line 22
    .line 23
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->getIdsList()Ljava/util/List;

    .line 24
    .line 25
    .line 26
    move-result-object p1

    .line 27
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 28
    .line 29
    .line 30
    move-result p1
    :try_end_1e
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_1 .. :try_end_1e} :catch_94
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1e} :catch_94
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_1 .. :try_end_1e} :catch_94
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1e} :catch_c3
    .catchall {:try_start_1 .. :try_end_1e} :catchall_8e

    .line 31
    const/4 v2, 0x0

    .line 32
    move v4, v0

    .line 33
    move v5, v4

    .line 34
    move-object v3, v2

    .line 35
    :goto_22
    :try_start_22
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 36
    .line 37
    .line 38
    move-result-object v6

    .line 39
    check-cast v6, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;

    .line 40
    .line 41
    invoke-virtual {v1}, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto$Builder;->clearIds()V

    .line 42
    .line 43
    .line 44
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 45
    .line 46
    .line 47
    move-result-wide v7

    .line 48
    iget-object v9, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 49
    .line 50
    iget-object v10, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mUserHandle:Landroid/os/UserHandle;

    .line 51
    .line 52
    invoke-virtual {v9, v10}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->getOrCreateVmIcingInstanceAsync(Landroid/os/UserHandle;)Ljava/util/concurrent/Future;

    .line 53
    .line 54
    .line 55
    move-result-object v9

    .line 56
    sget-object v10, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 57
    .line 58
    check-cast v9, Ljava/util/concurrent/CompletableFuture;

    .line 59
    .line 60
    const-wide/16 v11, 0x5

    .line 61
    .line 62
    invoke-virtual {v9, v11, v12, v10}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    .line 63
    .line 64
    .line 65
    move-result-object v9

    .line 66
    check-cast v9, Lcom/android/isolated_storage_service/IIcingSearchEngine;

    .line 67
    .line 68
    invoke-virtual {v6}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->toByteArray()[B

    .line 69
    .line 70
    .line 71
    move-result-object v6

    .line 72
    check-cast v9, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;

    .line 73
    .line 74
    invoke-virtual {v9, v6}, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;->batchGet([B)[B

    .line 75
    .line 76
    .line 77
    move-result-object v6

    .line 78
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 79
    .line 80
    .line 81
    move-result-wide v9

    .line 82
    sub-long/2addr v9, v7

    .line 83
    long-to-int v7, v9

    .line 84
    add-int/2addr v4, v7

    .line 85
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/BatchGetResultProto;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/BatchGetResultProto;

    .line 86
    .line 87
    .line 88
    move-result-object v7

    .line 89
    new-instance v8, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda19;

    .line 90
    .line 91
    const/4 v9, 0x0

    .line 92
    invoke-direct {v8, v9}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda19;-><init>(I)V

    .line 93
    .line 94
    .line 95
    invoke-static {v6, v7, v8}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->getResponseProtoFromRawData([BLcom/android/server/appsearch/protobuf/GeneratedMessageLite;Ljava/util/function/Function;)Lcom/android/server/appsearch/protobuf/MessageLite;

    .line 96
    .line 97
    .line 98
    move-result-object v6

    .line 99
    check-cast v6, Lcom/android/server/appsearch/icing/proto/BatchGetResultProto;

    .line 100
    .line 101
    invoke-virtual {v6}, Lcom/android/server/appsearch/icing/proto/BatchGetResultProto;->getGetResultProtosList()Ljava/util/List;

    .line 102
    .line 103
    .line 104
    move-result-object v7

    .line 105
    if-nez v2, :cond_6b

    .line 106
    .line 107
    move-object v2, v6

    .line 108
    :cond_6b
    move v6, v0

    .line 109
    move v9, v6

    .line 110
    move v8, v5

    .line 111
    :goto_6e
    invoke-interface {v7}, Ljava/util/List;->size()I

    .line 112
    .line 113
    .line 114
    move-result v10

    .line 115
    if-ge v6, v10, :cond_ac

    .line 116
    .line 117
    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 118
    .line 119
    .line 120
    move-result-object v10

    .line 121
    check-cast v10, Lcom/android/server/appsearch/icing/proto/GetResultProto;

    .line 122
    .line 123
    if-nez v9, :cond_99

    .line 124
    .line 125
    invoke-virtual {v10}, Lcom/android/server/appsearch/icing/proto/GetResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 126
    .line 127
    .line 128
    move-result-object v11

    .line 129
    invoke-virtual {v11}, Lcom/android/server/appsearch/icing/proto/StatusProto;->getCode()Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 130
    .line 131
    .line 132
    move-result-object v11

    .line 133
    sget-object v12, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->ABORTED:Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 134
    .line 135
    if-eq v11, v12, :cond_99

    .line 136
    .line 137
    if-eqz v3, :cond_96

    .line 138
    .line 139
    invoke-virtual {v3, v8, v10}, Lcom/android/server/appsearch/icing/proto/BatchGetResultProto$Builder;->setGetResultProtos(ILcom/android/server/appsearch/icing/proto/GetResultProto;)V

    .line 140
    .line 141
    .line 142
    goto :goto_96

    .line 143
    :catchall_8e
    move-exception p1

    .line 144
    goto/16 :goto_105

    .line 145
    .line 146
    :catch_91
    move-exception p1

    .line 147
    move v0, v4

    .line 148
    goto :goto_c4

    .line 149
    :catch_94
    move-exception p1

    .line 150
    goto :goto_ec

    .line 151
    :cond_96
    :goto_96
    add-int/lit8 v8, v8, 0x1

    .line 152
    .line 153
    goto :goto_a9

    .line 154
    :cond_99
    if-nez v3, :cond_a1

    .line 155
    .line 156
    invoke-virtual {v2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->toBuilder()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;

    .line 157
    .line 158
    .line 159
    move-result-object v3

    .line 160
    check-cast v3, Lcom/android/server/appsearch/icing/proto/BatchGetResultProto$Builder;

    .line 161
    .line 162
    :cond_a1
    invoke-virtual {v10}, Lcom/android/server/appsearch/icing/proto/GetResultProto;->getUri()Ljava/lang/String;

    .line 163
    .line 164
    .line 165
    move-result-object v9

    .line 166
    invoke-virtual {v1, v9}, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto$Builder;->addIds(Ljava/lang/String;)V
    :try_end_a8
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_22 .. :try_end_a8} :catch_94
    .catch Ljava/lang/InterruptedException; {:try_start_22 .. :try_end_a8} :catch_94
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_22 .. :try_end_a8} :catch_94
    .catch Landroid/os/RemoteException; {:try_start_22 .. :try_end_a8} :catch_91
    .catchall {:try_start_22 .. :try_end_a8} :catchall_8e

    .line 167
    .line 168
    .line 169
    const/4 v9, 0x1

    .line 170
    :goto_a9
    add-int/lit8 v6, v6, 0x1

    .line 171
    .line 172
    goto :goto_6e

    .line 173
    :cond_ac
    if-ge v8, p1, :cond_b4

    .line 174
    .line 175
    if-lt v5, v8, :cond_b1

    .line 176
    .line 177
    goto :goto_b4

    .line 178
    :cond_b1
    move v5, v8

    .line 179
    goto/16 :goto_22

    .line 180
    .line 181
    :cond_b4
    :goto_b4
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 182
    .line 183
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 184
    .line 185
    .line 186
    if-nez v3, :cond_bc

    .line 187
    .line 188
    return-object v2

    .line 189
    :cond_bc
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 190
    .line 191
    .line 192
    move-result-object p0

    .line 193
    check-cast p0, Lcom/android/server/appsearch/icing/proto/BatchGetResultProto;

    .line 194
    .line 195
    return-object p0

    .line 196
    :catch_c3
    move-exception p1

    .line 197
    :goto_c4
    :try_start_c4
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/BatchGetResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/BatchGetResultProto$Builder;

    .line 198
    .line 199
    .line 200
    move-result-object v1

    .line 201
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->remoteExceptionStatus(Landroid/os/RemoteException;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 202
    .line 203
    .line 204
    move-result-object p1

    .line 205
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 206
    .line 207
    .line 208
    iget-object v2, v1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 209
    .line 210
    check-cast v2, Lcom/android/server/appsearch/icing/proto/BatchGetResultProto;

    .line 211
    .line 212
    invoke-static {v2, p1}, Lcom/android/server/appsearch/icing/proto/BatchGetResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/BatchGetResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 213
    .line 214
    .line 215
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 216
    .line 217
    .line 218
    iget-object p1, v1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 219
    .line 220
    check-cast p1, Lcom/android/server/appsearch/icing/proto/BatchGetResultProto;

    .line 221
    .line 222
    invoke-static {p1, v0}, Lcom/android/server/appsearch/icing/proto/BatchGetResultProto;->-$$Nest$msetGetVmLatencyMs(Lcom/android/server/appsearch/icing/proto/BatchGetResultProto;I)V

    .line 223
    .line 224
    .line 225
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 226
    .line 227
    .line 228
    move-result-object p1

    .line 229
    check-cast p1, Lcom/android/server/appsearch/icing/proto/BatchGetResultProto;
    :try_end_e6
    .catchall {:try_start_c4 .. :try_end_e6} :catchall_8e

    .line 230
    .line 231
    :goto_e6
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 232
    .line 233
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 234
    .line 235
    .line 236
    return-object p1

    .line 237
    :goto_ec
    :try_start_ec
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/BatchGetResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/BatchGetResultProto$Builder;

    .line 238
    .line 239
    .line 240
    move-result-object v0

    .line 241
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->futureGetFailureStatus(Ljava/lang/Exception;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 242
    .line 243
    .line 244
    move-result-object p1

    .line 245
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 246
    .line 247
    .line 248
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 249
    .line 250
    check-cast v1, Lcom/android/server/appsearch/icing/proto/BatchGetResultProto;

    .line 251
    .line 252
    invoke-static {v1, p1}, Lcom/android/server/appsearch/icing/proto/BatchGetResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/BatchGetResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 253
    .line 254
    .line 255
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 256
    .line 257
    .line 258
    move-result-object p1

    .line 259
    check-cast p1, Lcom/android/server/appsearch/icing/proto/BatchGetResultProto;
    :try_end_104
    .catchall {:try_start_ec .. :try_end_104} :catchall_8e

    .line 260
    .line 261
    goto :goto_e6

    .line 262
    :goto_105
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 263
    .line 264
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 265
    .line 266
    .line 267
    throw p1
.end method

.method public final batchPut(Lcom/android/server/appsearch/icing/proto/PutDocumentRequest;)Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;
    .registers 10

    .line 1
    const-string v0, "Got out of memory in batch put. Request length: "

    .line 2
    .line 3
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->toByteArray()[B

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 8
    .line 9
    .line 10
    move-result-wide v2

    .line 11
    :try_start_a
    iget-object v4, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 12
    .line 13
    invoke-virtual {v4}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityStarts()V

    .line 14
    .line 15
    .line 16
    iget-object v4, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 17
    .line 18
    iget-object v5, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mUserHandle:Landroid/os/UserHandle;

    .line 19
    .line 20
    invoke-virtual {v4, v5}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->getOrCreateVmIcingInstanceAsync(Landroid/os/UserHandle;)Ljava/util/concurrent/Future;

    .line 21
    .line 22
    .line 23
    move-result-object v4

    .line 24
    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 25
    .line 26
    check-cast v4, Ljava/util/concurrent/CompletableFuture;

    .line 27
    .line 28
    const-wide/16 v6, 0x5

    .line 29
    .line 30
    invoke-virtual {v4, v6, v7, v5}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    move-result-object v4

    .line 34
    check-cast v4, Lcom/android/isolated_storage_service/IIcingSearchEngine;

    .line 35
    .line 36
    check-cast v4, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;

    .line 37
    .line 38
    invoke-virtual {v4, v1}, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;->batchPut([B)[B

    .line 39
    .line 40
    .line 41
    move-result-object p1
    :try_end_29
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_a .. :try_end_29} :catch_4e
    .catch Ljava/lang/InterruptedException; {:try_start_a .. :try_end_29} :catch_4e
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_a .. :try_end_29} :catch_4e
    .catch Ljava/lang/OutOfMemoryError; {:try_start_a .. :try_end_29} :catch_4c
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_29} :catch_4a
    .catchall {:try_start_a .. :try_end_29} :catchall_47

    .line 42
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 43
    .line 44
    invoke-static {p0, v2, v3}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;J)J

    .line 45
    .line 46
    .line 47
    move-result-wide v0

    .line 48
    long-to-int p0, v0

    .line 49
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;

    .line 50
    .line 51
    .line 52
    move-result-object v0

    .line 53
    new-instance v1, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;

    .line 54
    .line 55
    const/16 v2, 0xb

    .line 56
    .line 57
    invoke-direct {v1, v2}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;-><init>(I)V

    .line 58
    .line 59
    .line 60
    iput p0, v1, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;->f$0:I

    .line 61
    .line 62
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 63
    .line 64
    .line 65
    invoke-static {p1, v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->getResponseProtoFromRawData([BLcom/android/server/appsearch/protobuf/GeneratedMessageLite;Ljava/util/function/Function;)Lcom/android/server/appsearch/protobuf/MessageLite;

    .line 66
    .line 67
    .line 68
    move-result-object p0

    .line 69
    check-cast p0, Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;

    .line 70
    .line 71
    return-object p0

    .line 72
    :catchall_47
    move-exception p1

    .line 73
    goto/16 :goto_c1

    .line 74
    .line 75
    :catch_4a
    move-exception p1

    .line 76
    goto :goto_50

    .line 77
    :catch_4c
    move-exception v2

    .line 78
    goto :goto_6e

    .line 79
    :catch_4e
    move-exception p1

    .line 80
    goto :goto_a8

    .line 81
    :goto_50
    :try_start_50
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/BatchPutResultProto$Builder;

    .line 82
    .line 83
    .line 84
    move-result-object v0

    .line 85
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->remoteExceptionStatus(Landroid/os/RemoteException;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 86
    .line 87
    .line 88
    move-result-object p1

    .line 89
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 90
    .line 91
    .line 92
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 93
    .line 94
    check-cast v1, Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;

    .line 95
    .line 96
    invoke-static {v1, p1}, Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 97
    .line 98
    .line 99
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 100
    .line 101
    .line 102
    move-result-object p1

    .line 103
    check-cast p1, Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;
    :try_end_68
    .catchall {:try_start_50 .. :try_end_68} :catchall_47

    .line 104
    .line 105
    :goto_68
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 106
    .line 107
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 108
    .line 109
    .line 110
    return-object p1

    .line 111
    :goto_6e
    :try_start_6e
    const-string v3, "IcingSearchEngine"

    .line 112
    .line 113
    new-instance v4, Ljava/lang/StringBuilder;

    .line 114
    .line 115
    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 116
    .line 117
    .line 118
    array-length v0, v1

    .line 119
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 120
    .line 121
    .line 122
    const-string v0, ", number of documents in request: "

    .line 123
    .line 124
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 125
    .line 126
    .line 127
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/PutDocumentRequest;->getDocumentsCount()I

    .line 128
    .line 129
    .line 130
    move-result p1

    .line 131
    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 132
    .line 133
    .line 134
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 135
    .line 136
    .line 137
    move-result-object p1

    .line 138
    invoke-static {v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 139
    .line 140
    .line 141
    invoke-virtual {p0, v2}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->logFreeMemoryInfo(Ljava/lang/OutOfMemoryError;)V

    .line 142
    .line 143
    .line 144
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/BatchPutResultProto$Builder;

    .line 145
    .line 146
    .line 147
    move-result-object p1

    .line 148
    invoke-static {v2}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->oomExceptionStatus(Ljava/lang/OutOfMemoryError;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 149
    .line 150
    .line 151
    move-result-object v0

    .line 152
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 153
    .line 154
    .line 155
    iget-object v1, p1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 156
    .line 157
    check-cast v1, Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;

    .line 158
    .line 159
    invoke-static {v1, v0}, Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 160
    .line 161
    .line 162
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 163
    .line 164
    .line 165
    move-result-object p1

    .line 166
    check-cast p1, Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;

    .line 167
    .line 168
    goto :goto_68

    .line 169
    :goto_a8
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/BatchPutResultProto$Builder;

    .line 170
    .line 171
    .line 172
    move-result-object v0

    .line 173
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->futureGetFailureStatus(Ljava/lang/Exception;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 174
    .line 175
    .line 176
    move-result-object p1

    .line 177
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 178
    .line 179
    .line 180
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 181
    .line 182
    check-cast v1, Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;

    .line 183
    .line 184
    invoke-static {v1, p1}, Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 185
    .line 186
    .line 187
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 188
    .line 189
    .line 190
    move-result-object p1

    .line 191
    check-cast p1, Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;
    :try_end_c0
    .catchall {:try_start_6e .. :try_end_c0} :catchall_47

    .line 192
    .line 193
    goto :goto_68

    .line 194
    :goto_c1
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 195
    .line 196
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 197
    .line 198
    .line 199
    throw p1
.end method

.method public final clearAndDestroy()Lcom/android/server/appsearch/icing/proto/ResetResultProto;
    .registers 7

    .line 1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    :try_start_4
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 6
    .line 7
    invoke-virtual {v2}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityStarts()V

    .line 8
    .line 9
    .line 10
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 11
    .line 12
    iget-object v3, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mUserHandle:Landroid/os/UserHandle;

    .line 13
    .line 14
    invoke-virtual {v2, v3}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->getOrCreateVmIcingInstanceAsync(Landroid/os/UserHandle;)Ljava/util/concurrent/Future;

    .line 15
    .line 16
    .line 17
    move-result-object v2

    .line 18
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 19
    .line 20
    check-cast v2, Ljava/util/concurrent/CompletableFuture;

    .line 21
    .line 22
    const-wide/16 v4, 0x5

    .line 23
    .line 24
    invoke-virtual {v2, v4, v5, v3}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    check-cast v2, Lcom/android/isolated_storage_service/IIcingSearchEngine;

    .line 29
    .line 30
    check-cast v2, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;

    .line 31
    .line 32
    invoke-virtual {v2}, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;->clearAndDestroy()[B

    .line 33
    .line 34
    .line 35
    move-result-object v2
    :try_end_23
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_4 .. :try_end_23} :catch_4c
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_23} :catch_4c
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_4 .. :try_end_23} :catch_4c
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_23} :catch_4a
    .catchall {:try_start_4 .. :try_end_23} :catchall_48

    .line 36
    iget-object v3, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 37
    .line 38
    invoke-static {v3, v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;J)J

    .line 39
    .line 40
    .line 41
    move-result-wide v0

    .line 42
    long-to-int v0, v0

    .line 43
    iget-object v1, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 44
    .line 45
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mUserHandle:Landroid/os/UserHandle;

    .line 46
    .line 47
    invoke-virtual {v1, p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->removeUserInstance(Landroid/os/UserHandle;)V

    .line 48
    .line 49
    .line 50
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/ResetResultProto;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/ResetResultProto;

    .line 51
    .line 52
    .line 53
    move-result-object p0

    .line 54
    new-instance v1, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;

    .line 55
    .line 56
    const/16 v3, 0xd

    .line 57
    .line 58
    invoke-direct {v1, v3}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;-><init>(I)V

    .line 59
    .line 60
    .line 61
    iput v0, v1, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;->f$0:I

    .line 62
    .line 63
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 64
    .line 65
    .line 66
    invoke-static {v2, p0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->getResponseProtoFromRawData([BLcom/android/server/appsearch/protobuf/GeneratedMessageLite;Ljava/util/function/Function;)Lcom/android/server/appsearch/protobuf/MessageLite;

    .line 67
    .line 68
    .line 69
    move-result-object p0

    .line 70
    check-cast p0, Lcom/android/server/appsearch/icing/proto/ResetResultProto;

    .line 71
    .line 72
    return-object p0

    .line 73
    :catchall_48
    move-exception v0

    .line 74
    goto :goto_77

    .line 75
    :catch_4a
    move-exception v0

    .line 76
    goto :goto_4e

    .line 77
    :catch_4c
    move-exception v0

    .line 78
    goto :goto_65

    .line 79
    :goto_4e
    :try_start_4e
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/ResetResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/ResetResultProto$Builder;

    .line 80
    .line 81
    .line 82
    move-result-object v1

    .line 83
    invoke-virtual {p0, v0}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->remoteExceptionStatus(Landroid/os/RemoteException;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 84
    .line 85
    .line 86
    move-result-object v0

    .line 87
    invoke-virtual {v1, v0}, Lcom/android/server/appsearch/icing/proto/ResetResultProto$Builder;->setStatus$16(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 88
    .line 89
    .line 90
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 91
    .line 92
    .line 93
    move-result-object v0

    .line 94
    check-cast v0, Lcom/android/server/appsearch/icing/proto/ResetResultProto;
    :try_end_5f
    .catchall {:try_start_4e .. :try_end_5f} :catchall_48

    .line 95
    .line 96
    :goto_5f
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 97
    .line 98
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 99
    .line 100
    .line 101
    return-object v0

    .line 102
    :goto_65
    :try_start_65
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/ResetResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/ResetResultProto$Builder;

    .line 103
    .line 104
    .line 105
    move-result-object v1

    .line 106
    invoke-virtual {p0, v0}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->futureGetFailureStatus(Ljava/lang/Exception;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 107
    .line 108
    .line 109
    move-result-object v0

    .line 110
    invoke-virtual {v1, v0}, Lcom/android/server/appsearch/icing/proto/ResetResultProto$Builder;->setStatus$16(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 111
    .line 112
    .line 113
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 114
    .line 115
    .line 116
    move-result-object v0

    .line 117
    check-cast v0, Lcom/android/server/appsearch/icing/proto/ResetResultProto;
    :try_end_76
    .catchall {:try_start_65 .. :try_end_76} :catchall_48

    .line 118
    .line 119
    goto :goto_5f

    .line 120
    :goto_77
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 121
    .line 122
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 123
    .line 124
    .line 125
    throw v0
.end method

.method public final close()V
    .registers 4

    .line 1
    const-string v0, "IcingSearchEngine"

    .line 2
    .line 3
    const-string v1, "closing"

    .line 4
    .line 5
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6
    .line 7
    .line 8
    iget-object v0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 9
    .line 10
    iget-object v1, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mUserHandle:Landroid/os/UserHandle;

    .line 11
    .line 12
    iget-object v2, v0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 13
    .line 14
    monitor-enter v2

    .line 15
    :try_start_e
    iget-object v0, v0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mUserInstancesLocked:Ljava/util/Map;

    .line 16
    .line 17
    check-cast v0, Landroid/util/ArrayMap;

    .line 18
    .line 19
    invoke-virtual {v0, v1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    check-cast v0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$UserInstance;

    .line 24
    .line 25
    if-nez v0, :cond_1c

    .line 26
    .line 27
    const/4 v0, 0x0

    .line 28
    goto :goto_20

    .line 29
    :cond_1c
    invoke-virtual {v0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$UserInstance;->getEngine()Lcom/android/isolated_storage_service/IIcingSearchEngine;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    :goto_20
    monitor-exit v2
    :try_end_21
    .catchall {:try_start_e .. :try_end_21} :catchall_6b

    .line 34
    if-nez v0, :cond_3e

    .line 35
    .line 36
    const-string v0, "IcingSearchEngine"

    .line 37
    .line 38
    new-instance v1, Ljava/lang/StringBuilder;

    .line 39
    .line 40
    const-string v2, "vm Icing instance for "

    .line 41
    .line 42
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 43
    .line 44
    .line 45
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mUserHandle:Landroid/os/UserHandle;

    .line 46
    .line 47
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 48
    .line 49
    .line 50
    const-string p0, "doesn\'t exist"

    .line 51
    .line 52
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 53
    .line 54
    .line 55
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object p0

    .line 59
    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 60
    .line 61
    .line 62
    return-void

    .line 63
    :cond_3e
    :try_start_3e
    iget-object v1, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 64
    .line 65
    invoke-virtual {v1}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityStarts()V

    .line 66
    .line 67
    .line 68
    check-cast v0, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;

    .line 69
    .line 70
    invoke-virtual {v0}, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;->close()V

    .line 71
    .line 72
    .line 73
    iget-object v0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 74
    .line 75
    iget-object v1, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mUserHandle:Landroid/os/UserHandle;

    .line 76
    .line 77
    invoke-virtual {v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->removeUserInstance(Landroid/os/UserHandle;)V
    :try_end_4f
    .catch Ljava/lang/Exception; {:try_start_3e .. :try_end_4f} :catch_57
    .catchall {:try_start_3e .. :try_end_4f} :catchall_55

    .line 78
    .line 79
    .line 80
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 81
    .line 82
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 83
    .line 84
    .line 85
    return-void

    .line 86
    :catchall_55
    move-exception v0

    .line 87
    goto :goto_65

    .line 88
    :catch_57
    move-exception v0

    .line 89
    :try_start_58
    const-string v1, "IcingSearchEngine"

    .line 90
    .line 91
    const-string v2, "failed to call close"

    .line 92
    .line 93
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_5f
    .catchall {:try_start_58 .. :try_end_5f} :catchall_55

    .line 94
    .line 95
    .line 96
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 97
    .line 98
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 99
    .line 100
    .line 101
    return-void

    .line 102
    :goto_65
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 103
    .line 104
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 105
    .line 106
    .line 107
    throw v0

    .line 108
    :catchall_6b
    move-exception p0

    .line 109
    :try_start_6c
    monitor-exit v2
    :try_end_6d
    .catchall {:try_start_6c .. :try_end_6d} :catchall_6b

    .line 110
    throw p0
.end method

.method public final commitBlob(Lcom/android/server/appsearch/icing/proto/PropertyProto$BlobHandleProto;)Lcom/android/server/appsearch/icing/proto/BlobProto;
    .registers 8

    .line 1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    :try_start_4
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 6
    .line 7
    invoke-virtual {v2}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityStarts()V

    .line 8
    .line 9
    .line 10
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 11
    .line 12
    iget-object v3, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mUserHandle:Landroid/os/UserHandle;

    .line 13
    .line 14
    invoke-virtual {v2, v3}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->getOrCreateVmIcingInstanceAsync(Landroid/os/UserHandle;)Ljava/util/concurrent/Future;

    .line 15
    .line 16
    .line 17
    move-result-object v2

    .line 18
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 19
    .line 20
    check-cast v2, Ljava/util/concurrent/CompletableFuture;

    .line 21
    .line 22
    const-wide/16 v4, 0x5

    .line 23
    .line 24
    invoke-virtual {v2, v4, v5, v3}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    check-cast v2, Lcom/android/isolated_storage_service/IIcingSearchEngine;

    .line 29
    .line 30
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->toByteArray()[B

    .line 31
    .line 32
    .line 33
    move-result-object p1

    .line 34
    check-cast v2, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;

    .line 35
    .line 36
    invoke-virtual {v2, p1}, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;->commitBlob([B)[B

    .line 37
    .line 38
    .line 39
    move-result-object p1
    :try_end_27
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_4 .. :try_end_27} :catch_49
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_27} :catch_49
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_4 .. :try_end_27} :catch_49
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_27} :catch_47
    .catchall {:try_start_4 .. :try_end_27} :catchall_45

    .line 40
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 41
    .line 42
    invoke-static {p0, v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;J)J

    .line 43
    .line 44
    .line 45
    move-result-wide v0

    .line 46
    long-to-int p0, v0

    .line 47
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/BlobProto;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/BlobProto;

    .line 48
    .line 49
    .line 50
    move-result-object v0

    .line 51
    new-instance v1, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;

    .line 52
    .line 53
    const/16 v2, 0x15

    .line 54
    .line 55
    invoke-direct {v1, v2}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;-><init>(I)V

    .line 56
    .line 57
    .line 58
    iput p0, v1, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;->f$0:I

    .line 59
    .line 60
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 61
    .line 62
    .line 63
    invoke-static {p1, v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->getResponseProtoFromRawData([BLcom/android/server/appsearch/protobuf/GeneratedMessageLite;Ljava/util/function/Function;)Lcom/android/server/appsearch/protobuf/MessageLite;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    check-cast p0, Lcom/android/server/appsearch/icing/proto/BlobProto;

    .line 68
    .line 69
    return-object p0

    .line 70
    :catchall_45
    move-exception p1

    .line 71
    goto :goto_74

    .line 72
    :catch_47
    move-exception p1

    .line 73
    goto :goto_4b

    .line 74
    :catch_49
    move-exception p1

    .line 75
    goto :goto_62

    .line 76
    :goto_4b
    :try_start_4b
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/BlobProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;

    .line 77
    .line 78
    .line 79
    move-result-object v0

    .line 80
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->remoteExceptionStatus(Landroid/os/RemoteException;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 81
    .line 82
    .line 83
    move-result-object p1

    .line 84
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;->setStatus$3(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 85
    .line 86
    .line 87
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 88
    .line 89
    .line 90
    move-result-object p1

    .line 91
    check-cast p1, Lcom/android/server/appsearch/icing/proto/BlobProto;
    :try_end_5c
    .catchall {:try_start_4b .. :try_end_5c} :catchall_45

    .line 92
    .line 93
    :goto_5c
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 94
    .line 95
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 96
    .line 97
    .line 98
    return-object p1

    .line 99
    :goto_62
    :try_start_62
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/BlobProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;

    .line 100
    .line 101
    .line 102
    move-result-object v0

    .line 103
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->futureGetFailureStatus(Ljava/lang/Exception;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 104
    .line 105
    .line 106
    move-result-object p1

    .line 107
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;->setStatus$3(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 108
    .line 109
    .line 110
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 111
    .line 112
    .line 113
    move-result-object p1

    .line 114
    check-cast p1, Lcom/android/server/appsearch/icing/proto/BlobProto;
    :try_end_73
    .catchall {:try_start_62 .. :try_end_73} :catchall_45

    .line 115
    .line 116
    goto :goto_5c

    .line 117
    :goto_74
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 118
    .line 119
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 120
    .line 121
    .line 122
    throw p1
.end method

.method public final delete(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/appsearch/icing/proto/DeleteResultProto;
    .registers 9

    .line 1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    :try_start_4
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 6
    .line 7
    invoke-virtual {v2}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityStarts()V

    .line 8
    .line 9
    .line 10
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 11
    .line 12
    iget-object v3, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mUserHandle:Landroid/os/UserHandle;

    .line 13
    .line 14
    invoke-virtual {v2, v3}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->getOrCreateVmIcingInstanceAsync(Landroid/os/UserHandle;)Ljava/util/concurrent/Future;

    .line 15
    .line 16
    .line 17
    move-result-object v2

    .line 18
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 19
    .line 20
    check-cast v2, Ljava/util/concurrent/CompletableFuture;

    .line 21
    .line 22
    const-wide/16 v4, 0x5

    .line 23
    .line 24
    invoke-virtual {v2, v4, v5, v3}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    check-cast v2, Lcom/android/isolated_storage_service/IIcingSearchEngine;

    .line 29
    .line 30
    check-cast v2, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;

    .line 31
    .line 32
    invoke-virtual {v2, p1, p2}, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;->deleteDoc(Ljava/lang/String;Ljava/lang/String;)[B

    .line 33
    .line 34
    .line 35
    move-result-object p1
    :try_end_23
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_4 .. :try_end_23} :catch_44
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_23} :catch_44
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_4 .. :try_end_23} :catch_44
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_23} :catch_42
    .catchall {:try_start_4 .. :try_end_23} :catchall_40

    .line 36
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 37
    .line 38
    invoke-static {p0, v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;J)J

    .line 39
    .line 40
    .line 41
    move-result-wide v0

    .line 42
    long-to-int p0, v0

    .line 43
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/DeleteResultProto;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/DeleteResultProto;

    .line 44
    .line 45
    .line 46
    move-result-object p2

    .line 47
    new-instance v0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;

    .line 48
    .line 49
    const/4 v1, 0x0

    .line 50
    invoke-direct {v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;-><init>(I)V

    .line 51
    .line 52
    .line 53
    iput p0, v0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;->f$0:I

    .line 54
    .line 55
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 56
    .line 57
    .line 58
    invoke-static {p1, p2, v0}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->getResponseProtoFromRawData([BLcom/android/server/appsearch/protobuf/GeneratedMessageLite;Ljava/util/function/Function;)Lcom/android/server/appsearch/protobuf/MessageLite;

    .line 59
    .line 60
    .line 61
    move-result-object p0

    .line 62
    check-cast p0, Lcom/android/server/appsearch/icing/proto/DeleteResultProto;

    .line 63
    .line 64
    return-object p0

    .line 65
    :catchall_40
    move-exception p1

    .line 66
    goto :goto_7d

    .line 67
    :catch_42
    move-exception p1

    .line 68
    goto :goto_46

    .line 69
    :catch_44
    move-exception p1

    .line 70
    goto :goto_64

    .line 71
    :goto_46
    :try_start_46
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/DeleteResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/DeleteResultProto$Builder;

    .line 72
    .line 73
    .line 74
    move-result-object p2

    .line 75
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->remoteExceptionStatus(Landroid/os/RemoteException;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 76
    .line 77
    .line 78
    move-result-object p1

    .line 79
    invoke-virtual {p2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 80
    .line 81
    .line 82
    iget-object v0, p2, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 83
    .line 84
    check-cast v0, Lcom/android/server/appsearch/icing/proto/DeleteResultProto;

    .line 85
    .line 86
    invoke-static {v0, p1}, Lcom/android/server/appsearch/icing/proto/DeleteResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/DeleteResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 87
    .line 88
    .line 89
    invoke-virtual {p2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 90
    .line 91
    .line 92
    move-result-object p1

    .line 93
    check-cast p1, Lcom/android/server/appsearch/icing/proto/DeleteResultProto;
    :try_end_5e
    .catchall {:try_start_46 .. :try_end_5e} :catchall_40

    .line 94
    .line 95
    :goto_5e
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 96
    .line 97
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 98
    .line 99
    .line 100
    return-object p1

    .line 101
    :goto_64
    :try_start_64
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/DeleteResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/DeleteResultProto$Builder;

    .line 102
    .line 103
    .line 104
    move-result-object p2

    .line 105
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->futureGetFailureStatus(Ljava/lang/Exception;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 106
    .line 107
    .line 108
    move-result-object p1

    .line 109
    invoke-virtual {p2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 110
    .line 111
    .line 112
    iget-object v0, p2, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 113
    .line 114
    check-cast v0, Lcom/android/server/appsearch/icing/proto/DeleteResultProto;

    .line 115
    .line 116
    invoke-static {v0, p1}, Lcom/android/server/appsearch/icing/proto/DeleteResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/DeleteResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 117
    .line 118
    .line 119
    invoke-virtual {p2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 120
    .line 121
    .line 122
    move-result-object p1

    .line 123
    check-cast p1, Lcom/android/server/appsearch/icing/proto/DeleteResultProto;
    :try_end_7c
    .catchall {:try_start_64 .. :try_end_7c} :catchall_40

    .line 124
    .line 125
    goto :goto_5e

    .line 126
    :goto_7d
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 127
    .line 128
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 129
    .line 130
    .line 131
    throw p1
.end method

.method public final deleteByQuery(Lcom/android/server/appsearch/icing/proto/SearchSpecProto;Z)Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto;
    .registers 9

    .line 1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    :try_start_4
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 6
    .line 7
    invoke-virtual {v2}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityStarts()V

    .line 8
    .line 9
    .line 10
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 11
    .line 12
    iget-object v3, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mUserHandle:Landroid/os/UserHandle;

    .line 13
    .line 14
    invoke-virtual {v2, v3}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->getOrCreateVmIcingInstanceAsync(Landroid/os/UserHandle;)Ljava/util/concurrent/Future;

    .line 15
    .line 16
    .line 17
    move-result-object v2

    .line 18
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 19
    .line 20
    check-cast v2, Ljava/util/concurrent/CompletableFuture;

    .line 21
    .line 22
    const-wide/16 v4, 0x5

    .line 23
    .line 24
    invoke-virtual {v2, v4, v5, v3}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    check-cast v2, Lcom/android/isolated_storage_service/IIcingSearchEngine;

    .line 29
    .line 30
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->toByteArray()[B

    .line 31
    .line 32
    .line 33
    move-result-object p1

    .line 34
    check-cast v2, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;

    .line 35
    .line 36
    invoke-virtual {v2, p1, p2}, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;->deleteByQuery([BZ)[B

    .line 37
    .line 38
    .line 39
    move-result-object p1
    :try_end_27
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_4 .. :try_end_27} :catch_4b
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_27} :catch_4b
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_4 .. :try_end_27} :catch_4b
    .catch Ljava/lang/OutOfMemoryError; {:try_start_4 .. :try_end_27} :catch_49
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_27} :catch_47
    .catchall {:try_start_4 .. :try_end_27} :catchall_45

    .line 40
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 41
    .line 42
    invoke-static {p0, v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;J)J

    .line 43
    .line 44
    .line 45
    move-result-wide v0

    .line 46
    long-to-int p0, v0

    .line 47
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto;

    .line 48
    .line 49
    .line 50
    move-result-object p2

    .line 51
    new-instance v0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;

    .line 52
    .line 53
    const/16 v1, 0xc

    .line 54
    .line 55
    invoke-direct {v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;-><init>(I)V

    .line 56
    .line 57
    .line 58
    iput p0, v0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;->f$0:I

    .line 59
    .line 60
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 61
    .line 62
    .line 63
    invoke-static {p1, p2, v0}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->getResponseProtoFromRawData([BLcom/android/server/appsearch/protobuf/GeneratedMessageLite;Ljava/util/function/Function;)Lcom/android/server/appsearch/protobuf/MessageLite;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    check-cast p0, Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto;

    .line 68
    .line 69
    return-object p0

    .line 70
    :catchall_45
    move-exception p1

    .line 71
    goto :goto_a7

    .line 72
    :catch_47
    move-exception p1

    .line 73
    goto :goto_4d

    .line 74
    :catch_49
    move-exception p1

    .line 75
    goto :goto_6b

    .line 76
    :catch_4b
    move-exception p1

    .line 77
    goto :goto_8e

    .line 78
    :goto_4d
    :try_start_4d
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto$Builder;

    .line 79
    .line 80
    .line 81
    move-result-object p2

    .line 82
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->remoteExceptionStatus(Landroid/os/RemoteException;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 83
    .line 84
    .line 85
    move-result-object p1

    .line 86
    invoke-virtual {p2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 87
    .line 88
    .line 89
    iget-object v0, p2, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 90
    .line 91
    check-cast v0, Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto;

    .line 92
    .line 93
    invoke-static {v0, p1}, Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 94
    .line 95
    .line 96
    invoke-virtual {p2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 97
    .line 98
    .line 99
    move-result-object p1

    .line 100
    check-cast p1, Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto;
    :try_end_65
    .catchall {:try_start_4d .. :try_end_65} :catchall_45

    .line 101
    .line 102
    :goto_65
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 103
    .line 104
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 105
    .line 106
    .line 107
    return-object p1

    .line 108
    :goto_6b
    :try_start_6b
    const-string p2, "IcingSearchEngine"

    .line 109
    .line 110
    const-string v0, "Got out of memory in deleteByQuery with document info."

    .line 111
    .line 112
    invoke-static {p2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 113
    .line 114
    .line 115
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->logFreeMemoryInfo(Ljava/lang/OutOfMemoryError;)V

    .line 116
    .line 117
    .line 118
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto$Builder;

    .line 119
    .line 120
    .line 121
    move-result-object p2

    .line 122
    invoke-static {p1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->oomExceptionStatus(Ljava/lang/OutOfMemoryError;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 123
    .line 124
    .line 125
    move-result-object p1

    .line 126
    invoke-virtual {p2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 127
    .line 128
    .line 129
    iget-object v0, p2, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 130
    .line 131
    check-cast v0, Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto;

    .line 132
    .line 133
    invoke-static {v0, p1}, Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 134
    .line 135
    .line 136
    invoke-virtual {p2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 137
    .line 138
    .line 139
    move-result-object p1

    .line 140
    check-cast p1, Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto;

    .line 141
    .line 142
    goto :goto_65

    .line 143
    :goto_8e
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto$Builder;

    .line 144
    .line 145
    .line 146
    move-result-object p2

    .line 147
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->futureGetFailureStatus(Ljava/lang/Exception;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 148
    .line 149
    .line 150
    move-result-object p1

    .line 151
    invoke-virtual {p2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 152
    .line 153
    .line 154
    iget-object v0, p2, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 155
    .line 156
    check-cast v0, Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto;

    .line 157
    .line 158
    invoke-static {v0, p1}, Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 159
    .line 160
    .line 161
    invoke-virtual {p2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 162
    .line 163
    .line 164
    move-result-object p1

    .line 165
    check-cast p1, Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto;
    :try_end_a6
    .catchall {:try_start_6b .. :try_end_a6} :catchall_45

    .line 166
    .line 167
    goto :goto_65

    .line 168
    :goto_a7
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 169
    .line 170
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 171
    .line 172
    .line 173
    throw p1
.end method

.method public final futureGetFailureStatus(Ljava/lang/Exception;)Lcom/android/server/appsearch/icing/proto/StatusProto;
    .registers 3

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 2
    .line 3
    iget-boolean p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mIsReconnecting:Z

    .line 4
    .line 5
    const-string v0, "IcingSearchEngine"

    .line 6
    .line 7
    if-eqz p0, :cond_10

    .line 8
    .line 9
    const-string p0, "Reconnecting to isolated storage service"

    .line 10
    .line 11
    invoke-static {v0, p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 12
    .line 13
    .line 14
    const-string p0, "reconnecting to isolated storage service, please wait and retry"

    .line 15
    .line 16
    goto :goto_27

    .line 17
    :cond_10
    const-string p0, "Failed to get future result"

    .line 18
    .line 19
    invoke-static {v0, p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 20
    .line 21
    .line 22
    new-instance p0, Ljava/lang/StringBuilder;

    .line 23
    .line 24
    const-string v0, "vm isolated storage service/icing is not available: "

    .line 25
    .line 26
    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object p1

    .line 33
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 34
    .line 35
    .line 36
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    :goto_27
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;

    .line 41
    .line 42
    .line 43
    move-result-object p1

    .line 44
    sget-object v0, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->UNAVAILABLE:Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 45
    .line 46
    invoke-virtual {p1, v0}, Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;->setCode$1(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 47
    .line 48
    .line 49
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 50
    .line 51
    .line 52
    iget-object v0, p1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 53
    .line 54
    check-cast v0, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 55
    .line 56
    invoke-static {v0, p0}, Lcom/android/server/appsearch/icing/proto/StatusProto;->-$$Nest$msetMessage(Lcom/android/server/appsearch/icing/proto/StatusProto;Ljava/lang/String;)V

    .line 57
    .line 58
    .line 59
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 60
    .line 61
    .line 62
    move-result-object p0

    .line 63
    check-cast p0, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 64
    .line 65
    return-object p0
.end method

.method public final get(Ljava/lang/String;Ljava/lang/String;Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;)Lcom/android/server/appsearch/icing/proto/GetResultProto;
    .registers 10

    .line 1
    const-string v0, "numTotalDocumentBytesToReturn was set incorrectly for GetResultSpecProto: "

    .line 2
    .line 3
    :try_start_2
    iget-object v1, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 4
    .line 5
    invoke-virtual {v1}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityStarts()V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p3}, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->getNumTotalDocumentBytesToReturn()I

    .line 9
    .line 10
    .line 11
    move-result v1

    .line 12
    const/high16 v2, 0x80000

    .line 13
    .line 14
    if-le v1, v2, :cond_42

    .line 15
    .line 16
    const-string v1, "IcingSearchEngine"

    .line 17
    .line 18
    new-instance v2, Ljava/lang/StringBuilder;

    .line 19
    .line 20
    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    invoke-virtual {p3}, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->getNumTotalDocumentBytesToReturn()I

    .line 24
    .line 25
    .line 26
    move-result v0

    .line 27
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 28
    .line 29
    .line 30
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 35
    .line 36
    .line 37
    invoke-virtual {p3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->toBuilder()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;

    .line 38
    .line 39
    .line 40
    move-result-object p3

    .line 41
    check-cast p3, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto$Builder;

    .line 42
    .line 43
    invoke-virtual {p3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 44
    .line 45
    .line 46
    iget-object v0, p3, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 47
    .line 48
    check-cast v0, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;

    .line 49
    .line 50
    invoke-static {v0}, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->-$$Nest$msetNumTotalDocumentBytesToReturn(Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;)V

    .line 51
    .line 52
    .line 53
    invoke-virtual {p3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 54
    .line 55
    .line 56
    move-result-object p3

    .line 57
    check-cast p3, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;

    .line 58
    .line 59
    goto :goto_42

    .line 60
    :catchall_3b
    move-exception p1

    .line 61
    goto/16 :goto_b9

    .line 62
    .line 63
    :catch_3e
    move-exception p1

    .line 64
    goto :goto_82

    .line 65
    :catch_40
    move-exception p1

    .line 66
    goto :goto_a0

    .line 67
    :cond_42
    :goto_42
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 68
    .line 69
    .line 70
    move-result-wide v0

    .line 71
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 72
    .line 73
    iget-object v3, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mUserHandle:Landroid/os/UserHandle;

    .line 74
    .line 75
    invoke-virtual {v2, v3}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->getOrCreateVmIcingInstanceAsync(Landroid/os/UserHandle;)Ljava/util/concurrent/Future;

    .line 76
    .line 77
    .line 78
    move-result-object v2

    .line 79
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 80
    .line 81
    check-cast v2, Ljava/util/concurrent/CompletableFuture;

    .line 82
    .line 83
    const-wide/16 v4, 0x5

    .line 84
    .line 85
    invoke-virtual {v2, v4, v5, v3}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    .line 86
    .line 87
    .line 88
    move-result-object v2

    .line 89
    check-cast v2, Lcom/android/isolated_storage_service/IIcingSearchEngine;

    .line 90
    .line 91
    invoke-virtual {p3}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->toByteArray()[B

    .line 92
    .line 93
    .line 94
    move-result-object p3

    .line 95
    check-cast v2, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;

    .line 96
    .line 97
    invoke-virtual {v2, p1, p2, p3}, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;->get(Ljava/lang/String;Ljava/lang/String;[B)[B

    .line 98
    .line 99
    .line 100
    move-result-object p1
    :try_end_64
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_2 .. :try_end_64} :catch_40
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_64} :catch_40
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_2 .. :try_end_64} :catch_40
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_64} :catch_3e
    .catchall {:try_start_2 .. :try_end_64} :catchall_3b

    .line 101
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 102
    .line 103
    invoke-static {p0, v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;J)J

    .line 104
    .line 105
    .line 106
    move-result-wide p2

    .line 107
    long-to-int p0, p2

    .line 108
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/GetResultProto;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/GetResultProto;

    .line 109
    .line 110
    .line 111
    move-result-object p2

    .line 112
    new-instance p3, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;

    .line 113
    .line 114
    const/16 v0, 0x1a

    .line 115
    .line 116
    invoke-direct {p3, v0}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;-><init>(I)V

    .line 117
    .line 118
    .line 119
    iput p0, p3, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;->f$0:I

    .line 120
    .line 121
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 122
    .line 123
    .line 124
    invoke-static {p1, p2, p3}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->getResponseProtoFromRawData([BLcom/android/server/appsearch/protobuf/GeneratedMessageLite;Ljava/util/function/Function;)Lcom/android/server/appsearch/protobuf/MessageLite;

    .line 125
    .line 126
    .line 127
    move-result-object p0

    .line 128
    check-cast p0, Lcom/android/server/appsearch/icing/proto/GetResultProto;

    .line 129
    .line 130
    return-object p0

    .line 131
    :goto_82
    :try_start_82
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/GetResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/GetResultProto$Builder;

    .line 132
    .line 133
    .line 134
    move-result-object p2

    .line 135
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->remoteExceptionStatus(Landroid/os/RemoteException;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 136
    .line 137
    .line 138
    move-result-object p1

    .line 139
    invoke-virtual {p2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 140
    .line 141
    .line 142
    iget-object p3, p2, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 143
    .line 144
    check-cast p3, Lcom/android/server/appsearch/icing/proto/GetResultProto;

    .line 145
    .line 146
    invoke-static {p3, p1}, Lcom/android/server/appsearch/icing/proto/GetResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/GetResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 147
    .line 148
    .line 149
    invoke-virtual {p2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 150
    .line 151
    .line 152
    move-result-object p1

    .line 153
    check-cast p1, Lcom/android/server/appsearch/icing/proto/GetResultProto;
    :try_end_9a
    .catchall {:try_start_82 .. :try_end_9a} :catchall_3b

    .line 154
    .line 155
    :goto_9a
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 156
    .line 157
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 158
    .line 159
    .line 160
    return-object p1

    .line 161
    :goto_a0
    :try_start_a0
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/GetResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/GetResultProto$Builder;

    .line 162
    .line 163
    .line 164
    move-result-object p2

    .line 165
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->futureGetFailureStatus(Ljava/lang/Exception;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 166
    .line 167
    .line 168
    move-result-object p1

    .line 169
    invoke-virtual {p2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 170
    .line 171
    .line 172
    iget-object p3, p2, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 173
    .line 174
    check-cast p3, Lcom/android/server/appsearch/icing/proto/GetResultProto;

    .line 175
    .line 176
    invoke-static {p3, p1}, Lcom/android/server/appsearch/icing/proto/GetResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/GetResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 177
    .line 178
    .line 179
    invoke-virtual {p2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 180
    .line 181
    .line 182
    move-result-object p1

    .line 183
    check-cast p1, Lcom/android/server/appsearch/icing/proto/GetResultProto;
    :try_end_b8
    .catchall {:try_start_a0 .. :try_end_b8} :catchall_3b

    .line 184
    .line 185
    goto :goto_9a

    .line 186
    :goto_b9
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 187
    .line 188
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 189
    .line 190
    .line 191
    throw p1
.end method

.method public final getAllBlobInfos()Lcom/android/server/appsearch/icing/proto/BlobProto;
    .registers 7

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityStarts()V

    .line 4
    .line 5
    .line 6
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 7
    .line 8
    .line 9
    move-result-wide v0

    .line 10
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 11
    .line 12
    iget-object v3, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mUserHandle:Landroid/os/UserHandle;

    .line 13
    .line 14
    invoke-virtual {v2, v3}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->getOrCreateVmIcingInstanceAsync(Landroid/os/UserHandle;)Ljava/util/concurrent/Future;

    .line 15
    .line 16
    .line 17
    move-result-object v2

    .line 18
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 19
    .line 20
    check-cast v2, Ljava/util/concurrent/CompletableFuture;

    .line 21
    .line 22
    const-wide/16 v4, 0x5

    .line 23
    .line 24
    invoke-virtual {v2, v4, v5, v3}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    check-cast v2, Lcom/android/isolated_storage_service/IIcingSearchEngine;

    .line 29
    .line 30
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 31
    .line 32
    .line 33
    move-result-wide v3

    .line 34
    check-cast v2, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;

    .line 35
    .line 36
    invoke-virtual {v2}, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;->getAllBlobInfos()[B

    .line 37
    .line 38
    .line 39
    move-result-object v2
    :try_end_27
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_27} :catch_49
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_27} :catch_49
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_0 .. :try_end_27} :catch_49
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_27} :catch_47
    .catchall {:try_start_0 .. :try_end_27} :catchall_45

    .line 40
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 41
    .line 42
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 43
    .line 44
    .line 45
    sub-long/2addr v3, v0

    .line 46
    long-to-int p0, v3

    .line 47
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/BlobProto;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/BlobProto;

    .line 48
    .line 49
    .line 50
    move-result-object v0

    .line 51
    new-instance v1, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;

    .line 52
    .line 53
    const/16 v3, 0x11

    .line 54
    .line 55
    invoke-direct {v1, v3}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;-><init>(I)V

    .line 56
    .line 57
    .line 58
    iput p0, v1, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;->f$0:I

    .line 59
    .line 60
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 61
    .line 62
    .line 63
    invoke-static {v2, v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->getResponseProtoFromRawData([BLcom/android/server/appsearch/protobuf/GeneratedMessageLite;Ljava/util/function/Function;)Lcom/android/server/appsearch/protobuf/MessageLite;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    check-cast p0, Lcom/android/server/appsearch/icing/proto/BlobProto;

    .line 68
    .line 69
    return-object p0

    .line 70
    :catchall_45
    move-exception v0

    .line 71
    goto :goto_74

    .line 72
    :catch_47
    move-exception v0

    .line 73
    goto :goto_4b

    .line 74
    :catch_49
    move-exception v0

    .line 75
    goto :goto_62

    .line 76
    :goto_4b
    :try_start_4b
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/BlobProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;

    .line 77
    .line 78
    .line 79
    move-result-object v1

    .line 80
    invoke-virtual {p0, v0}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->remoteExceptionStatus(Landroid/os/RemoteException;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 81
    .line 82
    .line 83
    move-result-object v0

    .line 84
    invoke-virtual {v1, v0}, Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;->setStatus$3(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 85
    .line 86
    .line 87
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 88
    .line 89
    .line 90
    move-result-object v0

    .line 91
    check-cast v0, Lcom/android/server/appsearch/icing/proto/BlobProto;
    :try_end_5c
    .catchall {:try_start_4b .. :try_end_5c} :catchall_45

    .line 92
    .line 93
    :goto_5c
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 94
    .line 95
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 96
    .line 97
    .line 98
    return-object v0

    .line 99
    :goto_62
    :try_start_62
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/BlobProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;

    .line 100
    .line 101
    .line 102
    move-result-object v1

    .line 103
    invoke-virtual {p0, v0}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->futureGetFailureStatus(Ljava/lang/Exception;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 104
    .line 105
    .line 106
    move-result-object v0

    .line 107
    invoke-virtual {v1, v0}, Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;->setStatus$3(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 108
    .line 109
    .line 110
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 111
    .line 112
    .line 113
    move-result-object v0

    .line 114
    check-cast v0, Lcom/android/server/appsearch/icing/proto/BlobProto;
    :try_end_73
    .catchall {:try_start_62 .. :try_end_73} :catchall_45

    .line 115
    .line 116
    goto :goto_5c

    .line 117
    :goto_74
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 118
    .line 119
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 120
    .line 121
    .line 122
    throw v0
.end method

.method public final getAllNamespaces()Lcom/android/server/appsearch/icing/proto/GetAllNamespacesResultProto;
    .registers 7

    .line 1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    :try_start_4
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 6
    .line 7
    invoke-virtual {v2}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityStarts()V

    .line 8
    .line 9
    .line 10
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 11
    .line 12
    iget-object v3, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mUserHandle:Landroid/os/UserHandle;

    .line 13
    .line 14
    invoke-virtual {v2, v3}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->getOrCreateVmIcingInstanceAsync(Landroid/os/UserHandle;)Ljava/util/concurrent/Future;

    .line 15
    .line 16
    .line 17
    move-result-object v2

    .line 18
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 19
    .line 20
    check-cast v2, Ljava/util/concurrent/CompletableFuture;

    .line 21
    .line 22
    const-wide/16 v4, 0x5

    .line 23
    .line 24
    invoke-virtual {v2, v4, v5, v3}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    check-cast v2, Lcom/android/isolated_storage_service/IIcingSearchEngine;

    .line 29
    .line 30
    check-cast v2, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;

    .line 31
    .line 32
    invoke-virtual {v2}, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;->getAllNamespaces()[B

    .line 33
    .line 34
    .line 35
    move-result-object v2
    :try_end_23
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_4 .. :try_end_23} :catch_44
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_23} :catch_44
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_4 .. :try_end_23} :catch_44
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_23} :catch_42
    .catchall {:try_start_4 .. :try_end_23} :catchall_40

    .line 36
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 37
    .line 38
    invoke-static {p0, v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;J)J

    .line 39
    .line 40
    .line 41
    move-result-wide v0

    .line 42
    long-to-int p0, v0

    .line 43
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/GetAllNamespacesResultProto;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/GetAllNamespacesResultProto;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    new-instance v1, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;

    .line 48
    .line 49
    const/4 v3, 0x4

    .line 50
    invoke-direct {v1, v3}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;-><init>(I)V

    .line 51
    .line 52
    .line 53
    iput p0, v1, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;->f$0:I

    .line 54
    .line 55
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 56
    .line 57
    .line 58
    invoke-static {v2, v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->getResponseProtoFromRawData([BLcom/android/server/appsearch/protobuf/GeneratedMessageLite;Ljava/util/function/Function;)Lcom/android/server/appsearch/protobuf/MessageLite;

    .line 59
    .line 60
    .line 61
    move-result-object p0

    .line 62
    check-cast p0, Lcom/android/server/appsearch/icing/proto/GetAllNamespacesResultProto;

    .line 63
    .line 64
    return-object p0

    .line 65
    :catchall_40
    move-exception v0

    .line 66
    goto :goto_7d

    .line 67
    :catch_42
    move-exception v0

    .line 68
    goto :goto_46

    .line 69
    :catch_44
    move-exception v0

    .line 70
    goto :goto_64

    .line 71
    :goto_46
    :try_start_46
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/GetAllNamespacesResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/GetAllNamespacesResultProto$Builder;

    .line 72
    .line 73
    .line 74
    move-result-object v1

    .line 75
    invoke-virtual {p0, v0}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->remoteExceptionStatus(Landroid/os/RemoteException;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 76
    .line 77
    .line 78
    move-result-object v0

    .line 79
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 80
    .line 81
    .line 82
    iget-object v2, v1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 83
    .line 84
    check-cast v2, Lcom/android/server/appsearch/icing/proto/GetAllNamespacesResultProto;

    .line 85
    .line 86
    invoke-static {v2, v0}, Lcom/android/server/appsearch/icing/proto/GetAllNamespacesResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/GetAllNamespacesResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 87
    .line 88
    .line 89
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 90
    .line 91
    .line 92
    move-result-object v0

    .line 93
    check-cast v0, Lcom/android/server/appsearch/icing/proto/GetAllNamespacesResultProto;
    :try_end_5e
    .catchall {:try_start_46 .. :try_end_5e} :catchall_40

    .line 94
    .line 95
    :goto_5e
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 96
    .line 97
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 98
    .line 99
    .line 100
    return-object v0

    .line 101
    :goto_64
    :try_start_64
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/GetAllNamespacesResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/GetAllNamespacesResultProto$Builder;

    .line 102
    .line 103
    .line 104
    move-result-object v1

    .line 105
    invoke-virtual {p0, v0}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->futureGetFailureStatus(Ljava/lang/Exception;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 106
    .line 107
    .line 108
    move-result-object v0

    .line 109
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 110
    .line 111
    .line 112
    iget-object v2, v1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 113
    .line 114
    check-cast v2, Lcom/android/server/appsearch/icing/proto/GetAllNamespacesResultProto;

    .line 115
    .line 116
    invoke-static {v2, v0}, Lcom/android/server/appsearch/icing/proto/GetAllNamespacesResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/GetAllNamespacesResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 117
    .line 118
    .line 119
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 120
    .line 121
    .line 122
    move-result-object v0

    .line 123
    check-cast v0, Lcom/android/server/appsearch/icing/proto/GetAllNamespacesResultProto;
    :try_end_7c
    .catchall {:try_start_64 .. :try_end_7c} :catchall_40

    .line 124
    .line 125
    goto :goto_5e

    .line 126
    :goto_7d
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 127
    .line 128
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 129
    .line 130
    .line 131
    throw v0
.end method

.method public final getDebugInfo(Lcom/android/server/appsearch/icing/proto/DebugInfoVerbosity$Code;)Lcom/android/server/appsearch/icing/proto/DebugInfoResultProto;
    .registers 6

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityStarts()V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 7
    .line 8
    iget-object v1, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mUserHandle:Landroid/os/UserHandle;

    .line 9
    .line 10
    invoke-virtual {v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->getOrCreateVmIcingInstanceAsync(Landroid/os/UserHandle;)Ljava/util/concurrent/Future;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 15
    .line 16
    check-cast v0, Ljava/util/concurrent/CompletableFuture;

    .line 17
    .line 18
    const-wide/16 v2, 0x5

    .line 19
    .line 20
    invoke-virtual {v0, v2, v3, v1}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    check-cast v0, Lcom/android/isolated_storage_service/IIcingSearchEngine;

    .line 25
    .line 26
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/DebugInfoVerbosity$Code;->getNumber()I

    .line 27
    .line 28
    .line 29
    move-result p1

    .line 30
    check-cast v0, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;

    .line 31
    .line 32
    invoke-virtual {v0, p1}, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;->getDebugInfo(I)[B

    .line 33
    .line 34
    .line 35
    move-result-object p1
    :try_end_23
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_23} :catch_3d
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_23} :catch_3d
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_0 .. :try_end_23} :catch_3d
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_23} :catch_3b
    .catchall {:try_start_0 .. :try_end_23} :catchall_39

    .line 36
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 37
    .line 38
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 39
    .line 40
    .line 41
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/DebugInfoResultProto;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/DebugInfoResultProto;

    .line 42
    .line 43
    .line 44
    move-result-object p0

    .line 45
    new-instance v0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda19;

    .line 46
    .line 47
    const/4 v1, 0x1

    .line 48
    invoke-direct {v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda19;-><init>(I)V

    .line 49
    .line 50
    .line 51
    invoke-static {p1, p0, v0}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->getResponseProtoFromRawData([BLcom/android/server/appsearch/protobuf/GeneratedMessageLite;Ljava/util/function/Function;)Lcom/android/server/appsearch/protobuf/MessageLite;

    .line 52
    .line 53
    .line 54
    move-result-object p0

    .line 55
    check-cast p0, Lcom/android/server/appsearch/icing/proto/DebugInfoResultProto;

    .line 56
    .line 57
    return-object p0

    .line 58
    :catchall_39
    move-exception p1

    .line 59
    goto :goto_76

    .line 60
    :catch_3b
    move-exception p1

    .line 61
    goto :goto_3f

    .line 62
    :catch_3d
    move-exception p1

    .line 63
    goto :goto_5d

    .line 64
    :goto_3f
    :try_start_3f
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/DebugInfoResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/DebugInfoResultProto$Builder;

    .line 65
    .line 66
    .line 67
    move-result-object v0

    .line 68
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->remoteExceptionStatus(Landroid/os/RemoteException;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 69
    .line 70
    .line 71
    move-result-object p1

    .line 72
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 73
    .line 74
    .line 75
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 76
    .line 77
    check-cast v1, Lcom/android/server/appsearch/icing/proto/DebugInfoResultProto;

    .line 78
    .line 79
    invoke-static {v1, p1}, Lcom/android/server/appsearch/icing/proto/DebugInfoResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/DebugInfoResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 80
    .line 81
    .line 82
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 83
    .line 84
    .line 85
    move-result-object p1

    .line 86
    check-cast p1, Lcom/android/server/appsearch/icing/proto/DebugInfoResultProto;
    :try_end_57
    .catchall {:try_start_3f .. :try_end_57} :catchall_39

    .line 87
    .line 88
    :goto_57
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 89
    .line 90
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 91
    .line 92
    .line 93
    return-object p1

    .line 94
    :goto_5d
    :try_start_5d
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/DebugInfoResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/DebugInfoResultProto$Builder;

    .line 95
    .line 96
    .line 97
    move-result-object v0

    .line 98
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->futureGetFailureStatus(Ljava/lang/Exception;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 99
    .line 100
    .line 101
    move-result-object p1

    .line 102
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 103
    .line 104
    .line 105
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 106
    .line 107
    check-cast v1, Lcom/android/server/appsearch/icing/proto/DebugInfoResultProto;

    .line 108
    .line 109
    invoke-static {v1, p1}, Lcom/android/server/appsearch/icing/proto/DebugInfoResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/DebugInfoResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 110
    .line 111
    .line 112
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 113
    .line 114
    .line 115
    move-result-object p1

    .line 116
    check-cast p1, Lcom/android/server/appsearch/icing/proto/DebugInfoResultProto;
    :try_end_75
    .catchall {:try_start_5d .. :try_end_75} :catchall_39

    .line 117
    .line 118
    goto :goto_57

    .line 119
    :goto_76
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 120
    .line 121
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 122
    .line 123
    .line 124
    throw p1
.end method

.method public final getNextPage(J)Lcom/android/server/appsearch/icing/proto/SearchResultProto;
    .registers 9

    .line 152
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 153
    :try_start_4
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    invoke-virtual {v2}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityStarts()V

    .line 154
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    iget-object v3, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mUserHandle:Landroid/os/UserHandle;

    .line 155
    invoke-virtual {v2, v3}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->getOrCreateVmIcingInstanceAsync(Landroid/os/UserHandle;)Ljava/util/concurrent/Future;

    move-result-object v2

    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 156
    check-cast v2, Ljava/util/concurrent/CompletableFuture;

    const-wide/16 v4, 0x5

    invoke-virtual {v2, v4, v5, v3}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/isolated_storage_service/IIcingSearchEngine;

    .line 157
    check-cast v2, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;

    invoke-virtual {v2, p1, p2}, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;->getNextPage(J)[B

    move-result-object p1
    :try_end_23
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_4 .. :try_end_23} :catch_47
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_23} :catch_47
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_4 .. :try_end_23} :catch_47
    .catch Ljava/lang/OutOfMemoryError; {:try_start_4 .. :try_end_23} :catch_45
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_23} :catch_43
    .catchall {:try_start_4 .. :try_end_23} :catchall_41

    .line 158
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 159
    invoke-static {p0, v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;J)J

    move-result-wide v0

    long-to-int p0, v0

    .line 160
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    move-result-object p2

    new-instance v0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;

    const/16 v1, 0x1b

    invoke-direct {v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;-><init>(I)V

    iput p0, v0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;->f$0:I

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 161
    invoke-static {p1, p2, v0}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->getResponseProtoFromRawData([BLcom/android/server/appsearch/protobuf/GeneratedMessageLite;Ljava/util/function/Function;)Lcom/android/server/appsearch/protobuf/MessageLite;

    move-result-object p0

    check-cast p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    return-object p0

    :catchall_41
    move-exception p1

    goto :goto_8e

    :catch_43
    move-exception p1

    goto :goto_49

    :catch_45
    move-exception p1

    goto :goto_60

    :catch_47
    move-exception p1

    goto :goto_7c

    .line 162
    :goto_49
    :try_start_49
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/SearchResultProto$Builder;

    move-result-object p2

    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->remoteExceptionStatus(Landroid/os/RemoteException;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/android/server/appsearch/icing/proto/SearchResultProto$Builder;->setStatus$17(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    invoke-virtual {p2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Lcom/android/server/appsearch/icing/proto/SearchResultProto;
    :try_end_5a
    .catchall {:try_start_49 .. :try_end_5a} :catchall_41

    .line 163
    :goto_5a
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    return-object p1

    .line 164
    :goto_60
    :try_start_60
    const-string p2, "IcingSearchEngine"

    const-string v0, "Got out of memory in getNextPage"

    invoke-static {p2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 165
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->logFreeMemoryInfo(Ljava/lang/OutOfMemoryError;)V

    .line 166
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/SearchResultProto$Builder;

    move-result-object p2

    invoke-static {p1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->oomExceptionStatus(Ljava/lang/OutOfMemoryError;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/android/server/appsearch/icing/proto/SearchResultProto$Builder;->setStatus$17(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    invoke-virtual {p2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    goto :goto_5a

    .line 167
    :goto_7c
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/SearchResultProto$Builder;

    move-result-object p2

    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->futureGetFailureStatus(Ljava/lang/Exception;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/android/server/appsearch/icing/proto/SearchResultProto$Builder;->setStatus$17(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    invoke-virtual {p2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Lcom/android/server/appsearch/icing/proto/SearchResultProto;
    :try_end_8d
    .catchall {:try_start_60 .. :try_end_8d} :catchall_41

    goto :goto_5a

    .line 168
    :goto_8e
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 169
    throw p1
.end method

.method public final getNextPage(Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;)Lcom/android/server/appsearch/icing/proto/SearchResultProto;
    .registers 8

    .line 1
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->toByteArray()[B

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 6
    .line 7
    .line 8
    move-result-wide v0

    .line 9
    :try_start_8
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 10
    .line 11
    invoke-virtual {v2}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityStarts()V

    .line 12
    .line 13
    .line 14
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 15
    .line 16
    iget-object v3, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mUserHandle:Landroid/os/UserHandle;

    .line 17
    .line 18
    invoke-virtual {v2, v3}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->getOrCreateVmIcingInstanceAsync(Landroid/os/UserHandle;)Ljava/util/concurrent/Future;

    .line 19
    .line 20
    .line 21
    move-result-object v2

    .line 22
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 23
    .line 24
    check-cast v2, Ljava/util/concurrent/CompletableFuture;

    .line 25
    .line 26
    const-wide/16 v4, 0x5

    .line 27
    .line 28
    invoke-virtual {v2, v4, v5, v3}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    move-result-object v2

    .line 32
    check-cast v2, Lcom/android/isolated_storage_service/IIcingSearchEngine;

    .line 33
    .line 34
    check-cast v2, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;

    .line 35
    .line 36
    invoke-virtual {v2, p1}, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;->getNextPageWithRequestProto([B)[B

    .line 37
    .line 38
    .line 39
    move-result-object p1
    :try_end_27
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_8 .. :try_end_27} :catch_4a
    .catch Ljava/lang/InterruptedException; {:try_start_8 .. :try_end_27} :catch_4a
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_8 .. :try_end_27} :catch_4a
    .catch Ljava/lang/OutOfMemoryError; {:try_start_8 .. :try_end_27} :catch_48
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_27} :catch_46
    .catchall {:try_start_8 .. :try_end_27} :catchall_44

    .line 40
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 41
    .line 42
    invoke-static {p0, v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;J)J

    .line 43
    .line 44
    .line 45
    move-result-wide v0

    .line 46
    long-to-int p0, v0

    .line 47
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    .line 48
    .line 49
    .line 50
    move-result-object v0

    .line 51
    new-instance v1, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;

    .line 52
    .line 53
    const/4 v2, 0x1

    .line 54
    invoke-direct {v1, v2}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;-><init>(I)V

    .line 55
    .line 56
    .line 57
    iput p0, v1, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;->f$0:I

    .line 58
    .line 59
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 60
    .line 61
    .line 62
    invoke-static {p1, v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->getResponseProtoFromRawData([BLcom/android/server/appsearch/protobuf/GeneratedMessageLite;Ljava/util/function/Function;)Lcom/android/server/appsearch/protobuf/MessageLite;

    .line 63
    .line 64
    .line 65
    move-result-object p0

    .line 66
    check-cast p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    .line 67
    .line 68
    return-object p0

    .line 69
    :catchall_44
    move-exception p1

    .line 70
    goto :goto_91

    .line 71
    :catch_46
    move-exception p1

    .line 72
    goto :goto_4c

    .line 73
    :catch_48
    move-exception p1

    .line 74
    goto :goto_63

    .line 75
    :catch_4a
    move-exception p1

    .line 76
    goto :goto_7f

    .line 77
    :goto_4c
    :try_start_4c
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/SearchResultProto$Builder;

    .line 78
    .line 79
    .line 80
    move-result-object v0

    .line 81
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->remoteExceptionStatus(Landroid/os/RemoteException;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 82
    .line 83
    .line 84
    move-result-object p1

    .line 85
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/icing/proto/SearchResultProto$Builder;->setStatus$17(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 86
    .line 87
    .line 88
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 89
    .line 90
    .line 91
    move-result-object p1

    .line 92
    check-cast p1, Lcom/android/server/appsearch/icing/proto/SearchResultProto;
    :try_end_5d
    .catchall {:try_start_4c .. :try_end_5d} :catchall_44

    .line 93
    .line 94
    :goto_5d
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 95
    .line 96
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 97
    .line 98
    .line 99
    return-object p1

    .line 100
    :goto_63
    :try_start_63
    const-string v0, "IcingSearchEngine"

    .line 101
    .line 102
    const-string v1, "Got out of memory in getNextPage"

    .line 103
    .line 104
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    .line 106
    .line 107
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->logFreeMemoryInfo(Ljava/lang/OutOfMemoryError;)V

    .line 108
    .line 109
    .line 110
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/SearchResultProto$Builder;

    .line 111
    .line 112
    .line 113
    move-result-object v0

    .line 114
    invoke-static {p1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->oomExceptionStatus(Ljava/lang/OutOfMemoryError;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 115
    .line 116
    .line 117
    move-result-object p1

    .line 118
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/icing/proto/SearchResultProto$Builder;->setStatus$17(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 119
    .line 120
    .line 121
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 122
    .line 123
    .line 124
    move-result-object p1

    .line 125
    check-cast p1, Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    .line 126
    .line 127
    goto :goto_5d

    .line 128
    :goto_7f
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/SearchResultProto$Builder;

    .line 129
    .line 130
    .line 131
    move-result-object v0

    .line 132
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->futureGetFailureStatus(Ljava/lang/Exception;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 133
    .line 134
    .line 135
    move-result-object p1

    .line 136
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/icing/proto/SearchResultProto$Builder;->setStatus$17(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 137
    .line 138
    .line 139
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 140
    .line 141
    .line 142
    move-result-object p1

    .line 143
    check-cast p1, Lcom/android/server/appsearch/icing/proto/SearchResultProto;
    :try_end_90
    .catchall {:try_start_63 .. :try_end_90} :catchall_44

    .line 144
    .line 145
    goto :goto_5d

    .line 146
    :goto_91
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 147
    .line 148
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 149
    .line 150
    .line 151
    throw p1
.end method

.method public final getOptimizeInfo()Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;
    .registers 7

    .line 1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    :try_start_4
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 6
    .line 7
    invoke-virtual {v2}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityStarts()V

    .line 8
    .line 9
    .line 10
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 11
    .line 12
    iget-object v3, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mUserHandle:Landroid/os/UserHandle;

    .line 13
    .line 14
    invoke-virtual {v2, v3}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->getOrCreateVmIcingInstanceAsync(Landroid/os/UserHandle;)Ljava/util/concurrent/Future;

    .line 15
    .line 16
    .line 17
    move-result-object v2

    .line 18
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 19
    .line 20
    check-cast v2, Ljava/util/concurrent/CompletableFuture;

    .line 21
    .line 22
    const-wide/16 v4, 0x5

    .line 23
    .line 24
    invoke-virtual {v2, v4, v5, v3}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    check-cast v2, Lcom/android/isolated_storage_service/IIcingSearchEngine;

    .line 29
    .line 30
    check-cast v2, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;

    .line 31
    .line 32
    invoke-virtual {v2}, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;->getOptimizeInfo()[B

    .line 33
    .line 34
    .line 35
    move-result-object v2
    :try_end_23
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_4 .. :try_end_23} :catch_45
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_23} :catch_45
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_4 .. :try_end_23} :catch_45
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_23} :catch_43
    .catchall {:try_start_4 .. :try_end_23} :catchall_41

    .line 36
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 37
    .line 38
    invoke-static {p0, v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;J)J

    .line 39
    .line 40
    .line 41
    move-result-wide v0

    .line 42
    long-to-int p0, v0

    .line 43
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    new-instance v1, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;

    .line 48
    .line 49
    const/16 v3, 0xe

    .line 50
    .line 51
    invoke-direct {v1, v3}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;-><init>(I)V

    .line 52
    .line 53
    .line 54
    iput p0, v1, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;->f$0:I

    .line 55
    .line 56
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 57
    .line 58
    .line 59
    invoke-static {v2, v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->getResponseProtoFromRawData([BLcom/android/server/appsearch/protobuf/GeneratedMessageLite;Ljava/util/function/Function;)Lcom/android/server/appsearch/protobuf/MessageLite;

    .line 60
    .line 61
    .line 62
    move-result-object p0

    .line 63
    check-cast p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;

    .line 64
    .line 65
    return-object p0

    .line 66
    :catchall_41
    move-exception v0

    .line 67
    goto :goto_7e

    .line 68
    :catch_43
    move-exception v0

    .line 69
    goto :goto_47

    .line 70
    :catch_45
    move-exception v0

    .line 71
    goto :goto_65

    .line 72
    :goto_47
    :try_start_47
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto$Builder;

    .line 73
    .line 74
    .line 75
    move-result-object v1

    .line 76
    invoke-virtual {p0, v0}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->remoteExceptionStatus(Landroid/os/RemoteException;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 77
    .line 78
    .line 79
    move-result-object v0

    .line 80
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 81
    .line 82
    .line 83
    iget-object v2, v1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 84
    .line 85
    check-cast v2, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;

    .line 86
    .line 87
    invoke-static {v2, v0}, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 88
    .line 89
    .line 90
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 91
    .line 92
    .line 93
    move-result-object v0

    .line 94
    check-cast v0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;
    :try_end_5f
    .catchall {:try_start_47 .. :try_end_5f} :catchall_41

    .line 95
    .line 96
    :goto_5f
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 97
    .line 98
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 99
    .line 100
    .line 101
    return-object v0

    .line 102
    :goto_65
    :try_start_65
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto$Builder;

    .line 103
    .line 104
    .line 105
    move-result-object v1

    .line 106
    invoke-virtual {p0, v0}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->futureGetFailureStatus(Ljava/lang/Exception;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 107
    .line 108
    .line 109
    move-result-object v0

    .line 110
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 111
    .line 112
    .line 113
    iget-object v2, v1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 114
    .line 115
    check-cast v2, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;

    .line 116
    .line 117
    invoke-static {v2, v0}, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 118
    .line 119
    .line 120
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 121
    .line 122
    .line 123
    move-result-object v0

    .line 124
    check-cast v0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;
    :try_end_7d
    .catchall {:try_start_65 .. :try_end_7d} :catchall_41

    .line 125
    .line 126
    goto :goto_5f

    .line 127
    :goto_7e
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 128
    .line 129
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 130
    .line 131
    .line 132
    throw v0
.end method

.method public final getSchema()Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;
    .registers 7

    .line 1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    :try_start_4
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 6
    .line 7
    invoke-virtual {v2}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityStarts()V

    .line 8
    .line 9
    .line 10
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 11
    .line 12
    iget-object v3, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mUserHandle:Landroid/os/UserHandle;

    .line 13
    .line 14
    invoke-virtual {v2, v3}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->getOrCreateVmIcingInstanceAsync(Landroid/os/UserHandle;)Ljava/util/concurrent/Future;

    .line 15
    .line 16
    .line 17
    move-result-object v2

    .line 18
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 19
    .line 20
    check-cast v2, Ljava/util/concurrent/CompletableFuture;

    .line 21
    .line 22
    const-wide/16 v4, 0x5

    .line 23
    .line 24
    invoke-virtual {v2, v4, v5, v3}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    check-cast v2, Lcom/android/isolated_storage_service/IIcingSearchEngine;

    .line 29
    .line 30
    check-cast v2, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;

    .line 31
    .line 32
    invoke-virtual {v2}, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;->getSchema()[B

    .line 33
    .line 34
    .line 35
    move-result-object v2
    :try_end_23
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_4 .. :try_end_23} :catch_45
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_23} :catch_45
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_4 .. :try_end_23} :catch_45
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_23} :catch_43
    .catchall {:try_start_4 .. :try_end_23} :catchall_41

    .line 36
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 37
    .line 38
    invoke-static {p0, v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;J)J

    .line 39
    .line 40
    .line 41
    move-result-wide v0

    .line 42
    long-to-int p0, v0

    .line 43
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    new-instance v1, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;

    .line 48
    .line 49
    const/16 v3, 0x9

    .line 50
    .line 51
    invoke-direct {v1, v3}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;-><init>(I)V

    .line 52
    .line 53
    .line 54
    iput p0, v1, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;->f$0:I

    .line 55
    .line 56
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 57
    .line 58
    .line 59
    invoke-static {v2, v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->getResponseProtoFromRawData([BLcom/android/server/appsearch/protobuf/GeneratedMessageLite;Ljava/util/function/Function;)Lcom/android/server/appsearch/protobuf/MessageLite;

    .line 60
    .line 61
    .line 62
    move-result-object p0

    .line 63
    check-cast p0, Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;

    .line 64
    .line 65
    return-object p0

    .line 66
    :catchall_41
    move-exception v0

    .line 67
    goto :goto_70

    .line 68
    :catch_43
    move-exception v0

    .line 69
    goto :goto_47

    .line 70
    :catch_45
    move-exception v0

    .line 71
    goto :goto_5e

    .line 72
    :goto_47
    :try_start_47
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto$Builder;

    .line 73
    .line 74
    .line 75
    move-result-object v1

    .line 76
    invoke-virtual {p0, v0}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->remoteExceptionStatus(Landroid/os/RemoteException;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 77
    .line 78
    .line 79
    move-result-object v0

    .line 80
    invoke-virtual {v1, v0}, Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto$Builder;->setStatus$10(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 81
    .line 82
    .line 83
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 84
    .line 85
    .line 86
    move-result-object v0

    .line 87
    check-cast v0, Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;
    :try_end_58
    .catchall {:try_start_47 .. :try_end_58} :catchall_41

    .line 88
    .line 89
    :goto_58
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 90
    .line 91
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 92
    .line 93
    .line 94
    return-object v0

    .line 95
    :goto_5e
    :try_start_5e
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto$Builder;

    .line 96
    .line 97
    .line 98
    move-result-object v1

    .line 99
    invoke-virtual {p0, v0}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->futureGetFailureStatus(Ljava/lang/Exception;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 100
    .line 101
    .line 102
    move-result-object v0

    .line 103
    invoke-virtual {v1, v0}, Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto$Builder;->setStatus$10(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 104
    .line 105
    .line 106
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 107
    .line 108
    .line 109
    move-result-object v0

    .line 110
    check-cast v0, Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;
    :try_end_6f
    .catchall {:try_start_5e .. :try_end_6f} :catchall_41

    .line 111
    .line 112
    goto :goto_58

    .line 113
    :goto_70
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 114
    .line 115
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 116
    .line 117
    .line 118
    throw v0
.end method

.method public final getSchemaForDatabase(Ljava/lang/String;)Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;
    .registers 8

    .line 1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    :try_start_4
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 6
    .line 7
    invoke-virtual {v2}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityStarts()V

    .line 8
    .line 9
    .line 10
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 11
    .line 12
    iget-object v3, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mUserHandle:Landroid/os/UserHandle;

    .line 13
    .line 14
    invoke-virtual {v2, v3}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->getOrCreateVmIcingInstanceAsync(Landroid/os/UserHandle;)Ljava/util/concurrent/Future;

    .line 15
    .line 16
    .line 17
    move-result-object v2

    .line 18
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 19
    .line 20
    check-cast v2, Ljava/util/concurrent/CompletableFuture;

    .line 21
    .line 22
    const-wide/16 v4, 0x5

    .line 23
    .line 24
    invoke-virtual {v2, v4, v5, v3}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    check-cast v2, Lcom/android/isolated_storage_service/IIcingSearchEngine;

    .line 29
    .line 30
    check-cast v2, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;

    .line 31
    .line 32
    invoke-virtual {v2, p1}, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;->getSchemaForDatabase(Ljava/lang/String;)[B

    .line 33
    .line 34
    .line 35
    move-result-object p1
    :try_end_23
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_4 .. :try_end_23} :catch_45
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_23} :catch_45
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_4 .. :try_end_23} :catch_45
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_23} :catch_43
    .catchall {:try_start_4 .. :try_end_23} :catchall_41

    .line 36
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 37
    .line 38
    invoke-static {p0, v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;J)J

    .line 39
    .line 40
    .line 41
    move-result-wide v0

    .line 42
    long-to-int p0, v0

    .line 43
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    new-instance v1, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;

    .line 48
    .line 49
    const/16 v2, 0xa

    .line 50
    .line 51
    invoke-direct {v1, v2}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;-><init>(I)V

    .line 52
    .line 53
    .line 54
    iput p0, v1, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;->f$0:I

    .line 55
    .line 56
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 57
    .line 58
    .line 59
    invoke-static {p1, v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->getResponseProtoFromRawData([BLcom/android/server/appsearch/protobuf/GeneratedMessageLite;Ljava/util/function/Function;)Lcom/android/server/appsearch/protobuf/MessageLite;

    .line 60
    .line 61
    .line 62
    move-result-object p0

    .line 63
    check-cast p0, Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;

    .line 64
    .line 65
    return-object p0

    .line 66
    :catchall_41
    move-exception p1

    .line 67
    goto :goto_70

    .line 68
    :catch_43
    move-exception p1

    .line 69
    goto :goto_47

    .line 70
    :catch_45
    move-exception p1

    .line 71
    goto :goto_5e

    .line 72
    :goto_47
    :try_start_47
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto$Builder;

    .line 73
    .line 74
    .line 75
    move-result-object v0

    .line 76
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->remoteExceptionStatus(Landroid/os/RemoteException;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 77
    .line 78
    .line 79
    move-result-object p1

    .line 80
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto$Builder;->setStatus$10(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 81
    .line 82
    .line 83
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 84
    .line 85
    .line 86
    move-result-object p1

    .line 87
    check-cast p1, Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;
    :try_end_58
    .catchall {:try_start_47 .. :try_end_58} :catchall_41

    .line 88
    .line 89
    :goto_58
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 90
    .line 91
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 92
    .line 93
    .line 94
    return-object p1

    .line 95
    :goto_5e
    :try_start_5e
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto$Builder;

    .line 96
    .line 97
    .line 98
    move-result-object v0

    .line 99
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->futureGetFailureStatus(Ljava/lang/Exception;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 100
    .line 101
    .line 102
    move-result-object p1

    .line 103
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto$Builder;->setStatus$10(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 104
    .line 105
    .line 106
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 107
    .line 108
    .line 109
    move-result-object p1

    .line 110
    check-cast p1, Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;
    :try_end_6f
    .catchall {:try_start_5e .. :try_end_6f} :catchall_41

    .line 111
    .line 112
    goto :goto_58

    .line 113
    :goto_70
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 114
    .line 115
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 116
    .line 117
    .line 118
    throw p1
.end method

.method public final getStorageInfo()Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto;
    .registers 7

    .line 1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    :try_start_4
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 6
    .line 7
    invoke-virtual {v2}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityStarts()V

    .line 8
    .line 9
    .line 10
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 11
    .line 12
    iget-object v3, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mUserHandle:Landroid/os/UserHandle;

    .line 13
    .line 14
    invoke-virtual {v2, v3}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->getOrCreateVmIcingInstanceAsync(Landroid/os/UserHandle;)Ljava/util/concurrent/Future;

    .line 15
    .line 16
    .line 17
    move-result-object v2

    .line 18
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 19
    .line 20
    check-cast v2, Ljava/util/concurrent/CompletableFuture;

    .line 21
    .line 22
    const-wide/16 v4, 0x5

    .line 23
    .line 24
    invoke-virtual {v2, v4, v5, v3}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    check-cast v2, Lcom/android/isolated_storage_service/IIcingSearchEngine;

    .line 29
    .line 30
    check-cast v2, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;

    .line 31
    .line 32
    invoke-virtual {v2}, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;->getStorageInfo()[B

    .line 33
    .line 34
    .line 35
    move-result-object v2
    :try_end_23
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_4 .. :try_end_23} :catch_44
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_23} :catch_44
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_4 .. :try_end_23} :catch_44
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_23} :catch_42
    .catchall {:try_start_4 .. :try_end_23} :catchall_40

    .line 36
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 37
    .line 38
    invoke-static {p0, v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;J)J

    .line 39
    .line 40
    .line 41
    move-result-wide v0

    .line 42
    long-to-int p0, v0

    .line 43
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    new-instance v1, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;

    .line 48
    .line 49
    const/4 v3, 0x6

    .line 50
    invoke-direct {v1, v3}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;-><init>(I)V

    .line 51
    .line 52
    .line 53
    iput p0, v1, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;->f$0:I

    .line 54
    .line 55
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 56
    .line 57
    .line 58
    invoke-static {v2, v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->getResponseProtoFromRawData([BLcom/android/server/appsearch/protobuf/GeneratedMessageLite;Ljava/util/function/Function;)Lcom/android/server/appsearch/protobuf/MessageLite;

    .line 59
    .line 60
    .line 61
    move-result-object p0

    .line 62
    check-cast p0, Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto;

    .line 63
    .line 64
    return-object p0

    .line 65
    :catchall_40
    move-exception v0

    .line 66
    goto :goto_7d

    .line 67
    :catch_42
    move-exception v0

    .line 68
    goto :goto_46

    .line 69
    :catch_44
    move-exception v0

    .line 70
    goto :goto_64

    .line 71
    :goto_46
    :try_start_46
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto$Builder;

    .line 72
    .line 73
    .line 74
    move-result-object v1

    .line 75
    invoke-virtual {p0, v0}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->remoteExceptionStatus(Landroid/os/RemoteException;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 76
    .line 77
    .line 78
    move-result-object v0

    .line 79
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 80
    .line 81
    .line 82
    iget-object v2, v1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 83
    .line 84
    check-cast v2, Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto;

    .line 85
    .line 86
    invoke-static {v2, v0}, Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 87
    .line 88
    .line 89
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 90
    .line 91
    .line 92
    move-result-object v0

    .line 93
    check-cast v0, Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto;
    :try_end_5e
    .catchall {:try_start_46 .. :try_end_5e} :catchall_40

    .line 94
    .line 95
    :goto_5e
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 96
    .line 97
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 98
    .line 99
    .line 100
    return-object v0

    .line 101
    :goto_64
    :try_start_64
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto$Builder;

    .line 102
    .line 103
    .line 104
    move-result-object v1

    .line 105
    invoke-virtual {p0, v0}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->futureGetFailureStatus(Ljava/lang/Exception;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 106
    .line 107
    .line 108
    move-result-object v0

    .line 109
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 110
    .line 111
    .line 112
    iget-object v2, v1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 113
    .line 114
    check-cast v2, Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto;

    .line 115
    .line 116
    invoke-static {v2, v0}, Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 117
    .line 118
    .line 119
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 120
    .line 121
    .line 122
    move-result-object v0

    .line 123
    check-cast v0, Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto;
    :try_end_7c
    .catchall {:try_start_64 .. :try_end_7c} :catchall_40

    .line 124
    .line 125
    goto :goto_5e

    .line 126
    :goto_7d
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 127
    .line 128
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 129
    .line 130
    .line 131
    throw v0
.end method

.method public final initialize()Lcom/android/server/appsearch/icing/proto/InitializeResultProto;
    .registers 7

    .line 1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    :try_start_4
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 6
    .line 7
    invoke-virtual {v2}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityStarts()V

    .line 8
    .line 9
    .line 10
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 11
    .line 12
    iget-object v3, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mUserHandle:Landroid/os/UserHandle;

    .line 13
    .line 14
    invoke-virtual {v2, v3}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->getOrCreateVmIcingInstanceAsync(Landroid/os/UserHandle;)Ljava/util/concurrent/Future;

    .line 15
    .line 16
    .line 17
    move-result-object v2

    .line 18
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 19
    .line 20
    check-cast v2, Ljava/util/concurrent/CompletableFuture;

    .line 21
    .line 22
    const-wide/16 v4, 0x5

    .line 23
    .line 24
    invoke-virtual {v2, v4, v5, v3}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    check-cast v2, Lcom/android/isolated_storage_service/IIcingSearchEngine;

    .line 29
    .line 30
    iget-object v3, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mOptions:Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 31
    .line 32
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->toByteArray()[B

    .line 33
    .line 34
    .line 35
    move-result-object v3

    .line 36
    check-cast v2, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;

    .line 37
    .line 38
    invoke-virtual {v2, v3}, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;->initialize([B)[B

    .line 39
    .line 40
    .line 41
    move-result-object v2
    :try_end_29
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_4 .. :try_end_29} :catch_4b
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_29} :catch_4b
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_4 .. :try_end_29} :catch_4b
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_29} :catch_49
    .catchall {:try_start_4 .. :try_end_29} :catchall_47

    .line 42
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 43
    .line 44
    invoke-static {p0, v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;J)J

    .line 45
    .line 46
    .line 47
    move-result-wide v0

    .line 48
    long-to-int p0, v0

    .line 49
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/InitializeResultProto;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/InitializeResultProto;

    .line 50
    .line 51
    .line 52
    move-result-object v0

    .line 53
    new-instance v1, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;

    .line 54
    .line 55
    const/16 v3, 0x10

    .line 56
    .line 57
    invoke-direct {v1, v3}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;-><init>(I)V

    .line 58
    .line 59
    .line 60
    iput p0, v1, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;->f$0:I

    .line 61
    .line 62
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 63
    .line 64
    .line 65
    invoke-static {v2, v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->getResponseProtoFromRawData([BLcom/android/server/appsearch/protobuf/GeneratedMessageLite;Ljava/util/function/Function;)Lcom/android/server/appsearch/protobuf/MessageLite;

    .line 66
    .line 67
    .line 68
    move-result-object p0

    .line 69
    check-cast p0, Lcom/android/server/appsearch/icing/proto/InitializeResultProto;

    .line 70
    .line 71
    return-object p0

    .line 72
    :catchall_47
    move-exception v0

    .line 73
    goto :goto_84

    .line 74
    :catch_49
    move-exception v0

    .line 75
    goto :goto_4d

    .line 76
    :catch_4b
    move-exception v0

    .line 77
    goto :goto_6b

    .line 78
    :goto_4d
    :try_start_4d
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/InitializeResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/InitializeResultProto$Builder;

    .line 79
    .line 80
    .line 81
    move-result-object v1

    .line 82
    invoke-virtual {p0, v0}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->remoteExceptionStatus(Landroid/os/RemoteException;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 83
    .line 84
    .line 85
    move-result-object v0

    .line 86
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 87
    .line 88
    .line 89
    iget-object v2, v1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 90
    .line 91
    check-cast v2, Lcom/android/server/appsearch/icing/proto/InitializeResultProto;

    .line 92
    .line 93
    invoke-static {v2, v0}, Lcom/android/server/appsearch/icing/proto/InitializeResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/InitializeResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 94
    .line 95
    .line 96
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 97
    .line 98
    .line 99
    move-result-object v0

    .line 100
    check-cast v0, Lcom/android/server/appsearch/icing/proto/InitializeResultProto;
    :try_end_65
    .catchall {:try_start_4d .. :try_end_65} :catchall_47

    .line 101
    .line 102
    :goto_65
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 103
    .line 104
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 105
    .line 106
    .line 107
    return-object v0

    .line 108
    :goto_6b
    :try_start_6b
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/InitializeResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/InitializeResultProto$Builder;

    .line 109
    .line 110
    .line 111
    move-result-object v1

    .line 112
    invoke-virtual {p0, v0}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->futureGetFailureStatus(Ljava/lang/Exception;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 113
    .line 114
    .line 115
    move-result-object v0

    .line 116
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 117
    .line 118
    .line 119
    iget-object v2, v1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 120
    .line 121
    check-cast v2, Lcom/android/server/appsearch/icing/proto/InitializeResultProto;

    .line 122
    .line 123
    invoke-static {v2, v0}, Lcom/android/server/appsearch/icing/proto/InitializeResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/InitializeResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 124
    .line 125
    .line 126
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 127
    .line 128
    .line 129
    move-result-object v0

    .line 130
    check-cast v0, Lcom/android/server/appsearch/icing/proto/InitializeResultProto;
    :try_end_83
    .catchall {:try_start_6b .. :try_end_83} :catchall_47

    .line 131
    .line 132
    goto :goto_65

    .line 133
    :goto_84
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 134
    .line 135
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 136
    .line 137
    .line 138
    throw v0
.end method

.method public final invalidateNextPageToken(J)V
    .registers 8

    .line 1
    const-string v0, "IcingSearchEngine"

    .line 2
    .line 3
    :try_start_2
    iget-object v1, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 4
    .line 5
    invoke-virtual {v1}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityStarts()V

    .line 6
    .line 7
    .line 8
    iget-object v1, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 9
    .line 10
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mUserHandle:Landroid/os/UserHandle;

    .line 11
    .line 12
    invoke-virtual {v1, v2}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->getOrCreateVmIcingInstanceAsync(Landroid/os/UserHandle;)Ljava/util/concurrent/Future;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 17
    .line 18
    check-cast v1, Ljava/util/concurrent/CompletableFuture;

    .line 19
    .line 20
    const-wide/16 v3, 0x5

    .line 21
    .line 22
    invoke-virtual {v1, v3, v4, v2}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    check-cast v1, Lcom/android/isolated_storage_service/IIcingSearchEngine;

    .line 27
    .line 28
    check-cast v1, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;

    .line 29
    .line 30
    invoke-virtual {v1, p1, p2}, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;->invalidateNextPageToken(J)V
    :try_end_20
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_2 .. :try_end_20} :catch_2a
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_20} :catch_2a
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_2 .. :try_end_20} :catch_2a
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_20} :catch_28
    .catchall {:try_start_2 .. :try_end_20} :catchall_26

    .line 31
    .line 32
    .line 33
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 34
    .line 35
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 36
    .line 37
    .line 38
    return-void

    .line 39
    :catchall_26
    move-exception p1

    .line 40
    goto :goto_3e

    .line 41
    :catch_28
    move-exception p1

    .line 42
    goto :goto_2c

    .line 43
    :catch_2a
    move-exception p1

    .line 44
    goto :goto_37

    .line 45
    :goto_2c
    :try_start_2c
    const-string p2, "failed to call invalidateNextPageToken"

    .line 46
    .line 47
    invoke-static {v0, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_31
    .catchall {:try_start_2c .. :try_end_31} :catchall_26

    .line 48
    .line 49
    .line 50
    :goto_31
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 51
    .line 52
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 53
    .line 54
    .line 55
    goto :goto_3d

    .line 56
    :goto_37
    :try_start_37
    const-string p2, "failed to get VM icing instance"

    .line 57
    .line 58
    invoke-static {v0, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3c
    .catchall {:try_start_37 .. :try_end_3c} :catchall_26

    .line 59
    .line 60
    .line 61
    goto :goto_31

    .line 62
    :goto_3d
    return-void

    .line 63
    :goto_3e
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 64
    .line 65
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 66
    .line 67
    .line 68
    throw p1
.end method

.method public final logFreeMemoryInfo(Ljava/lang/OutOfMemoryError;)V
    .registers 12

    .line 1
    const-string v0, "IcingSearchEngine"

    .line 2
    .line 3
    const-wide/16 v1, -0x1

    .line 4
    .line 5
    :try_start_4
    invoke-static {}, Lcom/android/server/appsearch/util/MemInfoReader;->getFreeSizeKb()J

    .line 6
    .line 7
    .line 8
    move-result-wide v3
    :try_end_8
    .catch Ljava/lang/Error; {:try_start_4 .. :try_end_8} :catch_10
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_8} :catch_9

    .line 9
    goto :goto_17

    .line 10
    :catch_9
    move-exception v3

    .line 11
    const-string v4, "Unable to get device free memory size from /proc/meminfo"

    .line 12
    .line 13
    invoke-static {v0, v4, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 14
    .line 15
    .line 16
    goto :goto_16

    .line 17
    :catch_10
    move-exception v3

    .line 18
    const-string v4, "Unable to get device free memory size from /proc/meminfo due to error"

    .line 19
    .line 20
    invoke-static {v0, v4, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 21
    .line 22
    .line 23
    :goto_16
    move-wide v3, v1

    .line 24
    :goto_17
    :try_start_17
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    .line 25
    .line 26
    .line 27
    move-result-object v5

    .line 28
    invoke-virtual {v5}, Ljava/lang/Runtime;->freeMemory()J

    .line 29
    .line 30
    .line 31
    move-result-wide v5

    .line 32
    const-wide/16 v7, 0x400

    .line 33
    .line 34
    div-long/2addr v5, v7
    :try_end_22
    .catch Ljava/lang/Error; {:try_start_17 .. :try_end_22} :catch_23

    .line 35
    goto :goto_2a

    .line 36
    :catch_23
    move-exception v5

    .line 37
    const-string v6, "Unable to get jvm free memory size due to error"

    .line 38
    .line 39
    invoke-static {v0, v6, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 40
    .line 41
    .line 42
    move-wide v5, v1

    .line 43
    :goto_2a
    :try_start_2a
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 44
    .line 45
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->getVmIsolatedStorageServiceAsync()Ljava/util/concurrent/Future;

    .line 46
    .line 47
    .line 48
    move-result-object p0

    .line 49
    sget-object v7, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 50
    .line 51
    check-cast p0, Ljava/util/concurrent/CompletableFuture;

    .line 52
    .line 53
    const-wide/16 v8, 0x5

    .line 54
    .line 55
    invoke-virtual {p0, v8, v9, v7}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    .line 56
    .line 57
    .line 58
    move-result-object p0

    .line 59
    check-cast p0, Lcom/android/isolated_storage_service/IIsolatedStorageService;

    .line 60
    .line 61
    check-cast p0, Lcom/android/isolated_storage_service/IIsolatedStorageService$Stub$Proxy;

    .line 62
    .line 63
    invoke-virtual {p0}, Lcom/android/isolated_storage_service/IIsolatedStorageService$Stub$Proxy;->getAvailableMemory()J

    .line 64
    .line 65
    .line 66
    move-result-wide v1
    :try_end_42
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_2a .. :try_end_42} :catch_49
    .catch Ljava/lang/InterruptedException; {:try_start_2a .. :try_end_42} :catch_49
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_2a .. :try_end_42} :catch_49
    .catch Landroid/os/RemoteException; {:try_start_2a .. :try_end_42} :catch_47
    .catch Ljava/lang/OutOfMemoryError; {:try_start_2a .. :try_end_42} :catch_45
    .catch Ljava/lang/Error; {:try_start_2a .. :try_end_42} :catch_43

    .line 67
    goto :goto_62

    .line 68
    :catch_43
    move-exception p0

    .line 69
    goto :goto_4b

    .line 70
    :catch_45
    move-exception p0

    .line 71
    goto :goto_51

    .line 72
    :catch_47
    move-exception p0

    .line 73
    goto :goto_57

    .line 74
    :catch_49
    move-exception p0

    .line 75
    goto :goto_5d

    .line 76
    :goto_4b
    const-string v7, "Unable to get vm isolated storage free memory size due to error"

    .line 77
    .line 78
    invoke-static {v0, v7, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 79
    .line 80
    .line 81
    goto :goto_62

    .line 82
    :goto_51
    const-string v7, "Unable to get vm isolated storage free memory size due to OOM error"

    .line 83
    .line 84
    invoke-static {v0, v7, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 85
    .line 86
    .line 87
    goto :goto_62

    .line 88
    :goto_57
    const-string v7, "Unable to get vm isolated storage free memory size"

    .line 89
    .line 90
    invoke-static {v0, v7, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 91
    .line 92
    .line 93
    goto :goto_62

    .line 94
    :goto_5d
    const-string v7, "Unable to get vm isolated storage service"

    .line 95
    .line 96
    invoke-static {v0, v7, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 97
    .line 98
    .line 99
    :goto_62
    new-instance p0, Ljava/lang/StringBuilder;

    .line 100
    .line 101
    const-string v7, "Android device free memory (from /proc/meminfo): "

    .line 102
    .line 103
    invoke-direct {p0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 104
    .line 105
    .line 106
    invoke-virtual {p0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 107
    .line 108
    .line 109
    const-string v3, " KB, Android JVM free memory (from Runtime): "

    .line 110
    .line 111
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 112
    .line 113
    .line 114
    invoke-virtual {p0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 115
    .line 116
    .line 117
    const-string v3, " KB, VM isolated storage free memory: "

    .line 118
    .line 119
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 120
    .line 121
    .line 122
    invoke-virtual {p0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 123
    .line 124
    .line 125
    const-string v1, " KB."

    .line 126
    .line 127
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 128
    .line 129
    .line 130
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 131
    .line 132
    .line 133
    move-result-object p0

    .line 134
    invoke-static {v0, p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 135
    .line 136
    .line 137
    return-void
.end method

.method public final openReadBlob(Lcom/android/server/appsearch/icing/proto/PropertyProto$BlobHandleProto;)Lcom/android/server/appsearch/icing/proto/BlobProto;
    .registers 8

    .line 1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    :try_start_4
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 6
    .line 7
    invoke-virtual {v2}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityStarts()V

    .line 8
    .line 9
    .line 10
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 11
    .line 12
    iget-object v3, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mUserHandle:Landroid/os/UserHandle;

    .line 13
    .line 14
    invoke-virtual {v2, v3}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->getOrCreateVmIcingInstanceAsync(Landroid/os/UserHandle;)Ljava/util/concurrent/Future;

    .line 15
    .line 16
    .line 17
    move-result-object v2

    .line 18
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 19
    .line 20
    check-cast v2, Ljava/util/concurrent/CompletableFuture;

    .line 21
    .line 22
    const-wide/16 v4, 0x5

    .line 23
    .line 24
    invoke-virtual {v2, v4, v5, v3}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    check-cast v2, Lcom/android/isolated_storage_service/IIcingSearchEngine;

    .line 29
    .line 30
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->toByteArray()[B

    .line 31
    .line 32
    .line 33
    move-result-object p1

    .line 34
    check-cast v2, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;

    .line 35
    .line 36
    invoke-virtual {v2, p1}, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;->openReadBlob([B)[B

    .line 37
    .line 38
    .line 39
    move-result-object p1
    :try_end_27
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_4 .. :try_end_27} :catch_49
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_27} :catch_49
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_4 .. :try_end_27} :catch_49
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_27} :catch_47
    .catchall {:try_start_4 .. :try_end_27} :catchall_45

    .line 40
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 41
    .line 42
    invoke-static {p0, v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;J)J

    .line 43
    .line 44
    .line 45
    move-result-wide v0

    .line 46
    long-to-int p0, v0

    .line 47
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/BlobProto;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/BlobProto;

    .line 48
    .line 49
    .line 50
    move-result-object v0

    .line 51
    new-instance v1, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;

    .line 52
    .line 53
    const/16 v2, 0x17

    .line 54
    .line 55
    invoke-direct {v1, v2}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;-><init>(I)V

    .line 56
    .line 57
    .line 58
    iput p0, v1, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;->f$0:I

    .line 59
    .line 60
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 61
    .line 62
    .line 63
    invoke-static {p1, v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->getResponseProtoFromRawData([BLcom/android/server/appsearch/protobuf/GeneratedMessageLite;Ljava/util/function/Function;)Lcom/android/server/appsearch/protobuf/MessageLite;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    check-cast p0, Lcom/android/server/appsearch/icing/proto/BlobProto;

    .line 68
    .line 69
    return-object p0

    .line 70
    :catchall_45
    move-exception p1

    .line 71
    goto :goto_74

    .line 72
    :catch_47
    move-exception p1

    .line 73
    goto :goto_4b

    .line 74
    :catch_49
    move-exception p1

    .line 75
    goto :goto_62

    .line 76
    :goto_4b
    :try_start_4b
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/BlobProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;

    .line 77
    .line 78
    .line 79
    move-result-object v0

    .line 80
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->remoteExceptionStatus(Landroid/os/RemoteException;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 81
    .line 82
    .line 83
    move-result-object p1

    .line 84
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;->setStatus$3(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 85
    .line 86
    .line 87
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 88
    .line 89
    .line 90
    move-result-object p1

    .line 91
    check-cast p1, Lcom/android/server/appsearch/icing/proto/BlobProto;
    :try_end_5c
    .catchall {:try_start_4b .. :try_end_5c} :catchall_45

    .line 92
    .line 93
    :goto_5c
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 94
    .line 95
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 96
    .line 97
    .line 98
    return-object p1

    .line 99
    :goto_62
    :try_start_62
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/BlobProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;

    .line 100
    .line 101
    .line 102
    move-result-object v0

    .line 103
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->futureGetFailureStatus(Ljava/lang/Exception;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 104
    .line 105
    .line 106
    move-result-object p1

    .line 107
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;->setStatus$3(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 108
    .line 109
    .line 110
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 111
    .line 112
    .line 113
    move-result-object p1

    .line 114
    check-cast p1, Lcom/android/server/appsearch/icing/proto/BlobProto;
    :try_end_73
    .catchall {:try_start_62 .. :try_end_73} :catchall_45

    .line 115
    .line 116
    goto :goto_5c

    .line 117
    :goto_74
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 118
    .line 119
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 120
    .line 121
    .line 122
    throw p1
.end method

.method public final openWriteBlob(Lcom/android/server/appsearch/icing/proto/PropertyProto$BlobHandleProto;)Lcom/android/server/appsearch/icing/proto/BlobProto;
    .registers 8

    .line 1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    :try_start_4
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 6
    .line 7
    invoke-virtual {v2}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityStarts()V

    .line 8
    .line 9
    .line 10
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 11
    .line 12
    iget-object v3, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mUserHandle:Landroid/os/UserHandle;

    .line 13
    .line 14
    invoke-virtual {v2, v3}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->getOrCreateVmIcingInstanceAsync(Landroid/os/UserHandle;)Ljava/util/concurrent/Future;

    .line 15
    .line 16
    .line 17
    move-result-object v2

    .line 18
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 19
    .line 20
    check-cast v2, Ljava/util/concurrent/CompletableFuture;

    .line 21
    .line 22
    const-wide/16 v4, 0x5

    .line 23
    .line 24
    invoke-virtual {v2, v4, v5, v3}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    check-cast v2, Lcom/android/isolated_storage_service/IIcingSearchEngine;

    .line 29
    .line 30
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->toByteArray()[B

    .line 31
    .line 32
    .line 33
    move-result-object p1

    .line 34
    check-cast v2, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;

    .line 35
    .line 36
    invoke-virtual {v2, p1}, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;->openWriteBlob([B)[B

    .line 37
    .line 38
    .line 39
    move-result-object p1
    :try_end_27
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_4 .. :try_end_27} :catch_49
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_27} :catch_49
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_4 .. :try_end_27} :catch_49
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_27} :catch_47
    .catchall {:try_start_4 .. :try_end_27} :catchall_45

    .line 40
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 41
    .line 42
    invoke-static {p0, v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;J)J

    .line 43
    .line 44
    .line 45
    move-result-wide v0

    .line 46
    long-to-int p0, v0

    .line 47
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/BlobProto;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/BlobProto;

    .line 48
    .line 49
    .line 50
    move-result-object v0

    .line 51
    new-instance v1, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;

    .line 52
    .line 53
    const/16 v2, 0xf

    .line 54
    .line 55
    invoke-direct {v1, v2}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;-><init>(I)V

    .line 56
    .line 57
    .line 58
    iput p0, v1, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;->f$0:I

    .line 59
    .line 60
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 61
    .line 62
    .line 63
    invoke-static {p1, v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->getResponseProtoFromRawData([BLcom/android/server/appsearch/protobuf/GeneratedMessageLite;Ljava/util/function/Function;)Lcom/android/server/appsearch/protobuf/MessageLite;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    check-cast p0, Lcom/android/server/appsearch/icing/proto/BlobProto;

    .line 68
    .line 69
    return-object p0

    .line 70
    :catchall_45
    move-exception p1

    .line 71
    goto :goto_74

    .line 72
    :catch_47
    move-exception p1

    .line 73
    goto :goto_4b

    .line 74
    :catch_49
    move-exception p1

    .line 75
    goto :goto_62

    .line 76
    :goto_4b
    :try_start_4b
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/BlobProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;

    .line 77
    .line 78
    .line 79
    move-result-object v0

    .line 80
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->remoteExceptionStatus(Landroid/os/RemoteException;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 81
    .line 82
    .line 83
    move-result-object p1

    .line 84
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;->setStatus$3(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 85
    .line 86
    .line 87
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 88
    .line 89
    .line 90
    move-result-object p1

    .line 91
    check-cast p1, Lcom/android/server/appsearch/icing/proto/BlobProto;
    :try_end_5c
    .catchall {:try_start_4b .. :try_end_5c} :catchall_45

    .line 92
    .line 93
    :goto_5c
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 94
    .line 95
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 96
    .line 97
    .line 98
    return-object p1

    .line 99
    :goto_62
    :try_start_62
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/BlobProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;

    .line 100
    .line 101
    .line 102
    move-result-object v0

    .line 103
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->futureGetFailureStatus(Ljava/lang/Exception;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 104
    .line 105
    .line 106
    move-result-object p1

    .line 107
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;->setStatus$3(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 108
    .line 109
    .line 110
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 111
    .line 112
    .line 113
    move-result-object p1

    .line 114
    check-cast p1, Lcom/android/server/appsearch/icing/proto/BlobProto;
    :try_end_73
    .catchall {:try_start_62 .. :try_end_73} :catchall_45

    .line 115
    .line 116
    goto :goto_5c

    .line 117
    :goto_74
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 118
    .line 119
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 120
    .line 121
    .line 122
    throw p1
.end method

.method public final optimize()Lcom/android/server/appsearch/icing/proto/OptimizeResultProto;
    .registers 7

    .line 1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    :try_start_4
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 6
    .line 7
    invoke-virtual {v2}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityStarts()V

    .line 8
    .line 9
    .line 10
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 11
    .line 12
    iget-object v3, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mUserHandle:Landroid/os/UserHandle;

    .line 13
    .line 14
    invoke-virtual {v2, v3}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->getOrCreateVmIcingInstanceAsync(Landroid/os/UserHandle;)Ljava/util/concurrent/Future;

    .line 15
    .line 16
    .line 17
    move-result-object v2

    .line 18
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 19
    .line 20
    check-cast v2, Ljava/util/concurrent/CompletableFuture;

    .line 21
    .line 22
    const-wide/16 v4, 0x5

    .line 23
    .line 24
    invoke-virtual {v2, v4, v5, v3}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    check-cast v2, Lcom/android/isolated_storage_service/IIcingSearchEngine;

    .line 29
    .line 30
    check-cast v2, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;

    .line 31
    .line 32
    invoke-virtual {v2}, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;->optimize()[B

    .line 33
    .line 34
    .line 35
    move-result-object v2
    :try_end_23
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_4 .. :try_end_23} :catch_44
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_23} :catch_44
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_4 .. :try_end_23} :catch_44
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_23} :catch_42
    .catchall {:try_start_4 .. :try_end_23} :catchall_40

    .line 36
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 37
    .line 38
    invoke-static {p0, v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;J)J

    .line 39
    .line 40
    .line 41
    move-result-wide v0

    .line 42
    long-to-int p0, v0

    .line 43
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/OptimizeResultProto;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/OptimizeResultProto;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    new-instance v1, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;

    .line 48
    .line 49
    const/4 v3, 0x2

    .line 50
    invoke-direct {v1, v3}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;-><init>(I)V

    .line 51
    .line 52
    .line 53
    iput p0, v1, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;->f$0:I

    .line 54
    .line 55
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 56
    .line 57
    .line 58
    invoke-static {v2, v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->getResponseProtoFromRawData([BLcom/android/server/appsearch/protobuf/GeneratedMessageLite;Ljava/util/function/Function;)Lcom/android/server/appsearch/protobuf/MessageLite;

    .line 59
    .line 60
    .line 61
    move-result-object p0

    .line 62
    check-cast p0, Lcom/android/server/appsearch/icing/proto/OptimizeResultProto;

    .line 63
    .line 64
    return-object p0

    .line 65
    :catchall_40
    move-exception v0

    .line 66
    goto :goto_7d

    .line 67
    :catch_42
    move-exception v0

    .line 68
    goto :goto_46

    .line 69
    :catch_44
    move-exception v0

    .line 70
    goto :goto_64

    .line 71
    :goto_46
    :try_start_46
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/OptimizeResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/OptimizeResultProto$Builder;

    .line 72
    .line 73
    .line 74
    move-result-object v1

    .line 75
    invoke-virtual {p0, v0}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->remoteExceptionStatus(Landroid/os/RemoteException;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 76
    .line 77
    .line 78
    move-result-object v0

    .line 79
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 80
    .line 81
    .line 82
    iget-object v2, v1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 83
    .line 84
    check-cast v2, Lcom/android/server/appsearch/icing/proto/OptimizeResultProto;

    .line 85
    .line 86
    invoke-static {v2, v0}, Lcom/android/server/appsearch/icing/proto/OptimizeResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/OptimizeResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 87
    .line 88
    .line 89
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 90
    .line 91
    .line 92
    move-result-object v0

    .line 93
    check-cast v0, Lcom/android/server/appsearch/icing/proto/OptimizeResultProto;
    :try_end_5e
    .catchall {:try_start_46 .. :try_end_5e} :catchall_40

    .line 94
    .line 95
    :goto_5e
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 96
    .line 97
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 98
    .line 99
    .line 100
    return-object v0

    .line 101
    :goto_64
    :try_start_64
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/OptimizeResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/OptimizeResultProto$Builder;

    .line 102
    .line 103
    .line 104
    move-result-object v1

    .line 105
    invoke-virtual {p0, v0}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->futureGetFailureStatus(Ljava/lang/Exception;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 106
    .line 107
    .line 108
    move-result-object v0

    .line 109
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 110
    .line 111
    .line 112
    iget-object v2, v1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 113
    .line 114
    check-cast v2, Lcom/android/server/appsearch/icing/proto/OptimizeResultProto;

    .line 115
    .line 116
    invoke-static {v2, v0}, Lcom/android/server/appsearch/icing/proto/OptimizeResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/OptimizeResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 117
    .line 118
    .line 119
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 120
    .line 121
    .line 122
    move-result-object v0

    .line 123
    check-cast v0, Lcom/android/server/appsearch/icing/proto/OptimizeResultProto;
    :try_end_7c
    .catchall {:try_start_64 .. :try_end_7c} :catchall_40

    .line 124
    .line 125
    goto :goto_5e

    .line 126
    :goto_7d
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 127
    .line 128
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 129
    .line 130
    .line 131
    throw v0
.end method

.method public final persistToDisk(Lcom/android/server/appsearch/icing/proto/PersistType$Code;)Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto;
    .registers 8

    .line 1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    :try_start_4
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 6
    .line 7
    invoke-virtual {v2}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityStarts()V

    .line 8
    .line 9
    .line 10
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 11
    .line 12
    iget-object v3, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mUserHandle:Landroid/os/UserHandle;

    .line 13
    .line 14
    invoke-virtual {v2, v3}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->getOrCreateVmIcingInstanceAsync(Landroid/os/UserHandle;)Ljava/util/concurrent/Future;

    .line 15
    .line 16
    .line 17
    move-result-object v2

    .line 18
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 19
    .line 20
    check-cast v2, Ljava/util/concurrent/CompletableFuture;

    .line 21
    .line 22
    const-wide/16 v4, 0x5

    .line 23
    .line 24
    invoke-virtual {v2, v4, v5, v3}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    check-cast v2, Lcom/android/isolated_storage_service/IIcingSearchEngine;

    .line 29
    .line 30
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/PersistType$Code;->getNumber()I

    .line 31
    .line 32
    .line 33
    move-result p1

    .line 34
    check-cast v2, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;

    .line 35
    .line 36
    invoke-virtual {v2, p1}, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;->persistToDisk(I)[B

    .line 37
    .line 38
    .line 39
    move-result-object p1
    :try_end_27
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_4 .. :try_end_27} :catch_49
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_27} :catch_49
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_4 .. :try_end_27} :catch_49
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_27} :catch_47
    .catchall {:try_start_4 .. :try_end_27} :catchall_45

    .line 40
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 41
    .line 42
    invoke-static {p0, v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;J)J

    .line 43
    .line 44
    .line 45
    move-result-wide v0

    .line 46
    long-to-int p0, v0

    .line 47
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto;

    .line 48
    .line 49
    .line 50
    move-result-object v0

    .line 51
    new-instance v1, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;

    .line 52
    .line 53
    const/16 v2, 0x19

    .line 54
    .line 55
    invoke-direct {v1, v2}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;-><init>(I)V

    .line 56
    .line 57
    .line 58
    iput p0, v1, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;->f$0:I

    .line 59
    .line 60
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 61
    .line 62
    .line 63
    invoke-static {p1, v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->getResponseProtoFromRawData([BLcom/android/server/appsearch/protobuf/GeneratedMessageLite;Ljava/util/function/Function;)Lcom/android/server/appsearch/protobuf/MessageLite;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    check-cast p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto;

    .line 68
    .line 69
    return-object p0

    .line 70
    :catchall_45
    move-exception p1

    .line 71
    goto :goto_82

    .line 72
    :catch_47
    move-exception p1

    .line 73
    goto :goto_4b

    .line 74
    :catch_49
    move-exception p1

    .line 75
    goto :goto_69

    .line 76
    :goto_4b
    :try_start_4b
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto$Builder;

    .line 77
    .line 78
    .line 79
    move-result-object v0

    .line 80
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->remoteExceptionStatus(Landroid/os/RemoteException;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 81
    .line 82
    .line 83
    move-result-object p1

    .line 84
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 85
    .line 86
    .line 87
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 88
    .line 89
    check-cast v1, Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto;

    .line 90
    .line 91
    invoke-static {v1, p1}, Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 92
    .line 93
    .line 94
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 95
    .line 96
    .line 97
    move-result-object p1

    .line 98
    check-cast p1, Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto;
    :try_end_63
    .catchall {:try_start_4b .. :try_end_63} :catchall_45

    .line 99
    .line 100
    :goto_63
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 101
    .line 102
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 103
    .line 104
    .line 105
    return-object p1

    .line 106
    :goto_69
    :try_start_69
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto$Builder;

    .line 107
    .line 108
    .line 109
    move-result-object v0

    .line 110
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->futureGetFailureStatus(Ljava/lang/Exception;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 111
    .line 112
    .line 113
    move-result-object p1

    .line 114
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 115
    .line 116
    .line 117
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 118
    .line 119
    check-cast v1, Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto;

    .line 120
    .line 121
    invoke-static {v1, p1}, Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 122
    .line 123
    .line 124
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 125
    .line 126
    .line 127
    move-result-object p1

    .line 128
    check-cast p1, Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto;
    :try_end_81
    .catchall {:try_start_69 .. :try_end_81} :catchall_45

    .line 129
    .line 130
    goto :goto_63

    .line 131
    :goto_82
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 132
    .line 133
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 134
    .line 135
    .line 136
    throw p1
.end method

.method public final put(Lcom/android/server/appsearch/icing/proto/DocumentProto;)Lcom/android/server/appsearch/icing/proto/PutResultProto;
    .registers 9

    .line 1
    const-string v0, "Got out of memory in put. Request length: "

    .line 2
    .line 3
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->toByteArray()[B

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 8
    .line 9
    .line 10
    move-result-wide v1

    .line 11
    :try_start_a
    iget-object v3, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 12
    .line 13
    invoke-virtual {v3}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityStarts()V

    .line 14
    .line 15
    .line 16
    iget-object v3, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 17
    .line 18
    iget-object v4, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mUserHandle:Landroid/os/UserHandle;

    .line 19
    .line 20
    invoke-virtual {v3, v4}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->getOrCreateVmIcingInstanceAsync(Landroid/os/UserHandle;)Ljava/util/concurrent/Future;

    .line 21
    .line 22
    .line 23
    move-result-object v3

    .line 24
    sget-object v4, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 25
    .line 26
    check-cast v3, Ljava/util/concurrent/CompletableFuture;

    .line 27
    .line 28
    const-wide/16 v5, 0x5

    .line 29
    .line 30
    invoke-virtual {v3, v5, v6, v4}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    move-result-object v3

    .line 34
    check-cast v3, Lcom/android/isolated_storage_service/IIcingSearchEngine;

    .line 35
    .line 36
    check-cast v3, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;

    .line 37
    .line 38
    invoke-virtual {v3, p1}, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;->put([B)[B

    .line 39
    .line 40
    .line 41
    move-result-object p1
    :try_end_29
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_a .. :try_end_29} :catch_4d
    .catch Ljava/lang/InterruptedException; {:try_start_a .. :try_end_29} :catch_4d
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_a .. :try_end_29} :catch_4d
    .catch Ljava/lang/OutOfMemoryError; {:try_start_a .. :try_end_29} :catch_4b
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_29} :catch_49
    .catchall {:try_start_a .. :try_end_29} :catchall_47

    .line 42
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 43
    .line 44
    invoke-static {p0, v1, v2}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;J)J

    .line 45
    .line 46
    .line 47
    move-result-wide v0

    .line 48
    long-to-int p0, v0

    .line 49
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/PutResultProto;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/PutResultProto;

    .line 50
    .line 51
    .line 52
    move-result-object v0

    .line 53
    new-instance v1, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;

    .line 54
    .line 55
    const/16 v2, 0x14

    .line 56
    .line 57
    invoke-direct {v1, v2}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;-><init>(I)V

    .line 58
    .line 59
    .line 60
    iput p0, v1, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;->f$0:I

    .line 61
    .line 62
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 63
    .line 64
    .line 65
    invoke-static {p1, v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->getResponseProtoFromRawData([BLcom/android/server/appsearch/protobuf/GeneratedMessageLite;Ljava/util/function/Function;)Lcom/android/server/appsearch/protobuf/MessageLite;

    .line 66
    .line 67
    .line 68
    move-result-object p0

    .line 69
    check-cast p0, Lcom/android/server/appsearch/icing/proto/PutResultProto;

    .line 70
    .line 71
    return-object p0

    .line 72
    :catchall_47
    move-exception p1

    .line 73
    goto :goto_b4

    .line 74
    :catch_49
    move-exception p1

    .line 75
    goto :goto_4f

    .line 76
    :catch_4b
    move-exception v1

    .line 77
    goto :goto_6d

    .line 78
    :catch_4d
    move-exception p1

    .line 79
    goto :goto_9b

    .line 80
    :goto_4f
    :try_start_4f
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/PutResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/PutResultProto$Builder;

    .line 81
    .line 82
    .line 83
    move-result-object v0

    .line 84
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->remoteExceptionStatus(Landroid/os/RemoteException;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 85
    .line 86
    .line 87
    move-result-object p1

    .line 88
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 89
    .line 90
    .line 91
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 92
    .line 93
    check-cast v1, Lcom/android/server/appsearch/icing/proto/PutResultProto;

    .line 94
    .line 95
    invoke-static {v1, p1}, Lcom/android/server/appsearch/icing/proto/PutResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/PutResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 96
    .line 97
    .line 98
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 99
    .line 100
    .line 101
    move-result-object p1

    .line 102
    check-cast p1, Lcom/android/server/appsearch/icing/proto/PutResultProto;
    :try_end_67
    .catchall {:try_start_4f .. :try_end_67} :catchall_47

    .line 103
    .line 104
    :goto_67
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 105
    .line 106
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 107
    .line 108
    .line 109
    return-object p1

    .line 110
    :goto_6d
    :try_start_6d
    const-string v2, "IcingSearchEngine"

    .line 111
    .line 112
    new-instance v3, Ljava/lang/StringBuilder;

    .line 113
    .line 114
    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 115
    .line 116
    .line 117
    array-length p1, p1

    .line 118
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 119
    .line 120
    .line 121
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 122
    .line 123
    .line 124
    move-result-object p1

    .line 125
    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 126
    .line 127
    .line 128
    invoke-virtual {p0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->logFreeMemoryInfo(Ljava/lang/OutOfMemoryError;)V

    .line 129
    .line 130
    .line 131
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/PutResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/PutResultProto$Builder;

    .line 132
    .line 133
    .line 134
    move-result-object p1

    .line 135
    invoke-static {v1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->oomExceptionStatus(Ljava/lang/OutOfMemoryError;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 136
    .line 137
    .line 138
    move-result-object v0

    .line 139
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 140
    .line 141
    .line 142
    iget-object v1, p1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 143
    .line 144
    check-cast v1, Lcom/android/server/appsearch/icing/proto/PutResultProto;

    .line 145
    .line 146
    invoke-static {v1, v0}, Lcom/android/server/appsearch/icing/proto/PutResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/PutResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 147
    .line 148
    .line 149
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 150
    .line 151
    .line 152
    move-result-object p1

    .line 153
    check-cast p1, Lcom/android/server/appsearch/icing/proto/PutResultProto;

    .line 154
    .line 155
    goto :goto_67

    .line 156
    :goto_9b
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/PutResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/PutResultProto$Builder;

    .line 157
    .line 158
    .line 159
    move-result-object v0

    .line 160
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->futureGetFailureStatus(Ljava/lang/Exception;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 161
    .line 162
    .line 163
    move-result-object p1

    .line 164
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 165
    .line 166
    .line 167
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 168
    .line 169
    check-cast v1, Lcom/android/server/appsearch/icing/proto/PutResultProto;

    .line 170
    .line 171
    invoke-static {v1, p1}, Lcom/android/server/appsearch/icing/proto/PutResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/PutResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 172
    .line 173
    .line 174
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 175
    .line 176
    .line 177
    move-result-object p1

    .line 178
    check-cast p1, Lcom/android/server/appsearch/icing/proto/PutResultProto;
    :try_end_b3
    .catchall {:try_start_6d .. :try_end_b3} :catchall_47

    .line 179
    .line 180
    goto :goto_67

    .line 181
    :goto_b4
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 182
    .line 183
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 184
    .line 185
    .line 186
    throw p1
.end method

.method public final putBlobInfos(Lcom/android/server/appsearch/icing/proto/BlobProto;)Lcom/android/server/appsearch/icing/proto/BlobProto;
    .registers 16

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityStarts()V

    .line 4
    .line 5
    .line 6
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 7
    .line 8
    .line 9
    move-result-wide v0

    .line 10
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 11
    .line 12
    iget-object v3, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mUserHandle:Landroid/os/UserHandle;

    .line 13
    .line 14
    invoke-virtual {v2, v3}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->getOrCreateVmIcingInstanceAsync(Landroid/os/UserHandle;)Ljava/util/concurrent/Future;

    .line 15
    .line 16
    .line 17
    move-result-object v2

    .line 18
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 19
    .line 20
    check-cast v2, Ljava/util/concurrent/CompletableFuture;

    .line 21
    .line 22
    const-wide/16 v4, 0x5

    .line 23
    .line 24
    invoke-virtual {v2, v4, v5, v3}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    check-cast v2, Lcom/android/isolated_storage_service/IIcingSearchEngine;

    .line 29
    .line 30
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 31
    .line 32
    .line 33
    move-result-wide v3

    .line 34
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->getSerializedSize()I

    .line 35
    .line 36
    .line 37
    move-result v5

    .line 38
    const/high16 v6, 0x80000

    .line 39
    .line 40
    if-gt v5, v6, :cond_3e

    .line 41
    .line 42
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->toByteArray()[B

    .line 43
    .line 44
    .line 45
    move-result-object p1

    .line 46
    check-cast v2, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;

    .line 47
    .line 48
    invoke-virtual {v2, p1}, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;->putBlobInfos([B)[B

    .line 49
    .line 50
    .line 51
    move-result-object p1

    .line 52
    goto/16 :goto_f6

    .line 53
    .line 54
    :catchall_35
    move-exception p1

    .line 55
    goto/16 :goto_13d

    .line 56
    .line 57
    :catch_38
    move-exception p1

    .line 58
    goto/16 :goto_114

    .line 59
    .line 60
    :catch_3b
    move-exception p1

    .line 61
    goto/16 :goto_12b

    .line 62
    .line 63
    :cond_3e
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/BlobProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;

    .line 64
    .line 65
    .line 66
    move-result-object v5

    .line 67
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/BlobProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 68
    .line 69
    .line 70
    move-result-object v7

    .line 71
    invoke-virtual {v5, v7}, Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;->setStatus$3(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 72
    .line 73
    .line 74
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/BlobProto;->getFileDescriptor()I

    .line 75
    .line 76
    .line 77
    move-result v7

    .line 78
    invoke-virtual {v5}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 79
    .line 80
    .line 81
    iget-object v8, v5, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 82
    .line 83
    check-cast v8, Lcom/android/server/appsearch/icing/proto/BlobProto;

    .line 84
    .line 85
    invoke-static {v8, v7}, Lcom/android/server/appsearch/icing/proto/BlobProto;->-$$Nest$msetFileDescriptor(Lcom/android/server/appsearch/icing/proto/BlobProto;I)V

    .line 86
    .line 87
    .line 88
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/BlobProto;->getFileName()Ljava/lang/String;

    .line 89
    .line 90
    .line 91
    move-result-object v7

    .line 92
    invoke-virtual {v5}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 93
    .line 94
    .line 95
    iget-object v8, v5, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 96
    .line 97
    check-cast v8, Lcom/android/server/appsearch/icing/proto/BlobProto;

    .line 98
    .line 99
    invoke-static {v8, v7}, Lcom/android/server/appsearch/icing/proto/BlobProto;->-$$Nest$msetFileName(Lcom/android/server/appsearch/icing/proto/BlobProto;Ljava/lang/String;)V

    .line 100
    .line 101
    .line 102
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/BlobProto;->getGetVmLatencyMs()I

    .line 103
    .line 104
    .line 105
    move-result v7

    .line 106
    invoke-virtual {v5, v7}, Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;->setGetVmLatencyMs$1(I)V

    .line 107
    .line 108
    .line 109
    invoke-virtual {v5}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 110
    .line 111
    .line 112
    move-result-object v7

    .line 113
    check-cast v7, Lcom/android/server/appsearch/icing/proto/BlobProto;

    .line 114
    .line 115
    invoke-virtual {v7}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->getSerializedSize()I

    .line 116
    .line 117
    .line 118
    move-result v7

    .line 119
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/BlobProto;->getBlobInfoProtosList()Ljava/util/List;

    .line 120
    .line 121
    .line 122
    move-result-object v8

    .line 123
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 124
    .line 125
    .line 126
    move-result-object v8

    .line 127
    const/4 v9, 0x0

    .line 128
    move v10, v7

    .line 129
    :goto_80
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    .line 130
    .line 131
    .line 132
    move-result v11

    .line 133
    if-eqz v11, :cond_de

    .line 134
    .line 135
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 136
    .line 137
    .line 138
    move-result-object v11

    .line 139
    check-cast v11, Lcom/android/server/appsearch/icing/proto/BlobInfoProto;

    .line 140
    .line 141
    invoke-virtual {v11}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->getSerializedSize()I

    .line 142
    .line 143
    .line 144
    move-result v12

    .line 145
    add-int/2addr v10, v12

    .line 146
    if-le v10, v6, :cond_da

    .line 147
    .line 148
    invoke-virtual {v5}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 149
    .line 150
    .line 151
    move-result-object v5

    .line 152
    check-cast v5, Lcom/android/server/appsearch/icing/proto/BlobProto;

    .line 153
    .line 154
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/BlobProto;->getBlobInfoProtosCount()I

    .line 155
    .line 156
    .line 157
    move-result v10

    .line 158
    if-lez v10, :cond_aa

    .line 159
    .line 160
    invoke-virtual {v5}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->toByteArray()[B

    .line 161
    .line 162
    .line 163
    move-result-object v5

    .line 164
    move-object v9, v2

    .line 165
    check-cast v9, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;

    .line 166
    .line 167
    invoke-virtual {v9, v5}, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;->putBlobInfos([B)[B

    .line 168
    .line 169
    .line 170
    move-result-object v9

    .line 171
    :cond_aa
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/BlobProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;

    .line 172
    .line 173
    .line 174
    move-result-object v5

    .line 175
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/BlobProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 176
    .line 177
    .line 178
    move-result-object v10

    .line 179
    invoke-virtual {v5, v10}, Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;->setStatus$3(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 180
    .line 181
    .line 182
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/BlobProto;->getFileDescriptor()I

    .line 183
    .line 184
    .line 185
    move-result v10

    .line 186
    invoke-virtual {v5}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 187
    .line 188
    .line 189
    iget-object v13, v5, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 190
    .line 191
    check-cast v13, Lcom/android/server/appsearch/icing/proto/BlobProto;

    .line 192
    .line 193
    invoke-static {v13, v10}, Lcom/android/server/appsearch/icing/proto/BlobProto;->-$$Nest$msetFileDescriptor(Lcom/android/server/appsearch/icing/proto/BlobProto;I)V

    .line 194
    .line 195
    .line 196
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/BlobProto;->getFileName()Ljava/lang/String;

    .line 197
    .line 198
    .line 199
    move-result-object v10

    .line 200
    invoke-virtual {v5}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 201
    .line 202
    .line 203
    iget-object v13, v5, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 204
    .line 205
    check-cast v13, Lcom/android/server/appsearch/icing/proto/BlobProto;

    .line 206
    .line 207
    invoke-static {v13, v10}, Lcom/android/server/appsearch/icing/proto/BlobProto;->-$$Nest$msetFileName(Lcom/android/server/appsearch/icing/proto/BlobProto;Ljava/lang/String;)V

    .line 208
    .line 209
    .line 210
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/BlobProto;->getGetVmLatencyMs()I

    .line 211
    .line 212
    .line 213
    move-result v10

    .line 214
    invoke-virtual {v5, v10}, Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;->setGetVmLatencyMs$1(I)V

    .line 215
    .line 216
    .line 217
    add-int/2addr v12, v7

    .line 218
    move v10, v12

    .line 219
    :cond_da
    invoke-virtual {v5, v11}, Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;->addBlobInfoProtos(Lcom/android/server/appsearch/icing/proto/BlobInfoProto;)V

    .line 220
    .line 221
    .line 222
    goto :goto_80

    .line 223
    :cond_de
    invoke-virtual {v5}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 224
    .line 225
    .line 226
    move-result-object p1

    .line 227
    check-cast p1, Lcom/android/server/appsearch/icing/proto/BlobProto;

    .line 228
    .line 229
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/BlobProto;->getBlobInfoProtosCount()I

    .line 230
    .line 231
    .line 232
    move-result v5

    .line 233
    if-lez v5, :cond_f5

    .line 234
    .line 235
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->toByteArray()[B

    .line 236
    .line 237
    .line 238
    move-result-object p1

    .line 239
    check-cast v2, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;

    .line 240
    .line 241
    invoke-virtual {v2, p1}, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;->putBlobInfos([B)[B

    .line 242
    .line 243
    .line 244
    move-result-object p1
    :try_end_f4
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_f4} :catch_3b
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_f4} :catch_3b
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_0 .. :try_end_f4} :catch_3b
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_f4} :catch_38
    .catchall {:try_start_0 .. :try_end_f4} :catchall_35

    .line 245
    goto :goto_f6

    .line 246
    :cond_f5
    move-object p1, v9

    .line 247
    :goto_f6
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 248
    .line 249
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 250
    .line 251
    .line 252
    sub-long/2addr v3, v0

    .line 253
    long-to-int p0, v3

    .line 254
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/BlobProto;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/BlobProto;

    .line 255
    .line 256
    .line 257
    move-result-object v0

    .line 258
    new-instance v1, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;

    .line 259
    .line 260
    const/16 v2, 0x12

    .line 261
    .line 262
    invoke-direct {v1, v2}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;-><init>(I)V

    .line 263
    .line 264
    .line 265
    iput p0, v1, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;->f$0:I

    .line 266
    .line 267
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 268
    .line 269
    .line 270
    invoke-static {p1, v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->getResponseProtoFromRawData([BLcom/android/server/appsearch/protobuf/GeneratedMessageLite;Ljava/util/function/Function;)Lcom/android/server/appsearch/protobuf/MessageLite;

    .line 271
    .line 272
    .line 273
    move-result-object p0

    .line 274
    check-cast p0, Lcom/android/server/appsearch/icing/proto/BlobProto;

    .line 275
    .line 276
    return-object p0

    .line 277
    :goto_114
    :try_start_114
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/BlobProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;

    .line 278
    .line 279
    .line 280
    move-result-object v0

    .line 281
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->remoteExceptionStatus(Landroid/os/RemoteException;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 282
    .line 283
    .line 284
    move-result-object p1

    .line 285
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;->setStatus$3(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 286
    .line 287
    .line 288
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 289
    .line 290
    .line 291
    move-result-object p1

    .line 292
    check-cast p1, Lcom/android/server/appsearch/icing/proto/BlobProto;
    :try_end_125
    .catchall {:try_start_114 .. :try_end_125} :catchall_35

    .line 293
    .line 294
    :goto_125
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 295
    .line 296
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 297
    .line 298
    .line 299
    return-object p1

    .line 300
    :goto_12b
    :try_start_12b
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/BlobProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;

    .line 301
    .line 302
    .line 303
    move-result-object v0

    .line 304
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->futureGetFailureStatus(Ljava/lang/Exception;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 305
    .line 306
    .line 307
    move-result-object p1

    .line 308
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;->setStatus$3(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 309
    .line 310
    .line 311
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 312
    .line 313
    .line 314
    move-result-object p1

    .line 315
    check-cast p1, Lcom/android/server/appsearch/icing/proto/BlobProto;
    :try_end_13c
    .catchall {:try_start_12b .. :try_end_13c} :catchall_35

    .line 316
    .line 317
    goto :goto_125

    .line 318
    :goto_13d
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 319
    .line 320
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 321
    .line 322
    .line 323
    throw p1
.end method

.method public final remoteExceptionStatus(Landroid/os/RemoteException;)Lcom/android/server/appsearch/icing/proto/StatusProto;
    .registers 3

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 2
    .line 3
    iget-boolean p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mIsReconnecting:Z

    .line 4
    .line 5
    const-string v0, "IcingSearchEngine"

    .line 6
    .line 7
    if-eqz p0, :cond_14

    .line 8
    .line 9
    instance-of p0, p1, Landroid/os/DeadObjectException;

    .line 10
    .line 11
    if-eqz p0, :cond_14

    .line 12
    .line 13
    const-string p0, "Reconnecting to isolated storage service"

    .line 14
    .line 15
    invoke-static {v0, p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 16
    .line 17
    .line 18
    const-string p0, "reconnecting to isolated storage service, please wait and retry"

    .line 19
    .line 20
    goto :goto_2b

    .line 21
    :cond_14
    const-string p0, "Failed to call isolated storage service via binder"

    .line 22
    .line 23
    invoke-static {v0, p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 24
    .line 25
    .line 26
    new-instance p0, Ljava/lang/StringBuilder;

    .line 27
    .line 28
    const-string v0, "failed to call isolated storage service via binder: "

    .line 29
    .line 30
    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 31
    .line 32
    .line 33
    invoke-virtual {p1}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object p1

    .line 37
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 38
    .line 39
    .line 40
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    :goto_2b
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;

    .line 45
    .line 46
    .line 47
    move-result-object p1

    .line 48
    sget-object v0, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->UNAVAILABLE:Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 49
    .line 50
    invoke-virtual {p1, v0}, Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;->setCode$1(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 51
    .line 52
    .line 53
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 54
    .line 55
    .line 56
    iget-object v0, p1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 57
    .line 58
    check-cast v0, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 59
    .line 60
    invoke-static {v0, p0}, Lcom/android/server/appsearch/icing/proto/StatusProto;->-$$Nest$msetMessage(Lcom/android/server/appsearch/icing/proto/StatusProto;Ljava/lang/String;)V

    .line 61
    .line 62
    .line 63
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    check-cast p0, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 68
    .line 69
    return-object p0
.end method

.method public final removeBlob(Lcom/android/server/appsearch/icing/proto/PropertyProto$BlobHandleProto;)Lcom/android/server/appsearch/icing/proto/BlobProto;
    .registers 8

    .line 1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    :try_start_4
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 6
    .line 7
    invoke-virtual {v2}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityStarts()V

    .line 8
    .line 9
    .line 10
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 11
    .line 12
    iget-object v3, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mUserHandle:Landroid/os/UserHandle;

    .line 13
    .line 14
    invoke-virtual {v2, v3}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->getOrCreateVmIcingInstanceAsync(Landroid/os/UserHandle;)Ljava/util/concurrent/Future;

    .line 15
    .line 16
    .line 17
    move-result-object v2

    .line 18
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 19
    .line 20
    check-cast v2, Ljava/util/concurrent/CompletableFuture;

    .line 21
    .line 22
    const-wide/16 v4, 0x5

    .line 23
    .line 24
    invoke-virtual {v2, v4, v5, v3}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    check-cast v2, Lcom/android/isolated_storage_service/IIcingSearchEngine;

    .line 29
    .line 30
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->toByteArray()[B

    .line 31
    .line 32
    .line 33
    move-result-object p1

    .line 34
    check-cast v2, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;

    .line 35
    .line 36
    invoke-virtual {v2, p1}, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;->removeBlob([B)[B

    .line 37
    .line 38
    .line 39
    move-result-object p1
    :try_end_27
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_4 .. :try_end_27} :catch_48
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_27} :catch_48
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_4 .. :try_end_27} :catch_48
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_27} :catch_46
    .catchall {:try_start_4 .. :try_end_27} :catchall_44

    .line 40
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 41
    .line 42
    invoke-static {p0, v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;J)J

    .line 43
    .line 44
    .line 45
    move-result-wide v0

    .line 46
    long-to-int p0, v0

    .line 47
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/BlobProto;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/BlobProto;

    .line 48
    .line 49
    .line 50
    move-result-object v0

    .line 51
    new-instance v1, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;

    .line 52
    .line 53
    const/4 v2, 0x5

    .line 54
    invoke-direct {v1, v2}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;-><init>(I)V

    .line 55
    .line 56
    .line 57
    iput p0, v1, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;->f$0:I

    .line 58
    .line 59
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 60
    .line 61
    .line 62
    invoke-static {p1, v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->getResponseProtoFromRawData([BLcom/android/server/appsearch/protobuf/GeneratedMessageLite;Ljava/util/function/Function;)Lcom/android/server/appsearch/protobuf/MessageLite;

    .line 63
    .line 64
    .line 65
    move-result-object p0

    .line 66
    check-cast p0, Lcom/android/server/appsearch/icing/proto/BlobProto;

    .line 67
    .line 68
    return-object p0

    .line 69
    :catchall_44
    move-exception p1

    .line 70
    goto :goto_73

    .line 71
    :catch_46
    move-exception p1

    .line 72
    goto :goto_4a

    .line 73
    :catch_48
    move-exception p1

    .line 74
    goto :goto_61

    .line 75
    :goto_4a
    :try_start_4a
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/BlobProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;

    .line 76
    .line 77
    .line 78
    move-result-object v0

    .line 79
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->remoteExceptionStatus(Landroid/os/RemoteException;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 80
    .line 81
    .line 82
    move-result-object p1

    .line 83
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;->setStatus$3(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 84
    .line 85
    .line 86
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 87
    .line 88
    .line 89
    move-result-object p1

    .line 90
    check-cast p1, Lcom/android/server/appsearch/icing/proto/BlobProto;
    :try_end_5b
    .catchall {:try_start_4a .. :try_end_5b} :catchall_44

    .line 91
    .line 92
    :goto_5b
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 93
    .line 94
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 95
    .line 96
    .line 97
    return-object p1

    .line 98
    :goto_61
    :try_start_61
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/BlobProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;

    .line 99
    .line 100
    .line 101
    move-result-object v0

    .line 102
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->futureGetFailureStatus(Ljava/lang/Exception;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 103
    .line 104
    .line 105
    move-result-object p1

    .line 106
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;->setStatus$3(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 107
    .line 108
    .line 109
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 110
    .line 111
    .line 112
    move-result-object p1

    .line 113
    check-cast p1, Lcom/android/server/appsearch/icing/proto/BlobProto;
    :try_end_72
    .catchall {:try_start_61 .. :try_end_72} :catchall_44

    .line 114
    .line 115
    goto :goto_5b

    .line 116
    :goto_73
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 117
    .line 118
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 119
    .line 120
    .line 121
    throw p1
.end method

.method public final reportUsage(Lcom/android/server/appsearch/icing/proto/UsageReport;)Lcom/android/server/appsearch/icing/proto/ReportUsageResultProto;
    .registers 8

    .line 1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    :try_start_4
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 6
    .line 7
    invoke-virtual {v2}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityStarts()V

    .line 8
    .line 9
    .line 10
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 11
    .line 12
    iget-object v3, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mUserHandle:Landroid/os/UserHandle;

    .line 13
    .line 14
    invoke-virtual {v2, v3}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->getOrCreateVmIcingInstanceAsync(Landroid/os/UserHandle;)Ljava/util/concurrent/Future;

    .line 15
    .line 16
    .line 17
    move-result-object v2

    .line 18
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 19
    .line 20
    check-cast v2, Ljava/util/concurrent/CompletableFuture;

    .line 21
    .line 22
    const-wide/16 v4, 0x5

    .line 23
    .line 24
    invoke-virtual {v2, v4, v5, v3}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    check-cast v2, Lcom/android/isolated_storage_service/IIcingSearchEngine;

    .line 29
    .line 30
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->toByteArray()[B

    .line 31
    .line 32
    .line 33
    move-result-object p1

    .line 34
    check-cast v2, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;

    .line 35
    .line 36
    invoke-virtual {v2, p1}, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;->reportUsage([B)[B

    .line 37
    .line 38
    .line 39
    move-result-object p1
    :try_end_27
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_4 .. :try_end_27} :catch_48
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_27} :catch_48
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_4 .. :try_end_27} :catch_48
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_27} :catch_46
    .catchall {:try_start_4 .. :try_end_27} :catchall_44

    .line 40
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 41
    .line 42
    invoke-static {p0, v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;J)J

    .line 43
    .line 44
    .line 45
    move-result-wide v0

    .line 46
    long-to-int p0, v0

    .line 47
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/ReportUsageResultProto;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/ReportUsageResultProto;

    .line 48
    .line 49
    .line 50
    move-result-object v0

    .line 51
    new-instance v1, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;

    .line 52
    .line 53
    const/4 v2, 0x3

    .line 54
    invoke-direct {v1, v2}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;-><init>(I)V

    .line 55
    .line 56
    .line 57
    iput p0, v1, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;->f$0:I

    .line 58
    .line 59
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 60
    .line 61
    .line 62
    invoke-static {p1, v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->getResponseProtoFromRawData([BLcom/android/server/appsearch/protobuf/GeneratedMessageLite;Ljava/util/function/Function;)Lcom/android/server/appsearch/protobuf/MessageLite;

    .line 63
    .line 64
    .line 65
    move-result-object p0

    .line 66
    check-cast p0, Lcom/android/server/appsearch/icing/proto/ReportUsageResultProto;

    .line 67
    .line 68
    return-object p0

    .line 69
    :catchall_44
    move-exception p1

    .line 70
    goto :goto_81

    .line 71
    :catch_46
    move-exception p1

    .line 72
    goto :goto_4a

    .line 73
    :catch_48
    move-exception p1

    .line 74
    goto :goto_68

    .line 75
    :goto_4a
    :try_start_4a
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/ReportUsageResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/ReportUsageResultProto$Builder;

    .line 76
    .line 77
    .line 78
    move-result-object v0

    .line 79
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->remoteExceptionStatus(Landroid/os/RemoteException;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 80
    .line 81
    .line 82
    move-result-object p1

    .line 83
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 84
    .line 85
    .line 86
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 87
    .line 88
    check-cast v1, Lcom/android/server/appsearch/icing/proto/ReportUsageResultProto;

    .line 89
    .line 90
    invoke-static {v1, p1}, Lcom/android/server/appsearch/icing/proto/ReportUsageResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/ReportUsageResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 91
    .line 92
    .line 93
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 94
    .line 95
    .line 96
    move-result-object p1

    .line 97
    check-cast p1, Lcom/android/server/appsearch/icing/proto/ReportUsageResultProto;
    :try_end_62
    .catchall {:try_start_4a .. :try_end_62} :catchall_44

    .line 98
    .line 99
    :goto_62
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 100
    .line 101
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 102
    .line 103
    .line 104
    return-object p1

    .line 105
    :goto_68
    :try_start_68
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/ReportUsageResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/ReportUsageResultProto$Builder;

    .line 106
    .line 107
    .line 108
    move-result-object v0

    .line 109
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->futureGetFailureStatus(Ljava/lang/Exception;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 110
    .line 111
    .line 112
    move-result-object p1

    .line 113
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 114
    .line 115
    .line 116
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 117
    .line 118
    check-cast v1, Lcom/android/server/appsearch/icing/proto/ReportUsageResultProto;

    .line 119
    .line 120
    invoke-static {v1, p1}, Lcom/android/server/appsearch/icing/proto/ReportUsageResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/ReportUsageResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 121
    .line 122
    .line 123
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 124
    .line 125
    .line 126
    move-result-object p1

    .line 127
    check-cast p1, Lcom/android/server/appsearch/icing/proto/ReportUsageResultProto;
    :try_end_80
    .catchall {:try_start_68 .. :try_end_80} :catchall_44

    .line 128
    .line 129
    goto :goto_62

    .line 130
    :goto_81
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 131
    .line 132
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 133
    .line 134
    .line 135
    throw p1
.end method

.method public final reset()Lcom/android/server/appsearch/icing/proto/ResetResultProto;
    .registers 7

    .line 1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    :try_start_4
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 6
    .line 7
    invoke-virtual {v2}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityStarts()V

    .line 8
    .line 9
    .line 10
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 11
    .line 12
    iget-object v3, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mUserHandle:Landroid/os/UserHandle;

    .line 13
    .line 14
    invoke-virtual {v2, v3}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->getOrCreateVmIcingInstanceAsync(Landroid/os/UserHandle;)Ljava/util/concurrent/Future;

    .line 15
    .line 16
    .line 17
    move-result-object v2

    .line 18
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 19
    .line 20
    check-cast v2, Ljava/util/concurrent/CompletableFuture;

    .line 21
    .line 22
    const-wide/16 v4, 0x5

    .line 23
    .line 24
    invoke-virtual {v2, v4, v5, v3}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    check-cast v2, Lcom/android/isolated_storage_service/IIcingSearchEngine;

    .line 29
    .line 30
    check-cast v2, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;

    .line 31
    .line 32
    invoke-virtual {v2}, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;->reset()[B

    .line 33
    .line 34
    .line 35
    move-result-object v2
    :try_end_23
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_4 .. :try_end_23} :catch_45
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_23} :catch_45
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_4 .. :try_end_23} :catch_45
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_23} :catch_43
    .catchall {:try_start_4 .. :try_end_23} :catchall_41

    .line 36
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 37
    .line 38
    invoke-static {p0, v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;J)J

    .line 39
    .line 40
    .line 41
    move-result-wide v0

    .line 42
    long-to-int p0, v0

    .line 43
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/ResetResultProto;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/ResetResultProto;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    new-instance v1, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;

    .line 48
    .line 49
    const/16 v3, 0x8

    .line 50
    .line 51
    invoke-direct {v1, v3}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;-><init>(I)V

    .line 52
    .line 53
    .line 54
    iput p0, v1, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;->f$0:I

    .line 55
    .line 56
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 57
    .line 58
    .line 59
    invoke-static {v2, v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->getResponseProtoFromRawData([BLcom/android/server/appsearch/protobuf/GeneratedMessageLite;Ljava/util/function/Function;)Lcom/android/server/appsearch/protobuf/MessageLite;

    .line 60
    .line 61
    .line 62
    move-result-object p0

    .line 63
    check-cast p0, Lcom/android/server/appsearch/icing/proto/ResetResultProto;

    .line 64
    .line 65
    return-object p0

    .line 66
    :catchall_41
    move-exception v0

    .line 67
    goto :goto_70

    .line 68
    :catch_43
    move-exception v0

    .line 69
    goto :goto_47

    .line 70
    :catch_45
    move-exception v0

    .line 71
    goto :goto_5e

    .line 72
    :goto_47
    :try_start_47
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/ResetResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/ResetResultProto$Builder;

    .line 73
    .line 74
    .line 75
    move-result-object v1

    .line 76
    invoke-virtual {p0, v0}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->remoteExceptionStatus(Landroid/os/RemoteException;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 77
    .line 78
    .line 79
    move-result-object v0

    .line 80
    invoke-virtual {v1, v0}, Lcom/android/server/appsearch/icing/proto/ResetResultProto$Builder;->setStatus$16(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 81
    .line 82
    .line 83
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 84
    .line 85
    .line 86
    move-result-object v0

    .line 87
    check-cast v0, Lcom/android/server/appsearch/icing/proto/ResetResultProto;
    :try_end_58
    .catchall {:try_start_47 .. :try_end_58} :catchall_41

    .line 88
    .line 89
    :goto_58
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 90
    .line 91
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 92
    .line 93
    .line 94
    return-object v0

    .line 95
    :goto_5e
    :try_start_5e
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/ResetResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/ResetResultProto$Builder;

    .line 96
    .line 97
    .line 98
    move-result-object v1

    .line 99
    invoke-virtual {p0, v0}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->futureGetFailureStatus(Ljava/lang/Exception;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 100
    .line 101
    .line 102
    move-result-object v0

    .line 103
    invoke-virtual {v1, v0}, Lcom/android/server/appsearch/icing/proto/ResetResultProto$Builder;->setStatus$16(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 104
    .line 105
    .line 106
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 107
    .line 108
    .line 109
    move-result-object v0

    .line 110
    check-cast v0, Lcom/android/server/appsearch/icing/proto/ResetResultProto;
    :try_end_6f
    .catchall {:try_start_5e .. :try_end_6f} :catchall_41

    .line 111
    .line 112
    goto :goto_58

    .line 113
    :goto_70
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 114
    .line 115
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 116
    .line 117
    .line 118
    throw v0
.end method

.method public final search(Lcom/android/server/appsearch/icing/proto/SearchSpecProto;Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;Lcom/android/server/appsearch/icing/proto/ResultSpecProto;)Lcom/android/server/appsearch/icing/proto/SearchResultProto;
    .registers 12

    .line 1
    const-string v0, "IcingSearchEngine"

    .line 2
    .line 3
    const-string v1, "Got out of memory in search with requested page size="

    .line 4
    .line 5
    const-string v2, "numTotalBytesPerPageThreshold was set incorrectly for ResultSpecProto: "

    .line 6
    .line 7
    :try_start_6
    iget-object v3, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 8
    .line 9
    invoke-virtual {v3}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityStarts()V

    .line 10
    .line 11
    .line 12
    invoke-virtual {p3}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->getNumTotalBytesPerPageThreshold()I

    .line 13
    .line 14
    .line 15
    move-result v3

    .line 16
    const/high16 v4, 0x80000

    .line 17
    .line 18
    if-le v3, v4, :cond_48

    .line 19
    .line 20
    new-instance v3, Ljava/lang/StringBuilder;

    .line 21
    .line 22
    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 23
    .line 24
    .line 25
    invoke-virtual {p3}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->getNumTotalBytesPerPageThreshold()I

    .line 26
    .line 27
    .line 28
    move-result v2

    .line 29
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 30
    .line 31
    .line 32
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object v2

    .line 36
    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 37
    .line 38
    .line 39
    invoke-virtual {p3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->toBuilder()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;

    .line 40
    .line 41
    .line 42
    move-result-object v2

    .line 43
    check-cast v2, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$Builder;

    .line 44
    .line 45
    invoke-virtual {v2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 46
    .line 47
    .line 48
    iget-object v3, v2, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 49
    .line 50
    check-cast v3, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;

    .line 51
    .line 52
    invoke-static {v3, v4}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->-$$Nest$msetNumTotalBytesPerPageThreshold(Lcom/android/server/appsearch/icing/proto/ResultSpecProto;I)V

    .line 53
    .line 54
    .line 55
    invoke-virtual {v2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 56
    .line 57
    .line 58
    move-result-object v2

    .line 59
    check-cast v2, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;

    .line 60
    .line 61
    move-object p3, v2

    .line 62
    goto :goto_48

    .line 63
    :catchall_3e
    move-exception p1

    .line 64
    goto/16 :goto_e1

    .line 65
    .line 66
    :catch_41
    move-exception p1

    .line 67
    goto :goto_90

    .line 68
    :catch_43
    move-exception p1

    .line 69
    goto :goto_a7

    .line 70
    :catch_45
    move-exception p1

    .line 71
    goto/16 :goto_cf

    .line 72
    .line 73
    :cond_48
    :goto_48
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 74
    .line 75
    .line 76
    move-result-wide v2

    .line 77
    iget-object v4, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 78
    .line 79
    iget-object v5, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mUserHandle:Landroid/os/UserHandle;

    .line 80
    .line 81
    invoke-virtual {v4, v5}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->getOrCreateVmIcingInstanceAsync(Landroid/os/UserHandle;)Ljava/util/concurrent/Future;

    .line 82
    .line 83
    .line 84
    move-result-object v4

    .line 85
    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 86
    .line 87
    check-cast v4, Ljava/util/concurrent/CompletableFuture;

    .line 88
    .line 89
    const-wide/16 v6, 0x5

    .line 90
    .line 91
    invoke-virtual {v4, v6, v7, v5}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    .line 92
    .line 93
    .line 94
    move-result-object v4

    .line 95
    check-cast v4, Lcom/android/isolated_storage_service/IIcingSearchEngine;

    .line 96
    .line 97
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->toByteArray()[B

    .line 98
    .line 99
    .line 100
    move-result-object p1

    .line 101
    invoke-virtual {p2}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->toByteArray()[B

    .line 102
    .line 103
    .line 104
    move-result-object p2

    .line 105
    invoke-virtual {p3}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->toByteArray()[B

    .line 106
    .line 107
    .line 108
    move-result-object v5

    .line 109
    check-cast v4, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;

    .line 110
    .line 111
    invoke-virtual {v4, p1, p2, v5}, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;->search([B[B[B)[B

    .line 112
    .line 113
    .line 114
    move-result-object p1
    :try_end_72
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_6 .. :try_end_72} :catch_45
    .catch Ljava/lang/InterruptedException; {:try_start_6 .. :try_end_72} :catch_45
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_6 .. :try_end_72} :catch_45
    .catch Ljava/lang/OutOfMemoryError; {:try_start_6 .. :try_end_72} :catch_43
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_72} :catch_41
    .catchall {:try_start_6 .. :try_end_72} :catchall_3e

    .line 115
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 116
    .line 117
    invoke-static {p0, v2, v3}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;J)J

    .line 118
    .line 119
    .line 120
    move-result-wide p2

    .line 121
    long-to-int p0, p2

    .line 122
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    .line 123
    .line 124
    .line 125
    move-result-object p2

    .line 126
    new-instance p3, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;

    .line 127
    .line 128
    const/16 v0, 0x13

    .line 129
    .line 130
    invoke-direct {p3, v0}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;-><init>(I)V

    .line 131
    .line 132
    .line 133
    iput p0, p3, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;->f$0:I

    .line 134
    .line 135
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 136
    .line 137
    .line 138
    invoke-static {p1, p2, p3}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->getResponseProtoFromRawData([BLcom/android/server/appsearch/protobuf/GeneratedMessageLite;Ljava/util/function/Function;)Lcom/android/server/appsearch/protobuf/MessageLite;

    .line 139
    .line 140
    .line 141
    move-result-object p0

    .line 142
    check-cast p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    .line 143
    .line 144
    return-object p0

    .line 145
    :goto_90
    :try_start_90
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/SearchResultProto$Builder;

    .line 146
    .line 147
    .line 148
    move-result-object p2

    .line 149
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->remoteExceptionStatus(Landroid/os/RemoteException;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 150
    .line 151
    .line 152
    move-result-object p1

    .line 153
    invoke-virtual {p2, p1}, Lcom/android/server/appsearch/icing/proto/SearchResultProto$Builder;->setStatus$17(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 154
    .line 155
    .line 156
    invoke-virtual {p2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 157
    .line 158
    .line 159
    move-result-object p1

    .line 160
    check-cast p1, Lcom/android/server/appsearch/icing/proto/SearchResultProto;
    :try_end_a1
    .catchall {:try_start_90 .. :try_end_a1} :catchall_3e

    .line 161
    .line 162
    :goto_a1
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 163
    .line 164
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 165
    .line 166
    .line 167
    return-object p1

    .line 168
    :goto_a7
    :try_start_a7
    new-instance p2, Ljava/lang/StringBuilder;

    .line 169
    .line 170
    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 171
    .line 172
    .line 173
    invoke-virtual {p3}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->getNumTotalBytesPerPageThreshold()I

    .line 174
    .line 175
    .line 176
    move-result p3

    .line 177
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 178
    .line 179
    .line 180
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 181
    .line 182
    .line 183
    move-result-object p2

    .line 184
    invoke-static {v0, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 185
    .line 186
    .line 187
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->logFreeMemoryInfo(Ljava/lang/OutOfMemoryError;)V

    .line 188
    .line 189
    .line 190
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/SearchResultProto$Builder;

    .line 191
    .line 192
    .line 193
    move-result-object p2

    .line 194
    invoke-static {p1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->oomExceptionStatus(Ljava/lang/OutOfMemoryError;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 195
    .line 196
    .line 197
    move-result-object p1

    .line 198
    invoke-virtual {p2, p1}, Lcom/android/server/appsearch/icing/proto/SearchResultProto$Builder;->setStatus$17(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 199
    .line 200
    .line 201
    invoke-virtual {p2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 202
    .line 203
    .line 204
    move-result-object p1

    .line 205
    check-cast p1, Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    .line 206
    .line 207
    goto :goto_a1

    .line 208
    :goto_cf
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/SearchResultProto$Builder;

    .line 209
    .line 210
    .line 211
    move-result-object p2

    .line 212
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->futureGetFailureStatus(Ljava/lang/Exception;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 213
    .line 214
    .line 215
    move-result-object p1

    .line 216
    invoke-virtual {p2, p1}, Lcom/android/server/appsearch/icing/proto/SearchResultProto$Builder;->setStatus$17(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 217
    .line 218
    .line 219
    invoke-virtual {p2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 220
    .line 221
    .line 222
    move-result-object p1

    .line 223
    check-cast p1, Lcom/android/server/appsearch/icing/proto/SearchResultProto;
    :try_end_e0
    .catchall {:try_start_a7 .. :try_end_e0} :catchall_3e

    .line 224
    .line 225
    goto :goto_a1

    .line 226
    :goto_e1
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 227
    .line 228
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 229
    .line 230
    .line 231
    throw p1
.end method

.method public final searchSuggestions(Lcom/android/server/appsearch/icing/proto/SuggestionSpecProto;)Lcom/android/server/appsearch/icing/proto/SuggestionResponse;
    .registers 8

    .line 1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    :try_start_4
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 6
    .line 7
    invoke-virtual {v2}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityStarts()V

    .line 8
    .line 9
    .line 10
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 11
    .line 12
    iget-object v3, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mUserHandle:Landroid/os/UserHandle;

    .line 13
    .line 14
    invoke-virtual {v2, v3}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->getOrCreateVmIcingInstanceAsync(Landroid/os/UserHandle;)Ljava/util/concurrent/Future;

    .line 15
    .line 16
    .line 17
    move-result-object v2

    .line 18
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 19
    .line 20
    check-cast v2, Ljava/util/concurrent/CompletableFuture;

    .line 21
    .line 22
    const-wide/16 v4, 0x5

    .line 23
    .line 24
    invoke-virtual {v2, v4, v5, v3}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    check-cast v2, Lcom/android/isolated_storage_service/IIcingSearchEngine;

    .line 29
    .line 30
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->toByteArray()[B

    .line 31
    .line 32
    .line 33
    move-result-object p1

    .line 34
    check-cast v2, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;

    .line 35
    .line 36
    invoke-virtual {v2, p1}, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;->searchSuggestions([B)[B

    .line 37
    .line 38
    .line 39
    move-result-object p1
    :try_end_27
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_4 .. :try_end_27} :catch_49
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_27} :catch_49
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_4 .. :try_end_27} :catch_49
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_27} :catch_47
    .catchall {:try_start_4 .. :try_end_27} :catchall_45

    .line 40
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 41
    .line 42
    invoke-static {p0, v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;J)J

    .line 43
    .line 44
    .line 45
    move-result-wide v0

    .line 46
    long-to-int p0, v0

    .line 47
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SuggestionResponse;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/SuggestionResponse;

    .line 48
    .line 49
    .line 50
    move-result-object v0

    .line 51
    new-instance v1, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;

    .line 52
    .line 53
    const/16 v2, 0x18

    .line 54
    .line 55
    invoke-direct {v1, v2}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;-><init>(I)V

    .line 56
    .line 57
    .line 58
    iput p0, v1, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;->f$0:I

    .line 59
    .line 60
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 61
    .line 62
    .line 63
    invoke-static {p1, v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->getResponseProtoFromRawData([BLcom/android/server/appsearch/protobuf/GeneratedMessageLite;Ljava/util/function/Function;)Lcom/android/server/appsearch/protobuf/MessageLite;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    check-cast p0, Lcom/android/server/appsearch/icing/proto/SuggestionResponse;

    .line 68
    .line 69
    return-object p0

    .line 70
    :catchall_45
    move-exception p1

    .line 71
    goto :goto_82

    .line 72
    :catch_47
    move-exception p1

    .line 73
    goto :goto_4b

    .line 74
    :catch_49
    move-exception p1

    .line 75
    goto :goto_69

    .line 76
    :goto_4b
    :try_start_4b
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SuggestionResponse;->newBuilder()Lcom/android/server/appsearch/icing/proto/SuggestionResponse$Builder;

    .line 77
    .line 78
    .line 79
    move-result-object v0

    .line 80
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->remoteExceptionStatus(Landroid/os/RemoteException;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 81
    .line 82
    .line 83
    move-result-object p1

    .line 84
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 85
    .line 86
    .line 87
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 88
    .line 89
    check-cast v1, Lcom/android/server/appsearch/icing/proto/SuggestionResponse;

    .line 90
    .line 91
    invoke-static {v1, p1}, Lcom/android/server/appsearch/icing/proto/SuggestionResponse;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/SuggestionResponse;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 92
    .line 93
    .line 94
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 95
    .line 96
    .line 97
    move-result-object p1

    .line 98
    check-cast p1, Lcom/android/server/appsearch/icing/proto/SuggestionResponse;
    :try_end_63
    .catchall {:try_start_4b .. :try_end_63} :catchall_45

    .line 99
    .line 100
    :goto_63
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 101
    .line 102
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 103
    .line 104
    .line 105
    return-object p1

    .line 106
    :goto_69
    :try_start_69
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SuggestionResponse;->newBuilder()Lcom/android/server/appsearch/icing/proto/SuggestionResponse$Builder;

    .line 107
    .line 108
    .line 109
    move-result-object v0

    .line 110
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->futureGetFailureStatus(Ljava/lang/Exception;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 111
    .line 112
    .line 113
    move-result-object p1

    .line 114
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 115
    .line 116
    .line 117
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 118
    .line 119
    check-cast v1, Lcom/android/server/appsearch/icing/proto/SuggestionResponse;

    .line 120
    .line 121
    invoke-static {v1, p1}, Lcom/android/server/appsearch/icing/proto/SuggestionResponse;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/SuggestionResponse;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 122
    .line 123
    .line 124
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 125
    .line 126
    .line 127
    move-result-object p1

    .line 128
    check-cast p1, Lcom/android/server/appsearch/icing/proto/SuggestionResponse;
    :try_end_81
    .catchall {:try_start_69 .. :try_end_81} :catchall_45

    .line 129
    .line 130
    goto :goto_63

    .line 131
    :goto_82
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 132
    .line 133
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 134
    .line 135
    .line 136
    throw p1
.end method

.method public final setSchema(Lcom/android/server/appsearch/icing/proto/SchemaProto;Z)Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;
    .registers 11

    .line 1
    const-string v0, "Got out of memory in set schema. Request length: "

    .line 2
    .line 3
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->toByteArray()[B

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 8
    .line 9
    .line 10
    move-result-wide v2

    .line 11
    :try_start_a
    iget-object v4, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 12
    .line 13
    invoke-virtual {v4}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityStarts()V

    .line 14
    .line 15
    .line 16
    iget-object v4, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 17
    .line 18
    iget-object v5, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mUserHandle:Landroid/os/UserHandle;

    .line 19
    .line 20
    invoke-virtual {v4, v5}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->getOrCreateVmIcingInstanceAsync(Landroid/os/UserHandle;)Ljava/util/concurrent/Future;

    .line 21
    .line 22
    .line 23
    move-result-object v4

    .line 24
    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 25
    .line 26
    check-cast v4, Ljava/util/concurrent/CompletableFuture;

    .line 27
    .line 28
    const-wide/16 v6, 0x5

    .line 29
    .line 30
    invoke-virtual {v4, v6, v7, v5}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    move-result-object v4

    .line 34
    check-cast v4, Lcom/android/isolated_storage_service/IIcingSearchEngine;

    .line 35
    .line 36
    check-cast v4, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;

    .line 37
    .line 38
    invoke-virtual {v4, v1, p2}, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;->setSchema([BZ)[B

    .line 39
    .line 40
    .line 41
    move-result-object p1
    :try_end_29
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_a .. :try_end_29} :catch_4c
    .catch Ljava/lang/InterruptedException; {:try_start_a .. :try_end_29} :catch_4c
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_a .. :try_end_29} :catch_4c
    .catch Ljava/lang/OutOfMemoryError; {:try_start_a .. :try_end_29} :catch_4a
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_29} :catch_48
    .catchall {:try_start_a .. :try_end_29} :catchall_46

    .line 42
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 43
    .line 44
    invoke-static {p0, v2, v3}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;J)J

    .line 45
    .line 46
    .line 47
    move-result-wide v0

    .line 48
    long-to-int p0, v0

    .line 49
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;

    .line 50
    .line 51
    .line 52
    move-result-object p2

    .line 53
    new-instance v0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;

    .line 54
    .line 55
    const/4 v1, 0x7

    .line 56
    invoke-direct {v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;-><init>(I)V

    .line 57
    .line 58
    .line 59
    iput p0, v0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;->f$0:I

    .line 60
    .line 61
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 62
    .line 63
    .line 64
    invoke-static {p1, p2, v0}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->getResponseProtoFromRawData([BLcom/android/server/appsearch/protobuf/GeneratedMessageLite;Ljava/util/function/Function;)Lcom/android/server/appsearch/protobuf/MessageLite;

    .line 65
    .line 66
    .line 67
    move-result-object p0

    .line 68
    check-cast p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;

    .line 69
    .line 70
    return-object p0

    .line 71
    :catchall_46
    move-exception p1

    .line 72
    goto :goto_aa

    .line 73
    :catch_48
    move-exception p1

    .line 74
    goto :goto_4e

    .line 75
    :catch_4a
    move-exception p2

    .line 76
    goto :goto_65

    .line 77
    :catch_4c
    move-exception p1

    .line 78
    goto :goto_98

    .line 79
    :goto_4e
    :try_start_4e
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto$Builder;

    .line 80
    .line 81
    .line 82
    move-result-object p2

    .line 83
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->remoteExceptionStatus(Landroid/os/RemoteException;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 84
    .line 85
    .line 86
    move-result-object p1

    .line 87
    invoke-virtual {p2, p1}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto$Builder;->setStatus$18(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 88
    .line 89
    .line 90
    invoke-virtual {p2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 91
    .line 92
    .line 93
    move-result-object p1

    .line 94
    check-cast p1, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;
    :try_end_5f
    .catchall {:try_start_4e .. :try_end_5f} :catchall_46

    .line 95
    .line 96
    :goto_5f
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 97
    .line 98
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 99
    .line 100
    .line 101
    return-object p1

    .line 102
    :goto_65
    :try_start_65
    const-string v2, "IcingSearchEngine"

    .line 103
    .line 104
    new-instance v3, Ljava/lang/StringBuilder;

    .line 105
    .line 106
    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 107
    .line 108
    .line 109
    array-length v0, v1

    .line 110
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 111
    .line 112
    .line 113
    const-string v0, ", number of schema types in request: "

    .line 114
    .line 115
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 116
    .line 117
    .line 118
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/SchemaProto;->getTypesCount()I

    .line 119
    .line 120
    .line 121
    move-result p1

    .line 122
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 123
    .line 124
    .line 125
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 126
    .line 127
    .line 128
    move-result-object p1

    .line 129
    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 130
    .line 131
    .line 132
    invoke-virtual {p0, p2}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->logFreeMemoryInfo(Ljava/lang/OutOfMemoryError;)V

    .line 133
    .line 134
    .line 135
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto$Builder;

    .line 136
    .line 137
    .line 138
    move-result-object p1

    .line 139
    invoke-static {p2}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->oomExceptionStatus(Ljava/lang/OutOfMemoryError;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 140
    .line 141
    .line 142
    move-result-object p2

    .line 143
    invoke-virtual {p1, p2}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto$Builder;->setStatus$18(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 144
    .line 145
    .line 146
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 147
    .line 148
    .line 149
    move-result-object p1

    .line 150
    check-cast p1, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;

    .line 151
    .line 152
    goto :goto_5f

    .line 153
    :goto_98
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto$Builder;

    .line 154
    .line 155
    .line 156
    move-result-object p2

    .line 157
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->futureGetFailureStatus(Ljava/lang/Exception;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 158
    .line 159
    .line 160
    move-result-object p1

    .line 161
    invoke-virtual {p2, p1}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto$Builder;->setStatus$18(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 162
    .line 163
    .line 164
    invoke-virtual {p2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 165
    .line 166
    .line 167
    move-result-object p1

    .line 168
    check-cast p1, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;
    :try_end_a9
    .catchall {:try_start_65 .. :try_end_a9} :catchall_46

    .line 169
    .line 170
    goto :goto_5f

    .line 171
    :goto_aa
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 172
    .line 173
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 174
    .line 175
    .line 176
    throw p1
.end method

.method public final setSchemaWithRequestProto(Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;)Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;
    .registers 10

    .line 1
    const-string v0, "Got out of memory in set schema. Request length: "

    .line 2
    .line 3
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->toByteArray()[B

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 8
    .line 9
    .line 10
    move-result-wide v2

    .line 11
    :try_start_a
    iget-object v4, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 12
    .line 13
    invoke-virtual {v4}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityStarts()V

    .line 14
    .line 15
    .line 16
    iget-object v4, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 17
    .line 18
    iget-object v5, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mUserHandle:Landroid/os/UserHandle;

    .line 19
    .line 20
    invoke-virtual {v4, v5}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->getOrCreateVmIcingInstanceAsync(Landroid/os/UserHandle;)Ljava/util/concurrent/Future;

    .line 21
    .line 22
    .line 23
    move-result-object v4

    .line 24
    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 25
    .line 26
    check-cast v4, Ljava/util/concurrent/CompletableFuture;

    .line 27
    .line 28
    const-wide/16 v6, 0x5

    .line 29
    .line 30
    invoke-virtual {v4, v6, v7, v5}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    move-result-object v4

    .line 34
    check-cast v4, Lcom/android/isolated_storage_service/IIcingSearchEngine;

    .line 35
    .line 36
    check-cast v4, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;

    .line 37
    .line 38
    invoke-virtual {v4, v1}, Lcom/android/isolated_storage_service/IIcingSearchEngine$Stub$Proxy;->setSchemaWithRequestProto([B)[B

    .line 39
    .line 40
    .line 41
    move-result-object p1
    :try_end_29
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_a .. :try_end_29} :catch_4d
    .catch Ljava/lang/InterruptedException; {:try_start_a .. :try_end_29} :catch_4d
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_a .. :try_end_29} :catch_4d
    .catch Ljava/lang/OutOfMemoryError; {:try_start_a .. :try_end_29} :catch_4b
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_29} :catch_49
    .catchall {:try_start_a .. :try_end_29} :catchall_47

    .line 42
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 43
    .line 44
    invoke-static {p0, v2, v3}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;J)J

    .line 45
    .line 46
    .line 47
    move-result-wide v0

    .line 48
    long-to-int p0, v0

    .line 49
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;

    .line 50
    .line 51
    .line 52
    move-result-object v0

    .line 53
    new-instance v1, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;

    .line 54
    .line 55
    const/16 v2, 0x16

    .line 56
    .line 57
    invoke-direct {v1, v2}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;-><init>(I)V

    .line 58
    .line 59
    .line 60
    iput p0, v1, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;->f$0:I

    .line 61
    .line 62
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 63
    .line 64
    .line 65
    invoke-static {p1, v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->getResponseProtoFromRawData([BLcom/android/server/appsearch/protobuf/GeneratedMessageLite;Ljava/util/function/Function;)Lcom/android/server/appsearch/protobuf/MessageLite;

    .line 66
    .line 67
    .line 68
    move-result-object p0

    .line 69
    check-cast p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;

    .line 70
    .line 71
    return-object p0

    .line 72
    :catchall_47
    move-exception p1

    .line 73
    goto :goto_ac

    .line 74
    :catch_49
    move-exception p1

    .line 75
    goto :goto_4f

    .line 76
    :catch_4b
    move-exception v2

    .line 77
    goto :goto_66

    .line 78
    :catch_4d
    move-exception p1

    .line 79
    goto :goto_9a

    .line 80
    :goto_4f
    :try_start_4f
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto$Builder;

    .line 81
    .line 82
    .line 83
    move-result-object v0

    .line 84
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->remoteExceptionStatus(Landroid/os/RemoteException;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 85
    .line 86
    .line 87
    move-result-object p1

    .line 88
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto$Builder;->setStatus$18(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 89
    .line 90
    .line 91
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 92
    .line 93
    .line 94
    move-result-object p1

    .line 95
    check-cast p1, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;
    :try_end_60
    .catchall {:try_start_4f .. :try_end_60} :catchall_47

    .line 96
    .line 97
    :goto_60
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 98
    .line 99
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 100
    .line 101
    .line 102
    return-object p1

    .line 103
    :goto_66
    :try_start_66
    const-string v3, "IcingSearchEngine"

    .line 104
    .line 105
    new-instance v4, Ljava/lang/StringBuilder;

    .line 106
    .line 107
    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 108
    .line 109
    .line 110
    array-length v0, v1

    .line 111
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 112
    .line 113
    .line 114
    const-string v0, ", number of schema types in request: "

    .line 115
    .line 116
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 117
    .line 118
    .line 119
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;->getSchema()Lcom/android/server/appsearch/icing/proto/SchemaProto;

    .line 120
    .line 121
    .line 122
    move-result-object p1

    .line 123
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/SchemaProto;->getTypesCount()I

    .line 124
    .line 125
    .line 126
    move-result p1

    .line 127
    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 128
    .line 129
    .line 130
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 131
    .line 132
    .line 133
    move-result-object p1

    .line 134
    invoke-static {v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 135
    .line 136
    .line 137
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto$Builder;

    .line 138
    .line 139
    .line 140
    move-result-object p1

    .line 141
    invoke-static {v2}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->oomExceptionStatus(Ljava/lang/OutOfMemoryError;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 142
    .line 143
    .line 144
    move-result-object v0

    .line 145
    invoke-virtual {p1, v0}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto$Builder;->setStatus$18(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 146
    .line 147
    .line 148
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 149
    .line 150
    .line 151
    move-result-object p1

    .line 152
    check-cast p1, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;

    .line 153
    .line 154
    goto :goto_60

    .line 155
    :goto_9a
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto$Builder;

    .line 156
    .line 157
    .line 158
    move-result-object v0

    .line 159
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->futureGetFailureStatus(Ljava/lang/Exception;)Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 160
    .line 161
    .line 162
    move-result-object p1

    .line 163
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto$Builder;->setStatus$18(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 164
    .line 165
    .line 166
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 167
    .line 168
    .line 169
    move-result-object p1

    .line 170
    check-cast p1, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;
    :try_end_ab
    .catchall {:try_start_66 .. :try_end_ab} :catchall_47

    .line 171
    .line 172
    goto :goto_60

    .line 173
    :goto_ac
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 174
    .line 175
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 176
    .line 177
    .line 178
    throw p1
.end method
