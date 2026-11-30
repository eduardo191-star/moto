.class public final Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "HeapprofdConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field public static final ADAPTIVE_SAMPLING_MAX_SAMPLING_INTERVAL_BYTES_FIELD_NUMBER:I = 0x19

.field public static final ADAPTIVE_SAMPLING_SHMEM_THRESHOLD_FIELD_NUMBER:I = 0x18

.field public static final ALL_FIELD_NUMBER:I = 0x5

.field public static final ALL_HEAPS_FIELD_NUMBER:I = 0x15

.field public static final BLOCK_CLIENT_FIELD_NUMBER:I = 0x9

.field public static final BLOCK_CLIENT_TIMEOUT_US_FIELD_NUMBER:I = 0xe

.field public static final CONTINUOUS_DUMP_CONFIG_FIELD_NUMBER:I = 0x6

.field private static final DEFAULT_INSTANCE:Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;

.field public static final DISABLE_FORK_TEARDOWN_FIELD_NUMBER:I = 0x12

.field public static final DISABLE_VFORK_DETECTION_FIELD_NUMBER:I = 0x13

.field public static final DUMP_AT_MAX_FIELD_NUMBER:I = 0xd

.field public static final EXCLUDE_HEAPS_FIELD_NUMBER:I = 0x1b

.field public static final HEAPS_FIELD_NUMBER:I = 0x14

.field public static final HEAP_SAMPLING_INTERVALS_FIELD_NUMBER:I = 0x16

.field public static final MAX_HEAPPROFD_CPU_SECS_FIELD_NUMBER:I = 0x11

.field public static final MAX_HEAPPROFD_MEMORY_KB_FIELD_NUMBER:I = 0x10

.field public static final MIN_ANONYMOUS_MEMORY_KB_FIELD_NUMBER:I = 0xf

.field public static final NO_RUNNING_FIELD_NUMBER:I = 0xb

.field public static final NO_STARTUP_FIELD_NUMBER:I = 0xa

.field private static volatile PARSER:Lcom/google/protobuf/Parser; = null

.field public static final PID_FIELD_NUMBER:I = 0x4

.field public static final PROCESS_CMDLINE_FIELD_NUMBER:I = 0x2

.field public static final SAMPLING_INTERVAL_BYTES_FIELD_NUMBER:I = 0x1

.field public static final SHMEM_SIZE_BYTES_FIELD_NUMBER:I = 0x8

.field public static final SKIP_SYMBOL_PREFIX_FIELD_NUMBER:I = 0x7

.field public static final STREAM_ALLOCATIONS_FIELD_NUMBER:I = 0x17

.field public static final TARGET_INSTALLED_BY_FIELD_NUMBER:I = 0x1a


# instance fields
.field private adaptiveSamplingMaxSamplingIntervalBytes_:J

.field private adaptiveSamplingShmemThreshold_:J

.field private allHeaps_:Z

.field private all_:Z

.field private bitField0_:I

.field private blockClientTimeoutUs_:I

.field private blockClient_:Z

.field private continuousDumpConfig_:Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig$ContinuousDumpConfig;

.field private disableForkTeardown_:Z

.field private disableVforkDetection_:Z

.field private dumpAtMax_:Z

.field private excludeHeaps_:Lcom/google/protobuf/Internal$ProtobufList;

.field private heapSamplingIntervals_:Lcom/google/protobuf/Internal$LongList;

.field private heaps_:Lcom/google/protobuf/Internal$ProtobufList;

.field private maxHeapprofdCpuSecs_:J

.field private maxHeapprofdMemoryKb_:I

.field private minAnonymousMemoryKb_:I

.field private noRunning_:Z

.field private noStartup_:Z

.field private pid_:Lcom/google/protobuf/Internal$LongList;

.field private processCmdline_:Lcom/google/protobuf/Internal$ProtobufList;

.field private samplingIntervalBytes_:J

.field private shmemSizeBytes_:J

.field private skipSymbolPrefix_:Lcom/google/protobuf/Internal$ProtobufList;

.field private streamAllocations_:Z

.field private targetInstalledBy_:Lcom/google/protobuf/Internal$ProtobufList;


