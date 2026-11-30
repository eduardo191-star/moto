.class public final Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;
.super Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;

.field public static final DOCUMENT_SIZE_FIELD_NUMBER:I = 0x5

.field public static final DOCUMENT_STORE_LATENCY_MS_FIELD_NUMBER:I = 0x2

.field public static final EMBEDDING_INDEX_LATENCY_MS_FIELD_NUMBER:I = 0xc

.field public static final INDEX_LATENCY_MS_FIELD_NUMBER:I = 0x3

.field public static final INDEX_MERGE_LATENCY_MS_FIELD_NUMBER:I = 0x4

.field public static final INTEGER_INDEX_LATENCY_MS_FIELD_NUMBER:I = 0x8

.field public static final LATENCY_MS_FIELD_NUMBER:I = 0x1

.field public static final LITE_INDEX_SORT_LATENCY_MS_FIELD_NUMBER:I = 0xa

.field public static final METADATA_TERM_INDEX_LATENCY_MS_FIELD_NUMBER:I = 0xb

.field private static volatile PARSER:Lcom/android/server/appsearch/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final QUALIFIED_ID_JOIN_INDEX_LATENCY_MS_FIELD_NUMBER:I = 0x9

.field public static final TERM_INDEX_LATENCY_MS_FIELD_NUMBER:I = 0x7

.field public static final TOKENIZATION_STATS_FIELD_NUMBER:I = 0x6


# instance fields
.field private bitField0_:I

.field private documentSize_:I

.field private documentStoreLatencyMs_:I

.field private embeddingIndexLatencyMs_:I

.field private indexLatencyMs_:I

.field private indexMergeLatencyMs_:I

.field private integerIndexLatencyMs_:I

.field private latencyMs_:I

.field private liteIndexSortLatencyMs_:I

.field private metadataTermIndexLatencyMs_:I

.field private qualifiedIdJoinIndexLatencyMs_:I

.field private termIndexLatencyMs_:I

