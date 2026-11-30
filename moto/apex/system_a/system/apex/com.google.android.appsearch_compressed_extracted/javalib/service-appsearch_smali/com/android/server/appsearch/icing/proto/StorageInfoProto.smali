.class public final Lcom/android/server/appsearch/icing/proto/StorageInfoProto;
.super Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/StorageInfoProto;

.field public static final DOCUMENT_STORAGE_INFO_FIELD_NUMBER:I = 0x2

.field public static final INDEX_STORAGE_INFO_FIELD_NUMBER:I = 0x4

.field public static final NAMESPACE_BLOB_STORAGE_INFO_FIELD_NUMBER:I = 0x5

.field private static volatile PARSER:Lcom/android/server/appsearch/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final SCHEMA_STORE_STORAGE_INFO_FIELD_NUMBER:I = 0x3

.field public static final TOTAL_STORAGE_SIZE_FIELD_NUMBER:I = 0x1


# instance fields
.field private bitField0_:I

.field private documentStorageInfo_:Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;

.field private indexStorageInfo_:Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;

.field private namespaceBlobStorageInfo_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field

.field private schemaStoreStorageInfo_:Lcom/android/server/appsearch/icing/proto/SchemaStoreStorageInfoProto;

.field private totalStorageSize_:J


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/StorageInfoProto;

    .line 7
    .line 8
    const-class v1, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;

    .line 9
    .line 10
    invoke-static {v1, v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 1
    invoke-direct {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;-><init>()V

    .line 2
    .line 3
    .line 4
    sget-object v0, Lcom/android/server/appsearch/protobuf/ProtobufArrayList;->EMPTY_LIST:Lcom/android/server/appsearch/protobuf/ProtobufArrayList;

    .line 5
    .line 6
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->namespaceBlobStorageInfo_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 7
    .line 8
    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/appsearch/icing/proto/StorageInfoProto;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/StorageInfoProto;

    .line 2
    .line 3
    return-object v0
.end method

.method public static parseFrom(Ljava/io/InputStream;)Lcom/android/server/appsearch/icing/proto/StorageInfoProto;
    .registers 5

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/StorageInfoProto;

    .line 2
    .line 3
    new-instance v1, Lcom/android/server/appsearch/protobuf/CodedInputStream$StreamDecoder;

    .line 4
    .line 5
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    const v2, 0x7fffffff

    .line 9
    .line 10
    .line 11
    iput v2, v1, Lcom/android/server/appsearch/protobuf/CodedInputStream$StreamDecoder;->currentLimit:I

    .line 12
    .line 13
    sget-object v2, Lcom/android/server/appsearch/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    .line 14
    .line 15
    iput-object p0, v1, Lcom/android/server/appsearch/protobuf/CodedInputStream$StreamDecoder;->input:Ljava/io/InputStream;

    .line 16
    .line 17
    const/16 p0, 0x1000

    .line 18
    .line 19
    new-array p0, p0, [B

    .line 20
    .line 21
    iput-object p0, v1, Lcom/android/server/appsearch/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    .line 22
    .line 23
    const/4 p0, 0x0

    .line 24
    iput p0, v1, Lcom/android/server/appsearch/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 25
    .line 26
    iput p0, v1, Lcom/android/server/appsearch/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 27
    .line 28
    iput p0, v1, Lcom/android/server/appsearch/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    .line 29
    .line 30
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 31
    .line 32
    .line 33
    invoke-static {}, Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;->getEmptyRegistry()Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;

    .line 34
    .line 35
    .line 36
    move-result-object p0

    .line 37
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->newMutableInstance$1()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 38
    .line 39
    .line 40
    move-result-object v0

    .line 41
    :try_start_28
    sget-object v2, Lcom/android/server/appsearch/protobuf/Protobuf;->INSTANCE:Lcom/android/server/appsearch/protobuf/Protobuf;

    .line 42
    .line 43
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 44
    .line 45
    .line 46
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 47
    .line 48
    .line 49
    move-result-object v3

    .line 50
    invoke-virtual {v2, v3}, Lcom/android/server/appsearch/protobuf/Protobuf;->schemaFor(Ljava/lang/Class;)Lcom/android/server/appsearch/protobuf/Schema;

    .line 51
    .line 52
    .line 53
    move-result-object v2

    .line 54
    invoke-static {v1}, Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;->forCodedInput(Lcom/android/server/appsearch/protobuf/CodedInputStream;)Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;

    .line 55
    .line 56
    .line 57
    move-result-object v1

    .line 58
    invoke-interface {v2, v0, v1, p0}, Lcom/android/server/appsearch/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Lcom/android/server/appsearch/protobuf/CodedInputStreamReader;Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;)V

    .line 59
    .line 60
    .line 61
    invoke-interface {v2, v0}, Lcom/android/server/appsearch/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V
    :try_end_3f
    .catch Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException; {:try_start_28 .. :try_end_3f} :catch_49
    .catch Lcom/android/server/appsearch/protobuf/UninitializedMessageException; {:try_start_28 .. :try_end_3f} :catch_47
    .catch Ljava/io/IOException; {:try_start_28 .. :try_end_3f} :catch_45
    .catch Ljava/lang/RuntimeException; {:try_start_28 .. :try_end_3f} :catch_4b

    .line 62
    .line 63
    .line 64
    invoke-static {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->checkMessageInitialized(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 65
    .line 66
    .line 67
    check-cast v0, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;

    .line 68
    .line 69
    return-object v0

    .line 70
    :catch_45
    move-exception p0

    .line 71
    goto :goto_5c

    .line 72
    :catch_47
    move-exception p0

    .line 73
    goto :goto_74

    .line 74
    :catch_49
    move-exception p0

    .line 75
    goto :goto_81

    .line 76
    :catch_4b
    move-exception p0

    .line 77
    invoke-virtual {p0}, Ljava/lang/RuntimeException;->getCause()Ljava/lang/Throwable;

    .line 78
    .line 79
    .line 80
    move-result-object v0

    .line 81
    instance-of v0, v0, Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;

    .line 82
    .line 83
    if-eqz v0, :cond_5b

    .line 84
    .line 85
    invoke-virtual {p0}, Ljava/lang/RuntimeException;->getCause()Ljava/lang/Throwable;

    .line 86
    .line 87
    .line 88
    move-result-object p0

    .line 89
    check-cast p0, Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;

    .line 90
    .line 91
    throw p0

    .line 92
    :cond_5b
    throw p0

    .line 93
    :goto_5c
    invoke-virtual {p0}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    .line 94
    .line 95
    .line 96
    move-result-object v1

    .line 97
    instance-of v1, v1, Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;

    .line 98
    .line 99
    if-eqz v1, :cond_6b

    .line 100
    .line 101
    invoke-virtual {p0}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    .line 102
    .line 103
    .line 104
    move-result-object p0

    .line 105
    check-cast p0, Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;

    .line 106
    .line 107
    throw p0

    .line 108
    :cond_6b
    new-instance v1, Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;

    .line 109
    .line 110
    invoke-direct {v1, p0}, Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;-><init>(Ljava/io/IOException;)V

    .line 111
    .line 112
    .line 113
    invoke-virtual {v1, v0}, Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;->setUnfinishedMessage(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 114
    .line 115
    .line 116
    throw v1

    .line 117
    :goto_74
    new-instance v1, Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;

    .line 118
    .line 119
    invoke-virtual {p0}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    .line 120
    .line 121
    .line 122
    move-result-object p0

    .line 123
    invoke-direct {v1, p0}, Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;-><init>(Ljava/lang/String;)V

    .line 124
    .line 125
    .line 126
    invoke-virtual {v1, v0}, Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;->setUnfinishedMessage(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 127
    .line 128
    .line 129
    throw v1

    .line 130
    :goto_81
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;->getThrownFromInputStream()Z

    .line 131
    .line 132
    .line 133
    move-result v1

    .line 134
    if-eqz v1, :cond_8d

    .line 135
    .line 136
    new-instance v1, Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;

    .line 137
    .line 138
    invoke-direct {v1, p0}, Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;-><init>(Ljava/io/IOException;)V

    .line 139
    .line 140
    .line 141
    move-object p0, v1

    .line 142
    :cond_8d
    invoke-virtual {p0, v0}, Lcom/android/server/appsearch/protobuf/InvalidProtocolBufferException;->setUnfinishedMessage(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 143
    .line 144
    .line 145
    throw p0
.end method

.method private setDocumentStorageInfo(Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;)V
    .registers 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->documentStorageInfo_:Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;

    .line 5
    .line 6
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->bitField0_:I

    .line 7
    .line 8
    or-int/lit8 p1, p1, 0x2

    .line 9
    .line 10
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->bitField0_:I

    .line 11
    .line 12
    return-void
.end method

.method private setIndexStorageInfo(Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;)V
    .registers 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->indexStorageInfo_:Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;

    .line 5
    .line 6
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->bitField0_:I

    .line 7
    .line 8
    or-int/lit8 p1, p1, 0x8

    .line 9
    .line 10
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->bitField0_:I

    .line 11
    .line 12
    return-void
.end method

.method private setSchemaStoreStorageInfo(Lcom/android/server/appsearch/icing/proto/SchemaStoreStorageInfoProto;)V
    .registers 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->schemaStoreStorageInfo_:Lcom/android/server/appsearch/icing/proto/SchemaStoreStorageInfoProto;

    .line 5
    .line 6
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->bitField0_:I

    .line 7
    .line 8
    or-int/lit8 p1, p1, 0x4

    .line 9
    .line 10
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->bitField0_:I

    .line 11
    .line 12
    return-void
.end method

.method private setTotalStorageSize(J)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x1

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->bitField0_:I

    .line 6
    .line 7
    iput-wide p1, p0, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->totalStorageSize_:J

    .line 8
    .line 9
    return-void
.end method


# virtual methods
.method public final dynamicMethod(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;
    .registers 9

    .line 1
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    if-eqz p0, :cond_60

    .line 6
    .line 7
    const/4 p1, 0x2

    .line 8
    if-eq p0, p1, :cond_45

    .line 9
    .line 10
    const/4 p1, 0x3

    .line 11
    if-eq p0, p1, :cond_3f

    .line 12
    .line 13
    const/4 p1, 0x4

    .line 14
    if-eq p0, p1, :cond_37

    .line 15
    .line 16
    const/4 p1, 0x5

    .line 17
    if-eq p0, p1, :cond_34

    .line 18
    .line 19
    const/4 p1, 0x6

    .line 20
    if-ne p0, p1, :cond_32

    .line 21
    .line 22
    sget-object p0, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 23
    .line 24
    if-nez p0, :cond_31

    .line 25
    .line 26
    const-class p1, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;

    .line 27
    .line 28
    monitor-enter p1

    .line 29
    :try_start_1c
    sget-object p0, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 30
    .line 31
    if-nez p0, :cond_2d

    .line 32
    .line 33
    new-instance p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    .line 34
    .line 35
    sget-object v0, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/StorageInfoProto;

    .line 36
    .line 37
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 38
    .line 39
    .line 40
    sput-object p0, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 41
    .line 42
    goto :goto_2d

    .line 43
    :catchall_2a
    move-exception v0

    .line 44
    move-object p0, v0

    .line 45
    goto :goto_2f

    .line 46
    :cond_2d
    :goto_2d
    monitor-exit p1

    .line 47
    return-object p0

    .line 48
    :goto_2f
    monitor-exit p1
    :try_end_30
    .catchall {:try_start_1c .. :try_end_30} :catchall_2a

    .line 49
    throw p0

    .line 50
    :cond_31
    return-object p0

    .line 51
    :cond_32
    const/4 p0, 0x0

    .line 52
    throw p0

    .line 53
    :cond_34
    sget-object p0, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/StorageInfoProto;

    .line 54
    .line 55
    return-object p0

    .line 56
    :cond_37
    new-instance p0, Lcom/android/server/appsearch/icing/proto/StorageInfoProto$Builder;

    .line 57
    .line 58
    sget-object p1, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/StorageInfoProto;

    .line 59
    .line 60
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 61
    .line 62
    .line 63
    return-object p0

    .line 64
    :cond_3f
    new-instance p0, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;

    .line 65
    .line 66
    invoke-direct {p0}, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;-><init>()V

    .line 67
    .line 68
    .line 69
    return-object p0

    .line 70
    :cond_45
    const-string v0, "bitField0_"

    .line 71
    .line 72
    const-string v1, "totalStorageSize_"

    .line 73
    .line 74
    const-string v2, "documentStorageInfo_"

    .line 75
    .line 76
    const-string v3, "schemaStoreStorageInfo_"

    .line 77
    .line 78
    const-string v4, "indexStorageInfo_"

    .line 79
    .line 80
    const-string v5, "namespaceBlobStorageInfo_"

    .line 81
    .line 82
    const-class v6, Lcom/android/server/appsearch/icing/proto/NamespaceBlobStorageInfoProto;

    .line 83
    .line 84
    filled-new-array/range {v0 .. v6}, [Ljava/lang/Object;

    .line 85
    .line 86
    .line 87
    move-result-object p0

    .line 88
    const-string p1, "\u0001\u0005\u0000\u0001\u0001\u0005\u0005\u0000\u0001\u0000\u0001\u1002\u0000\u0002\u1009\u0001\u0003\u1009\u0002\u0004\u1009\u0003\u0005\u001b"

    .line 89
    .line 90
    sget-object v0, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/StorageInfoProto;

    .line 91
    .line 92
    invoke-static {v0, p1, p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/appsearch/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Lcom/android/server/appsearch/protobuf/RawMessageInfo;

    .line 93
    .line 94
    .line 95
    move-result-object p0

    .line 96
    return-object p0

    .line 97
    :cond_60
    const/4 p0, 0x1

    .line 98
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 99
    .line 100
    .line 101
    move-result-object p0

    .line 102
    return-object p0
.end method

.method public getDocumentStorageInfo()Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->documentStorageInfo_:Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;

    .line 2
    .line 3
    if-nez p0, :cond_8

    .line 4
    .line 5
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    :cond_8
    return-object p0
.end method

.method public getIndexStorageInfo()Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->indexStorageInfo_:Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;

    .line 2
    .line 3
    if-nez p0, :cond_8

    .line 4
    .line 5
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    :cond_8
    return-object p0
.end method

.method public getNamespaceBlobStorageInfoCount()I
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->namespaceBlobStorageInfo_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public getNamespaceBlobStorageInfoList()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/server/appsearch/icing/proto/NamespaceBlobStorageInfoProto;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->namespaceBlobStorageInfo_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public getNamespaceBlobStorageInfoOrBuilderList()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->namespaceBlobStorageInfo_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public getSchemaStoreStorageInfo()Lcom/android/server/appsearch/icing/proto/SchemaStoreStorageInfoProto;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->schemaStoreStorageInfo_:Lcom/android/server/appsearch/icing/proto/SchemaStoreStorageInfoProto;

    .line 2
    .line 3
    if-nez p0, :cond_8

    .line 4
    .line 5
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SchemaStoreStorageInfoProto;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/SchemaStoreStorageInfoProto;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    :cond_8
    return-object p0
.end method

.method public getTotalStorageSize()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->totalStorageSize_:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public hasDocumentStorageInfo()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    and-int/lit8 p0, p0, 0x2

    .line 4
    .line 5
    if-eqz p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public hasIndexStorageInfo()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    and-int/lit8 p0, p0, 0x8

    .line 4
    .line 5
    if-eqz p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public hasSchemaStoreStorageInfo()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    and-int/lit8 p0, p0, 0x4

    .line 4
    .line 5
    if-eqz p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public hasTotalStorageSize()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->bitField0_:I

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    and-int/2addr p0, v0

    .line 5
    if-eqz p0, :cond_7

    .line 6
    .line 7
    return v0

    .line 8
    :cond_7
    const/4 p0, 0x0

    .line 9
    return p0
.end method
