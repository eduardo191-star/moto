.class public final Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;
.super Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;

.field public static final DOCUMENT_STORE_DATA_STATUS_FIELD_NUMBER:I = 0x8

.field public static final DOCUMENT_STORE_RECOVERY_CAUSE_FIELD_NUMBER:I = 0x2

.field public static final DOCUMENT_STORE_RECOVERY_LATENCY_MS_FIELD_NUMBER:I = 0x5

.field public static final EMBEDDING_INDEX_RESTORATION_CAUSE_FIELD_NUMBER:I = 0xe

.field public static final FAILURE_STAGE_FIELD_NUMBER:I = 0x11

.field public static final ICU_NORMALIZER_CREATION_STATUS_FIELD_NUMBER:I = 0x13

.field public static final ICU_SEGMENTER_CREATION_STATUS_FIELD_NUMBER:I = 0x12

.field public static final INDEX_RESTORATION_CAUSE_FIELD_NUMBER:I = 0x3

.field public static final INDEX_RESTORATION_LATENCY_MS_FIELD_NUMBER:I = 0x6

.field public static final INITIALIZE_ICU_DATA_STATUS_FIELD_NUMBER:I = 0xf

.field public static final INTEGER_INDEX_RESTORATION_CAUSE_FIELD_NUMBER:I = 0xc

.field public static final LATENCY_MS_FIELD_NUMBER:I = 0x1

.field public static final NEXT_EXPIRATION_TIMESTAMP_MS_FIELD_NUMBER:I = 0x14

.field public static final NUM_DOCUMENTS_FIELD_NUMBER:I = 0x9

.field public static final NUM_FAILED_REINDEXED_DOCUMENTS_FIELD_NUMBER:I = 0x10

.field public static final NUM_PREVIOUS_INIT_FAILURES_FIELD_NUMBER:I = 0xb

.field public static final NUM_SCHEMA_TYPES_FIELD_NUMBER:I = 0xa

.field private static volatile PARSER:Lcom/android/server/appsearch/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final QUALIFIED_ID_JOIN_INDEX_RESTORATION_CAUSE_FIELD_NUMBER:I = 0xd

.field public static final SCHEMA_STORE_RECOVERY_CAUSE_FIELD_NUMBER:I = 0x4

.field public static final SCHEMA_STORE_RECOVERY_LATENCY_MS_FIELD_NUMBER:I = 0x7


# instance fields
.field private bitField0_:I

.field private documentStoreDataStatus_:I

.field private documentStoreRecoveryCause_:I

.field private documentStoreRecoveryLatencyMs_:I

.field private embeddingIndexRestorationCause_:I

.field private failureStage_:I

.field private icuNormalizerCreationStatus_:Lcom/android/server/appsearch/icing/proto/StatusProto;

.field private icuSegmenterCreationStatus_:Lcom/android/server/appsearch/icing/proto/StatusProto;

.field private indexRestorationCause_:I

.field private indexRestorationLatencyMs_:I

.field private initializeIcuDataStatus_:Lcom/android/server/appsearch/icing/proto/StatusProto;

.field private integerIndexRestorationCause_:I

.field private latencyMs_:I

.field private nextExpirationTimestampMs_:J

.field private numDocuments_:I

.field private numFailedReindexedDocuments_:I

.field private numPreviousInitFailures_:I

.field private numSchemaTypes_:I

.field private qualifiedIdJoinIndexRestorationCause_:I

.field private schemaStoreRecoveryCause_:I

