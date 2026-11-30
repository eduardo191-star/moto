.class public final Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;
.super Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field public static final AFTER_OPTIMIZE_PERSIST_STATS_FIELD_NUMBER:I = 0xf

.field public static final BEFORE_OPTIMIZE_PERSIST_STATS_FIELD_NUMBER:I = 0xe

.field private static final DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;

.field public static final DOCUMENT_STORE_OPTIMIZE_LATENCY_MS_FIELD_NUMBER:I = 0x2

.field public static final INDEX_RESTORATION_LATENCY_MS_FIELD_NUMBER:I = 0x3

.field public static final INDEX_RESTORATION_MODE_FIELD_NUMBER:I = 0xa

.field public static final LATENCY_MS_FIELD_NUMBER:I = 0x1

.field public static final NUM_DELETED_DOCUMENTS_FIELD_NUMBER:I = 0x5

.field public static final NUM_DELETED_NAMESPACES_FIELD_NUMBER:I = 0xc

.field public static final NUM_EXPIRED_DOCUMENTS_FIELD_NUMBER:I = 0x6

.field public static final NUM_ORIGINAL_DOCUMENTS_FIELD_NUMBER:I = 0x4

.field public static final NUM_ORIGINAL_NAMESPACES_FIELD_NUMBER:I = 0xb

.field private static volatile PARSER:Lcom/android/server/appsearch/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final STORAGE_SIZE_AFTER_FIELD_NUMBER:I = 0x8

.field public static final STORAGE_SIZE_BEFORE_FIELD_NUMBER:I = 0x7

.field public static final TIME_SINCE_LAST_OPTIMIZE_MS_FIELD_NUMBER:I = 0x9

.field public static final TIME_SINCE_LAST_SUCCESSFUL_OPTIMIZE_MS_FIELD_NUMBER:I = 0xd


# instance fields
.field private afterOptimizePersistStats_:Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;

.field private beforeOptimizePersistStats_:Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;

.field private bitField0_:I

.field private documentStoreOptimizeLatencyMs_:I

.field private indexRestorationLatencyMs_:I

.field private indexRestorationMode_:I

.field private latencyMs_:I

.field private numDeletedDocuments_:I

.field private numDeletedNamespaces_:I

.field private numExpiredDocuments_:I

.field private numOriginalDocuments_:I

.field private numOriginalNamespaces_:I

.field private storageSizeAfter_:J

.field private storageSizeBefore_:J

.field private timeSinceLastOptimizeMs_:J