# direct methods
.method static bridge synthetic -$$Nest$maddHeaps(Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;->addHeaps(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$maddProcessCmdline(Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;->addProcessCmdline(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetSamplingIntervalBytes(Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;J)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;->setSamplingIntervalBytes(J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetShmemSizeBytes(Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;J)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;->setShmemSizeBytes(J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;
    .registers 1

    .line 0
    sget-object v0, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;->DEFAULT_INSTANCE:Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 5779
    new-instance v0, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;

    invoke-direct {v0}, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;-><init>()V

    .line 5782
    sput-object v0, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;->DEFAULT_INSTANCE:Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;

    .line 5783
    const-class v1, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 820
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 821
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;->processCmdline_:Lcom/google/protobuf/Internal$ProtobufList;

    .line 822
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyLongList()Lcom/google/protobuf/Internal$LongList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;->pid_:Lcom/google/protobuf/Internal$LongList;

    .line 823
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;->targetInstalledBy_:Lcom/google/protobuf/Internal$ProtobufList;

    .line 824
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;->heaps_:Lcom/google/protobuf/Internal$ProtobufList;

    .line 825
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;->excludeHeaps_:Lcom/google/protobuf/Internal$ProtobufList;

    .line 826
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyLongList()Lcom/google/protobuf/Internal$LongList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;->heapSamplingIntervals_:Lcom/google/protobuf/Internal$LongList;

    .line 827
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;->skipSymbolPrefix_:Lcom/google/protobuf/Internal$ProtobufList;

    return-void
.end method

.method private addHeaps(Ljava/lang/String;)V
    .registers 2

    .line 2032
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2033
    invoke-direct {p0}, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;->ensureHeapsIsMutable()V

    .line 2034
    iget-object p0, p0, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;->heaps_:Lcom/google/protobuf/Internal$ProtobufList;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private addProcessCmdline(Ljava/lang/String;)V
    .registers 2

    .line 1603
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1604
    invoke-direct {p0}, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;->ensureProcessCmdlineIsMutable()V

    .line 1605
    iget-object p0, p0, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;->processCmdline_:Lcom/google/protobuf/Internal$ProtobufList;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private ensureHeapsIsMutable()V
    .registers 3

    .line 1997
    iget-object v0, p0, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;->heaps_:Lcom/google/protobuf/Internal$ProtobufList;

    .line 1998
    invoke-interface {v0}, Lcom/google/protobuf/Internal$ProtobufList;->isModifiable()Z

    move-result v1

    if-nez v1, :cond_e

    .line 2000
    invoke-static {v0}, Lcom/google/protobuf/GeneratedMessageLite;->mutableCopy(Lcom/google/protobuf/Internal$ProtobufList;)Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;->heaps_:Lcom/google/protobuf/Internal$ProtobufList;

    :cond_e
    return-void
.end method

.method private ensureProcessCmdlineIsMutable()V
    .registers 3

    .line 1560
    iget-object v0, p0, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;->processCmdline_:Lcom/google/protobuf/Internal$ProtobufList;

    .line 1561
    invoke-interface {v0}, Lcom/google/protobuf/Internal$ProtobufList;->isModifiable()Z

    move-result v1

    if-nez v1, :cond_e

    .line 1563
    invoke-static {v0}, Lcom/google/protobuf/GeneratedMessageLite;->mutableCopy(Lcom/google/protobuf/Internal$ProtobufList;)Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;->processCmdline_:Lcom/google/protobuf/Internal$ProtobufList;

    :cond_e
    return-void
.end method

.method public static newBuilder()Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig$Builder;
    .registers 1

    .line 3483
    sget-object v0, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;->DEFAULT_INSTANCE:Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;

    invoke-virtual {v0}, Lcom/google/protobuf/GeneratedMessageLite;->createBuilder()Lcom/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig$Builder;

    return-object v0
.end method

.method private setSamplingIntervalBytes(J)V
    .registers 4

    .line 1339
    iget v0, p0, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;->bitField0_:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;->bitField0_:I

    .line 1340
    iput-wide p1, p0, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;->samplingIntervalBytes_:J

    return-void
.end method

.method private setShmemSizeBytes(J)V
    .registers 4

    .line 2961
    iget v0, p0, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;->bitField0_:I

    or-int/lit16 v0, v0, 0x400

    iput v0, p0, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;->bitField0_:I

    .line 2962
    iput-wide p1, p0, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;->shmemSizeBytes_:J

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 31

    .line 5701
    sget-object v0, Lperfetto/protos/HeapprofdConfigOuterClass$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual/range {p1 .. p1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_86

    .line 5772
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0

    :pswitch_12
    return-object v1

    :pswitch_13
    const/4 v0, 0x1

    .line 5766
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    return-object v0

    .line 5751
    :pswitch_19
    sget-object v0, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez v0, :cond_34

    .line 5753
    const-class v1, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;

    monitor-enter v1

    .line 5754
    :try_start_20
    sget-object v0, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez v0, :cond_30

    .line 5756
    new-instance v0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object v2, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;->DEFAULT_INSTANCE:Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;

    invoke-direct {v0, v2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 5759
    sput-object v0, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception v0

    goto :goto_32

    .line 5761
    :cond_30
    :goto_30
    monitor-exit v1

    goto :goto_34

    :goto_32
    monitor-exit v1
    :try_end_33
    .catchall {:try_start_20 .. :try_end_33} :catchall_2e

    throw v0

    :cond_34
    :goto_34
    return-object v0

    .line 5748
    :pswitch_35
    sget-object v0, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;->DEFAULT_INSTANCE:Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;

    return-object v0

    .line 5709
    :pswitch_38
    const-string v1, "bitField0_"

    const-string v2, "samplingIntervalBytes_"

    const-string v3, "processCmdline_"

    const-string v4, "pid_"

    const-string v5, "all_"

    const-string v6, "continuousDumpConfig_"

    const-string v7, "skipSymbolPrefix_"

    const-string v8, "shmemSizeBytes_"

    const-string v9, "blockClient_"

    const-string v10, "noStartup_"

    const-string v11, "noRunning_"

    const-string v12, "dumpAtMax_"

    const-string v13, "blockClientTimeoutUs_"

    const-string v14, "minAnonymousMemoryKb_"

    const-string v15, "maxHeapprofdMemoryKb_"

    const-string v16, "maxHeapprofdCpuSecs_"

    const-string v17, "disableForkTeardown_"

    const-string v18, "disableVforkDetection_"

    const-string v19, "heaps_"

    const-string v20, "allHeaps_"

    const-string v21, "heapSamplingIntervals_"

    const-string v22, "streamAllocations_"

    const-string v23, "adaptiveSamplingShmemThreshold_"

    const-string v24, "adaptiveSamplingMaxSamplingIntervalBytes_"

    const-string v25, "targetInstalledBy_"

    const-string v26, "excludeHeaps_"

    filled-new-array/range {v1 .. v26}, [Ljava/lang/Object;

    move-result-object v0

    .line 5737
    const-string v1, "\u0001\u0019\u0000\u0001\u0001\u001b\u0019\u0000\u0007\u0000\u0001\u1003\u0000\u0002\u001a\u0004\u0015\u0005\u1007\u0005\u0006\u1009\t\u0007\u001a\u0008\u1003\n\t\u1007\u000b\n\u1007\r\u000b\u1007\u000e\r\u1007\u000f\u000e\u100b\u000c\u000f\u100b\u0006\u0010\u100b\u0007\u0011\u1003\u0008\u0012\u1007\u0010\u0013\u1007\u0011\u0014\u001a\u0015\u1007\u0004\u0016\u0015\u0017\u1007\u0003\u0018\u1003\u0001\u0019\u1003\u0002\u001a\u001a\u001b\u001a"

    .line 5744
    sget-object v2, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;->DEFAULT_INSTANCE:Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;

    invoke-static {v2, v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 5706
    :pswitch_79
    new-instance v0, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig$Builder;

    invoke-direct {v0, v1}, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig$Builder;-><init>(Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig$Builder-IA;)V

    return-object v0

    .line 5703
    :pswitch_7f
    new-instance v0, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;

    invoke-direct {v0}, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;-><init>()V

    return-object v0

    nop

    :pswitch_data_86
    .packed-switch 0x1
        :pswitch_7f
        :pswitch_79
        :pswitch_38
        :pswitch_35
        :pswitch_19
        :pswitch_13
        :pswitch_12
    .end packed-switch
.end method
