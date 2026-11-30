.class public final Lcom/android/server/appsearch/icing/proto/QueryStatsProto;
.super Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field public static final CHILD_SEARCH_STATS_FIELD_NUMBER:I = 0x19

.field private static final DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/QueryStatsProto;

.field public static final DOCUMENT_RETRIEVAL_LATENCY_MS_FIELD_NUMBER:I = 0xe

.field public static final IS_FIRST_PAGE_FIELD_NUMBER:I = 0x5

.field public static final IS_JOIN_QUERY_FIELD_NUMBER:I = 0x17

.field public static final JAVA_TO_NATIVE_JNI_LATENCY_MS_FIELD_NUMBER:I = 0x13

.field public static final JOIN_LATENCY_MS_FIELD_NUMBER:I = 0x15

.field public static final LATENCY_MS_FIELD_NUMBER:I = 0xa

.field public static final LITE_INDEX_HIT_BUFFER_BYTE_SIZE_FIELD_NUMBER:I = 0x1a

.field public static final LITE_INDEX_HIT_BUFFER_UNSORTED_BYTE_SIZE_FIELD_NUMBER:I = 0x1b

.field public static final LOCK_ACQUISITION_LATENCY_MS_FIELD_NUMBER:I = 0x11

.field public static final NATIVE_TO_JAVA_JNI_LATENCY_MS_FIELD_NUMBER:I = 0x14

.field public static final NATIVE_TO_JAVA_START_TIMESTAMP_MS_FIELD_NUMBER:I = 0x12

.field public static final NUM_DOCUMENTS_SCORED_FIELD_NUMBER:I = 0x8

.field public static final NUM_JOINED_RESULTS_RETURNED_CURRENT_PAGE_FIELD_NUMBER:I = 0x16

.field public static final NUM_NAMESPACES_FILTERED_FIELD_NUMBER:I = 0x2

.field public static final NUM_RESULTS_RETURNED_CURRENT_PAGE_FIELD_NUMBER:I = 0x7

.field public static final NUM_RESULTS_WITH_SNIPPETS_FIELD_NUMBER:I = 0xf

.field public static final NUM_RESULT_STATES_EVICTED_FIELD_NUMBER:I = 0x1d

.field public static final NUM_SCHEMA_TYPES_FILTERED_FIELD_NUMBER:I = 0x3

.field public static final NUM_TERMS_FIELD_NUMBER:I = 0x1

.field public static final PAGE_TOKEN_TYPE_FIELD_NUMBER:I = 0x1c

.field public static final PARENT_SEARCH_STATS_FIELD_NUMBER:I = 0x18

.field private static volatile PARSER:Lcom/android/server/appsearch/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final PARSE_QUERY_LATENCY_MS_FIELD_NUMBER:I = 0xb

.field public static final QUERY_LENGTH_FIELD_NUMBER:I = 0x10

.field public static final RANKING_LATENCY_MS_FIELD_NUMBER:I = 0xd

.field public static final RANKING_STRATEGY_FIELD_NUMBER:I = 0x4

.field public static final REQUESTED_PAGE_SIZE_FIELD_NUMBER:I = 0x6

.field public static final SCORING_LATENCY_MS_FIELD_NUMBER:I = 0xc


# instance fields
.field private bitField0_:I

.field private childSearchStats_:Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;

.field private documentRetrievalLatencyMs_:I

.field private isFirstPage_:Z

.field private isJoinQuery_:Z

.field private javaToNativeJniLatencyMs_:I

.field private joinLatencyMs_:I

.field private latencyMs_:I

.field private liteIndexHitBufferByteSize_:J

.field private liteIndexHitBufferUnsortedByteSize_:J

.field private lockAcquisitionLatencyMs_:I

.field private nativeToJavaJniLatencyMs_:I

.field private nativeToJavaStartTimestampMs_:J

.field private numDocumentsScored_:I

.field private numJoinedResultsReturnedCurrentPage_:I

.field private numNamespacesFiltered_:I

.field private numResultStatesEvicted_:I

.field private numResultsReturnedCurrentPage_:I

.field private numResultsWithSnippets_:I

.field private numSchemaTypesFiltered_:I

.field private numTerms_:I

.field private pageTokenType_:I

.field private parentSearchStats_:Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;

.field private parseQueryLatencyMs_:I

.field private queryLength_:I

