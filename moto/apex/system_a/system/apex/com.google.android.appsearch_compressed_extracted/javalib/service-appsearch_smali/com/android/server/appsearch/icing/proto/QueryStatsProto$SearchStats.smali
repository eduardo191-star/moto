.class public final Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;
.super Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;

.field public static final IS_NUMERIC_QUERY_FIELD_NUMBER:I = 0x9

.field public static final NUM_DOCUMENTS_SCORED_FIELD_NUMBER:I = 0x6

.field public static final NUM_EMBEDDING_BYTES_READ_FIELD_NUMBER:I = 0x13

.field public static final NUM_EMBEDDING_SHARDS_READ_FIELD_NUMBER:I = 0x12

.field public static final NUM_FETCHED_HITS_INTEGER_INDEX_FIELD_NUMBER:I = 0xc

.field public static final NUM_FETCHED_HITS_LITE_INDEX_FIELD_NUMBER:I = 0xa

.field public static final NUM_FETCHED_HITS_MAIN_INDEX_FIELD_NUMBER:I = 0xb

.field public static final NUM_NAMESPACES_FILTERED_FIELD_NUMBER:I = 0x3

.field public static final NUM_QUANTIZED_EMBEDDINGS_SCORED_FIELD_NUMBER:I = 0x11

.field public static final NUM_SCHEMA_TYPES_FILTERED_FIELD_NUMBER:I = 0x4

.field public static final NUM_TERMS_FIELD_NUMBER:I = 0x2

.field public static final NUM_UNQUANTIZED_EMBEDDINGS_SCORED_FIELD_NUMBER:I = 0x10

.field private static volatile PARSER:Lcom/android/server/appsearch/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final PARSE_QUERY_LATENCY_MS_FIELD_NUMBER:I = 0x7

.field public static final QUERY_LENGTH_FIELD_NUMBER:I = 0x1

.field public static final QUERY_PROCESSOR_LEXER_EXTRACT_TOKEN_LATENCY_MS_FIELD_NUMBER:I = 0xd

.field public static final QUERY_PROCESSOR_PARSER_CONSUME_QUERY_LATENCY_MS_FIELD_NUMBER:I = 0xe

.field public static final QUERY_PROCESSOR_QUERY_VISITOR_LATENCY_MS_FIELD_NUMBER:I = 0xf

.field public static final RANKING_STRATEGY_FIELD_NUMBER:I = 0x5

.field public static final SCORING_LATENCY_MS_FIELD_NUMBER:I = 0x8


# instance fields
.field private bitField0_:I

.field private isNumericQuery_:Z

.field private numDocumentsScored_:I

.field private numEmbeddingBytesRead_:J

.field private numEmbeddingShardsRead_:I

.field private numFetchedHitsIntegerIndex_:I

.field private numFetchedHitsLiteIndex_:I

.field private numFetchedHitsMainIndex_:I

.field private numNamespacesFiltered_:I

.field private numQuantizedEmbeddingsScored_:I

.field private numSchemaTypesFiltered_:I

.field private numTerms_:I

.field private numUnquantizedEmbeddingsScored_:I

.field private parseQueryLatencyMs_:I

.field private queryLength_:I

.field private queryProcessorLexerExtractTokenLatencyMs_:I

.field private queryProcessorParserConsumeQueryLatencyMs_:I

.field private queryProcessorQueryVisitorLatencyMs_:I

.field private rankingStrategy_:I

