.class public final Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;
.super Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;

.field public static final ESTIMATED_OPTIMIZABLE_BYTES_FIELD_NUMBER:I = 0x3

.field public static final GET_VM_LATENCY_MS_FIELD_NUMBER:I = 0x7

.field public static final NO_PREVIOUS_OPTIMIZE_INFO_FIELD_NUMBER:I = 0x5

.field public static final NUM_ACTIVE_RESULT_STATES_FIELD_NUMBER:I = 0x6

.field public static final OPTIMIZABLE_DOCS_FIELD_NUMBER:I = 0x2

.field private static volatile PARSER:Lcom/android/server/appsearch/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final STATUS_FIELD_NUMBER:I = 0x1

.field public static final TIME_SINCE_LAST_OPTIMIZE_MS_FIELD_NUMBER:I = 0x4

.field public static final VM_BINDER_TRANSACTION_LATENCY_START_TIME_MS_FIELD_NUMBER:I = 0x8


# instance fields
.field private bitField0_:I

.field private estimatedOptimizableBytes_:J

.field private getVmLatencyMs_:I

.field private noPreviousOptimizeInfo_:Z

.field private numActiveResultStates_:I

.field private optimizableDocs_:J

.field private status_:Lcom/android/server/appsearch/icing/proto/StatusProto;

.field private timeSinceLastOptimizeMs_:J

.field private vmBinderTransactionLatencyStartTimeMs_:J