.field private rankingLatencyMs_:I

.field private rankingStrategy_:I

.field private requestedPageSize_:I

.field private scoringLatencyMs_:I


# direct methods
.method public static bridge synthetic -$$Nest$msetDocumentRetrievalLatencyMs(Lcom/android/server/appsearch/icing/proto/QueryStatsProto;I)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->setDocumentRetrievalLatencyMs(I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetJavaToNativeJniLatencyMs(Lcom/android/server/appsearch/icing/proto/QueryStatsProto;I)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->setJavaToNativeJniLatencyMs(I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetJoinLatencyMs(Lcom/android/server/appsearch/icing/proto/QueryStatsProto;I)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->setJoinLatencyMs(I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetLatencyMs(Lcom/android/server/appsearch/icing/proto/QueryStatsProto;I)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->setLatencyMs(I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetLockAcquisitionLatencyMs(Lcom/android/server/appsearch/icing/proto/QueryStatsProto;I)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->setLockAcquisitionLatencyMs(I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetNativeToJavaJniLatencyMs(Lcom/android/server/appsearch/icing/proto/QueryStatsProto;I)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->setNativeToJavaJniLatencyMs(I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetNumJoinedResultsReturnedCurrentPage(Lcom/android/server/appsearch/icing/proto/QueryStatsProto;I)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->setNumJoinedResultsReturnedCurrentPage(I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetNumResultStatesEvicted(Lcom/android/server/appsearch/icing/proto/QueryStatsProto;I)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->setNumResultStatesEvicted(I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetNumResultsReturnedCurrentPage(Lcom/android/server/appsearch/icing/proto/QueryStatsProto;I)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->setNumResultsReturnedCurrentPage(I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetNumResultsWithSnippets(Lcom/android/server/appsearch/icing/proto/QueryStatsProto;I)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->setNumResultsWithSnippets(I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetPageTokenType(Lcom/android/server/appsearch/icing/proto/QueryStatsProto;Lcom/android/server/appsearch/icing/proto/QueryStatsProto$PageTokenType$Code;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->setPageTokenType(Lcom/android/server/appsearch/icing/proto/QueryStatsProto$PageTokenType$Code;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetRankingLatencyMs(Lcom/android/server/appsearch/icing/proto/QueryStatsProto;I)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->setRankingLatencyMs(I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/QueryStatsProto;

    .line 7
    .line 8
    const-class v1, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;

    .line 9
    .line 10
    invoke-static {v1, v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/appsearch/icing/proto/QueryStatsProto;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/QueryStatsProto;

    .line 2
    .line 3
    return-object v0
.end method

.method public static newBuilder(Lcom/android/server/appsearch/icing/proto/QueryStatsProto;)Lcom/android/server/appsearch/icing/proto/QueryStatsProto$Builder;
    .registers 3

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/QueryStatsProto;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->defaultInstance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 8
    .line 9
    invoke-virtual {v1, p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->equals(Ljava/lang/Object;)Z

    .line 10
    .line 11
    .line 12
    move-result v1

    .line 13
    if-eqz v1, :cond_f

    .line 14
    .line 15
    goto :goto_17

    .line 16
    :cond_f
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 17
    .line 18
    .line 19
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 20
    .line 21
    invoke-static {v1, p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->mergeFromInstance(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 22
    .line 23
    .line 24
    :goto_17
    check-cast v0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$Builder;

    .line 25
    .line 26
    return-object v0
.end method

.method private setChildSearchStats(Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;)V
    .registers 3

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->childSearchStats_:Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;

    .line 5
    .line 6
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 7
    .line 8
    const/high16 v0, 0x800000

    .line 9
    .line 10
    or-int/2addr p1, v0

    .line 11
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 12
    .line 13
    return-void
.end method

.method private setDocumentRetrievalLatencyMs(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x4000

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->documentRetrievalLatencyMs_:I

    .line 8
    .line 9
    return-void
.end method

.method private setIsFirstPage(Z)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x20

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput-boolean p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->isFirstPage_:Z

    .line 8
    .line 9
    return-void
.end method

.method private setIsJoinQuery(Z)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 2
    .line 3
    const/high16 v1, 0x200000

    .line 4
    .line 5
    or-int/2addr v0, v1

    .line 6
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 7
    .line 8
    iput-boolean p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->isJoinQuery_:Z

    .line 9
    .line 10
    return-void
.end method

.method private setJavaToNativeJniLatencyMs(I)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 2
    .line 3
    const/high16 v1, 0x20000

    .line 4
    .line 5
    or-int/2addr v0, v1

    .line 6
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->javaToNativeJniLatencyMs_:I

    .line 9
    .line 10
    return-void
.end method

.method private setJoinLatencyMs(I)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 2
    .line 3
    const/high16 v1, 0x80000

    .line 4
    .line 5
    or-int/2addr v0, v1

    .line 6
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->joinLatencyMs_:I

    .line 9
    .line 10
    return-void
.end method

.method private setLatencyMs(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x400

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->latencyMs_:I

    .line 8
    .line 9
    return-void
.end method

.method private setLiteIndexHitBufferByteSize(J)V
    .registers 5

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 2
    .line 3
    const/high16 v1, 0x1000000

    .line 4
    .line 5
    or-int/2addr v0, v1

    .line 6
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 7
    .line 8
    iput-wide p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->liteIndexHitBufferByteSize_:J

    .line 9
    .line 10
    return-void
.end method

.method private setLiteIndexHitBufferUnsortedByteSize(J)V
    .registers 5

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 2
    .line 3
    const/high16 v1, 0x2000000

    .line 4
    .line 5
    or-int/2addr v0, v1

    .line 6
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 7
    .line 8
    iput-wide p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->liteIndexHitBufferUnsortedByteSize_:J

    .line 9
    .line 10
    return-void
.end method

.method private setLockAcquisitionLatencyMs(I)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 2
    .line 3
    const v1, 0x8000

    .line 4
    .line 5
    .line 6
    or-int/2addr v0, v1

    .line 7
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 8
    .line 9
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->lockAcquisitionLatencyMs_:I

    .line 10
    .line 11
    return-void
.end method

.method private setNativeToJavaJniLatencyMs(I)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 2
    .line 3
    const/high16 v1, 0x40000

    .line 4
    .line 5
    or-int/2addr v0, v1

    .line 6
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->nativeToJavaJniLatencyMs_:I

    .line 9
    .line 10
    return-void
.end method

.method private setNativeToJavaStartTimestampMs(J)V
    .registers 5

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 2
    .line 3
    const/high16 v1, 0x10000

    .line 4
    .line 5
    or-int/2addr v0, v1

    .line 6
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 7
    .line 8
    iput-wide p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->nativeToJavaStartTimestampMs_:J

    .line 9
    .line 10
    return-void
.end method

.method private setNumDocumentsScored(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x100

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->numDocumentsScored_:I

    .line 8
    .line 9
    return-void
.end method

.method private setNumJoinedResultsReturnedCurrentPage(I)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 2
    .line 3
    const/high16 v1, 0x100000

    .line 4
    .line 5
    or-int/2addr v0, v1

    .line 6
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->numJoinedResultsReturnedCurrentPage_:I

    .line 9
    .line 10
    return-void
.end method

.method private setNumNamespacesFiltered(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x4

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->numNamespacesFiltered_:I

    .line 8
    .line 9
    return-void
.end method

.method private setNumResultStatesEvicted(I)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 2
    .line 3
    const/high16 v1, 0x8000000

    .line 4
    .line 5
    or-int/2addr v0, v1

    .line 6
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->numResultStatesEvicted_:I

    .line 9
    .line 10
    return-void
.end method

.method private setNumResultsReturnedCurrentPage(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x80

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->numResultsReturnedCurrentPage_:I

    .line 8
    .line 9
    return-void
.end method

.method private setNumResultsWithSnippets(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x200

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->numResultsWithSnippets_:I

    .line 8
    .line 9
    return-void
.end method

.method private setNumSchemaTypesFiltered(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x8

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->numSchemaTypesFiltered_:I

    .line 8
    .line 9
    return-void
.end method

.method private setNumTerms(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x2

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->numTerms_:I

    .line 8
    .line 9
    return-void
.end method

.method private setPageTokenType(Lcom/android/server/appsearch/icing/proto/QueryStatsProto$PageTokenType$Code;)V
    .registers 3

    .line 1
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$PageTokenType$Code;->getNumber()I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->pageTokenType_:I

    .line 6
    .line 7
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 8
    .line 9
    const/high16 v0, 0x4000000

    .line 10
    .line 11
    or-int/2addr p1, v0

    .line 12
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 13
    .line 14
    return-void
.end method

.method private setParentSearchStats(Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;)V
    .registers 3

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->parentSearchStats_:Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;

    .line 5
    .line 6
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 7
    .line 8
    const/high16 v0, 0x400000

    .line 9
    .line 10
    or-int/2addr p1, v0

    .line 11
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 12
    .line 13
    return-void
.end method

.method private setParseQueryLatencyMs(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x800

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->parseQueryLatencyMs_:I

    .line 8
    .line 9
    return-void
.end method

.method private setQueryLength(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x1

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->queryLength_:I

    .line 8
    .line 9
    return-void
.end method

.method private setRankingLatencyMs(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x2000

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->rankingLatencyMs_:I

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
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->rankingStrategy_:I

    .line 6
    .line 7
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 8
    .line 9
    or-int/lit8 p1, p1, 0x10

    .line 10
    .line 11
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 12
    .line 13
    return-void
.end method

.method private setRequestedPageSize(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x40

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->requestedPageSize_:I

    .line 8
    .line 9
    return-void
.end method

.method private setScoringLatencyMs(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x1000

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->scoringLatencyMs_:I

    .line 8
    .line 9
    return-void
.end method


# virtual methods
.method public final dynamicMethod(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;
    .registers 35

    .line 1
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Enum;->ordinal()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_8f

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
    sget-object v0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 23
    .line 24
    if-nez v0, :cond_30

    .line 25
    .line 26
    const-class v1, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;

    .line 27
    .line 28
    monitor-enter v1

    .line 29
    :try_start_1c
    sget-object v0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 30
    .line 31
    if-nez v0, :cond_2c

    .line 32
    .line 33
    new-instance v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    .line 34
    .line 35
    sget-object v2, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/QueryStatsProto;

    .line 36
    .line 37
    invoke-direct {v0, v2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 38
    .line 39
    .line 40
    sput-object v0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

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
    sget-object v0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/QueryStatsProto;

    .line 53
    .line 54
    return-object v0

    .line 55
    :cond_36
    new-instance v0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$Builder;

    .line 56
    .line 57
    sget-object v1, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/QueryStatsProto;

    .line 58
    .line 59
    invoke-direct {v0, v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 60
    .line 61
    .line 62
    return-object v0

    .line 63
    :cond_3e
    new-instance v0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;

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
    const-string v3, "numTerms_"

    .line 72
    .line 73
    const-string v4, "numNamespacesFiltered_"

    .line 74
    .line 75
    const-string v5, "numSchemaTypesFiltered_"

    .line 76
    .line 77
    const-string v6, "rankingStrategy_"

    .line 78
    .line 79
    sget-object v7, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$Order$Code$CodeVerifier;->INSTANCE$1:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$Order$Code$CodeVerifier;

    .line 80
    .line 81
    const-string v8, "isFirstPage_"

    .line 82
    .line 83
    const-string v9, "requestedPageSize_"

    .line 84
    .line 85
    const-string v10, "numResultsReturnedCurrentPage_"

    .line 86
    .line 87
    const-string v11, "numDocumentsScored_"

    .line 88
    .line 89
    const-string v12, "latencyMs_"

    .line 90
    .line 91
    const-string v13, "parseQueryLatencyMs_"

    .line 92
    .line 93
    const-string v14, "scoringLatencyMs_"

    .line 94
    .line 95
    const-string v15, "rankingLatencyMs_"

    .line 96
    .line 97
    const-string v16, "documentRetrievalLatencyMs_"

    .line 98
    .line 99
    const-string v17, "numResultsWithSnippets_"

    .line 100
    .line 101
    const-string v18, "queryLength_"

    .line 102
    .line 103
    const-string v19, "lockAcquisitionLatencyMs_"

    .line 104
    .line 105
    const-string v20, "nativeToJavaStartTimestampMs_"

    .line 106
    .line 107
    const-string v21, "javaToNativeJniLatencyMs_"

    .line 108
    .line 109
    const-string v22, "nativeToJavaJniLatencyMs_"

    .line 110
    .line 111
    const-string v23, "joinLatencyMs_"

    .line 112
    .line 113
    const-string v24, "numJoinedResultsReturnedCurrentPage_"

    .line 114
    .line 115
    const-string v25, "isJoinQuery_"

    .line 116
    .line 117
    const-string v26, "parentSearchStats_"

    .line 118
    .line 119
    const-string v27, "childSearchStats_"

    .line 120
    .line 121
    const-string v28, "liteIndexHitBufferByteSize_"

    .line 122
    .line 123
    const-string v29, "liteIndexHitBufferUnsortedByteSize_"

    .line 124
    .line 125
    const-string v30, "pageTokenType_"

    .line 126
    .line 127
    sget-object v31, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$PageTokenType$Code$CodeVerifier;->INSTANCE:Lcom/android/server/appsearch/icing/proto/QueryStatsProto$PageTokenType$Code$CodeVerifier;

    .line 128
    .line 129
    const-string v32, "numResultStatesEvicted_"

    .line 130
    .line 131
    filled-new-array/range {v2 .. v32}, [Ljava/lang/Object;

    .line 132
    .line 133
    .line 134
    move-result-object v0

    .line 135
    const-string v1, "\u0001\u001c\u0000\u0001\u0001\u001d\u001c\u0000\u0000\u0000\u0001\u1004\u0001\u0002\u1004\u0002\u0003\u1004\u0003\u0004\u180c\u0004\u0005\u1007\u0005\u0006\u1004\u0006\u0007\u1004\u0007\u0008\u1004\u0008\n\u1004\n\u000b\u1004\u000b\u000c\u1004\u000c\r\u1004\r\u000e\u1004\u000e\u000f\u1004\t\u0010\u1004\u0000\u0011\u1004\u000f\u0012\u1002\u0010\u0013\u1004\u0011\u0014\u1004\u0012\u0015\u1004\u0013\u0016\u1004\u0014\u0017\u1007\u0015\u0018\u1009\u0016\u0019\u1009\u0017\u001a\u1002\u0018\u001b\u1002\u0019\u001c\u180c\u001a\u001d\u1004\u001b"

    .line 136
    .line 137
    sget-object v2, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/QueryStatsProto;

    .line 138
    .line 139
    invoke-static {v2, v1, v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/appsearch/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Lcom/android/server/appsearch/protobuf/RawMessageInfo;

    .line 140
    .line 141
    .line 142
    move-result-object v0

    .line 143
    return-object v0

    .line 144
    :cond_8f
    const/4 v0, 0x1

    .line 145
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 146
    .line 147
    .line 148
    move-result-object v0

    .line 149
    return-object v0
.end method

.method public getChildSearchStats()Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->childSearchStats_:Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;

    .line 2
    .line 3
    if-nez p0, :cond_8

    .line 4
    .line 5
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    :cond_8
    return-object p0
.end method

.method public getDocumentRetrievalLatencyMs()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->documentRetrievalLatencyMs_:I

    .line 2
    .line 3
    return p0
.end method

.method public getIsFirstPage()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->isFirstPage_:Z

    .line 2
    .line 3
    return p0
.end method

.method public getIsJoinQuery()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->isJoinQuery_:Z

    .line 2
    .line 3
    return p0
.end method

.method public getJavaToNativeJniLatencyMs()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->javaToNativeJniLatencyMs_:I

    .line 2
    .line 3
    return p0
.end method

.method public getJoinLatencyMs()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->joinLatencyMs_:I

    .line 2
    .line 3
    return p0
.end method

.method public getLatencyMs()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->latencyMs_:I

    .line 2
    .line 3
    return p0
.end method

.method public getLiteIndexHitBufferByteSize()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->liteIndexHitBufferByteSize_:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public getLiteIndexHitBufferUnsortedByteSize()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->liteIndexHitBufferUnsortedByteSize_:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public getLockAcquisitionLatencyMs()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->lockAcquisitionLatencyMs_:I

    .line 2
    .line 3
    return p0
.end method

.method public getNativeToJavaJniLatencyMs()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->nativeToJavaJniLatencyMs_:I

    .line 2
    .line 3
    return p0
.end method

.method public getNativeToJavaStartTimestampMs()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->nativeToJavaStartTimestampMs_:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public getNumDocumentsScored()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->numDocumentsScored_:I

    .line 2
    .line 3
    return p0
.end method

.method public getNumJoinedResultsReturnedCurrentPage()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->numJoinedResultsReturnedCurrentPage_:I

    .line 2
    .line 3
    return p0
.end method

.method public getNumNamespacesFiltered()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->numNamespacesFiltered_:I

    .line 2
    .line 3
    return p0
.end method

.method public getNumResultStatesEvicted()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->numResultStatesEvicted_:I

    .line 2
    .line 3
    return p0
.end method

.method public getNumResultsReturnedCurrentPage()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->numResultsReturnedCurrentPage_:I

    .line 2
    .line 3
    return p0
.end method

.method public getNumResultsWithSnippets()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->numResultsWithSnippets_:I

    .line 2
    .line 3
    return p0
.end method

.method public getNumSchemaTypesFiltered()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->numSchemaTypesFiltered_:I

    .line 2
    .line 3
    return p0
.end method

.method public getNumTerms()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->numTerms_:I

    .line 2
    .line 3
    return p0
.end method

.method public getPageTokenType()Lcom/android/server/appsearch/icing/proto/QueryStatsProto$PageTokenType$Code;
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->pageTokenType_:I

    .line 2
    .line 3
    invoke-static {p0}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$PageTokenType$Code;->forNumber(I)Lcom/android/server/appsearch/icing/proto/QueryStatsProto$PageTokenType$Code;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-nez p0, :cond_a

    .line 8
    .line 9
    sget-object p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$PageTokenType$Code;->NONE:Lcom/android/server/appsearch/icing/proto/QueryStatsProto$PageTokenType$Code;

    .line 10
    .line 11
    :cond_a
    return-object p0
.end method

.method public getParentSearchStats()Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->parentSearchStats_:Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;

    .line 2
    .line 3
    if-nez p0, :cond_8

    .line 4
    .line 5
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    :cond_8
    return-object p0
.end method

.method public getParseQueryLatencyMs()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->parseQueryLatencyMs_:I

    .line 2
    .line 3
    return p0
.end method

.method public getQueryLength()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->queryLength_:I

    .line 2
    .line 3
    return p0
.end method

.method public getRankingLatencyMs()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->rankingLatencyMs_:I

    .line 2
    .line 3
    return p0
.end method

.method public getRankingStrategy()Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->rankingStrategy_:I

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

.method public getRequestedPageSize()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->requestedPageSize_:I

    .line 2
    .line 3
    return p0
.end method

.method public getScoringLatencyMs()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->scoringLatencyMs_:I

    .line 2
    .line 3
    return p0
.end method

.method public hasChildSearchStats()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 2
    .line 3
    const/high16 v0, 0x800000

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

.method public hasDocumentRetrievalLatencyMs()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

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

.method public hasIsFirstPage()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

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

.method public hasIsJoinQuery()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 2
    .line 3
    const/high16 v0, 0x200000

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

.method public hasJavaToNativeJniLatencyMs()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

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

.method public hasJoinLatencyMs()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 2
    .line 3
    const/high16 v0, 0x80000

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

.method public hasLatencyMs()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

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

.method public hasLiteIndexHitBufferByteSize()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 2
    .line 3
    const/high16 v0, 0x1000000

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

.method public hasLiteIndexHitBufferUnsortedByteSize()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 2
    .line 3
    const/high16 v0, 0x2000000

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

.method public hasLockAcquisitionLatencyMs()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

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

.method public hasNativeToJavaJniLatencyMs()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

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

.method public hasNativeToJavaStartTimestampMs()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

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

.method public hasNumDocumentsScored()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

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

.method public hasNumJoinedResultsReturnedCurrentPage()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 2
    .line 3
    const/high16 v0, 0x100000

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

.method public hasNumNamespacesFiltered()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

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

.method public hasNumResultStatesEvicted()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 2
    .line 3
    const/high16 v0, 0x8000000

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

.method public hasNumResultsReturnedCurrentPage()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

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

.method public hasNumResultsWithSnippets()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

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

.method public hasNumSchemaTypesFiltered()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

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
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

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

.method public hasPageTokenType()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 2
    .line 3
    const/high16 v0, 0x4000000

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

.method public hasParentSearchStats()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

    .line 2
    .line 3
    const/high16 v0, 0x400000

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

.method public hasParseQueryLatencyMs()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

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

.method public hasQueryLength()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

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

.method public hasRankingLatencyMs()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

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

.method public hasRankingStrategy()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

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

.method public hasRequestedPageSize()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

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

.method public hasScoringLatencyMs()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->bitField0_:I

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
