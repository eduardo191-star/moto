.class public final Lcom/android/server/appsearch/icing/proto/SearchResultProto;
.super Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field public static final DEBUG_INFO_FIELD_NUMBER:I = 0x3

.field private static final DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/SearchResultProto;

.field public static final GET_VM_LATENCY_MS_FIELD_NUMBER:I = 0x7

.field public static final NEXT_PAGE_TOKEN_FIELD_NUMBER:I = 0x4

.field public static final PAGE_TOKEN_NOT_FOUND_FIELD_NUMBER:I = 0x6

.field private static volatile PARSER:Lcom/android/server/appsearch/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final QUERY_STATS_FIELD_NUMBER:I = 0x5

.field public static final RESULTS_FIELD_NUMBER:I = 0x2

.field public static final STATUS_FIELD_NUMBER:I = 0x1

.field public static final VM_BINDER_TRANSACTION_LATENCY_START_TIME_MS_FIELD_NUMBER:I = 0x8


# instance fields
.field private bitField0_:I

.field private debugInfo_:Lcom/android/server/appsearch/icing/proto/SearchResultProto$DebugInfoProto;

.field private getVmLatencyMs_:I

.field private nextPageToken_:J

.field private pageTokenNotFound_:Z

.field private queryStats_:Lcom/android/server/appsearch/icing/proto/QueryStatsProto;

.field private results_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field

.field private status_:Lcom/android/server/appsearch/icing/proto/StatusProto;

.field private vmBinderTransactionLatencyStartTimeMs_:J