.field private tokenizationStats_:Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto$TokenizationStats;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;

    .line 7
    .line 8
    const-class v1, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;

    .line 9
    .line 10
    invoke-static {v1, v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;

    .line 2
    .line 3
    return-object v0
.end method

.method private setDocumentSize(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x10

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->documentSize_:I

    .line 8
    .line 9
    return-void
.end method

.method private setDocumentStoreLatencyMs(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x2

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->documentStoreLatencyMs_:I

    .line 8
    .line 9
    return-void
.end method

.method private setEmbeddingIndexLatencyMs(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x800

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->embeddingIndexLatencyMs_:I

    .line 8
    .line 9
    return-void
.end method

.method private setIndexLatencyMs(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x4

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->indexLatencyMs_:I

    .line 8
    .line 9
    return-void
.end method

.method private setIndexMergeLatencyMs(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x8

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->indexMergeLatencyMs_:I

    .line 8
    .line 9
    return-void
.end method

.method private setIntegerIndexLatencyMs(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x80

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->integerIndexLatencyMs_:I

    .line 8
    .line 9
    return-void
.end method

.method private setLatencyMs(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x1

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->latencyMs_:I

    .line 8
    .line 9
    return-void
.end method

.method private setLiteIndexSortLatencyMs(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x200

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->liteIndexSortLatencyMs_:I

    .line 8
    .line 9
    return-void
.end method

.method private setMetadataTermIndexLatencyMs(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x400

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->metadataTermIndexLatencyMs_:I

    .line 8
    .line 9
    return-void
.end method

.method private setQualifiedIdJoinIndexLatencyMs(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x100

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->qualifiedIdJoinIndexLatencyMs_:I

    .line 8
    .line 9
    return-void
.end method

.method private setTermIndexLatencyMs(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x40

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->termIndexLatencyMs_:I

    .line 8
    .line 9
    return-void
.end method

.method private setTokenizationStats(Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto$TokenizationStats;)V
    .registers 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->tokenizationStats_:Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto$TokenizationStats;

    .line 5
    .line 6
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->bitField0_:I

    .line 7
    .line 8
    or-int/lit8 p1, p1, 0x20

    .line 9
    .line 10
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->bitField0_:I

    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final dynamicMethod(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;
    .registers 15

    .line 1
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    if-eqz p0, :cond_6c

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
    sget-object p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 23
    .line 24
    if-nez p0, :cond_31

    .line 25
    .line 26
    const-class p1, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;

    .line 27
    .line 28
    monitor-enter p1

    .line 29
    :try_start_1c
    sget-object p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 30
    .line 31
    if-nez p0, :cond_2d

    .line 32
    .line 33
    new-instance p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    .line 34
    .line 35
    sget-object v0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;

    .line 36
    .line 37
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 38
    .line 39
    .line 40
    sput-object p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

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
    sget-object p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;

    .line 54
    .line 55
    return-object p0

    .line 56
    :cond_37
    new-instance p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto$Builder;

    .line 57
    .line 58
    sget-object p1, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;

    .line 59
    .line 60
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 61
    .line 62
    .line 63
    return-object p0

    .line 64
    :cond_3f
    new-instance p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;

    .line 65
    .line 66
    invoke-direct {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;-><init>()V

    .line 67
    .line 68
    .line 69
    return-object p0

    .line 70
    :cond_45
    const-string v0, "bitField0_"

    .line 71
    .line 72
    const-string v1, "latencyMs_"

    .line 73
    .line 74
    const-string v2, "documentStoreLatencyMs_"

    .line 75
    .line 76
    const-string v3, "indexLatencyMs_"

    .line 77
    .line 78
    const-string v4, "indexMergeLatencyMs_"

    .line 79
    .line 80
    const-string v5, "documentSize_"

    .line 81
    .line 82
    const-string v6, "tokenizationStats_"

    .line 83
    .line 84
    const-string v7, "termIndexLatencyMs_"

    .line 85
    .line 86
    const-string v8, "integerIndexLatencyMs_"

    .line 87
    .line 88
    const-string v9, "qualifiedIdJoinIndexLatencyMs_"

    .line 89
    .line 90
    const-string v10, "liteIndexSortLatencyMs_"

    .line 91
    .line 92
    const-string v11, "metadataTermIndexLatencyMs_"

    .line 93
    .line 94
    const-string v12, "embeddingIndexLatencyMs_"

    .line 95
    .line 96
    filled-new-array/range {v0 .. v12}, [Ljava/lang/Object;

    .line 97
    .line 98
    .line 99
    move-result-object p0

    .line 100
    const-string p1, "\u0001\u000c\u0000\u0001\u0001\u000c\u000c\u0000\u0000\u0000\u0001\u1004\u0000\u0002\u1004\u0001\u0003\u1004\u0002\u0004\u1004\u0003\u0005\u1004\u0004\u0006\u1009\u0005\u0007\u1004\u0006\u0008\u1004\u0007\t\u1004\u0008\n\u1004\t\u000b\u1004\n\u000c\u1004\u000b"

    .line 101
    .line 102
    sget-object v0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;

    .line 103
    .line 104
    invoke-static {v0, p1, p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/appsearch/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Lcom/android/server/appsearch/protobuf/RawMessageInfo;

    .line 105
    .line 106
    .line 107
    move-result-object p0

    .line 108
    return-object p0

    .line 109
    :cond_6c
    const/4 p0, 0x1

    .line 110
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 111
    .line 112
    .line 113
    move-result-object p0

    .line 114
    return-object p0
.end method

.method public getDocumentSize()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->documentSize_:I

    .line 2
    .line 3
    return p0
.end method

.method public getDocumentStoreLatencyMs()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->documentStoreLatencyMs_:I

    .line 2
    .line 3
    return p0
.end method

.method public getEmbeddingIndexLatencyMs()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->embeddingIndexLatencyMs_:I

    .line 2
    .line 3
    return p0
.end method

.method public getIndexLatencyMs()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->indexLatencyMs_:I

    .line 2
    .line 3
    return p0
.end method

.method public getIndexMergeLatencyMs()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->indexMergeLatencyMs_:I

    .line 2
    .line 3
    return p0
.end method

.method public getIntegerIndexLatencyMs()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->integerIndexLatencyMs_:I

    .line 2
    .line 3
    return p0
.end method

.method public getLatencyMs()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->latencyMs_:I

    .line 2
    .line 3
    return p0
.end method

.method public getLiteIndexSortLatencyMs()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->liteIndexSortLatencyMs_:I

    .line 2
    .line 3
    return p0
.end method

.method public getMetadataTermIndexLatencyMs()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->metadataTermIndexLatencyMs_:I

    .line 2
    .line 3
    return p0
.end method

.method public getQualifiedIdJoinIndexLatencyMs()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->qualifiedIdJoinIndexLatencyMs_:I

    .line 2
    .line 3
    return p0
.end method

.method public getTermIndexLatencyMs()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->termIndexLatencyMs_:I

    .line 2
    .line 3
    return p0
.end method

.method public getTokenizationStats()Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto$TokenizationStats;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->tokenizationStats_:Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto$TokenizationStats;

    .line 2
    .line 3
    if-nez p0, :cond_8

    .line 4
    .line 5
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto$TokenizationStats;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto$TokenizationStats;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    :cond_8
    return-object p0
.end method

.method public hasDocumentSize()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->bitField0_:I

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

.method public hasDocumentStoreLatencyMs()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->bitField0_:I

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

.method public hasEmbeddingIndexLatencyMs()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->bitField0_:I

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

.method public hasIndexLatencyMs()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->bitField0_:I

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

.method public hasIndexMergeLatencyMs()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->bitField0_:I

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

.method public hasIntegerIndexLatencyMs()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->bitField0_:I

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

.method public hasLatencyMs()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->bitField0_:I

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

.method public hasLiteIndexSortLatencyMs()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->bitField0_:I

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

.method public hasMetadataTermIndexLatencyMs()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->bitField0_:I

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

.method public hasQualifiedIdJoinIndexLatencyMs()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->bitField0_:I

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

.method public hasTermIndexLatencyMs()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->bitField0_:I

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

.method public hasTokenizationStats()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->bitField0_:I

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
