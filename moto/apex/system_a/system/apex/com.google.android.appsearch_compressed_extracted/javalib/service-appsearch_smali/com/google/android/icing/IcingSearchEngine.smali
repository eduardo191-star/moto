.class public final Lcom/google/android/icing/IcingSearchEngine;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Lcom/google/android/icing/IcingSearchEngineInterface;


# instance fields
.field public final icingSearchEngineImpl:Lcom/google/android/icing/IcingSearchEngineImpl;


# direct methods
.method public constructor <init>(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lcom/google/android/icing/IcingSearchEngineImpl;

    .line 5
    .line 6
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->toByteArray()[B

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    invoke-direct {v0, p1}, Lcom/google/android/icing/IcingSearchEngineImpl;-><init>([B)V

    .line 11
    .line 12
    .line 13
    iput-object v0, p0, Lcom/google/android/icing/IcingSearchEngine;->icingSearchEngineImpl:Lcom/google/android/icing/IcingSearchEngineImpl;

    .line 14
    .line 15
    return-void
.end method


# virtual methods
.method public final batchGet(Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;)Lcom/android/server/appsearch/icing/proto/BatchGetResultProto;
    .registers 4

    .line 1
    iget-object p0, p0, Lcom/google/android/icing/IcingSearchEngine;->icingSearchEngineImpl:Lcom/google/android/icing/IcingSearchEngineImpl;

    .line 2
    .line 3
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->toByteArray()[B

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {p0, p1}, Lcom/google/android/icing/IcingSearchEngineImpl;->batchGet([B)[B

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    sget-object p1, Lcom/google/android/icing/IcingSearchEngineUtils;->EXTENSION_REGISTRY_LITE:Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;

    .line 12
    .line 13
    sget-object p1, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->INTERNAL:Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 14
    .line 15
    const-string v0, "IcingSearchEngineUtils"

    .line 16
    .line 17
    if-nez p0, :cond_39

    .line 18
    .line 19
    const-string p0, "Received null BatchGetResultProto from native."

    .line 20
    .line 21
    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 22
    .line 23
    .line 24
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/BatchGetResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/BatchGetResultProto$Builder;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;->setCode$1(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 36
    .line 37
    .line 38
    iget-object p1, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 39
    .line 40
    check-cast p1, Lcom/android/server/appsearch/icing/proto/BatchGetResultProto;

    .line 41
    .line 42
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 43
    .line 44
    .line 45
    move-result-object v0

    .line 46
    check-cast v0, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 47
    .line 48
    invoke-static {p1, v0}, Lcom/android/server/appsearch/icing/proto/BatchGetResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/BatchGetResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 49
    .line 50
    .line 51
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 52
    .line 53
    .line 54
    move-result-object p0

    .line 55
    check-cast p0, Lcom/android/server/appsearch/icing/proto/BatchGetResultProto;

    .line 56
    .line 57
    return-object p0

    .line 58
    :cond_39
    :try_start_39
    sget-object v1, Lcom/google/android/icing/IcingSearchEngineUtils;->EXTENSION_REGISTRY_LITE:Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;

    .line 59
    .line 60
    invoke-static {p0, v1}, Lcom/android/server/appsearch/icing/proto/BatchGetResultProto;->parseFrom([BLcom/android/server/appsearch/protobuf/ExtensionRegistryLite;)Lcom/android/server/appsearch/icing/proto/BatchGetResultProto;

    .line 61
    .line 62
    .line 63
    move-result-object p0
    :try_end_3f
    .catch Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException; {:try_start_39 .. :try_end_3f} :catch_40

    .line 64
    return-object p0

    .line 65
    :catch_40
    move-exception p0

    .line 66
    const-string v1, "Error parsing BatchGetResultProto."

    .line 67
    .line 68
    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 69
    .line 70
    .line 71
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/BatchGetResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/BatchGetResultProto$Builder;

    .line 72
    .line 73
    .line 74
    move-result-object p0

    .line 75
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;

    .line 76
    .line 77
    .line 78
    move-result-object v0

    .line 79
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;->setCode$1(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 80
    .line 81
    .line 82
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 83
    .line 84
    .line 85
    iget-object p1, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 86
    .line 87
    check-cast p1, Lcom/android/server/appsearch/icing/proto/BatchGetResultProto;

    .line 88
    .line 89
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 90
    .line 91
    .line 92
    move-result-object v0

    .line 93
    check-cast v0, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 94
    .line 95
    invoke-static {p1, v0}, Lcom/android/server/appsearch/icing/proto/BatchGetResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/BatchGetResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 96
    .line 97
    .line 98
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 99
    .line 100
    .line 101
    move-result-object p0

    .line 102
    check-cast p0, Lcom/android/server/appsearch/icing/proto/BatchGetResultProto;

    .line 103
    .line 104
    return-object p0
.end method

.method public final batchPut(Lcom/android/server/appsearch/icing/proto/PutDocumentRequest;)Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;
    .registers 4

    .line 1
    iget-object p0, p0, Lcom/google/android/icing/IcingSearchEngine;->icingSearchEngineImpl:Lcom/google/android/icing/IcingSearchEngineImpl;

    .line 2
    .line 3
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->toByteArray()[B

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {p0, p1}, Lcom/google/android/icing/IcingSearchEngineImpl;->batchPut([B)[B

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    sget-object p1, Lcom/google/android/icing/IcingSearchEngineUtils;->EXTENSION_REGISTRY_LITE:Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;

    .line 12
    .line 13
    sget-object p1, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->INTERNAL:Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 14
    .line 15
    const-string v0, "IcingSearchEngineUtils"

    .line 16
    .line 17
    if-nez p0, :cond_39

    .line 18
    .line 19
    const-string p0, "Received null PutResultProtos from native."

    .line 20
    .line 21
    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 22
    .line 23
    .line 24
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/BatchPutResultProto$Builder;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;->setCode$1(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 36
    .line 37
    .line 38
    iget-object p1, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 39
    .line 40
    check-cast p1, Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;

    .line 41
    .line 42
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 43
    .line 44
    .line 45
    move-result-object v0

    .line 46
    check-cast v0, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 47
    .line 48
    invoke-static {p1, v0}, Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 49
    .line 50
    .line 51
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 52
    .line 53
    .line 54
    move-result-object p0

    .line 55
    check-cast p0, Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;

    .line 56
    .line 57
    return-object p0

    .line 58
    :cond_39
    :try_start_39
    sget-object v1, Lcom/google/android/icing/IcingSearchEngineUtils;->EXTENSION_REGISTRY_LITE:Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;

    .line 59
    .line 60
    invoke-static {p0, v1}, Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;->parseFrom([BLcom/android/server/appsearch/protobuf/ExtensionRegistryLite;)Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;

    .line 61
    .line 62
    .line 63
    move-result-object p0
    :try_end_3f
    .catch Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException; {:try_start_39 .. :try_end_3f} :catch_40

    .line 64
    return-object p0

    .line 65
    :catch_40
    move-exception p0

    .line 66
    const-string v1, "Error parsing PutResultProtos."

    .line 67
    .line 68
    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 69
    .line 70
    .line 71
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/BatchPutResultProto$Builder;

    .line 72
    .line 73
    .line 74
    move-result-object p0

    .line 75
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;

    .line 76
    .line 77
    .line 78
    move-result-object v0

    .line 79
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;->setCode$1(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 80
    .line 81
    .line 82
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 83
    .line 84
    .line 85
    iget-object p1, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 86
    .line 87
    check-cast p1, Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;

    .line 88
    .line 89
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 90
    .line 91
    .line 92
    move-result-object v0

    .line 93
    check-cast v0, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 94
    .line 95
    invoke-static {p1, v0}, Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 96
    .line 97
    .line 98
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 99
    .line 100
    .line 101
    move-result-object p0

    .line 102
    check-cast p0, Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;

    .line 103
    .line 104
    return-object p0
.end method

.method public final clearAndDestroy()Lcom/android/server/appsearch/icing/proto/ResetResultProto;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/google/android/icing/IcingSearchEngine;->icingSearchEngineImpl:Lcom/google/android/icing/IcingSearchEngineImpl;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->clearAndDestroy()[B

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-static {p0}, Lcom/google/android/icing/IcingSearchEngineUtils;->byteArrayToResetResultProto([B)Lcom/android/server/appsearch/icing/proto/ResetResultProto;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    return-object p0
.end method

.method public final close()V
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/google/android/icing/IcingSearchEngine;->icingSearchEngineImpl:Lcom/google/android/icing/IcingSearchEngineImpl;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->close()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final commitBlob(Lcom/android/server/appsearch/icing/proto/PropertyProto$BlobHandleProto;)Lcom/android/server/appsearch/icing/proto/BlobProto;
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/google/android/icing/IcingSearchEngine;->icingSearchEngineImpl:Lcom/google/android/icing/IcingSearchEngineImpl;

    .line 2
    .line 3
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->toByteArray()[B

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {p0, p1}, Lcom/google/android/icing/IcingSearchEngineImpl;->commitBlob([B)[B

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    invoke-static {p0}, Lcom/google/android/icing/IcingSearchEngineUtils;->byteArrayToBlobProto([B)Lcom/android/server/appsearch/icing/proto/BlobProto;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    return-object p0
.end method

.method public final delete(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/appsearch/icing/proto/DeleteResultProto;
    .registers 4

    .line 1
    iget-object p0, p0, Lcom/google/android/icing/IcingSearchEngine;->icingSearchEngineImpl:Lcom/google/android/icing/IcingSearchEngineImpl;

    .line 2
    .line 3
    invoke-virtual {p0, p1, p2}, Lcom/google/android/icing/IcingSearchEngineImpl;->delete(Ljava/lang/String;Ljava/lang/String;)[B

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    sget-object p1, Lcom/google/android/icing/IcingSearchEngineUtils;->EXTENSION_REGISTRY_LITE:Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;

    .line 8
    .line 9
    sget-object p1, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->INTERNAL:Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 10
    .line 11
    const-string p2, "IcingSearchEngineUtils"

    .line 12
    .line 13
    if-nez p0, :cond_35

    .line 14
    .line 15
    const-string p0, "Received null DeleteResultProto from native."

    .line 16
    .line 17
    invoke-static {p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 18
    .line 19
    .line 20
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/DeleteResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/DeleteResultProto$Builder;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;

    .line 25
    .line 26
    .line 27
    move-result-object p2

    .line 28
    invoke-virtual {p2, p1}, Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;->setCode$1(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 29
    .line 30
    .line 31
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 32
    .line 33
    .line 34
    iget-object p1, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 35
    .line 36
    check-cast p1, Lcom/android/server/appsearch/icing/proto/DeleteResultProto;

    .line 37
    .line 38
    invoke-virtual {p2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 39
    .line 40
    .line 41
    move-result-object p2

    .line 42
    check-cast p2, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 43
    .line 44
    invoke-static {p1, p2}, Lcom/android/server/appsearch/icing/proto/DeleteResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/DeleteResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 45
    .line 46
    .line 47
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 48
    .line 49
    .line 50
    move-result-object p0

    .line 51
    check-cast p0, Lcom/android/server/appsearch/icing/proto/DeleteResultProto;

    .line 52
    .line 53
    return-object p0

    .line 54
    :cond_35
    :try_start_35
    sget-object v0, Lcom/google/android/icing/IcingSearchEngineUtils;->EXTENSION_REGISTRY_LITE:Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;

    .line 55
    .line 56
    invoke-static {p0, v0}, Lcom/android/server/appsearch/icing/proto/DeleteResultProto;->parseFrom([BLcom/android/server/appsearch/protobuf/ExtensionRegistryLite;)Lcom/android/server/appsearch/icing/proto/DeleteResultProto;

    .line 57
    .line 58
    .line 59
    move-result-object p0
    :try_end_3b
    .catch Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException; {:try_start_35 .. :try_end_3b} :catch_3c

    .line 60
    return-object p0

    .line 61
    :catch_3c
    move-exception p0

    .line 62
    const-string v0, "Error parsing DeleteResultProto."

    .line 63
    .line 64
    invoke-static {p2, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 65
    .line 66
    .line 67
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/DeleteResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/DeleteResultProto$Builder;

    .line 68
    .line 69
    .line 70
    move-result-object p0

    .line 71
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;

    .line 72
    .line 73
    .line 74
    move-result-object p2

    .line 75
    invoke-virtual {p2, p1}, Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;->setCode$1(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 76
    .line 77
    .line 78
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 79
    .line 80
    .line 81
    iget-object p1, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 82
    .line 83
    check-cast p1, Lcom/android/server/appsearch/icing/proto/DeleteResultProto;

    .line 84
    .line 85
    invoke-virtual {p2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 86
    .line 87
    .line 88
    move-result-object p2

    .line 89
    check-cast p2, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 90
    .line 91
    invoke-static {p1, p2}, Lcom/android/server/appsearch/icing/proto/DeleteResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/DeleteResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 92
    .line 93
    .line 94
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 95
    .line 96
    .line 97
    move-result-object p0

    .line 98
    check-cast p0, Lcom/android/server/appsearch/icing/proto/DeleteResultProto;

    .line 99
    .line 100
    return-object p0
.end method

.method public final deleteByQuery(Lcom/android/server/appsearch/icing/proto/SearchSpecProto;Z)Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto;
    .registers 4

    .line 1
    iget-object p0, p0, Lcom/google/android/icing/IcingSearchEngine;->icingSearchEngineImpl:Lcom/google/android/icing/IcingSearchEngineImpl;

    .line 2
    .line 3
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->toByteArray()[B

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {p0, p1, p2}, Lcom/google/android/icing/IcingSearchEngineImpl;->deleteByQuery([BZ)[B

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    sget-object p1, Lcom/google/android/icing/IcingSearchEngineUtils;->EXTENSION_REGISTRY_LITE:Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;

    .line 12
    .line 13
    sget-object p1, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->INTERNAL:Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 14
    .line 15
    const-string p2, "IcingSearchEngineUtils"

    .line 16
    .line 17
    if-nez p0, :cond_39

    .line 18
    .line 19
    const-string p0, "Received null DeleteResultProto from native."

    .line 20
    .line 21
    invoke-static {p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 22
    .line 23
    .line 24
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto$Builder;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;

    .line 29
    .line 30
    .line 31
    move-result-object p2

    .line 32
    invoke-virtual {p2, p1}, Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;->setCode$1(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 36
    .line 37
    .line 38
    iget-object p1, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 39
    .line 40
    check-cast p1, Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto;

    .line 41
    .line 42
    invoke-virtual {p2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 43
    .line 44
    .line 45
    move-result-object p2

    .line 46
    check-cast p2, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 47
    .line 48
    invoke-static {p1, p2}, Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 49
    .line 50
    .line 51
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 52
    .line 53
    .line 54
    move-result-object p0

    .line 55
    check-cast p0, Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto;

    .line 56
    .line 57
    return-object p0

    .line 58
    :cond_39
    :try_start_39
    sget-object v0, Lcom/google/android/icing/IcingSearchEngineUtils;->EXTENSION_REGISTRY_LITE:Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;

    .line 59
    .line 60
    invoke-static {p0, v0}, Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto;->parseFrom([BLcom/android/server/appsearch/protobuf/ExtensionRegistryLite;)Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto;

    .line 61
    .line 62
    .line 63
    move-result-object p0
    :try_end_3f
    .catch Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException; {:try_start_39 .. :try_end_3f} :catch_40

    .line 64
    return-object p0

    .line 65
    :catch_40
    move-exception p0

    .line 66
    const-string v0, "Error parsing DeleteResultProto."

    .line 67
    .line 68
    invoke-static {p2, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 69
    .line 70
    .line 71
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto$Builder;

    .line 72
    .line 73
    .line 74
    move-result-object p0

    .line 75
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;

    .line 76
    .line 77
    .line 78
    move-result-object p2

    .line 79
    invoke-virtual {p2, p1}, Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;->setCode$1(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 80
    .line 81
    .line 82
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 83
    .line 84
    .line 85
    iget-object p1, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 86
    .line 87
    check-cast p1, Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto;

    .line 88
    .line 89
    invoke-virtual {p2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 90
    .line 91
    .line 92
    move-result-object p2

    .line 93
    check-cast p2, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 94
    .line 95
    invoke-static {p1, p2}, Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 96
    .line 97
    .line 98
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 99
    .line 100
    .line 101
    move-result-object p0

    .line 102
    check-cast p0, Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto;

    .line 103
    .line 104
    return-object p0
.end method

.method public final get(Ljava/lang/String;Ljava/lang/String;Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;)Lcom/android/server/appsearch/icing/proto/GetResultProto;
    .registers 4

    .line 1
    iget-object p0, p0, Lcom/google/android/icing/IcingSearchEngine;->icingSearchEngineImpl:Lcom/google/android/icing/IcingSearchEngineImpl;

    .line 2
    .line 3
    invoke-virtual {p3}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->toByteArray()[B

    .line 4
    .line 5
    .line 6
    move-result-object p3

    .line 7
    invoke-virtual {p0, p1, p2, p3}, Lcom/google/android/icing/IcingSearchEngineImpl;->get(Ljava/lang/String;Ljava/lang/String;[B)[B

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    sget-object p1, Lcom/google/android/icing/IcingSearchEngineUtils;->EXTENSION_REGISTRY_LITE:Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;

    .line 12
    .line 13
    sget-object p1, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->INTERNAL:Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 14
    .line 15
    const-string p2, "IcingSearchEngineUtils"

    .line 16
    .line 17
    if-nez p0, :cond_39

    .line 18
    .line 19
    const-string p0, "Received null GetResultProto from native."

    .line 20
    .line 21
    invoke-static {p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 22
    .line 23
    .line 24
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/GetResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/GetResultProto$Builder;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;

    .line 29
    .line 30
    .line 31
    move-result-object p2

    .line 32
    invoke-virtual {p2, p1}, Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;->setCode$1(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 36
    .line 37
    .line 38
    iget-object p1, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 39
    .line 40
    check-cast p1, Lcom/android/server/appsearch/icing/proto/GetResultProto;

    .line 41
    .line 42
    invoke-virtual {p2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 43
    .line 44
    .line 45
    move-result-object p2

    .line 46
    check-cast p2, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 47
    .line 48
    invoke-static {p1, p2}, Lcom/android/server/appsearch/icing/proto/GetResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/GetResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 49
    .line 50
    .line 51
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 52
    .line 53
    .line 54
    move-result-object p0

    .line 55
    check-cast p0, Lcom/android/server/appsearch/icing/proto/GetResultProto;

    .line 56
    .line 57
    return-object p0

    .line 58
    :cond_39
    :try_start_39
    sget-object p3, Lcom/google/android/icing/IcingSearchEngineUtils;->EXTENSION_REGISTRY_LITE:Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;

    .line 59
    .line 60
    invoke-static {p0, p3}, Lcom/android/server/appsearch/icing/proto/GetResultProto;->parseFrom([BLcom/android/server/appsearch/protobuf/ExtensionRegistryLite;)Lcom/android/server/appsearch/icing/proto/GetResultProto;

    .line 61
    .line 62
    .line 63
    move-result-object p0
    :try_end_3f
    .catch Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException; {:try_start_39 .. :try_end_3f} :catch_40

    .line 64
    return-object p0

    .line 65
    :catch_40
    move-exception p0

    .line 66
    const-string p3, "Error parsing GetResultProto."

    .line 67
    .line 68
    invoke-static {p2, p3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 69
    .line 70
    .line 71
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/GetResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/GetResultProto$Builder;

    .line 72
    .line 73
    .line 74
    move-result-object p0

    .line 75
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;

    .line 76
    .line 77
    .line 78
    move-result-object p2

    .line 79
    invoke-virtual {p2, p1}, Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;->setCode$1(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 80
    .line 81
    .line 82
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 83
    .line 84
    .line 85
    iget-object p1, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 86
    .line 87
    check-cast p1, Lcom/android/server/appsearch/icing/proto/GetResultProto;

    .line 88
    .line 89
    invoke-virtual {p2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 90
    .line 91
    .line 92
    move-result-object p2

    .line 93
    check-cast p2, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 94
    .line 95
    invoke-static {p1, p2}, Lcom/android/server/appsearch/icing/proto/GetResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/GetResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 96
    .line 97
    .line 98
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 99
    .line 100
    .line 101
    move-result-object p0

    .line 102
    check-cast p0, Lcom/android/server/appsearch/icing/proto/GetResultProto;

    .line 103
    .line 104
    return-object p0
.end method

.method public final getAllBlobInfos()Lcom/android/server/appsearch/icing/proto/BlobProto;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/google/android/icing/IcingSearchEngine;->icingSearchEngineImpl:Lcom/google/android/icing/IcingSearchEngineImpl;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->getAllBlobInfos()[B

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-static {p0}, Lcom/google/android/icing/IcingSearchEngineUtils;->byteArrayToBlobProto([B)Lcom/android/server/appsearch/icing/proto/BlobProto;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    return-object p0
.end method

.method public final getAllNamespaces()Lcom/android/server/appsearch/icing/proto/GetAllNamespacesResultProto;
    .registers 4

    .line 1
    iget-object p0, p0, Lcom/google/android/icing/IcingSearchEngine;->icingSearchEngineImpl:Lcom/google/android/icing/IcingSearchEngineImpl;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->getAllNamespaces()[B

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    sget-object v0, Lcom/google/android/icing/IcingSearchEngineUtils;->EXTENSION_REGISTRY_LITE:Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;

    .line 8
    .line 9
    sget-object v0, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->INTERNAL:Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 10
    .line 11
    const-string v1, "IcingSearchEngineUtils"

    .line 12
    .line 13
    if-nez p0, :cond_35

    .line 14
    .line 15
    const-string p0, "Received null GetAllNamespacesResultProto from native."

    .line 16
    .line 17
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 18
    .line 19
    .line 20
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/GetAllNamespacesResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/GetAllNamespacesResultProto$Builder;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;

    .line 25
    .line 26
    .line 27
    move-result-object v1

    .line 28
    invoke-virtual {v1, v0}, Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;->setCode$1(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 29
    .line 30
    .line 31
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 32
    .line 33
    .line 34
    iget-object v0, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 35
    .line 36
    check-cast v0, Lcom/android/server/appsearch/icing/proto/GetAllNamespacesResultProto;

    .line 37
    .line 38
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 39
    .line 40
    .line 41
    move-result-object v1

    .line 42
    check-cast v1, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 43
    .line 44
    invoke-static {v0, v1}, Lcom/android/server/appsearch/icing/proto/GetAllNamespacesResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/GetAllNamespacesResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 45
    .line 46
    .line 47
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 48
    .line 49
    .line 50
    move-result-object p0

    .line 51
    check-cast p0, Lcom/android/server/appsearch/icing/proto/GetAllNamespacesResultProto;

    .line 52
    .line 53
    return-object p0

    .line 54
    :cond_35
    :try_start_35
    sget-object v2, Lcom/google/android/icing/IcingSearchEngineUtils;->EXTENSION_REGISTRY_LITE:Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;

    .line 55
    .line 56
    invoke-static {p0, v2}, Lcom/android/server/appsearch/icing/proto/GetAllNamespacesResultProto;->parseFrom([BLcom/android/server/appsearch/protobuf/ExtensionRegistryLite;)Lcom/android/server/appsearch/icing/proto/GetAllNamespacesResultProto;

    .line 57
    .line 58
    .line 59
    move-result-object p0
    :try_end_3b
    .catch Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException; {:try_start_35 .. :try_end_3b} :catch_3c

    .line 60
    return-object p0

    .line 61
    :catch_3c
    move-exception p0

    .line 62
    const-string v2, "Error parsing GetAllNamespacesResultProto."

    .line 63
    .line 64
    invoke-static {v1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 65
    .line 66
    .line 67
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/GetAllNamespacesResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/GetAllNamespacesResultProto$Builder;

    .line 68
    .line 69
    .line 70
    move-result-object p0

    .line 71
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;

    .line 72
    .line 73
    .line 74
    move-result-object v1

    .line 75
    invoke-virtual {v1, v0}, Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;->setCode$1(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 76
    .line 77
    .line 78
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 79
    .line 80
    .line 81
    iget-object v0, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 82
    .line 83
    check-cast v0, Lcom/android/server/appsearch/icing/proto/GetAllNamespacesResultProto;

    .line 84
    .line 85
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 86
    .line 87
    .line 88
    move-result-object v1

    .line 89
    check-cast v1, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 90
    .line 91
    invoke-static {v0, v1}, Lcom/android/server/appsearch/icing/proto/GetAllNamespacesResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/GetAllNamespacesResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 92
    .line 93
    .line 94
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 95
    .line 96
    .line 97
    move-result-object p0

    .line 98
    check-cast p0, Lcom/android/server/appsearch/icing/proto/GetAllNamespacesResultProto;

    .line 99
    .line 100
    return-object p0
.end method

.method public final getDebugInfo(Lcom/android/server/appsearch/icing/proto/DebugInfoVerbosity$Code;)Lcom/android/server/appsearch/icing/proto/DebugInfoResultProto;
    .registers 4

    .line 1
    iget-object p0, p0, Lcom/google/android/icing/IcingSearchEngine;->icingSearchEngineImpl:Lcom/google/android/icing/IcingSearchEngineImpl;

    .line 2
    .line 3
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/DebugInfoVerbosity$Code;->getNumber()I

    .line 4
    .line 5
    .line 6
    move-result p1

    .line 7
    invoke-virtual {p0, p1}, Lcom/google/android/icing/IcingSearchEngineImpl;->getDebugInfo(I)[B

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    sget-object p1, Lcom/google/android/icing/IcingSearchEngineUtils;->EXTENSION_REGISTRY_LITE:Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;

    .line 12
    .line 13
    sget-object p1, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->INTERNAL:Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 14
    .line 15
    const-string v0, "IcingSearchEngineUtils"

    .line 16
    .line 17
    if-nez p0, :cond_39

    .line 18
    .line 19
    const-string p0, "Received null DebugInfoResultProto from native."

    .line 20
    .line 21
    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 22
    .line 23
    .line 24
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/DebugInfoResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/DebugInfoResultProto$Builder;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;->setCode$1(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 36
    .line 37
    .line 38
    iget-object p1, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 39
    .line 40
    check-cast p1, Lcom/android/server/appsearch/icing/proto/DebugInfoResultProto;

    .line 41
    .line 42
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 43
    .line 44
    .line 45
    move-result-object v0

    .line 46
    check-cast v0, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 47
    .line 48
    invoke-static {p1, v0}, Lcom/android/server/appsearch/icing/proto/DebugInfoResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/DebugInfoResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 49
    .line 50
    .line 51
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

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
    :cond_39
    :try_start_39
    sget-object v1, Lcom/google/android/icing/IcingSearchEngineUtils;->EXTENSION_REGISTRY_LITE:Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;

    .line 59
    .line 60
    invoke-static {p0, v1}, Lcom/android/server/appsearch/icing/proto/DebugInfoResultProto;->parseFrom([BLcom/android/server/appsearch/protobuf/ExtensionRegistryLite;)Lcom/android/server/appsearch/icing/proto/DebugInfoResultProto;

    .line 61
    .line 62
    .line 63
    move-result-object p0
    :try_end_3f
    .catch Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException; {:try_start_39 .. :try_end_3f} :catch_40

    .line 64
    return-object p0

    .line 65
    :catch_40
    move-exception p0

    .line 66
    const-string v1, "Error parsing DebugInfoResultProto."

    .line 67
    .line 68
    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 69
    .line 70
    .line 71
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/DebugInfoResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/DebugInfoResultProto$Builder;

    .line 72
    .line 73
    .line 74
    move-result-object p0

    .line 75
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;

    .line 76
    .line 77
    .line 78
    move-result-object v0

    .line 79
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;->setCode$1(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 80
    .line 81
    .line 82
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 83
    .line 84
    .line 85
    iget-object p1, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 86
    .line 87
    check-cast p1, Lcom/android/server/appsearch/icing/proto/DebugInfoResultProto;

    .line 88
    .line 89
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 90
    .line 91
    .line 92
    move-result-object v0

    .line 93
    check-cast v0, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 94
    .line 95
    invoke-static {p1, v0}, Lcom/android/server/appsearch/icing/proto/DebugInfoResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/DebugInfoResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 96
    .line 97
    .line 98
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 99
    .line 100
    .line 101
    move-result-object p0

    .line 102
    check-cast p0, Lcom/android/server/appsearch/icing/proto/DebugInfoResultProto;

    .line 103
    .line 104
    return-object p0
.end method

.method public final getNextPage(J)Lcom/android/server/appsearch/icing/proto/SearchResultProto;
    .registers 3

    .line 16
    iget-object p0, p0, Lcom/google/android/icing/IcingSearchEngine;->icingSearchEngineImpl:Lcom/google/android/icing/IcingSearchEngineImpl;

    .line 17
    invoke-virtual {p0, p1, p2}, Lcom/google/android/icing/IcingSearchEngineImpl;->getNextPage(J)[B

    move-result-object p0

    .line 18
    invoke-static {p0}, Lcom/google/android/icing/IcingSearchEngineUtils;->byteArrayToSearchResultProto([B)Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    move-result-object p0

    return-object p0
.end method

.method public final getNextPage(Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;)Lcom/android/server/appsearch/icing/proto/SearchResultProto;
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/google/android/icing/IcingSearchEngine;->icingSearchEngineImpl:Lcom/google/android/icing/IcingSearchEngineImpl;

    .line 2
    .line 3
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->toByteArray()[B

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {p0, p1}, Lcom/google/android/icing/IcingSearchEngineImpl;->getNextPageWithRequestProto([B)[B

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    invoke-static {p0}, Lcom/google/android/icing/IcingSearchEngineUtils;->byteArrayToSearchResultProto([B)Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    return-object p0
.end method

.method public final getOptimizeInfo()Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;
    .registers 4

    .line 1
    iget-object p0, p0, Lcom/google/android/icing/IcingSearchEngine;->icingSearchEngineImpl:Lcom/google/android/icing/IcingSearchEngineImpl;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->getOptimizeInfo()[B

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    sget-object v0, Lcom/google/android/icing/IcingSearchEngineUtils;->EXTENSION_REGISTRY_LITE:Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;

    .line 8
    .line 9
    sget-object v0, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->INTERNAL:Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 10
    .line 11
    const-string v1, "IcingSearchEngineUtils"

    .line 12
    .line 13
    if-nez p0, :cond_35

    .line 14
    .line 15
    const-string p0, "Received null GetOptimizeInfoResultProto from native."

    .line 16
    .line 17
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 18
    .line 19
    .line 20
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto$Builder;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;

    .line 25
    .line 26
    .line 27
    move-result-object v1

    .line 28
    invoke-virtual {v1, v0}, Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;->setCode$1(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 29
    .line 30
    .line 31
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 32
    .line 33
    .line 34
    iget-object v0, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 35
    .line 36
    check-cast v0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;

    .line 37
    .line 38
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 39
    .line 40
    .line 41
    move-result-object v1

    .line 42
    check-cast v1, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 43
    .line 44
    invoke-static {v0, v1}, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 45
    .line 46
    .line 47
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 48
    .line 49
    .line 50
    move-result-object p0

    .line 51
    check-cast p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;

    .line 52
    .line 53
    return-object p0

    .line 54
    :cond_35
    :try_start_35
    sget-object v2, Lcom/google/android/icing/IcingSearchEngineUtils;->EXTENSION_REGISTRY_LITE:Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;

    .line 55
    .line 56
    invoke-static {p0, v2}, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->parseFrom([BLcom/android/server/appsearch/protobuf/ExtensionRegistryLite;)Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;

    .line 57
    .line 58
    .line 59
    move-result-object p0
    :try_end_3b
    .catch Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException; {:try_start_35 .. :try_end_3b} :catch_3c

    .line 60
    return-object p0

    .line 61
    :catch_3c
    move-exception p0

    .line 62
    const-string v2, "Error parsing GetOptimizeInfoResultProto."

    .line 63
    .line 64
    invoke-static {v1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 65
    .line 66
    .line 67
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto$Builder;

    .line 68
    .line 69
    .line 70
    move-result-object p0

    .line 71
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;

    .line 72
    .line 73
    .line 74
    move-result-object v1

    .line 75
    invoke-virtual {v1, v0}, Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;->setCode$1(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 76
    .line 77
    .line 78
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 79
    .line 80
    .line 81
    iget-object v0, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 82
    .line 83
    check-cast v0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;

    .line 84
    .line 85
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 86
    .line 87
    .line 88
    move-result-object v1

    .line 89
    check-cast v1, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 90
    .line 91
    invoke-static {v0, v1}, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 92
    .line 93
    .line 94
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 95
    .line 96
    .line 97
    move-result-object p0

    .line 98
    check-cast p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;

    .line 99
    .line 100
    return-object p0
.end method

.method public final getSchema()Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/google/android/icing/IcingSearchEngine;->icingSearchEngineImpl:Lcom/google/android/icing/IcingSearchEngineImpl;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->getSchema()[B

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-static {p0}, Lcom/google/android/icing/IcingSearchEngineUtils;->byteArrayToGetSchemaResultProto([B)Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    return-object p0
.end method

.method public final getSchemaForDatabase(Ljava/lang/String;)Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/google/android/icing/IcingSearchEngine;->icingSearchEngineImpl:Lcom/google/android/icing/IcingSearchEngineImpl;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lcom/google/android/icing/IcingSearchEngineImpl;->getSchemaForDatabase(Ljava/lang/String;)[B

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-static {p0}, Lcom/google/android/icing/IcingSearchEngineUtils;->byteArrayToGetSchemaResultProto([B)Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    return-object p0
.end method

.method public final getStorageInfo()Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto;
    .registers 4

    .line 1
    iget-object p0, p0, Lcom/google/android/icing/IcingSearchEngine;->icingSearchEngineImpl:Lcom/google/android/icing/IcingSearchEngineImpl;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->getStorageInfo()[B

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    sget-object v0, Lcom/google/android/icing/IcingSearchEngineUtils;->EXTENSION_REGISTRY_LITE:Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;

    .line 8
    .line 9
    sget-object v0, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->INTERNAL:Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 10
    .line 11
    const-string v1, "IcingSearchEngineUtils"

    .line 12
    .line 13
    if-nez p0, :cond_35

    .line 14
    .line 15
    const-string p0, "Received null StorageInfoResultProto from native."

    .line 16
    .line 17
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 18
    .line 19
    .line 20
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto$Builder;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;

    .line 25
    .line 26
    .line 27
    move-result-object v1

    .line 28
    invoke-virtual {v1, v0}, Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;->setCode$1(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 29
    .line 30
    .line 31
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 32
    .line 33
    .line 34
    iget-object v0, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 35
    .line 36
    check-cast v0, Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto;

    .line 37
    .line 38
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 39
    .line 40
    .line 41
    move-result-object v1

    .line 42
    check-cast v1, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 43
    .line 44
    invoke-static {v0, v1}, Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 45
    .line 46
    .line 47
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 48
    .line 49
    .line 50
    move-result-object p0

    .line 51
    check-cast p0, Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto;

    .line 52
    .line 53
    return-object p0

    .line 54
    :cond_35
    :try_start_35
    sget-object v2, Lcom/google/android/icing/IcingSearchEngineUtils;->EXTENSION_REGISTRY_LITE:Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;

    .line 55
    .line 56
    invoke-static {p0, v2}, Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto;->parseFrom([BLcom/android/server/appsearch/protobuf/ExtensionRegistryLite;)Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto;

    .line 57
    .line 58
    .line 59
    move-result-object p0
    :try_end_3b
    .catch Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException; {:try_start_35 .. :try_end_3b} :catch_3c

    .line 60
    return-object p0

    .line 61
    :catch_3c
    move-exception p0

    .line 62
    const-string v2, "Error parsing GetOptimizeInfoResultProto."

    .line 63
    .line 64
    invoke-static {v1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 65
    .line 66
    .line 67
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto$Builder;

    .line 68
    .line 69
    .line 70
    move-result-object p0

    .line 71
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;

    .line 72
    .line 73
    .line 74
    move-result-object v1

    .line 75
    invoke-virtual {v1, v0}, Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;->setCode$1(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 76
    .line 77
    .line 78
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 79
    .line 80
    .line 81
    iget-object v0, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 82
    .line 83
    check-cast v0, Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto;

    .line 84
    .line 85
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 86
    .line 87
    .line 88
    move-result-object v1

    .line 89
    check-cast v1, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 90
    .line 91
    invoke-static {v0, v1}, Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 92
    .line 93
    .line 94
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 95
    .line 96
    .line 97
    move-result-object p0

    .line 98
    check-cast p0, Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto;

    .line 99
    .line 100
    return-object p0
.end method

.method public final initialize()Lcom/android/server/appsearch/icing/proto/InitializeResultProto;
    .registers 4

    .line 1
    iget-object p0, p0, Lcom/google/android/icing/IcingSearchEngine;->icingSearchEngineImpl:Lcom/google/android/icing/IcingSearchEngineImpl;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->initialize()[B

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    sget-object v0, Lcom/google/android/icing/IcingSearchEngineUtils;->EXTENSION_REGISTRY_LITE:Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;

    .line 8
    .line 9
    sget-object v0, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->INTERNAL:Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 10
    .line 11
    const-string v1, "IcingSearchEngineUtils"

    .line 12
    .line 13
    if-nez p0, :cond_35

    .line 14
    .line 15
    const-string p0, "Received null InitializeResult from native."

    .line 16
    .line 17
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 18
    .line 19
    .line 20
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/InitializeResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/InitializeResultProto$Builder;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;

    .line 25
    .line 26
    .line 27
    move-result-object v1

    .line 28
    invoke-virtual {v1, v0}, Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;->setCode$1(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 29
    .line 30
    .line 31
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 32
    .line 33
    .line 34
    iget-object v0, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 35
    .line 36
    check-cast v0, Lcom/android/server/appsearch/icing/proto/InitializeResultProto;

    .line 37
    .line 38
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 39
    .line 40
    .line 41
    move-result-object v1

    .line 42
    check-cast v1, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 43
    .line 44
    invoke-static {v0, v1}, Lcom/android/server/appsearch/icing/proto/InitializeResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/InitializeResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 45
    .line 46
    .line 47
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 48
    .line 49
    .line 50
    move-result-object p0

    .line 51
    check-cast p0, Lcom/android/server/appsearch/icing/proto/InitializeResultProto;

    .line 52
    .line 53
    return-object p0

    .line 54
    :cond_35
    :try_start_35
    sget-object v2, Lcom/google/android/icing/IcingSearchEngineUtils;->EXTENSION_REGISTRY_LITE:Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;

    .line 55
    .line 56
    invoke-static {p0, v2}, Lcom/android/server/appsearch/icing/proto/InitializeResultProto;->parseFrom([BLcom/android/server/appsearch/protobuf/ExtensionRegistryLite;)Lcom/android/server/appsearch/icing/proto/InitializeResultProto;

    .line 57
    .line 58
    .line 59
    move-result-object p0
    :try_end_3b
    .catch Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException; {:try_start_35 .. :try_end_3b} :catch_3c

    .line 60
    return-object p0

    .line 61
    :catch_3c
    move-exception p0

    .line 62
    const-string v2, "Error parsing InitializeResultProto."

    .line 63
    .line 64
    invoke-static {v1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 65
    .line 66
    .line 67
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/InitializeResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/InitializeResultProto$Builder;

    .line 68
    .line 69
    .line 70
    move-result-object p0

    .line 71
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;

    .line 72
    .line 73
    .line 74
    move-result-object v1

    .line 75
    invoke-virtual {v1, v0}, Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;->setCode$1(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 76
    .line 77
    .line 78
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 79
    .line 80
    .line 81
    iget-object v0, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 82
    .line 83
    check-cast v0, Lcom/android/server/appsearch/icing/proto/InitializeResultProto;

    .line 84
    .line 85
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 86
    .line 87
    .line 88
    move-result-object v1

    .line 89
    check-cast v1, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 90
    .line 91
    invoke-static {v0, v1}, Lcom/android/server/appsearch/icing/proto/InitializeResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/InitializeResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 92
    .line 93
    .line 94
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 95
    .line 96
    .line 97
    move-result-object p0

    .line 98
    check-cast p0, Lcom/android/server/appsearch/icing/proto/InitializeResultProto;

    .line 99
    .line 100
    return-object p0
.end method

.method public final invalidateNextPageToken(J)V
    .registers 3

    .line 1
    iget-object p0, p0, Lcom/google/android/icing/IcingSearchEngine;->icingSearchEngineImpl:Lcom/google/android/icing/IcingSearchEngineImpl;

    .line 2
    .line 3
    invoke-virtual {p0, p1, p2}, Lcom/google/android/icing/IcingSearchEngineImpl;->invalidateNextPageToken(J)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final openReadBlob(Lcom/android/server/appsearch/icing/proto/PropertyProto$BlobHandleProto;)Lcom/android/server/appsearch/icing/proto/BlobProto;
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/google/android/icing/IcingSearchEngine;->icingSearchEngineImpl:Lcom/google/android/icing/IcingSearchEngineImpl;

    .line 2
    .line 3
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->toByteArray()[B

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {p0, p1}, Lcom/google/android/icing/IcingSearchEngineImpl;->openReadBlob([B)[B

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    invoke-static {p0}, Lcom/google/android/icing/IcingSearchEngineUtils;->byteArrayToBlobProto([B)Lcom/android/server/appsearch/icing/proto/BlobProto;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    return-object p0
.end method

.method public final openWriteBlob(Lcom/android/server/appsearch/icing/proto/PropertyProto$BlobHandleProto;)Lcom/android/server/appsearch/icing/proto/BlobProto;
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/google/android/icing/IcingSearchEngine;->icingSearchEngineImpl:Lcom/google/android/icing/IcingSearchEngineImpl;

    .line 2
    .line 3
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->toByteArray()[B

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {p0, p1}, Lcom/google/android/icing/IcingSearchEngineImpl;->openWriteBlob([B)[B

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    invoke-static {p0}, Lcom/google/android/icing/IcingSearchEngineUtils;->byteArrayToBlobProto([B)Lcom/android/server/appsearch/icing/proto/BlobProto;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    return-object p0
.end method

.method public final optimize()Lcom/android/server/appsearch/icing/proto/OptimizeResultProto;
    .registers 4

    .line 1
    iget-object p0, p0, Lcom/google/android/icing/IcingSearchEngine;->icingSearchEngineImpl:Lcom/google/android/icing/IcingSearchEngineImpl;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->optimize()[B

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    sget-object v0, Lcom/google/android/icing/IcingSearchEngineUtils;->EXTENSION_REGISTRY_LITE:Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;

    .line 8
    .line 9
    sget-object v0, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->INTERNAL:Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 10
    .line 11
    const-string v1, "IcingSearchEngineUtils"

    .line 12
    .line 13
    if-nez p0, :cond_35

    .line 14
    .line 15
    const-string p0, "Received null OptimizeResultProto from native."

    .line 16
    .line 17
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 18
    .line 19
    .line 20
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/OptimizeResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/OptimizeResultProto$Builder;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;

    .line 25
    .line 26
    .line 27
    move-result-object v1

    .line 28
    invoke-virtual {v1, v0}, Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;->setCode$1(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 29
    .line 30
    .line 31
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 32
    .line 33
    .line 34
    iget-object v0, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 35
    .line 36
    check-cast v0, Lcom/android/server/appsearch/icing/proto/OptimizeResultProto;

    .line 37
    .line 38
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 39
    .line 40
    .line 41
    move-result-object v1

    .line 42
    check-cast v1, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 43
    .line 44
    invoke-static {v0, v1}, Lcom/android/server/appsearch/icing/proto/OptimizeResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/OptimizeResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 45
    .line 46
    .line 47
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 48
    .line 49
    .line 50
    move-result-object p0

    .line 51
    check-cast p0, Lcom/android/server/appsearch/icing/proto/OptimizeResultProto;

    .line 52
    .line 53
    return-object p0

    .line 54
    :cond_35
    :try_start_35
    sget-object v2, Lcom/google/android/icing/IcingSearchEngineUtils;->EXTENSION_REGISTRY_LITE:Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;

    .line 55
    .line 56
    invoke-static {p0, v2}, Lcom/android/server/appsearch/icing/proto/OptimizeResultProto;->parseFrom([BLcom/android/server/appsearch/protobuf/ExtensionRegistryLite;)Lcom/android/server/appsearch/icing/proto/OptimizeResultProto;

    .line 57
    .line 58
    .line 59
    move-result-object p0
    :try_end_3b
    .catch Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException; {:try_start_35 .. :try_end_3b} :catch_3c

    .line 60
    return-object p0

    .line 61
    :catch_3c
    move-exception p0

    .line 62
    const-string v2, "Error parsing OptimizeResultProto."

    .line 63
    .line 64
    invoke-static {v1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 65
    .line 66
    .line 67
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/OptimizeResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/OptimizeResultProto$Builder;

    .line 68
    .line 69
    .line 70
    move-result-object p0

    .line 71
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;

    .line 72
    .line 73
    .line 74
    move-result-object v1

    .line 75
    invoke-virtual {v1, v0}, Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;->setCode$1(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 76
    .line 77
    .line 78
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 79
    .line 80
    .line 81
    iget-object v0, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 82
    .line 83
    check-cast v0, Lcom/android/server/appsearch/icing/proto/OptimizeResultProto;

    .line 84
    .line 85
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 86
    .line 87
    .line 88
    move-result-object v1

    .line 89
    check-cast v1, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 90
    .line 91
    invoke-static {v0, v1}, Lcom/android/server/appsearch/icing/proto/OptimizeResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/OptimizeResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 92
    .line 93
    .line 94
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 95
    .line 96
    .line 97
    move-result-object p0

    .line 98
    check-cast p0, Lcom/android/server/appsearch/icing/proto/OptimizeResultProto;

    .line 99
    .line 100
    return-object p0
.end method

.method public final persistToDisk(Lcom/android/server/appsearch/icing/proto/PersistType$Code;)Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto;
    .registers 4

    .line 1
    iget-object p0, p0, Lcom/google/android/icing/IcingSearchEngine;->icingSearchEngineImpl:Lcom/google/android/icing/IcingSearchEngineImpl;

    .line 2
    .line 3
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/PersistType$Code;->getNumber()I

    .line 4
    .line 5
    .line 6
    move-result p1

    .line 7
    invoke-virtual {p0, p1}, Lcom/google/android/icing/IcingSearchEngineImpl;->persistToDisk(I)[B

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    sget-object p1, Lcom/google/android/icing/IcingSearchEngineUtils;->EXTENSION_REGISTRY_LITE:Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;

    .line 12
    .line 13
    sget-object p1, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->INTERNAL:Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 14
    .line 15
    const-string v0, "IcingSearchEngineUtils"

    .line 16
    .line 17
    if-nez p0, :cond_39

    .line 18
    .line 19
    const-string p0, "Received null PersistToDiskResultProto from native."

    .line 20
    .line 21
    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 22
    .line 23
    .line 24
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto$Builder;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;->setCode$1(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 36
    .line 37
    .line 38
    iget-object p1, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 39
    .line 40
    check-cast p1, Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto;

    .line 41
    .line 42
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 43
    .line 44
    .line 45
    move-result-object v0

    .line 46
    check-cast v0, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 47
    .line 48
    invoke-static {p1, v0}, Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 49
    .line 50
    .line 51
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 52
    .line 53
    .line 54
    move-result-object p0

    .line 55
    check-cast p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto;

    .line 56
    .line 57
    return-object p0

    .line 58
    :cond_39
    :try_start_39
    sget-object v1, Lcom/google/android/icing/IcingSearchEngineUtils;->EXTENSION_REGISTRY_LITE:Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;

    .line 59
    .line 60
    invoke-static {p0, v1}, Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto;->parseFrom([BLcom/android/server/appsearch/protobuf/ExtensionRegistryLite;)Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto;

    .line 61
    .line 62
    .line 63
    move-result-object p0
    :try_end_3f
    .catch Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException; {:try_start_39 .. :try_end_3f} :catch_40

    .line 64
    return-object p0

    .line 65
    :catch_40
    move-exception p0

    .line 66
    const-string v1, "Error parsing PersistToDiskResultProto."

    .line 67
    .line 68
    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 69
    .line 70
    .line 71
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto$Builder;

    .line 72
    .line 73
    .line 74
    move-result-object p0

    .line 75
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;

    .line 76
    .line 77
    .line 78
    move-result-object v0

    .line 79
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;->setCode$1(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 80
    .line 81
    .line 82
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 83
    .line 84
    .line 85
    iget-object p1, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 86
    .line 87
    check-cast p1, Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto;

    .line 88
    .line 89
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 90
    .line 91
    .line 92
    move-result-object v0

    .line 93
    check-cast v0, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 94
    .line 95
    invoke-static {p1, v0}, Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 96
    .line 97
    .line 98
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 99
    .line 100
    .line 101
    move-result-object p0

    .line 102
    check-cast p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto;

    .line 103
    .line 104
    return-object p0
.end method

.method public final put(Lcom/android/server/appsearch/icing/proto/DocumentProto;)Lcom/android/server/appsearch/icing/proto/PutResultProto;
    .registers 4

    .line 1
    iget-object p0, p0, Lcom/google/android/icing/IcingSearchEngine;->icingSearchEngineImpl:Lcom/google/android/icing/IcingSearchEngineImpl;

    .line 2
    .line 3
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->toByteArray()[B

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {p0, p1}, Lcom/google/android/icing/IcingSearchEngineImpl;->put([B)[B

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    sget-object p1, Lcom/google/android/icing/IcingSearchEngineUtils;->EXTENSION_REGISTRY_LITE:Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;

    .line 12
    .line 13
    sget-object p1, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->INTERNAL:Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 14
    .line 15
    const-string v0, "IcingSearchEngineUtils"

    .line 16
    .line 17
    if-nez p0, :cond_39

    .line 18
    .line 19
    const-string p0, "Received null PutResultProto from native."

    .line 20
    .line 21
    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 22
    .line 23
    .line 24
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/PutResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/PutResultProto$Builder;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;->setCode$1(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 36
    .line 37
    .line 38
    iget-object p1, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 39
    .line 40
    check-cast p1, Lcom/android/server/appsearch/icing/proto/PutResultProto;

    .line 41
    .line 42
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 43
    .line 44
    .line 45
    move-result-object v0

    .line 46
    check-cast v0, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 47
    .line 48
    invoke-static {p1, v0}, Lcom/android/server/appsearch/icing/proto/PutResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/PutResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 49
    .line 50
    .line 51
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 52
    .line 53
    .line 54
    move-result-object p0

    .line 55
    check-cast p0, Lcom/android/server/appsearch/icing/proto/PutResultProto;

    .line 56
    .line 57
    return-object p0

    .line 58
    :cond_39
    :try_start_39
    sget-object v1, Lcom/google/android/icing/IcingSearchEngineUtils;->EXTENSION_REGISTRY_LITE:Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;

    .line 59
    .line 60
    invoke-static {p0, v1}, Lcom/android/server/appsearch/icing/proto/PutResultProto;->parseFrom([BLcom/android/server/appsearch/protobuf/ExtensionRegistryLite;)Lcom/android/server/appsearch/icing/proto/PutResultProto;

    .line 61
    .line 62
    .line 63
    move-result-object p0
    :try_end_3f
    .catch Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException; {:try_start_39 .. :try_end_3f} :catch_40

    .line 64
    return-object p0

    .line 65
    :catch_40
    move-exception p0

    .line 66
    const-string v1, "Error parsing PutResultProto."

    .line 67
    .line 68
    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 69
    .line 70
    .line 71
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/PutResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/PutResultProto$Builder;

    .line 72
    .line 73
    .line 74
    move-result-object p0

    .line 75
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;

    .line 76
    .line 77
    .line 78
    move-result-object v0

    .line 79
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;->setCode$1(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 80
    .line 81
    .line 82
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 83
    .line 84
    .line 85
    iget-object p1, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 86
    .line 87
    check-cast p1, Lcom/android/server/appsearch/icing/proto/PutResultProto;

    .line 88
    .line 89
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 90
    .line 91
    .line 92
    move-result-object v0

    .line 93
    check-cast v0, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 94
    .line 95
    invoke-static {p1, v0}, Lcom/android/server/appsearch/icing/proto/PutResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/PutResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 96
    .line 97
    .line 98
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 99
    .line 100
    .line 101
    move-result-object p0

    .line 102
    check-cast p0, Lcom/android/server/appsearch/icing/proto/PutResultProto;

    .line 103
    .line 104
    return-object p0
.end method

.method public final putBlobInfos(Lcom/android/server/appsearch/icing/proto/BlobProto;)Lcom/android/server/appsearch/icing/proto/BlobProto;
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/google/android/icing/IcingSearchEngine;->icingSearchEngineImpl:Lcom/google/android/icing/IcingSearchEngineImpl;

    .line 2
    .line 3
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->toByteArray()[B

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {p0, p1}, Lcom/google/android/icing/IcingSearchEngineImpl;->putBlobInfos([B)[B

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    invoke-static {p0}, Lcom/google/android/icing/IcingSearchEngineUtils;->byteArrayToBlobProto([B)Lcom/android/server/appsearch/icing/proto/BlobProto;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    return-object p0
.end method

.method public final removeBlob(Lcom/android/server/appsearch/icing/proto/PropertyProto$BlobHandleProto;)Lcom/android/server/appsearch/icing/proto/BlobProto;
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/google/android/icing/IcingSearchEngine;->icingSearchEngineImpl:Lcom/google/android/icing/IcingSearchEngineImpl;

    .line 2
    .line 3
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->toByteArray()[B

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {p0, p1}, Lcom/google/android/icing/IcingSearchEngineImpl;->removeBlob([B)[B

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    invoke-static {p0}, Lcom/google/android/icing/IcingSearchEngineUtils;->byteArrayToBlobProto([B)Lcom/android/server/appsearch/icing/proto/BlobProto;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    return-object p0
.end method

.method public final reportUsage(Lcom/android/server/appsearch/icing/proto/UsageReport;)Lcom/android/server/appsearch/icing/proto/ReportUsageResultProto;
    .registers 4

    .line 1
    iget-object p0, p0, Lcom/google/android/icing/IcingSearchEngine;->icingSearchEngineImpl:Lcom/google/android/icing/IcingSearchEngineImpl;

    .line 2
    .line 3
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->toByteArray()[B

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {p0, p1}, Lcom/google/android/icing/IcingSearchEngineImpl;->reportUsage([B)[B

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    sget-object p1, Lcom/google/android/icing/IcingSearchEngineUtils;->EXTENSION_REGISTRY_LITE:Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;

    .line 12
    .line 13
    sget-object p1, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->INTERNAL:Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 14
    .line 15
    const-string v0, "IcingSearchEngineUtils"

    .line 16
    .line 17
    if-nez p0, :cond_39

    .line 18
    .line 19
    const-string p0, "Received null ReportUsageResultProto from native."

    .line 20
    .line 21
    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 22
    .line 23
    .line 24
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/ReportUsageResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/ReportUsageResultProto$Builder;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;->setCode$1(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 36
    .line 37
    .line 38
    iget-object p1, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 39
    .line 40
    check-cast p1, Lcom/android/server/appsearch/icing/proto/ReportUsageResultProto;

    .line 41
    .line 42
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 43
    .line 44
    .line 45
    move-result-object v0

    .line 46
    check-cast v0, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 47
    .line 48
    invoke-static {p1, v0}, Lcom/android/server/appsearch/icing/proto/ReportUsageResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/ReportUsageResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 49
    .line 50
    .line 51
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 52
    .line 53
    .line 54
    move-result-object p0

    .line 55
    check-cast p0, Lcom/android/server/appsearch/icing/proto/ReportUsageResultProto;

    .line 56
    .line 57
    return-object p0

    .line 58
    :cond_39
    :try_start_39
    sget-object v1, Lcom/google/android/icing/IcingSearchEngineUtils;->EXTENSION_REGISTRY_LITE:Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;

    .line 59
    .line 60
    invoke-static {p0, v1}, Lcom/android/server/appsearch/icing/proto/ReportUsageResultProto;->parseFrom([BLcom/android/server/appsearch/protobuf/ExtensionRegistryLite;)Lcom/android/server/appsearch/icing/proto/ReportUsageResultProto;

    .line 61
    .line 62
    .line 63
    move-result-object p0
    :try_end_3f
    .catch Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException; {:try_start_39 .. :try_end_3f} :catch_40

    .line 64
    return-object p0

    .line 65
    :catch_40
    move-exception p0

    .line 66
    const-string v1, "Error parsing ReportUsageResultProto."

    .line 67
    .line 68
    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 69
    .line 70
    .line 71
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/ReportUsageResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/ReportUsageResultProto$Builder;

    .line 72
    .line 73
    .line 74
    move-result-object p0

    .line 75
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;

    .line 76
    .line 77
    .line 78
    move-result-object v0

    .line 79
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;->setCode$1(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 80
    .line 81
    .line 82
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 83
    .line 84
    .line 85
    iget-object p1, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 86
    .line 87
    check-cast p1, Lcom/android/server/appsearch/icing/proto/ReportUsageResultProto;

    .line 88
    .line 89
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 90
    .line 91
    .line 92
    move-result-object v0

    .line 93
    check-cast v0, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 94
    .line 95
    invoke-static {p1, v0}, Lcom/android/server/appsearch/icing/proto/ReportUsageResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/ReportUsageResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 96
    .line 97
    .line 98
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 99
    .line 100
    .line 101
    move-result-object p0

    .line 102
    check-cast p0, Lcom/android/server/appsearch/icing/proto/ReportUsageResultProto;

    .line 103
    .line 104
    return-object p0
.end method

.method public final reset()Lcom/android/server/appsearch/icing/proto/ResetResultProto;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/google/android/icing/IcingSearchEngine;->icingSearchEngineImpl:Lcom/google/android/icing/IcingSearchEngineImpl;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/google/android/icing/IcingSearchEngineImpl;->reset()[B

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-static {p0}, Lcom/google/android/icing/IcingSearchEngineUtils;->byteArrayToResetResultProto([B)Lcom/android/server/appsearch/icing/proto/ResetResultProto;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    return-object p0
.end method

.method public final search(Lcom/android/server/appsearch/icing/proto/SearchSpecProto;Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;Lcom/android/server/appsearch/icing/proto/ResultSpecProto;)Lcom/android/server/appsearch/icing/proto/SearchResultProto;
    .registers 4

    .line 1
    iget-object p0, p0, Lcom/google/android/icing/IcingSearchEngine;->icingSearchEngineImpl:Lcom/google/android/icing/IcingSearchEngineImpl;

    .line 2
    .line 3
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->toByteArray()[B

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {p2}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->toByteArray()[B

    .line 8
    .line 9
    .line 10
    move-result-object p2

    .line 11
    invoke-virtual {p3}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->toByteArray()[B

    .line 12
    .line 13
    .line 14
    move-result-object p3

    .line 15
    invoke-virtual {p0, p1, p2, p3}, Lcom/google/android/icing/IcingSearchEngineImpl;->search([B[B[B)[B

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    invoke-static {p0}, Lcom/google/android/icing/IcingSearchEngineUtils;->byteArrayToSearchResultProto([B)Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    return-object p0
.end method

.method public final searchSuggestions(Lcom/android/server/appsearch/icing/proto/SuggestionSpecProto;)Lcom/android/server/appsearch/icing/proto/SuggestionResponse;
    .registers 4

    .line 1
    iget-object p0, p0, Lcom/google/android/icing/IcingSearchEngine;->icingSearchEngineImpl:Lcom/google/android/icing/IcingSearchEngineImpl;

    .line 2
    .line 3
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->toByteArray()[B

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {p0, p1}, Lcom/google/android/icing/IcingSearchEngineImpl;->searchSuggestions([B)[B

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    sget-object p1, Lcom/google/android/icing/IcingSearchEngineUtils;->EXTENSION_REGISTRY_LITE:Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;

    .line 12
    .line 13
    sget-object p1, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->INTERNAL:Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 14
    .line 15
    const-string v0, "IcingSearchEngineUtils"

    .line 16
    .line 17
    if-nez p0, :cond_39

    .line 18
    .line 19
    const-string p0, "Received null suggestionResponseBytes from native."

    .line 20
    .line 21
    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 22
    .line 23
    .line 24
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SuggestionResponse;->newBuilder()Lcom/android/server/appsearch/icing/proto/SuggestionResponse$Builder;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;->setCode$1(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 36
    .line 37
    .line 38
    iget-object p1, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 39
    .line 40
    check-cast p1, Lcom/android/server/appsearch/icing/proto/SuggestionResponse;

    .line 41
    .line 42
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 43
    .line 44
    .line 45
    move-result-object v0

    .line 46
    check-cast v0, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 47
    .line 48
    invoke-static {p1, v0}, Lcom/android/server/appsearch/icing/proto/SuggestionResponse;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/SuggestionResponse;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 49
    .line 50
    .line 51
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 52
    .line 53
    .line 54
    move-result-object p0

    .line 55
    check-cast p0, Lcom/android/server/appsearch/icing/proto/SuggestionResponse;

    .line 56
    .line 57
    return-object p0

    .line 58
    :cond_39
    :try_start_39
    sget-object v1, Lcom/google/android/icing/IcingSearchEngineUtils;->EXTENSION_REGISTRY_LITE:Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;

    .line 59
    .line 60
    invoke-static {p0, v1}, Lcom/android/server/appsearch/icing/proto/SuggestionResponse;->parseFrom([BLcom/android/server/appsearch/protobuf/ExtensionRegistryLite;)Lcom/android/server/appsearch/icing/proto/SuggestionResponse;

    .line 61
    .line 62
    .line 63
    move-result-object p0
    :try_end_3f
    .catch Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException; {:try_start_39 .. :try_end_3f} :catch_40

    .line 64
    return-object p0

    .line 65
    :catch_40
    move-exception p0

    .line 66
    const-string v1, "Error parsing suggestionResponseBytes."

    .line 67
    .line 68
    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 69
    .line 70
    .line 71
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SuggestionResponse;->newBuilder()Lcom/android/server/appsearch/icing/proto/SuggestionResponse$Builder;

    .line 72
    .line 73
    .line 74
    move-result-object p0

    .line 75
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;

    .line 76
    .line 77
    .line 78
    move-result-object v0

    .line 79
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;->setCode$1(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 80
    .line 81
    .line 82
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 83
    .line 84
    .line 85
    iget-object p1, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 86
    .line 87
    check-cast p1, Lcom/android/server/appsearch/icing/proto/SuggestionResponse;

    .line 88
    .line 89
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 90
    .line 91
    .line 92
    move-result-object v0

    .line 93
    check-cast v0, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 94
    .line 95
    invoke-static {p1, v0}, Lcom/android/server/appsearch/icing/proto/SuggestionResponse;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/SuggestionResponse;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 96
    .line 97
    .line 98
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 99
    .line 100
    .line 101
    move-result-object p0

    .line 102
    check-cast p0, Lcom/android/server/appsearch/icing/proto/SuggestionResponse;

    .line 103
    .line 104
    return-object p0
.end method

.method public final setSchema(Lcom/android/server/appsearch/icing/proto/SchemaProto;Z)Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;
    .registers 3

    .line 1
    iget-object p0, p0, Lcom/google/android/icing/IcingSearchEngine;->icingSearchEngineImpl:Lcom/google/android/icing/IcingSearchEngineImpl;

    .line 2
    .line 3
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->toByteArray()[B

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {p0, p1, p2}, Lcom/google/android/icing/IcingSearchEngineImpl;->setSchema([BZ)[B

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    invoke-static {p0}, Lcom/google/android/icing/IcingSearchEngineUtils;->byteArrayToSetSchemaResultProto([B)Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    return-object p0
.end method

.method public final setSchemaWithRequestProto(Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;)Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/google/android/icing/IcingSearchEngine;->icingSearchEngineImpl:Lcom/google/android/icing/IcingSearchEngineImpl;

    .line 2
    .line 3
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->toByteArray()[B

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {p0, p1}, Lcom/google/android/icing/IcingSearchEngineImpl;->setSchemaWithRequestProto([B)[B

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    invoke-static {p0}, Lcom/google/android/icing/IcingSearchEngineUtils;->byteArrayToSetSchemaResultProto([B)Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    return-object p0
.end method
