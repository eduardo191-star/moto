.class public final Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;
.super Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field public static final BLOB_STORE_PERSIST_LATENCY_MS_FIELD_NUMBER:I = 0x3

.field private static final DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;

.field public static final DOCUMENT_LOG_CHECKSUM_UPDATE_LATENCY_MS_FIELD_NUMBER:I = 0x7

.field public static final DOCUMENT_LOG_DATA_SYNC_LATENCY_MS_FIELD_NUMBER:I = 0x8

.field public static final DOCUMENT_STORE_CHECKSUM_UPDATE_LATENCY_MS_FIELD_NUMBER:I = 0x6

.field public static final DOCUMENT_STORE_COMPONENTS_PERSIST_LATENCY_MS_FIELD_NUMBER:I = 0x5

.field public static final DOCUMENT_STORE_TOTAL_PERSIST_LATENCY_MS_FIELD_NUMBER:I = 0x4

.field public static final EMBEDDING_INDEX_PERSIST_LATENCY_MS_FIELD_NUMBER:I = 0xd

.field public static final INDEX_PERSIST_LATENCY_MS_FIELD_NUMBER:I = 0xa

.field public static final INTEGER_INDEX_PERSIST_LATENCY_MS_FIELD_NUMBER:I = 0xb

.field public static final LATENCY_MS_FIELD_NUMBER:I = 0x2

.field private static volatile PARSER:Lcom/android/server/appsearch/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final PERSIST_TYPE_FIELD_NUMBER:I = 0x1

.field public static final QUALIFIED_ID_JOIN_INDEX_PERSIST_LATENCY_MS_FIELD_NUMBER:I = 0xc

.field public static final SCHEMA_STORE_PERSIST_LATENCY_MS_FIELD_NUMBER:I = 0x9


# instance fields
.field private bitField0_:I

.field private blobStorePersistLatencyMs_:I

.field private documentLogChecksumUpdateLatencyMs_:I

.field private documentLogDataSyncLatencyMs_:I

.field private documentStoreChecksumUpdateLatencyMs_:I

.field private documentStoreComponentsPersistLatencyMs_:I

.field private documentStoreTotalPersistLatencyMs_:I

.field private embeddingIndexPersistLatencyMs_:I

.field private indexPersistLatencyMs_:I

.field private integerIndexPersistLatencyMs_:I

.field private latencyMs_:I

.field private persistType_:I

.field private qualifiedIdJoinIndexPersistLatencyMs_:I