.field private scoringLatencyMs_:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;

    .line 7
    .line 8
    const-class v1, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;

    .line 9
    .line 10
    invoke-static {v1, v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;

    .line 2
    .line 3
    return-object v0
.end method

.method private setIsNumericQuery(Z)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x100

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

    .line 6
    .line 7
    iput-boolean p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->isNumericQuery_:Z

    .line 8
    .line 9
    return-void
.end method

.method private setNumDocumentsScored(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x20

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->numDocumentsScored_:I

    .line 8
    .line 9
    return-void
.end method

.method private setNumEmbeddingBytesRead(J)V
    .registers 5

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

    .line 2
    .line 3
    const/high16 v1, 0x40000

    .line 4
    .line 5
    or-int/2addr v0, v1

    .line 6
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

    .line 7
    .line 8
    iput-wide p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->numEmbeddingBytesRead_:J

    .line 9
    .line 10
    return-void
.end method

.method private setNumEmbeddingShardsRead(I)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

    .line 2
    .line 3
    const/high16 v1, 0x20000

    .line 4
    .line 5
    or-int/2addr v0, v1

    .line 6
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->numEmbeddingShardsRead_:I

    .line 9
    .line 10
    return-void
.end method

.method private setNumFetchedHitsIntegerIndex(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x800

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->numFetchedHitsIntegerIndex_:I

    .line 8
    .line 9
    return-void
.end method

.method private setNumFetchedHitsLiteIndex(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x200

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->numFetchedHitsLiteIndex_:I

    .line 8
    .line 9
    return-void
.end method

.method private setNumFetchedHitsMainIndex(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x400

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->numFetchedHitsMainIndex_:I

    .line 8
    .line 9
    return-void
.end method

.method private setNumNamespacesFiltered(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x4

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->numNamespacesFiltered_:I

    .line 8
    .line 9
    return-void
.end method

.method private setNumQuantizedEmbeddingsScored(I)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

    .line 2
    .line 3
    const/high16 v1, 0x10000

    .line 4
    .line 5
    or-int/2addr v0, v1

    .line 6
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->numQuantizedEmbeddingsScored_:I

    .line 9
    .line 10
    return-void
.end method

.method private setNumSchemaTypesFiltered(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x8

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->numSchemaTypesFiltered_:I

    .line 8
    .line 9
    return-void
.end method

.method private setNumTerms(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x2

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->numTerms_:I

    .line 8
    .line 9
    return-void
.end method

.method private setNumUnquantizedEmbeddingsScored(I)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

    .line 2
    .line 3
    const v1, 0x8000

    .line 4
    .line 5
    .line 6
    or-int/2addr v0, v1

    .line 7
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

    .line 8
    .line 9
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->numUnquantizedEmbeddingsScored_:I

    .line 10
    .line 11
    return-void
.end method

.method private setParseQueryLatencyMs(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x40

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->parseQueryLatencyMs_:I

    .line 8
    .line 9
    return-void
.end method

.method private setQueryLength(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x1

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->queryLength_:I

    .line 8
    .line 9
    return-void
.end method

.method private setQueryProcessorLexerExtractTokenLatencyMs(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x1000

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->queryProcessorLexerExtractTokenLatencyMs_:I

    .line 8
    .line 9
    return-void
.end method

.method private setQueryProcessorParserConsumeQueryLatencyMs(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x2000

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->queryProcessorParserConsumeQueryLatencyMs_:I

    .line 8
    .line 9
    return-void
.end method

.method private setQueryProcessorQueryVisitorLatencyMs(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x4000

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->queryProcessorQueryVisitorLatencyMs_:I

    .line 8
    .line 9
    return-void
.end method

.method private setRankingStrategy(Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;)V
    .registers 2

    .line 1
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;->getNumber()I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->rankingStrategy_:I

    .line 6
    .line 7
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

    .line 8
    .line 9
    or-int/lit8 p1, p1, 0x10

    .line 10
    .line 11
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

    .line 12
    .line 13
    return-void
.end method

.method private setScoringLatencyMs(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x80

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->scoringLatencyMs_:I

    .line 8
    .line 9
    return-void
.end method


# virtual methods
.method public final dynamicMethod(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;
    .registers 25

    .line 1
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Enum;->ordinal()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_7b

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
    sget-object v0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 23
    .line 24
    if-nez v0, :cond_30

    .line 25
    .line 26
    const-class v1, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;

    .line 27
    .line 28
    monitor-enter v1

    .line 29
    :try_start_1c
    sget-object v0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 30
    .line 31
    if-nez v0, :cond_2c

    .line 32
    .line 33
    new-instance v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    .line 34
    .line 35
    sget-object v2, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;

    .line 36
    .line 37
    invoke-direct {v0, v2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 38
    .line 39
    .line 40
    sput-object v0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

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
    sget-object v0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;

    .line 53
    .line 54
    return-object v0

    .line 55
    :cond_36
    new-instance v0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats$Builder;

    .line 56
    .line 57
    sget-object v1, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;

    .line 58
    .line 59
    invoke-direct {v0, v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 60
    .line 61
    .line 62
    return-object v0

    .line 63
    :cond_3e
    new-instance v0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;

    .line 64
    .line 65
    invoke-direct {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;-><init>()V

    .line 66
    .line 67
    .line 68
    return-object v0

    .line 69
    :cond_44
    const-string v2, "bitField0_"

    .line 70
    .line 71
    const-string v3, "queryLength_"

    .line 72
    .line 73
    const-string v4, "numTerms_"

    .line 74
    .line 75
    const-string v5, "numNamespacesFiltered_"

    .line 76
    .line 77
    const-string v6, "numSchemaTypesFiltered_"

    .line 78
    .line 79
    const-string v7, "rankingStrategy_"

    .line 80
    .line 81
    sget-object v8, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$Order$Code$CodeVerifier;->INSTANCE$1:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$Order$Code$CodeVerifier;

    .line 82
    .line 83
    const-string v9, "numDocumentsScored_"

    .line 84
    .line 85
    const-string v10, "parseQueryLatencyMs_"

    .line 86
    .line 87
    const-string v11, "scoringLatencyMs_"

    .line 88
    .line 89
    const-string v12, "isNumericQuery_"

    .line 90
    .line 91
    const-string v13, "numFetchedHitsLiteIndex_"

    .line 92
    .line 93
    const-string v14, "numFetchedHitsMainIndex_"

    .line 94
    .line 95
    const-string v15, "numFetchedHitsIntegerIndex_"

    .line 96
    .line 97
    const-string v16, "queryProcessorLexerExtractTokenLatencyMs_"

    .line 98
    .line 99
    const-string v17, "queryProcessorParserConsumeQueryLatencyMs_"

    .line 100
    .line 101
    const-string v18, "queryProcessorQueryVisitorLatencyMs_"

    .line 102
    .line 103
    const-string v19, "numUnquantizedEmbeddingsScored_"

    .line 104
    .line 105
    const-string v20, "numQuantizedEmbeddingsScored_"

    .line 106
    .line 107
    const-string v21, "numEmbeddingShardsRead_"

    .line 108
    .line 109
    const-string v22, "numEmbeddingBytesRead_"

    .line 110
    .line 111
    filled-new-array/range {v2 .. v22}, [Ljava/lang/Object;

    .line 112
    .line 113
    .line 114
    move-result-object v0

    .line 115
    const-string v1, "\u0001\u0013\u0000\u0001\u0001\u0013\u0013\u0000\u0000\u0000\u0001\u1004\u0000\u0002\u1004\u0001\u0003\u1004\u0002\u0004\u1004\u0003\u0005\u180c\u0004\u0006\u1004\u0005\u0007\u1004\u0006\u0008\u1004\u0007\t\u1007\u0008\n\u1004\t\u000b\u1004\n\u000c\u1004\u000b\r\u1004\u000c\u000e\u1004\r\u000f\u1004\u000e\u0010\u1004\u000f\u0011\u1004\u0010\u0012\u1004\u0011\u0013\u1002\u0012"

    .line 116
    .line 117
    sget-object v2, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;

    .line 118
    .line 119
    invoke-static {v2, v1, v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/appsearch/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Lcom/android/server/appsearch/protobuf/RawMessageInfo;

    .line 120
    .line 121
    .line 122
    move-result-object v0

    .line 123
    return-object v0

    .line 124
    :cond_7b
    const/4 v0, 0x1

    .line 125
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 126
    .line 127
    .line 128
    move-result-object v0

    .line 129
    return-object v0
.end method

.method public getIsNumericQuery()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->isNumericQuery_:Z

    .line 2
    .line 3
    return p0
.end method

.method public getNumDocumentsScored()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->numDocumentsScored_:I

    .line 2
    .line 3
    return p0
.end method

.method public getNumEmbeddingBytesRead()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->numEmbeddingBytesRead_:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public getNumEmbeddingShardsRead()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->numEmbeddingShardsRead_:I

    .line 2
    .line 3
    return p0
.end method

.method public getNumFetchedHitsIntegerIndex()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->numFetchedHitsIntegerIndex_:I

    .line 2
    .line 3
    return p0
.end method

.method public getNumFetchedHitsLiteIndex()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->numFetchedHitsLiteIndex_:I

    .line 2
    .line 3
    return p0
.end method

.method public getNumFetchedHitsMainIndex()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->numFetchedHitsMainIndex_:I

    .line 2
    .line 3
    return p0
.end method

.method public getNumNamespacesFiltered()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->numNamespacesFiltered_:I

    .line 2
    .line 3
    return p0
.end method

.method public getNumQuantizedEmbeddingsScored()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->numQuantizedEmbeddingsScored_:I

    .line 2
    .line 3
    return p0
.end method

.method public getNumSchemaTypesFiltered()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->numSchemaTypesFiltered_:I

    .line 2
    .line 3
    return p0
.end method

.method public getNumTerms()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->numTerms_:I

    .line 2
    .line 3
    return p0
.end method

.method public getNumUnquantizedEmbeddingsScored()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->numUnquantizedEmbeddingsScored_:I

    .line 2
    .line 3
    return p0
.end method

.method public getParseQueryLatencyMs()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->parseQueryLatencyMs_:I

    .line 2
    .line 3
    return p0
.end method

.method public getQueryLength()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->queryLength_:I

    .line 2
    .line 3
    return p0
.end method

.method public getQueryProcessorLexerExtractTokenLatencyMs()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->queryProcessorLexerExtractTokenLatencyMs_:I

    .line 2
    .line 3
    return p0
.end method

.method public getQueryProcessorParserConsumeQueryLatencyMs()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->queryProcessorParserConsumeQueryLatencyMs_:I

    .line 2
    .line 3
    return p0
.end method

.method public getQueryProcessorQueryVisitorLatencyMs()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->queryProcessorQueryVisitorLatencyMs_:I

    .line 2
    .line 3
    return p0
.end method

.method public getRankingStrategy()Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->rankingStrategy_:I

    .line 2
    .line 3
    invoke-static {p0}, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;->forNumber(I)Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-nez p0, :cond_a

    .line 8
    .line 9
    sget-object p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;->NONE:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 10
    .line 11
    :cond_a
    return-object p0
.end method

.method public getScoringLatencyMs()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->scoringLatencyMs_:I

    .line 2
    .line 3
    return p0
.end method

.method public hasIsNumericQuery()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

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

.method public hasNumDocumentsScored()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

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

.method public hasNumEmbeddingBytesRead()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

    .line 2
    .line 3
    const/high16 v0, 0x40000

    .line 4
    .line 5
    and-int/2addr p0, v0

    .line 6
    if-eqz p0, :cond_9

    .line 7
    .line 8
    const/4 p0, 0x1

    .line 9
    return p0

    .line 10
    :cond_9
    const/4 p0, 0x0

    .line 11
    return p0
.end method

.method public hasNumEmbeddingShardsRead()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

    .line 2
    .line 3
    const/high16 v0, 0x20000

    .line 4
    .line 5
    and-int/2addr p0, v0

    .line 6
    if-eqz p0, :cond_9

    .line 7
    .line 8
    const/4 p0, 0x1

    .line 9
    return p0

    .line 10
    :cond_9
    const/4 p0, 0x0

    .line 11
    return p0
.end method

.method public hasNumFetchedHitsIntegerIndex()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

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

.method public hasNumFetchedHitsLiteIndex()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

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

.method public hasNumFetchedHitsMainIndex()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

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

.method public hasNumNamespacesFiltered()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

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

.method public hasNumQuantizedEmbeddingsScored()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

    .line 2
    .line 3
    const/high16 v0, 0x10000

    .line 4
    .line 5
    and-int/2addr p0, v0

    .line 6
    if-eqz p0, :cond_9

    .line 7
    .line 8
    const/4 p0, 0x1

    .line 9
    return p0

    .line 10
    :cond_9
    const/4 p0, 0x0

    .line 11
    return p0
.end method

.method public hasNumSchemaTypesFiltered()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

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

.method public hasNumTerms()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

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

.method public hasNumUnquantizedEmbeddingsScored()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

    .line 2
    .line 3
    const v0, 0x8000

    .line 4
    .line 5
    .line 6
    and-int/2addr p0, v0

    .line 7
    if-eqz p0, :cond_a

    .line 8
    .line 9
    const/4 p0, 0x1

    .line 10
    return p0

    .line 11
    :cond_a
    const/4 p0, 0x0

    .line 12
    return p0
.end method

.method public hasParseQueryLatencyMs()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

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

.method public hasQueryLength()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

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

.method public hasQueryProcessorLexerExtractTokenLatencyMs()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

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

.method public hasQueryProcessorParserConsumeQueryLatencyMs()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

    .line 2
    .line 3
    and-int/lit16 p0, p0, 0x2000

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

.method public hasQueryProcessorQueryVisitorLatencyMs()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

    .line 2
    .line 3
    and-int/lit16 p0, p0, 0x4000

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

.method public hasRankingStrategy()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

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

.method public hasScoringLatencyMs()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->bitField0_:I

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