# direct methods
.method public static bridge synthetic -$$Nest$msetGetVmLatencyMs(Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;I)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->setGetVmLatencyMs(I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->setStatus(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;

    .line 7
    .line 8
    const-class v1, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;

    .line 9
    .line 10
    invoke-static {v1, v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;

    .line 2
    .line 3
    return-object v0
.end method

.method public static newBuilder()Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto$Builder;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto$Builder;

    .line 8
    .line 9
    return-object v0
.end method

.method public static parseFrom([BLcom/android/server/appsearch/protobuf/ExtensionRegistryLite;)Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;
    .registers 4

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;

    .line 2
    .line 3
    array-length v1, p0

    .line 4
    invoke-static {v0, p0, v1, p1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->parsePartialFrom(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;[BILcom/android/server/appsearch/protobuf/ExtensionRegistryLite;)Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    invoke-static {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->checkMessageInitialized(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 9
    .line 10
    .line 11
    check-cast p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;

    .line 12
    .line 13
    return-object p0
.end method

.method private setEstimatedOptimizableBytes(J)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x4

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->bitField0_:I

    .line 6
    .line 7
    iput-wide p1, p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->estimatedOptimizableBytes_:J

    .line 8
    .line 9
    return-void
.end method

.method private setGetVmLatencyMs(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x40

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->getVmLatencyMs_:I

    .line 8
    .line 9
    return-void
.end method

.method private setNoPreviousOptimizeInfo(Z)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x10

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->bitField0_:I

    .line 6
    .line 7
    iput-boolean p1, p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->noPreviousOptimizeInfo_:Z

    .line 8
    .line 9
    return-void
.end method

.method private setNumActiveResultStates(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x20

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->numActiveResultStates_:I

    .line 8
    .line 9
    return-void
.end method

.method private setOptimizableDocs(J)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x2

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->bitField0_:I

    .line 6
    .line 7
    iput-wide p1, p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->optimizableDocs_:J

    .line 8
    .line 9
    return-void
.end method

.method private setStatus(Lcom/android/server/appsearch/icing/proto/StatusProto;)V
    .registers 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->status_:Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 5
    .line 6
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->bitField0_:I

    .line 7
    .line 8
    or-int/lit8 p1, p1, 0x1

    .line 9
    .line 10
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->bitField0_:I

    .line 11
    .line 12
    return-void
.end method

.method private setTimeSinceLastOptimizeMs(J)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x8

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->bitField0_:I

    .line 6
    .line 7
    iput-wide p1, p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->timeSinceLastOptimizeMs_:J

    .line 8
    .line 9
    return-void
.end method

.method private setVmBinderTransactionLatencyStartTimeMs(J)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x80

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->bitField0_:I

    .line 6
    .line 7
    iput-wide p1, p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->vmBinderTransactionLatencyStartTimeMs_:J

    .line 8
    .line 9
    return-void
.end method


# virtual methods
.method public final dynamicMethod(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;
    .registers 11

    .line 1
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    if-eqz p0, :cond_64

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
    sget-object p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 23
    .line 24
    if-nez p0, :cond_31

    .line 25
    .line 26
    const-class p1, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;

    .line 27
    .line 28
    monitor-enter p1

    .line 29
    :try_start_1c
    sget-object p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 30
    .line 31
    if-nez p0, :cond_2d

    .line 32
    .line 33
    new-instance p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    .line 34
    .line 35
    sget-object v0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;

    .line 36
    .line 37
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 38
    .line 39
    .line 40
    sput-object p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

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
    sget-object p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;

    .line 54
    .line 55
    return-object p0

    .line 56
    :cond_37
    new-instance p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto$Builder;

    .line 57
    .line 58
    sget-object p1, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;

    .line 59
    .line 60
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 61
    .line 62
    .line 63
    return-object p0

    .line 64
    :cond_3f
    new-instance p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;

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
    const-string v1, "status_"

    .line 73
    .line 74
    const-string v2, "optimizableDocs_"

    .line 75
    .line 76
    const-string v3, "estimatedOptimizableBytes_"

    .line 77
    .line 78
    const-string v4, "timeSinceLastOptimizeMs_"

    .line 79
    .line 80
    const-string v5, "noPreviousOptimizeInfo_"

    .line 81
    .line 82
    const-string v6, "numActiveResultStates_"

    .line 83
    .line 84
    const-string v7, "getVmLatencyMs_"

    .line 85
    .line 86
    const-string v8, "vmBinderTransactionLatencyStartTimeMs_"

    .line 87
    .line 88
    filled-new-array/range {v0 .. v8}, [Ljava/lang/Object;

    .line 89
    .line 90
    .line 91
    move-result-object p0

    .line 92
    const-string p1, "\u0001\u0008\u0000\u0001\u0001\u0008\u0008\u0000\u0000\u0000\u0001\u1009\u0000\u0002\u1002\u0001\u0003\u1002\u0002\u0004\u1002\u0003\u0005\u1007\u0004\u0006\u1004\u0005\u0007\u1004\u0006\u0008\u1002\u0007"

    .line 93
    .line 94
    sget-object v0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;

    .line 95
    .line 96
    invoke-static {v0, p1, p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/appsearch/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Lcom/android/server/appsearch/protobuf/RawMessageInfo;

    .line 97
    .line 98
    .line 99
    move-result-object p0

    .line 100
    return-object p0

    .line 101
    :cond_64
    const/4 p0, 0x1

    .line 102
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 103
    .line 104
    .line 105
    move-result-object p0

    .line 106
    return-object p0
.end method

.method public getEstimatedOptimizableBytes()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->estimatedOptimizableBytes_:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public getGetVmLatencyMs()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->getVmLatencyMs_:I

    .line 2
    .line 3
    return p0
.end method

.method public getNoPreviousOptimizeInfo()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->noPreviousOptimizeInfo_:Z

    .line 2
    .line 3
    return p0
.end method

.method public getNumActiveResultStates()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->numActiveResultStates_:I

    .line 2
    .line 3
    return p0
.end method

.method public getOptimizableDocs()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->optimizableDocs_:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->status_:Lcom/android/server/appsearch/icing/proto/StatusProto;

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

.method public getTimeSinceLastOptimizeMs()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->timeSinceLastOptimizeMs_:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public getVmBinderTransactionLatencyStartTimeMs()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->vmBinderTransactionLatencyStartTimeMs_:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public hasEstimatedOptimizableBytes()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->bitField0_:I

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

.method public hasGetVmLatencyMs()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->bitField0_:I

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

.method public hasNoPreviousOptimizeInfo()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->bitField0_:I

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

.method public hasNumActiveResultStates()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->bitField0_:I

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

.method public hasOptimizableDocs()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->bitField0_:I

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

.method public hasStatus()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->bitField0_:I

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

.method public hasTimeSinceLastOptimizeMs()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->bitField0_:I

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

.method public hasVmBinderTransactionLatencyStartTimeMs()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->bitField0_:I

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