.field private timeSinceLastSuccessfulOptimizeMs_:J


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;

    .line 7
    .line 8
    const-class v1, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;

    .line 9
    .line 10
    invoke-static {v1, v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;

    .line 2
    .line 3
    return-object v0
.end method

.method private setAfterOptimizePersistStats(Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;)V
    .registers 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->afterOptimizePersistStats_:Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;

    .line 5
    .line 6
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->bitField0_:I

    .line 7
    .line 8
    or-int/lit16 p1, p1, 0x4000

    .line 9
    .line 10
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->bitField0_:I

    .line 11
    .line 12
    return-void
.end method

.method private setBeforeOptimizePersistStats(Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;)V
    .registers 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->beforeOptimizePersistStats_:Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;

    .line 5
    .line 6
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->bitField0_:I

    .line 7
    .line 8
    or-int/lit16 p1, p1, 0x2000

    .line 9
    .line 10
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->bitField0_:I

    .line 11
    .line 12
    return-void
.end method

.method private setDocumentStoreOptimizeLatencyMs(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x2

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->documentStoreOptimizeLatencyMs_:I

    .line 8
    .line 9
    return-void
.end method

.method private setIndexRestorationLatencyMs(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x4

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->indexRestorationLatencyMs_:I

    .line 8
    .line 9
    return-void
.end method

.method private setIndexRestorationMode(Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto$IndexRestorationMode;)V
    .registers 2

    .line 1
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto$IndexRestorationMode;->getNumber()I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->indexRestorationMode_:I

    .line 6
    .line 7
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->bitField0_:I

    .line 8
    .line 9
    or-int/lit16 p1, p1, 0x400

    .line 10
    .line 11
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->bitField0_:I

    .line 12
    .line 13
    return-void
.end method

.method private setLatencyMs(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x1

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->latencyMs_:I

    .line 8
    .line 9
    return-void
.end method

.method private setNumDeletedDocuments(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x10

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->numDeletedDocuments_:I

    .line 8
    .line 9
    return-void
.end method

.method private setNumDeletedNamespaces(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x1000

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->numDeletedNamespaces_:I

    .line 8
    .line 9
    return-void
.end method

.method private setNumExpiredDocuments(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x20

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->numExpiredDocuments_:I

    .line 8
    .line 9
    return-void
.end method

.method private setNumOriginalDocuments(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x8

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->numOriginalDocuments_:I

    .line 8
    .line 9
    return-void
.end method

.method private setNumOriginalNamespaces(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x800

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->numOriginalNamespaces_:I

    .line 8
    .line 9
    return-void
.end method

.method private setStorageSizeAfter(J)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x80

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput-wide p1, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->storageSizeAfter_:J

    .line 8
    .line 9
    return-void
.end method

.method private setStorageSizeBefore(J)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x40

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput-wide p1, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->storageSizeBefore_:J

    .line 8
    .line 9
    return-void
.end method

.method private setTimeSinceLastOptimizeMs(J)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x100

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput-wide p1, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->timeSinceLastOptimizeMs_:J

    .line 8
    .line 9
    return-void
.end method

.method private setTimeSinceLastSuccessfulOptimizeMs(J)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x200

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->bitField0_:I

    .line 6
    .line 7
    iput-wide p1, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->timeSinceLastSuccessfulOptimizeMs_:J

    .line 8
    .line 9
    return-void
.end method


# virtual methods
.method public final dynamicMethod(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;
    .registers 21

    .line 1
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Enum;->ordinal()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_73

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
    sget-object v0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 23
    .line 24
    if-nez v0, :cond_30

    .line 25
    .line 26
    const-class v1, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;

    .line 27
    .line 28
    monitor-enter v1

    .line 29
    :try_start_1c
    sget-object v0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 30
    .line 31
    if-nez v0, :cond_2c

    .line 32
    .line 33
    new-instance v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    .line 34
    .line 35
    sget-object v2, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;

    .line 36
    .line 37
    invoke-direct {v0, v2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 38
    .line 39
    .line 40
    sput-object v0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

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
    sget-object v0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;

    .line 53
    .line 54
    return-object v0

    .line 55
    :cond_36
    new-instance v0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto$Builder;

    .line 56
    .line 57
    sget-object v1, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;

    .line 58
    .line 59
    invoke-direct {v0, v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 60
    .line 61
    .line 62
    return-object v0

    .line 63
    :cond_3e
    new-instance v0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;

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
    const-string v4, "documentStoreOptimizeLatencyMs_"

    .line 74
    .line 75
    const-string v5, "indexRestorationLatencyMs_"

    .line 76
    .line 77
    const-string v6, "numOriginalDocuments_"

    .line 78
    .line 79
    const-string v7, "numDeletedDocuments_"

    .line 80
    .line 81
    const-string v8, "numExpiredDocuments_"

    .line 82
    .line 83
    const-string v9, "storageSizeBefore_"

    .line 84
    .line 85
    const-string v10, "storageSizeAfter_"

    .line 86
    .line 87
    const-string v11, "timeSinceLastOptimizeMs_"

    .line 88
    .line 89
    const-string v12, "indexRestorationMode_"

    .line 90
    .line 91
    sget-object v13, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto$IndexRestorationMode$IndexRestorationModeVerifier;->INSTANCE:Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto$IndexRestorationMode$IndexRestorationModeVerifier;

    .line 92
    .line 93
    const-string v14, "numOriginalNamespaces_"

    .line 94
    .line 95
    const-string v15, "numDeletedNamespaces_"

    .line 96
    .line 97
    const-string v16, "timeSinceLastSuccessfulOptimizeMs_"

    .line 98
    .line 99
    const-string v17, "beforeOptimizePersistStats_"

    .line 100
    .line 101
    const-string v18, "afterOptimizePersistStats_"

    .line 102
    .line 103
    filled-new-array/range {v2 .. v18}, [Ljava/lang/Object;

    .line 104
    .line 105
    .line 106
    move-result-object v0

    .line 107
    const-string v1, "\u0001\u000f\u0000\u0001\u0001\u000f\u000f\u0000\u0000\u0000\u0001\u1004\u0000\u0002\u1004\u0001\u0003\u1004\u0002\u0004\u1004\u0003\u0005\u1004\u0004\u0006\u1004\u0005\u0007\u1002\u0006\u0008\u1002\u0007\t\u1002\u0008\n\u180c\n\u000b\u1004\u000b\u000c\u1004\u000c\r\u1002\t\u000e\u1009\r\u000f\u1009\u000e"

    .line 108
    .line 109
    sget-object v2, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;

    .line 110
    .line 111
    invoke-static {v2, v1, v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/appsearch/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Lcom/android/server/appsearch/protobuf/RawMessageInfo;

    .line 112
    .line 113
    .line 114
    move-result-object v0

    .line 115
    return-object v0

    .line 116
    :cond_73
    const/4 v0, 0x1

    .line 117
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 118
    .line 119
    .line 120
    move-result-object v0

    .line 121
    return-object v0
.end method

.method public getAfterOptimizePersistStats()Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->afterOptimizePersistStats_:Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;

    .line 2
    .line 3
    if-nez p0, :cond_8

    .line 4
    .line 5
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    :cond_8
    return-object p0
.end method

.method public getBeforeOptimizePersistStats()Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->beforeOptimizePersistStats_:Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;

    .line 2
    .line 3
    if-nez p0, :cond_8

    .line 4
    .line 5
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    :cond_8
    return-object p0
.end method

.method public getDocumentStoreOptimizeLatencyMs()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->documentStoreOptimizeLatencyMs_:I

    .line 2
    .line 3
    return p0
.end method

.method public getIndexRestorationLatencyMs()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->indexRestorationLatencyMs_:I

    .line 2
    .line 3
    return p0
.end method

.method public getIndexRestorationMode()Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto$IndexRestorationMode;
    .registers 3

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->indexRestorationMode_:I

    .line 2
    .line 3
    sget-object v0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto$IndexRestorationMode;->INDEX_TRANSLATION:Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto$IndexRestorationMode;

    .line 4
    .line 5
    if-eqz p0, :cond_e

    .line 6
    .line 7
    const/4 v1, 0x1

    .line 8
    if-eq p0, v1, :cond_b

    .line 9
    .line 10
    const/4 p0, 0x0

    .line 11
    goto :goto_f

    .line 12
    :cond_b
    sget-object p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto$IndexRestorationMode;->FULL_INDEX_REBUILD:Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto$IndexRestorationMode;

    .line 13
    .line 14
    goto :goto_f

    .line 15
    :cond_e
    move-object p0, v0

    .line 16
    :goto_f
    if-nez p0, :cond_12

    .line 17
    .line 18
    return-object v0

    .line 19
    :cond_12
    return-object p0
.end method

.method public getLatencyMs()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->latencyMs_:I

    .line 2
    .line 3
    return p0
.end method

.method public getNumDeletedDocuments()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->numDeletedDocuments_:I

    .line 2
    .line 3
    return p0
.end method

.method public getNumDeletedNamespaces()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->numDeletedNamespaces_:I

    .line 2
    .line 3
    return p0
.end method

.method public getNumExpiredDocuments()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->numExpiredDocuments_:I

    .line 2
    .line 3
    return p0
.end method

.method public getNumOriginalDocuments()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->numOriginalDocuments_:I

    .line 2
    .line 3
    return p0
.end method

.method public getNumOriginalNamespaces()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->numOriginalNamespaces_:I

    .line 2
    .line 3
    return p0
.end method

.method public getStorageSizeAfter()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->storageSizeAfter_:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public getStorageSizeBefore()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->storageSizeBefore_:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public getTimeSinceLastOptimizeMs()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->timeSinceLastOptimizeMs_:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public getTimeSinceLastSuccessfulOptimizeMs()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->timeSinceLastSuccessfulOptimizeMs_:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public hasAfterOptimizePersistStats()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->bitField0_:I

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

.method public hasBeforeOptimizePersistStats()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->bitField0_:I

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

.method public hasDocumentStoreOptimizeLatencyMs()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->bitField0_:I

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

.method public hasIndexRestorationLatencyMs()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->bitField0_:I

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

.method public hasIndexRestorationMode()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->bitField0_:I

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
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->bitField0_:I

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

.method public hasNumDeletedDocuments()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->bitField0_:I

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

.method public hasNumDeletedNamespaces()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->bitField0_:I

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

.method public hasNumExpiredDocuments()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->bitField0_:I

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

.method public hasNumOriginalDocuments()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->bitField0_:I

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

.method public hasNumOriginalNamespaces()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->bitField0_:I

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

.method public hasStorageSizeAfter()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->bitField0_:I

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

.method public hasStorageSizeBefore()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->bitField0_:I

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

.method public hasTimeSinceLastOptimizeMs()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->bitField0_:I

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

.method public hasTimeSinceLastSuccessfulOptimizeMs()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->bitField0_:I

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