.field private schemaStoreRecoveryLatencyMs_:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;

    .line 7
    .line 8
    const-class v1, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;

    .line 9
    .line 10
    invoke-static {v1, v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;

    .line 2
    .line 3
    return-object v0
.end method

.method private setDocumentStoreDataStatus(Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$DocumentStoreDataStatus;)V
    .registers 2

    .line 1
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$DocumentStoreDataStatus;->getNumber()I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->documentStoreDataStatus_:I

    .line 6
    .line 7
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

    .line 8
    .line 9
    or-int/lit16 p1, p1, 0x80

    .line 10
    .line 11
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

    .line 12
    .line 13
    return-void
.end method

.method private setDocumentStoreRecoveryCause(Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;)V
    .registers 2

    .line 1
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;->getNumber()I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->documentStoreRecoveryCause_:I

    .line 6
    .line 7
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

    .line 8
    .line 9
    or-int/lit8 p1, p1, 0x2

    .line 10
    .line 11
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

    .line 12
    .line 13
    return-void
.end method

.method private setDocumentStoreRecoveryLatencyMs(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x10

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->documentStoreRecoveryLatencyMs_:I

    .line 8
    .line 9
    return-void
.end method

.method private setEmbeddingIndexRestorationCause(Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;)V
    .registers 2

    .line 1
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;->getNumber()I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->embeddingIndexRestorationCause_:I

    .line 6
    .line 7
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

    .line 8
    .line 9
    or-int/lit16 p1, p1, 0x2000

    .line 10
    .line 11
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

    .line 12
    .line 13
    return-void
.end method

.method private setFailureStage(Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;)V
    .registers 3

    .line 1
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->getNumber()I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->failureStage_:I

    .line 6
    .line 7
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

    .line 8
    .line 9
    const/high16 v0, 0x10000

    .line 10
    .line 11
    or-int/2addr p1, v0

    .line 12
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

    .line 13
    .line 14
    return-void
.end method

.method private setIcuNormalizerCreationStatus(Lcom/android/server/appsearch/icing/proto/StatusProto;)V
    .registers 3

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->icuNormalizerCreationStatus_:Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 5
    .line 6
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

    .line 7
    .line 8
    const/high16 v0, 0x40000

    .line 9
    .line 10
    or-int/2addr p1, v0

    .line 11
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

    .line 12
    .line 13
    return-void
.end method

.method private setIcuSegmenterCreationStatus(Lcom/android/server/appsearch/icing/proto/StatusProto;)V
    .registers 3

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->icuSegmenterCreationStatus_:Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 5
    .line 6
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

    .line 7
    .line 8
    const/high16 v0, 0x20000

    .line 9
    .line 10
    or-int/2addr p1, v0

    .line 11
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

    .line 12
    .line 13
    return-void
.end method

.method private setIndexRestorationCause(Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;)V
    .registers 2

    .line 1
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;->getNumber()I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->indexRestorationCause_:I

    .line 6
    .line 7
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

    .line 8
    .line 9
    or-int/lit8 p1, p1, 0x4

    .line 10
    .line 11
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

    .line 12
    .line 13
    return-void
.end method

.method private setIndexRestorationLatencyMs(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x20

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->indexRestorationLatencyMs_:I

    .line 8
    .line 9
    return-void
.end method

.method private setInitializeIcuDataStatus(Lcom/android/server/appsearch/icing/proto/StatusProto;)V
    .registers 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->initializeIcuDataStatus_:Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 5
    .line 6
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

    .line 7
    .line 8
    or-int/lit16 p1, p1, 0x4000

    .line 9
    .line 10
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

    .line 11
    .line 12
    return-void
.end method

.method private setIntegerIndexRestorationCause(Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;)V
    .registers 2

    .line 1
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;->getNumber()I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->integerIndexRestorationCause_:I

    .line 6
    .line 7
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

    .line 8
    .line 9
    or-int/lit16 p1, p1, 0x800

    .line 10
    .line 11
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

    .line 12
    .line 13
    return-void
.end method

.method private setLatencyMs(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x1

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->latencyMs_:I

    .line 8
    .line 9
    return-void
.end method

.method private setNextExpirationTimestampMs(J)V
    .registers 5

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

    .line 2
    .line 3
    const/high16 v1, 0x80000

    .line 4
    .line 5
    or-int/2addr v0, v1

    .line 6
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

    .line 7
    .line 8
    iput-wide p1, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->nextExpirationTimestampMs_:J

    .line 9
    .line 10
    return-void
.end method

.method private setNumDocuments(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x100

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->numDocuments_:I

    .line 8
    .line 9
    return-void
.end method

.method private setNumFailedReindexedDocuments(I)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

    .line 2
    .line 3
    const v1, 0x8000

    .line 4
    .line 5
    .line 6
    or-int/2addr v0, v1

    .line 7
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

    .line 8
    .line 9
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->numFailedReindexedDocuments_:I

    .line 10
    .line 11
    return-void
.end method

.method private setNumPreviousInitFailures(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x400

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->numPreviousInitFailures_:I

    .line 8
    .line 9
    return-void
.end method

.method private setNumSchemaTypes(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x200

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->numSchemaTypes_:I

    .line 8
    .line 9
    return-void
.end method

.method private setQualifiedIdJoinIndexRestorationCause(Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;)V
    .registers 2

    .line 1
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;->getNumber()I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->qualifiedIdJoinIndexRestorationCause_:I

    .line 6
    .line 7
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

    .line 8
    .line 9
    or-int/lit16 p1, p1, 0x1000

    .line 10
    .line 11
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

    .line 12
    .line 13
    return-void
.end method

.method private setSchemaStoreRecoveryCause(Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;)V
    .registers 2

    .line 1
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;->getNumber()I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->schemaStoreRecoveryCause_:I

    .line 6
    .line 7
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

    .line 8
    .line 9
    or-int/lit8 p1, p1, 0x8

    .line 10
    .line 11
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

    .line 12
    .line 13
    return-void
.end method

.method private setSchemaStoreRecoveryLatencyMs(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x40

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->schemaStoreRecoveryLatencyMs_:I

    .line 8
    .line 9
    return-void
.end method


# virtual methods
.method public final dynamicMethod(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;
    .registers 33

    .line 1
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Enum;->ordinal()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_89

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
    sget-object v0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 23
    .line 24
    if-nez v0, :cond_30

    .line 25
    .line 26
    const-class v1, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;

    .line 27
    .line 28
    monitor-enter v1

    .line 29
    :try_start_1c
    sget-object v0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 30
    .line 31
    if-nez v0, :cond_2c

    .line 32
    .line 33
    new-instance v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    .line 34
    .line 35
    sget-object v2, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;

    .line 36
    .line 37
    invoke-direct {v0, v2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 38
    .line 39
    .line 40
    sput-object v0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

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
    sget-object v0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;

    .line 53
    .line 54
    return-object v0

    .line 55
    :cond_36
    new-instance v0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$Builder;

    .line 56
    .line 57
    sget-object v1, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;

    .line 58
    .line 59
    invoke-direct {v0, v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 60
    .line 61
    .line 62
    return-object v0

    .line 63
    :cond_3e
    new-instance v0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;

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
    const-string v3, "latencyMs_"

    .line 72
    .line 73
    const-string v4, "documentStoreRecoveryCause_"

    .line 74
    .line 75
    sget-object v5, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code$CodeVerifier;->INSTANCE$2:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code$CodeVerifier;

    .line 76
    .line 77
    const-string v6, "indexRestorationCause_"

    .line 78
    .line 79
    const-string v8, "schemaStoreRecoveryCause_"

    .line 80
    .line 81
    const-string v10, "documentStoreRecoveryLatencyMs_"

    .line 82
    .line 83
    const-string v11, "indexRestorationLatencyMs_"

    .line 84
    .line 85
    const-string v12, "schemaStoreRecoveryLatencyMs_"

    .line 86
    .line 87
    const-string v13, "documentStoreDataStatus_"

    .line 88
    .line 89
    sget-object v14, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code$CodeVerifier;->INSTANCE$1:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code$CodeVerifier;

    .line 90
    .line 91
    const-string v15, "numDocuments_"

    .line 92
    .line 93
    const-string v16, "numSchemaTypes_"

    .line 94
    .line 95
    const-string v17, "numPreviousInitFailures_"

    .line 96
    .line 97
    const-string v18, "integerIndexRestorationCause_"

    .line 98
    .line 99
    const-string v20, "qualifiedIdJoinIndexRestorationCause_"

    .line 100
    .line 101
    const-string v22, "embeddingIndexRestorationCause_"

    .line 102
    .line 103
    const-string v24, "initializeIcuDataStatus_"

    .line 104
    .line 105
    const-string v25, "numFailedReindexedDocuments_"

    .line 106
    .line 107
    const-string v26, "failureStage_"

    .line 108
    .line 109
    sget-object v27, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code$CodeVerifier;->INSTANCE:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code$CodeVerifier;

    .line 110
    .line 111
    const-string v28, "icuSegmenterCreationStatus_"

    .line 112
    .line 113
    const-string v29, "icuNormalizerCreationStatus_"

    .line 114
    .line 115
    const-string v30, "nextExpirationTimestampMs_"

    .line 116
    .line 117
    move-object v7, v5

    .line 118
    move-object v9, v5

    .line 119
    move-object/from16 v19, v5

    .line 120
    .line 121
    move-object/from16 v21, v5

    .line 122
    .line 123
    move-object/from16 v23, v5

    .line 124
    .line 125
    filled-new-array/range {v2 .. v30}, [Ljava/lang/Object;

    .line 126
    .line 127
    .line 128
    move-result-object v0

    .line 129
    const-string v1, "\u0001\u0014\u0000\u0001\u0001\u0014\u0014\u0000\u0000\u0000\u0001\u1004\u0000\u0002\u180c\u0001\u0003\u180c\u0002\u0004\u180c\u0003\u0005\u1004\u0004\u0006\u1004\u0005\u0007\u1004\u0006\u0008\u180c\u0007\t\u1004\u0008\n\u1004\t\u000b\u1004\n\u000c\u180c\u000b\r\u180c\u000c\u000e\u180c\r\u000f\u1009\u000e\u0010\u1004\u000f\u0011\u180c\u0010\u0012\u1009\u0011\u0013\u1009\u0012\u0014\u1002\u0013"

    .line 130
    .line 131
    sget-object v2, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;

    .line 132
    .line 133
    invoke-static {v2, v1, v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/appsearch/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Lcom/android/server/appsearch/protobuf/RawMessageInfo;

    .line 134
    .line 135
    .line 136
    move-result-object v0

    .line 137
    return-object v0

    .line 138
    :cond_89
    const/4 v0, 0x1

    .line 139
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 140
    .line 141
    .line 142
    move-result-object v0

    .line 143
    return-object v0
.end method

.method public getDocumentStoreDataStatus()Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$DocumentStoreDataStatus;
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->documentStoreDataStatus_:I

    .line 2
    .line 3
    invoke-static {p0}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$DocumentStoreDataStatus;->forNumber(I)Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$DocumentStoreDataStatus;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-nez p0, :cond_a

    .line 8
    .line 9
    sget-object p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$DocumentStoreDataStatus;->NO_DATA_LOSS:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$DocumentStoreDataStatus;

    .line 10
    .line 11
    :cond_a
    return-object p0
.end method

.method public getDocumentStoreRecoveryCause()Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->documentStoreRecoveryCause_:I

    .line 2
    .line 3
    invoke-static {p0}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;->forNumber(I)Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-nez p0, :cond_a

    .line 8
    .line 9
    sget-object p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;->NONE:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;

    .line 10
    .line 11
    :cond_a
    return-object p0
.end method

.method public getDocumentStoreRecoveryLatencyMs()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->documentStoreRecoveryLatencyMs_:I

    .line 2
    .line 3
    return p0
.end method

.method public getEmbeddingIndexRestorationCause()Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->embeddingIndexRestorationCause_:I

    .line 2
    .line 3
    invoke-static {p0}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;->forNumber(I)Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-nez p0, :cond_a

    .line 8
    .line 9
    sget-object p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;->NONE:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;

    .line 10
    .line 11
    :cond_a
    return-object p0
.end method

.method public getFailureStage()Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->failureStage_:I

    .line 2
    .line 3
    invoke-static {p0}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->forNumber(I)Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-nez p0, :cond_a

    .line 8
    .line 9
    sget-object p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->NONE:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 10
    .line 11
    :cond_a
    return-object p0
.end method

.method public getIcuNormalizerCreationStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->icuNormalizerCreationStatus_:Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 2
    .line 3
    if-nez p0, :cond_8

    .line 4
    .line 5
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    :cond_8
    return-object p0
.end method

.method public getIcuSegmenterCreationStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->icuSegmenterCreationStatus_:Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 2
    .line 3
    if-nez p0, :cond_8

    .line 4
    .line 5
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    :cond_8
    return-object p0
.end method

.method public getIndexRestorationCause()Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->indexRestorationCause_:I

    .line 2
    .line 3
    invoke-static {p0}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;->forNumber(I)Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-nez p0, :cond_a

    .line 8
    .line 9
    sget-object p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;->NONE:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;

    .line 10
    .line 11
    :cond_a
    return-object p0
.end method

.method public getIndexRestorationLatencyMs()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->indexRestorationLatencyMs_:I

    .line 2
    .line 3
    return p0
.end method

.method public getInitializeIcuDataStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->initializeIcuDataStatus_:Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 2
    .line 3
    if-nez p0, :cond_8

    .line 4
    .line 5
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    :cond_8
    return-object p0
.end method

.method public getIntegerIndexRestorationCause()Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->integerIndexRestorationCause_:I

    .line 2
    .line 3
    invoke-static {p0}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;->forNumber(I)Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-nez p0, :cond_a

    .line 8
    .line 9
    sget-object p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;->NONE:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;

    .line 10
    .line 11
    :cond_a
    return-object p0
.end method

.method public getLatencyMs()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->latencyMs_:I

    .line 2
    .line 3
    return p0
.end method

.method public getNextExpirationTimestampMs()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->nextExpirationTimestampMs_:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public getNumDocuments()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->numDocuments_:I

    .line 2
    .line 3
    return p0
.end method

.method public getNumFailedReindexedDocuments()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->numFailedReindexedDocuments_:I

    .line 2
    .line 3
    return p0
.end method

.method public getNumPreviousInitFailures()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->numPreviousInitFailures_:I

    .line 2
    .line 3
    return p0
.end method

.method public getNumSchemaTypes()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->numSchemaTypes_:I

    .line 2
    .line 3
    return p0
.end method

.method public getQualifiedIdJoinIndexRestorationCause()Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->qualifiedIdJoinIndexRestorationCause_:I

    .line 2
    .line 3
    invoke-static {p0}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;->forNumber(I)Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-nez p0, :cond_a

    .line 8
    .line 9
    sget-object p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;->NONE:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;

    .line 10
    .line 11
    :cond_a
    return-object p0
.end method

.method public getSchemaStoreRecoveryCause()Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->schemaStoreRecoveryCause_:I

    .line 2
    .line 3
    invoke-static {p0}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;->forNumber(I)Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-nez p0, :cond_a

    .line 8
    .line 9
    sget-object p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;->NONE:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;

    .line 10
    .line 11
    :cond_a
    return-object p0
.end method

.method public getSchemaStoreRecoveryLatencyMs()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->schemaStoreRecoveryLatencyMs_:I

    .line 2
    .line 3
    return p0
.end method

.method public hasDocumentStoreDataStatus()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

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

.method public hasDocumentStoreRecoveryCause()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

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

.method public hasDocumentStoreRecoveryLatencyMs()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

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

.method public hasEmbeddingIndexRestorationCause()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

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

.method public hasFailureStage()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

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

.method public hasIcuNormalizerCreationStatus()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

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

.method public hasIcuSegmenterCreationStatus()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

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

.method public hasIndexRestorationCause()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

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

.method public hasIndexRestorationLatencyMs()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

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

.method public hasInitializeIcuDataStatus()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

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

.method public hasIntegerIndexRestorationCause()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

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

.method public hasLatencyMs()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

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

.method public hasNextExpirationTimestampMs()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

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

.method public hasNumDocuments()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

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

.method public hasNumFailedReindexedDocuments()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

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

.method public hasNumPreviousInitFailures()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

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

.method public hasNumSchemaTypes()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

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

.method public hasQualifiedIdJoinIndexRestorationCause()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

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

.method public hasSchemaStoreRecoveryCause()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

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

.method public hasSchemaStoreRecoveryLatencyMs()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->bitField0_:I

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