.field private schemaStorePersistLatencyMs_:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;

    .line 7
    .line 8
    const-class v1, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;

    .line 9
    .line 10
    invoke-static {v1, v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;

    .line 2
    .line 3
    return-object v0
.end method

.method private setBlobStorePersistLatencyMs(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x4

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->blobStorePersistLatencyMs_:I

    .line 8
    .line 9
    return-void
.end method

.method private setDocumentLogChecksumUpdateLatencyMs(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x40

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->documentLogChecksumUpdateLatencyMs_:I

    .line 8
    .line 9
    return-void
.end method

.method private setDocumentLogDataSyncLatencyMs(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x80

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->documentLogDataSyncLatencyMs_:I

    .line 8
    .line 9
    return-void
.end method

.method private setDocumentStoreChecksumUpdateLatencyMs(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x20

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->documentStoreChecksumUpdateLatencyMs_:I

    .line 8
    .line 9
    return-void
.end method

.method private setDocumentStoreComponentsPersistLatencyMs(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x10

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->documentStoreComponentsPersistLatencyMs_:I

    .line 8
    .line 9
    return-void
.end method

.method private setDocumentStoreTotalPersistLatencyMs(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x8

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->documentStoreTotalPersistLatencyMs_:I

    .line 8
    .line 9
    return-void
.end method

.method private setEmbeddingIndexPersistLatencyMs(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x1000

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->embeddingIndexPersistLatencyMs_:I

    .line 8
    .line 9
    return-void
.end method

.method private setIndexPersistLatencyMs(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x200

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->indexPersistLatencyMs_:I

    .line 8
    .line 9
    return-void
.end method

.method private setIntegerIndexPersistLatencyMs(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x400

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->integerIndexPersistLatencyMs_:I

    .line 8
    .line 9
    return-void
.end method

.method private setLatencyMs(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x2

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->latencyMs_:I

    .line 8
    .line 9
    return-void
.end method

.method private setPersistType(Lcom/android/server/appsearch/icing/proto/PersistType$Code;)V
    .registers 2

    .line 1
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/PersistType$Code;->getNumber()I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->persistType_:I

    .line 6
    .line 7
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->bitField0_:I

    .line 8
    .line 9
    or-int/lit8 p1, p1, 0x1

    .line 10
    .line 11
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->bitField0_:I

    .line 12
    .line 13
    return-void
.end method

.method private setQualifiedIdJoinIndexPersistLatencyMs(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x800

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->qualifiedIdJoinIndexPersistLatencyMs_:I

    .line 8
    .line 9
    return-void
.end method

.method private setSchemaStorePersistLatencyMs(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x100

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->schemaStorePersistLatencyMs_:I

    .line 8
    .line 9
    return-void
.end method


# virtual methods
.method public final dynamicMethod(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;
    .registers 18

    .line 1
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Enum;->ordinal()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_6f

    .line 6
    .line 7
    const/4 v1, 0x2

    .line 8
    if-eq v0, v1, :cond_44

    .line 9
    .line 10
    const/4 v1, 0x3

    .line 11
    if-eq v0, v1, :cond_3e

    .line 12
    .line 13
    const/4 v1, 0x4

    .line 14
    if-eq v0, v1, :cond_36

    .line 15
    .line 16
    const/4 v1, 0x5

    .line 17
    if-eq v0, v1, :cond_33

    .line 18
    .line 19
    const/4 v1, 0x6

    .line 20
    if-ne v0, v1, :cond_31

    .line 21
    .line 22
    sget-object v0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 23
    .line 24
    if-nez v0, :cond_30

    .line 25
    .line 26
    const-class v1, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;

    .line 27
    .line 28
    monitor-enter v1

    .line 29
    :try_start_1c
    sget-object v0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 30
    .line 31
    if-nez v0, :cond_2c

    .line 32
    .line 33
    new-instance v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    .line 34
    .line 35
    sget-object v2, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;

    .line 36
    .line 37
    invoke-direct {v0, v2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 38
    .line 39
    .line 40
    sput-object v0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 41
    .line 42
    goto :goto_2c

    .line 43
    :catchall_2a
    move-exception v0

    .line 44
    goto :goto_2e

    .line 45
    :cond_2c
    :goto_2c
    monitor-exit v1

    .line 46
    return-object v0

    .line 47
    :goto_2e
    monitor-exit v1
    :try_end_2f
    .catchall {:try_start_1c .. :try_end_2f} :catchall_2a

    .line 48
    throw v0

    .line 49
    :cond_30
    return-object v0

    .line 50
    :cond_31
    const/4 v0, 0x0

    .line 51
    throw v0

    .line 52
    :cond_33
    sget-object v0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;

    .line 53
    .line 54
    return-object v0

    .line 55
    :cond_36
    new-instance v0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto$Builder;

    .line 56
    .line 57
    sget-object v1, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;

    .line 58
    .line 59
    invoke-direct {v0, v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 60
    .line 61
    .line 62
    return-object v0

    .line 63
    :cond_3e
    new-instance v0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;

    .line 64
    .line 65
    invoke-direct {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;-><init>()V

    .line 66
    .line 67
    .line 68
    return-object v0

    .line 69
    :cond_44
    const-string v1, "bitField0_"

    .line 70
    .line 71
    const-string v2, "persistType_"

    .line 72
    .line 73
    sget-object v3, Lcom/android/server/appsearch/icing/proto/PersistType$Code$CodeVerifier;->INSTANCE:Lcom/android/server/appsearch/icing/proto/PersistType$Code$CodeVerifier;

    .line 74
    .line 75
    const-string v4, "latencyMs_"

    .line 76
    .line 77
    const-string v5, "blobStorePersistLatencyMs_"

    .line 78
    .line 79
    const-string v6, "documentStoreTotalPersistLatencyMs_"

    .line 80
    .line 81
    const-string v7, "documentStoreComponentsPersistLatencyMs_"

    .line 82
    .line 83
    const-string v8, "documentStoreChecksumUpdateLatencyMs_"

    .line 84
    .line 85
    const-string v9, "documentLogChecksumUpdateLatencyMs_"

    .line 86
    .line 87
    const-string v10, "documentLogDataSyncLatencyMs_"

    .line 88
    .line 89
    const-string v11, "schemaStorePersistLatencyMs_"

    .line 90
    .line 91
    const-string v12, "indexPersistLatencyMs_"

    .line 92
    .line 93
    const-string v13, "integerIndexPersistLatencyMs_"

    .line 94
    .line 95
    const-string v14, "qualifiedIdJoinIndexPersistLatencyMs_"

    .line 96
    .line 97
    const-string v15, "embeddingIndexPersistLatencyMs_"

    .line 98
    .line 99
    filled-new-array/range {v1 .. v15}, [Ljava/lang/Object;

    .line 100
    .line 101
    .line 102
    move-result-object v0

    .line 103
    const-string v1, "\u0001\r\u0000\u0001\u0001\r\r\u0000\u0000\u0000\u0001\u180c\u0000\u0002\u1004\u0001\u0003\u1004\u0002\u0004\u1004\u0003\u0005\u1004\u0004\u0006\u1004\u0005\u0007\u1004\u0006\u0008\u1004\u0007\t\u1004\u0008\n\u1004\t\u000b\u1004\n\u000c\u1004\u000b\r\u1004\u000c"

    .line 104
    .line 105
    sget-object v2, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;

    .line 106
    .line 107
    invoke-static {v2, v1, v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/appsearch/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Lcom/android/server/appsearch/protobuf/RawMessageInfo;

    .line 108
    .line 109
    .line 110
    move-result-object v0

    .line 111
    return-object v0

    .line 112
    :cond_6f
    const/4 v0, 0x1

    .line 113
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 114
    .line 115
    .line 116
    move-result-object v0

    .line 117
    return-object v0
.end method

.method public getBlobStorePersistLatencyMs()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->blobStorePersistLatencyMs_:I

    .line 2
    .line 3
    return p0
.end method

.method public getDocumentLogChecksumUpdateLatencyMs()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->documentLogChecksumUpdateLatencyMs_:I

    .line 2
    .line 3
    return p0
.end method

.method public getDocumentLogDataSyncLatencyMs()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->documentLogDataSyncLatencyMs_:I

    .line 2
    .line 3
    return p0
.end method

.method public getDocumentStoreChecksumUpdateLatencyMs()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->documentStoreChecksumUpdateLatencyMs_:I

    .line 2
    .line 3
    return p0
.end method

.method public getDocumentStoreComponentsPersistLatencyMs()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->documentStoreComponentsPersistLatencyMs_:I

    .line 2
    .line 3
    return p0
.end method

.method public getDocumentStoreTotalPersistLatencyMs()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->documentStoreTotalPersistLatencyMs_:I

    .line 2
    .line 3
    return p0
.end method

.method public getEmbeddingIndexPersistLatencyMs()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->embeddingIndexPersistLatencyMs_:I

    .line 2
    .line 3
    return p0
.end method

.method public getIndexPersistLatencyMs()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->indexPersistLatencyMs_:I

    .line 2
    .line 3
    return p0
.end method

.method public getIntegerIndexPersistLatencyMs()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->integerIndexPersistLatencyMs_:I

    .line 2
    .line 3
    return p0
.end method

.method public getLatencyMs()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->latencyMs_:I

    .line 2
    .line 3
    return p0
.end method

.method public getPersistType()Lcom/android/server/appsearch/icing/proto/PersistType$Code;
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->persistType_:I

    .line 2
    .line 3
    invoke-static {p0}, Lcom/android/server/appsearch/icing/proto/PersistType$Code;->forNumber(I)Lcom/android/server/appsearch/icing/proto/PersistType$Code;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-nez p0, :cond_a

    .line 8
    .line 9
    sget-object p0, Lcom/android/server/appsearch/icing/proto/PersistType$Code;->UNKNOWN:Lcom/android/server/appsearch/icing/proto/PersistType$Code;

    .line 10
    .line 11
    :cond_a
    return-object p0
.end method

.method public getQualifiedIdJoinIndexPersistLatencyMs()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->qualifiedIdJoinIndexPersistLatencyMs_:I

    .line 2
    .line 3
    return p0
.end method

.method public getSchemaStorePersistLatencyMs()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->schemaStorePersistLatencyMs_:I

    .line 2
    .line 3
    return p0
.end method

.method public hasBlobStorePersistLatencyMs()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->bitField0_:I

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

.method public hasDocumentLogChecksumUpdateLatencyMs()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->bitField0_:I

    .line 2
    .line 3
    and-int/lit8 p0, p0, 0x40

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

.method public hasDocumentLogDataSyncLatencyMs()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->bitField0_:I

    .line 2
    .line 3
    and-int/lit16 p0, p0, 0x80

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

.method public hasDocumentStoreChecksumUpdateLatencyMs()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->bitField0_:I

    .line 2
    .line 3
    and-int/lit8 p0, p0, 0x20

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

.method public hasDocumentStoreComponentsPersistLatencyMs()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->bitField0_:I

    .line 2
    .line 3
    and-int/lit8 p0, p0, 0x10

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

.method public hasDocumentStoreTotalPersistLatencyMs()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->bitField0_:I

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

.method public hasEmbeddingIndexPersistLatencyMs()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->bitField0_:I

    .line 2
    .line 3
    and-int/lit16 p0, p0, 0x1000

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

.method public hasIndexPersistLatencyMs()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->bitField0_:I

    .line 2
    .line 3
    and-int/lit16 p0, p0, 0x200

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

.method public hasIntegerIndexPersistLatencyMs()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->bitField0_:I

    .line 2
    .line 3
    and-int/lit16 p0, p0, 0x400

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

.method public hasLatencyMs()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->bitField0_:I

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

.method public hasPersistType()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->bitField0_:I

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

.method public hasQualifiedIdJoinIndexPersistLatencyMs()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->bitField0_:I

    .line 2
    .line 3
    and-int/lit16 p0, p0, 0x800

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

.method public hasSchemaStorePersistLatencyMs()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->bitField0_:I

    .line 2
    .line 3
    and-int/lit16 p0, p0, 0x100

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