# direct methods
.method public static -$$Nest$maddAllResults(Lcom/android/server/appsearch/icing/proto/SearchResultProto;Ljava/lang/Iterable;)V
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->results_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    move-object v1, v0

    .line 4
    check-cast v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;

    .line 5
    .line 6
    iget-boolean v1, v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;->isMutable:Z

    .line 7
    .line 8
    if-nez v1, :cond_10

    .line 9
    .line 10
    const/4 v1, 0x2

    .line 11
    invoke-static {v0, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;I)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->results_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 16
    .line 17
    :cond_10
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->results_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 18
    .line 19
    invoke-static {p1, p0}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->addAll(Ljava/lang/Iterable;Ljava/util/List;)V

    .line 20
    .line 21
    .line 22
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetGetVmLatencyMs(Lcom/android/server/appsearch/icing/proto/SearchResultProto;I)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->setGetVmLatencyMs(I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetNextPageToken(Lcom/android/server/appsearch/icing/proto/SearchResultProto;J)V
    .registers 3

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->setNextPageToken(J)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetPageTokenNotFound(Lcom/android/server/appsearch/icing/proto/SearchResultProto;Z)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->setPageTokenNotFound(Z)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetQueryStats(Lcom/android/server/appsearch/icing/proto/SearchResultProto;Lcom/android/server/appsearch/icing/proto/QueryStatsProto;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->setQueryStats(Lcom/android/server/appsearch/icing/proto/QueryStatsProto;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/SearchResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->setStatus(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    .line 7
    .line 8
    const-class v1, Lcom/android/server/appsearch/icing/proto/SearchResultProto;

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
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->results_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 7
    .line 8
    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/appsearch/icing/proto/SearchResultProto;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    .line 2
    .line 3
    return-object v0
.end method

.method public static newBuilder()Lcom/android/server/appsearch/icing/proto/SearchResultProto$Builder;
    .registers 1

    .line 27
    sget-object v0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/appsearch/icing/proto/SearchResultProto$Builder;

    return-object v0
.end method

.method public static newBuilder(Lcom/android/server/appsearch/icing/proto/SearchResultProto;)Lcom/android/server/appsearch/icing/proto/SearchResultProto$Builder;
    .registers 3

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/SearchResultProto;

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
    check-cast v0, Lcom/android/server/appsearch/icing/proto/SearchResultProto$Builder;

    .line 25
    .line 26
    return-object v0
.end method

.method private setDebugInfo(Lcom/android/server/appsearch/icing/proto/SearchResultProto$DebugInfoProto;)V
    .registers 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->debugInfo_:Lcom/android/server/appsearch/icing/proto/SearchResultProto$DebugInfoProto;

    .line 5
    .line 6
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->bitField0_:I

    .line 7
    .line 8
    or-int/lit8 p1, p1, 0x2

    .line 9
    .line 10
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->bitField0_:I

    .line 11
    .line 12
    return-void
.end method

.method private setGetVmLatencyMs(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x20

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getVmLatencyMs_:I

    .line 8
    .line 9
    return-void
.end method

.method private setNextPageToken(J)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x4

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->bitField0_:I

    .line 6
    .line 7
    iput-wide p1, p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->nextPageToken_:J

    .line 8
    .line 9
    return-void
.end method

.method private setPageTokenNotFound(Z)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x10

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->bitField0_:I

    .line 6
    .line 7
    iput-boolean p1, p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->pageTokenNotFound_:Z

    .line 8
    .line 9
    return-void
.end method

.method private setQueryStats(Lcom/android/server/appsearch/icing/proto/QueryStatsProto;)V
    .registers 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->queryStats_:Lcom/android/server/appsearch/icing/proto/QueryStatsProto;

    .line 5
    .line 6
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->bitField0_:I

    .line 7
    .line 8
    or-int/lit8 p1, p1, 0x8

    .line 9
    .line 10
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->bitField0_:I

    .line 11
    .line 12
    return-void
.end method

.method private setStatus(Lcom/android/server/appsearch/icing/proto/StatusProto;)V
    .registers 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->status_:Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 5
    .line 6
    iget p1, p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->bitField0_:I

    .line 7
    .line 8
    or-int/lit8 p1, p1, 0x1

    .line 9
    .line 10
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->bitField0_:I

    .line 11
    .line 12
    return-void
.end method

.method private setVmBinderTransactionLatencyStartTimeMs(J)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x40

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->bitField0_:I

    .line 6
    .line 7
    iput-wide p1, p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->vmBinderTransactionLatencyStartTimeMs_:J

    .line 8
    .line 9
    return-void
.end method


# virtual methods
.method public final dynamicMethod(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;
    .registers 12

    .line 1
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    if-eqz p0, :cond_66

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
    sget-object p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 23
    .line 24
    if-nez p0, :cond_31

    .line 25
    .line 26
    const-class p1, Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    .line 27
    .line 28
    monitor-enter p1

    .line 29
    :try_start_1c
    sget-object p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 30
    .line 31
    if-nez p0, :cond_2d

    .line 32
    .line 33
    new-instance p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    .line 34
    .line 35
    sget-object v0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    .line 36
    .line 37
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 38
    .line 39
    .line 40
    sput-object p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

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
    sget-object p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    .line 54
    .line 55
    return-object p0

    .line 56
    :cond_37
    new-instance p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto$Builder;

    .line 57
    .line 58
    sget-object p1, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    .line 59
    .line 60
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 61
    .line 62
    .line 63
    return-object p0

    .line 64
    :cond_3f
    new-instance p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    .line 65
    .line 66
    invoke-direct {p0}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;-><init>()V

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
    const-string v2, "results_"

    .line 75
    .line 76
    const-class v3, Lcom/android/server/appsearch/icing/proto/SearchResultProto$ResultProto;

    .line 77
    .line 78
    const-string v4, "debugInfo_"

    .line 79
    .line 80
    const-string v5, "nextPageToken_"

    .line 81
    .line 82
    const-string v6, "queryStats_"

    .line 83
    .line 84
    const-string v7, "pageTokenNotFound_"

    .line 85
    .line 86
    const-string v8, "getVmLatencyMs_"

    .line 87
    .line 88
    const-string v9, "vmBinderTransactionLatencyStartTimeMs_"

    .line 89
    .line 90
    filled-new-array/range {v0 .. v9}, [Ljava/lang/Object;

    .line 91
    .line 92
    .line 93
    move-result-object p0

    .line 94
    const-string p1, "\u0001\u0008\u0000\u0001\u0001\u0008\u0008\u0000\u0001\u0000\u0001\u1009\u0000\u0002\u001b\u0003\u1009\u0001\u0004\u1003\u0002\u0005\u1009\u0003\u0006\u1007\u0004\u0007\u1004\u0005\u0008\u1002\u0006"

    .line 95
    .line 96
    sget-object v0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    .line 97
    .line 98
    invoke-static {v0, p1, p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/appsearch/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Lcom/android/server/appsearch/protobuf/RawMessageInfo;

    .line 99
    .line 100
    .line 101
    move-result-object p0

    .line 102
    return-object p0

    .line 103
    :cond_66
    const/4 p0, 0x1

    .line 104
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 105
    .line 106
    .line 107
    move-result-object p0

    .line 108
    return-object p0
.end method

.method public getDebugInfo()Lcom/android/server/appsearch/icing/proto/SearchResultProto$DebugInfoProto;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->debugInfo_:Lcom/android/server/appsearch/icing/proto/SearchResultProto$DebugInfoProto;

    .line 2
    .line 3
    if-nez p0, :cond_8

    .line 4
    .line 5
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SearchResultProto$DebugInfoProto;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/SearchResultProto$DebugInfoProto;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    :cond_8
    return-object p0
.end method

.method public getGetVmLatencyMs()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getVmLatencyMs_:I

    .line 2
    .line 3
    return p0
.end method

.method public getNextPageToken()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->nextPageToken_:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public getPageTokenNotFound()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->pageTokenNotFound_:Z

    .line 2
    .line 3
    return p0
.end method

.method public getQueryStats()Lcom/android/server/appsearch/icing/proto/QueryStatsProto;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->queryStats_:Lcom/android/server/appsearch/icing/proto/QueryStatsProto;

    .line 2
    .line 3
    if-nez p0, :cond_8

    .line 4
    .line 5
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->getDefaultInstance()Lcom/android/server/appsearch/icing/proto/QueryStatsProto;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    :cond_8
    return-object p0
.end method

.method public final getResults(I)Lcom/android/server/appsearch/icing/proto/SearchResultProto$ResultProto;
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->results_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto$ResultProto;

    .line 8
    .line 9
    return-object p0
.end method

.method public getResultsCount()I
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->results_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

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

.method public getResultsList()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/server/appsearch/icing/proto/SearchResultProto$ResultProto;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->results_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public getResultsOrBuilderList()Ljava/util/List;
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
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->results_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->status_:Lcom/android/server/appsearch/icing/proto/StatusProto;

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

.method public getVmBinderTransactionLatencyStartTimeMs()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->vmBinderTransactionLatencyStartTimeMs_:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public hasDebugInfo()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->bitField0_:I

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

.method public hasGetVmLatencyMs()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->bitField0_:I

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

.method public hasNextPageToken()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->bitField0_:I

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

.method public hasPageTokenNotFound()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->bitField0_:I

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

.method public hasQueryStats()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->bitField0_:I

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

.method public hasStatus()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->bitField0_:I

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

.method public hasVmBinderTransactionLatencyStartTimeMs()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->bitField0_:I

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
