.class public abstract Lcom/google/android/icing/IcingSearchEngineUtils;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field public static final EXTENSION_REGISTRY_LITE:Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    invoke-static {}, Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;->getEmptyRegistry()Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    sput-object v0, Lcom/google/android/icing/IcingSearchEngineUtils;->EXTENSION_REGISTRY_LITE:Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;

    .line 6
    .line 7
    return-void
.end method

.method public static byteArrayToBlobProto([B)Lcom/android/server/appsearch/icing/proto/BlobProto;
    .registers 5

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->INTERNAL:Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 2
    .line 3
    const-string v1, "IcingSearchEngineUtils"

    .line 4
    .line 5
    if-nez p0, :cond_2d

    .line 6
    .line 7
    const-string p0, "Received null BlobProto from native."

    .line 8
    .line 9
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 10
    .line 11
    .line 12
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/BlobProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    invoke-virtual {v1, v0}, Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;->setCode$1(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 21
    .line 22
    .line 23
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 24
    .line 25
    .line 26
    iget-object v0, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 27
    .line 28
    check-cast v0, Lcom/android/server/appsearch/icing/proto/BlobProto;

    .line 29
    .line 30
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    check-cast v1, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 35
    .line 36
    invoke-static {v0, v1}, Lcom/android/server/appsearch/icing/proto/BlobProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/BlobProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 37
    .line 38
    .line 39
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    check-cast p0, Lcom/android/server/appsearch/icing/proto/BlobProto;

    .line 44
    .line 45
    return-object p0

    .line 46
    :cond_2d
    :try_start_2d
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/BlobProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;

    .line 47
    .line 48
    .line 49
    move-result-object v2

    .line 50
    sget-object v3, Lcom/google/android/icing/IcingSearchEngineUtils;->EXTENSION_REGISTRY_LITE:Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;

    .line 51
    .line 52
    invoke-virtual {v2, p0, v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->mergeFrom([BLcom/android/server/appsearch/protobuf/ExtensionRegistryLite;)V

    .line 53
    .line 54
    .line 55
    invoke-virtual {v2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 56
    .line 57
    .line 58
    move-result-object p0

    .line 59
    check-cast p0, Lcom/android/server/appsearch/icing/proto/BlobProto;
    :try_end_3c
    .catch Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException; {:try_start_2d .. :try_end_3c} :catch_3d

    .line 60
    .line 61
    return-object p0

    .line 62
    :catch_3d
    move-exception p0

    .line 63
    const-string v2, "Error parsing BlobProto."

    .line 64
    .line 65
    invoke-static {v1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 66
    .line 67
    .line 68
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/BlobProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;

    .line 69
    .line 70
    .line 71
    move-result-object p0

    .line 72
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;

    .line 73
    .line 74
    .line 75
    move-result-object v1

    .line 76
    invoke-virtual {v1, v0}, Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;->setCode$1(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 77
    .line 78
    .line 79
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 80
    .line 81
    .line 82
    iget-object v0, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 83
    .line 84
    check-cast v0, Lcom/android/server/appsearch/icing/proto/BlobProto;

    .line 85
    .line 86
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 87
    .line 88
    .line 89
    move-result-object v1

    .line 90
    check-cast v1, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 91
    .line 92
    invoke-static {v0, v1}, Lcom/android/server/appsearch/icing/proto/BlobProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/BlobProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 93
    .line 94
    .line 95
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 96
    .line 97
    .line 98
    move-result-object p0

    .line 99
    check-cast p0, Lcom/android/server/appsearch/icing/proto/BlobProto;

    .line 100
    .line 101
    return-object p0
.end method

.method public static byteArrayToGetSchemaResultProto([B)Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;
    .registers 4

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->INTERNAL:Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 2
    .line 3
    const-string v1, "IcingSearchEngineUtils"

    .line 4
    .line 5
    if-nez p0, :cond_2d

    .line 6
    .line 7
    const-string p0, "Received null GetSchemaResultProto from native."

    .line 8
    .line 9
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 10
    .line 11
    .line 12
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto$Builder;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    invoke-virtual {v1, v0}, Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;->setCode$1(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 21
    .line 22
    .line 23
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 24
    .line 25
    .line 26
    iget-object v0, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 27
    .line 28
    check-cast v0, Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;

    .line 29
    .line 30
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    check-cast v1, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 35
    .line 36
    invoke-static {v0, v1}, Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 37
    .line 38
    .line 39
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    check-cast p0, Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;

    .line 44
    .line 45
    return-object p0

    .line 46
    :cond_2d
    :try_start_2d
    sget-object v2, Lcom/google/android/icing/IcingSearchEngineUtils;->EXTENSION_REGISTRY_LITE:Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;

    .line 47
    .line 48
    invoke-static {p0, v2}, Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;->parseFrom([BLcom/android/server/appsearch/protobuf/ExtensionRegistryLite;)Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;

    .line 49
    .line 50
    .line 51
    move-result-object p0
    :try_end_33
    .catch Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException; {:try_start_2d .. :try_end_33} :catch_34

    .line 52
    return-object p0

    .line 53
    :catch_34
    move-exception p0

    .line 54
    const-string v2, "Error parsing GetSchemaResultProto."

    .line 55
    .line 56
    invoke-static {v1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 57
    .line 58
    .line 59
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto$Builder;

    .line 60
    .line 61
    .line 62
    move-result-object p0

    .line 63
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;

    .line 64
    .line 65
    .line 66
    move-result-object v1

    .line 67
    invoke-virtual {v1, v0}, Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;->setCode$1(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 68
    .line 69
    .line 70
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 71
    .line 72
    .line 73
    iget-object v0, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 74
    .line 75
    check-cast v0, Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;

    .line 76
    .line 77
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 78
    .line 79
    .line 80
    move-result-object v1

    .line 81
    check-cast v1, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 82
    .line 83
    invoke-static {v0, v1}, Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 84
    .line 85
    .line 86
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 87
    .line 88
    .line 89
    move-result-object p0

    .line 90
    check-cast p0, Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;

    .line 91
    .line 92
    return-object p0
.end method

.method public static byteArrayToResetResultProto([B)Lcom/android/server/appsearch/icing/proto/ResetResultProto;
    .registers 4

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->INTERNAL:Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 2
    .line 3
    const-string v1, "IcingSearchEngineUtils"

    .line 4
    .line 5
    if-nez p0, :cond_2d

    .line 6
    .line 7
    const-string p0, "Received null ResetResultProto from native."

    .line 8
    .line 9
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 10
    .line 11
    .line 12
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/ResetResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/ResetResultProto$Builder;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    invoke-virtual {v1, v0}, Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;->setCode$1(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 21
    .line 22
    .line 23
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 24
    .line 25
    .line 26
    iget-object v0, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 27
    .line 28
    check-cast v0, Lcom/android/server/appsearch/icing/proto/ResetResultProto;

    .line 29
    .line 30
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    check-cast v1, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 35
    .line 36
    invoke-static {v0, v1}, Lcom/android/server/appsearch/icing/proto/ResetResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/ResetResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 37
    .line 38
    .line 39
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    check-cast p0, Lcom/android/server/appsearch/icing/proto/ResetResultProto;

    .line 44
    .line 45
    return-object p0

    .line 46
    :cond_2d
    :try_start_2d
    sget-object v2, Lcom/google/android/icing/IcingSearchEngineUtils;->EXTENSION_REGISTRY_LITE:Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;

    .line 47
    .line 48
    invoke-static {p0, v2}, Lcom/android/server/appsearch/icing/proto/ResetResultProto;->parseFrom([BLcom/android/server/appsearch/protobuf/ExtensionRegistryLite;)Lcom/android/server/appsearch/icing/proto/ResetResultProto;

    .line 49
    .line 50
    .line 51
    move-result-object p0
    :try_end_33
    .catch Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException; {:try_start_2d .. :try_end_33} :catch_34

    .line 52
    return-object p0

    .line 53
    :catch_34
    move-exception p0

    .line 54
    const-string v2, "Error parsing ResetResultProto."

    .line 55
    .line 56
    invoke-static {v1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 57
    .line 58
    .line 59
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/ResetResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/ResetResultProto$Builder;

    .line 60
    .line 61
    .line 62
    move-result-object p0

    .line 63
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;

    .line 64
    .line 65
    .line 66
    move-result-object v1

    .line 67
    invoke-virtual {v1, v0}, Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;->setCode$1(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 68
    .line 69
    .line 70
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 71
    .line 72
    .line 73
    iget-object v0, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 74
    .line 75
    check-cast v0, Lcom/android/server/appsearch/icing/proto/ResetResultProto;

    .line 76
    .line 77
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 78
    .line 79
    .line 80
    move-result-object v1

    .line 81
    check-cast v1, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 82
    .line 83
    invoke-static {v0, v1}, Lcom/android/server/appsearch/icing/proto/ResetResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/ResetResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 84
    .line 85
    .line 86
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 87
    .line 88
    .line 89
    move-result-object p0

    .line 90
    check-cast p0, Lcom/android/server/appsearch/icing/proto/ResetResultProto;

    .line 91
    .line 92
    return-object p0
.end method

.method public static byteArrayToSearchResultProto([B)Lcom/android/server/appsearch/icing/proto/SearchResultProto;
    .registers 8

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->INTERNAL:Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 2
    .line 3
    const-string v1, "IcingSearchEngineUtils"

    .line 4
    .line 5
    if-nez p0, :cond_2d

    .line 6
    .line 7
    const-string p0, "Received null SearchResultProto from native."

    .line 8
    .line 9
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 10
    .line 11
    .line 12
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/SearchResultProto$Builder;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    invoke-virtual {v1, v0}, Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;->setCode$1(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 21
    .line 22
    .line 23
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 24
    .line 25
    .line 26
    iget-object v0, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 27
    .line 28
    check-cast v0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    .line 29
    .line 30
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    check-cast v1, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 35
    .line 36
    invoke-static {v0, v1}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/SearchResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 37
    .line 38
    .line 39
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    check-cast p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    .line 44
    .line 45
    return-object p0

    .line 46
    :cond_2d
    :try_start_2d
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/SearchResultProto$Builder;

    .line 47
    .line 48
    .line 49
    move-result-object v2

    .line 50
    sget-object v3, Lcom/google/android/icing/IcingSearchEngineUtils;->EXTENSION_REGISTRY_LITE:Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;

    .line 51
    .line 52
    invoke-virtual {v2, p0, v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->mergeFrom([BLcom/android/server/appsearch/protobuf/ExtensionRegistryLite;)V

    .line 53
    .line 54
    .line 55
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 56
    .line 57
    .line 58
    move-result-wide v3

    .line 59
    iget-object p0, v2, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 60
    .line 61
    check-cast p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    .line 62
    .line 63
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getQueryStats()Lcom/android/server/appsearch/icing/proto/QueryStatsProto;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->getNativeToJavaStartTimestampMs()J

    .line 68
    .line 69
    .line 70
    move-result-wide v5

    .line 71
    sub-long/2addr v3, v5

    .line 72
    long-to-int p0, v3

    .line 73
    iget-object v3, v2, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 74
    .line 75
    check-cast v3, Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    .line 76
    .line 77
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getQueryStats()Lcom/android/server/appsearch/icing/proto/QueryStatsProto;

    .line 78
    .line 79
    .line 80
    move-result-object v3

    .line 81
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->toBuilder()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;

    .line 82
    .line 83
    .line 84
    move-result-object v3

    .line 85
    check-cast v3, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$Builder;

    .line 86
    .line 87
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 88
    .line 89
    .line 90
    iget-object v4, v3, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 91
    .line 92
    check-cast v4, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;

    .line 93
    .line 94
    invoke-static {v4, p0}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->-$$Nest$msetNativeToJavaJniLatencyMs(Lcom/android/server/appsearch/icing/proto/QueryStatsProto;I)V

    .line 95
    .line 96
    .line 97
    invoke-virtual {v2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 98
    .line 99
    .line 100
    iget-object p0, v2, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 101
    .line 102
    check-cast p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    .line 103
    .line 104
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 105
    .line 106
    .line 107
    move-result-object v3

    .line 108
    check-cast v3, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;

    .line 109
    .line 110
    invoke-static {p0, v3}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->-$$Nest$msetQueryStats(Lcom/android/server/appsearch/icing/proto/SearchResultProto;Lcom/android/server/appsearch/icing/proto/QueryStatsProto;)V

    .line 111
    .line 112
    .line 113
    invoke-virtual {v2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 114
    .line 115
    .line 116
    move-result-object p0

    .line 117
    check-cast p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;
    :try_end_76
    .catch Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException; {:try_start_2d .. :try_end_76} :catch_77

    .line 118
    .line 119
    return-object p0

    .line 120
    :catch_77
    move-exception p0

    .line 121
    const-string v2, "Error parsing SearchResultProto."

    .line 122
    .line 123
    invoke-static {v1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 124
    .line 125
    .line 126
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/SearchResultProto$Builder;

    .line 127
    .line 128
    .line 129
    move-result-object p0

    .line 130
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;

    .line 131
    .line 132
    .line 133
    move-result-object v1

    .line 134
    invoke-virtual {v1, v0}, Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;->setCode$1(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 135
    .line 136
    .line 137
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 138
    .line 139
    .line 140
    iget-object v0, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 141
    .line 142
    check-cast v0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    .line 143
    .line 144
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 145
    .line 146
    .line 147
    move-result-object v1

    .line 148
    check-cast v1, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 149
    .line 150
    invoke-static {v0, v1}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/SearchResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 151
    .line 152
    .line 153
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 154
    .line 155
    .line 156
    move-result-object p0

    .line 157
    check-cast p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    .line 158
    .line 159
    return-object p0
.end method

.method public static byteArrayToSetSchemaResultProto([B)Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;
    .registers 4

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->INTERNAL:Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 2
    .line 3
    const-string v1, "IcingSearchEngineUtils"

    .line 4
    .line 5
    if-nez p0, :cond_2d

    .line 6
    .line 7
    const-string p0, "Received null SetSchemaResultProto from native."

    .line 8
    .line 9
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 10
    .line 11
    .line 12
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto$Builder;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    invoke-virtual {v1, v0}, Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;->setCode$1(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 21
    .line 22
    .line 23
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 24
    .line 25
    .line 26
    iget-object v0, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 27
    .line 28
    check-cast v0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;

    .line 29
    .line 30
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    check-cast v1, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 35
    .line 36
    invoke-static {v0, v1}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 37
    .line 38
    .line 39
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    check-cast p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;

    .line 44
    .line 45
    return-object p0

    .line 46
    :cond_2d
    :try_start_2d
    sget-object v2, Lcom/google/android/icing/IcingSearchEngineUtils;->EXTENSION_REGISTRY_LITE:Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;

    .line 47
    .line 48
    invoke-static {p0, v2}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->parseFrom([BLcom/android/server/appsearch/protobuf/ExtensionRegistryLite;)Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;

    .line 49
    .line 50
    .line 51
    move-result-object p0
    :try_end_33
    .catch Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException; {:try_start_2d .. :try_end_33} :catch_34

    .line 52
    return-object p0

    .line 53
    :catch_34
    move-exception p0

    .line 54
    const-string v2, "Error parsing SetSchemaResultProto."

    .line 55
    .line 56
    invoke-static {v1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 57
    .line 58
    .line 59
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto$Builder;

    .line 60
    .line 61
    .line 62
    move-result-object p0

    .line 63
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;

    .line 64
    .line 65
    .line 66
    move-result-object v1

    .line 67
    invoke-virtual {v1, v0}, Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;->setCode$1(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 68
    .line 69
    .line 70
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 71
    .line 72
    .line 73
    iget-object v0, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 74
    .line 75
    check-cast v0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;

    .line 76
    .line 77
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 78
    .line 79
    .line 80
    move-result-object v1

    .line 81
    check-cast v1, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 82
    .line 83
    invoke-static {v0, v1}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 84
    .line 85
    .line 86
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 87
    .line 88
    .line 89
    move-result-object p0

    .line 90
    check-cast p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;

    .line 91
    .line 92
    return-object p0
.end method
