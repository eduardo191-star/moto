.class public final Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "PerfEventConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field public static final ADDITIONAL_CMDLINE_COUNT_FIELD_NUMBER:I = 0xb

.field public static final ALL_CPUS_FIELD_NUMBER:I = 0x1

.field public static final CALLSTACK_SAMPLING_FIELD_NUMBER:I = 0x10

.field private static final DEFAULT_INSTANCE:Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;

.field public static final EXCLUDE_CMDLINE_FIELD_NUMBER:I = 0x7

.field public static final EXCLUDE_PID_FIELD_NUMBER:I = 0x6

.field public static final KERNEL_FRAMES_FIELD_NUMBER:I = 0xc

.field public static final MAX_DAEMON_MEMORY_KB_FIELD_NUMBER:I = 0xd

.field public static final MAX_ENQUEUED_FOOTPRINT_KB_FIELD_NUMBER:I = 0x11

.field private static volatile PARSER:Lcom/google/protobuf/Parser; = null

.field public static final REMOTE_DESCRIPTOR_TIMEOUT_MS_FIELD_NUMBER:I = 0x9

.field public static final RING_BUFFER_PAGES_FIELD_NUMBER:I = 0x3

.field public static final RING_BUFFER_READ_PERIOD_MS_FIELD_NUMBER:I = 0x8

.field public static final SAMPLING_FREQUENCY_FIELD_NUMBER:I = 0x2

.field public static final TARGET_CMDLINE_FIELD_NUMBER:I = 0x5

.field public static final TARGET_INSTALLED_BY_FIELD_NUMBER:I = 0x12

.field public static final TARGET_PID_FIELD_NUMBER:I = 0x4

.field public static final TIMEBASE_FIELD_NUMBER:I = 0xf

.field public static final UNWIND_STATE_CLEAR_PERIOD_MS_FIELD_NUMBER:I = 0xa


# instance fields
.field private additionalCmdlineCount_:I

.field private allCpus_:Z

.field private bitField0_:I

.field private callstackSampling_:Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling;

.field private excludeCmdline_:Lcom/google/protobuf/Internal$ProtobufList;

.field private excludePid_:Lcom/google/protobuf/Internal$IntList;

.field private kernelFrames_:Z

.field private maxDaemonMemoryKb_:I

.field private maxEnqueuedFootprintKb_:J

.field private remoteDescriptorTimeoutMs_:I

.field private ringBufferPages_:I

.field private ringBufferReadPeriodMs_:I

.field private samplingFrequency_:I

.field private targetCmdline_:Lcom/google/protobuf/Internal$ProtobufList;

.field private targetInstalledBy_:Lcom/google/protobuf/Internal$ProtobufList;

.field private targetPid_:Lcom/google/protobuf/Internal$IntList;

.field private timebase_:Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;

.field private unwindStateClearPeriodMs_:I


# direct methods
.method static bridge synthetic -$$Nest$msetCallstackSampling(Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;->setCallstackSampling(Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetTimebase(Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;->setTimebase(Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;
    .registers 1

    .line 0
    sget-object v0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;->DEFAULT_INSTANCE:Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 5849
    new-instance v0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;

    invoke-direct {v0}, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;-><init>()V

    .line 5852
    sput-object v0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;->DEFAULT_INSTANCE:Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;

    .line 5853
    const-class v1, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 432
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 433
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;->targetInstalledBy_:Lcom/google/protobuf/Internal$ProtobufList;

    .line 434
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyIntList()Lcom/google/protobuf/Internal$IntList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;->targetPid_:Lcom/google/protobuf/Internal$IntList;

    .line 435
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;->targetCmdline_:Lcom/google/protobuf/Internal$ProtobufList;

    .line 436
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyIntList()Lcom/google/protobuf/Internal$IntList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;->excludePid_:Lcom/google/protobuf/Internal$IntList;

    .line 437
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;->excludeCmdline_:Lcom/google/protobuf/Internal$ProtobufList;

    return-void
.end method

.method public static newBuilder()Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Builder;
    .registers 1

    .line 4537
    sget-object v0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;->DEFAULT_INSTANCE:Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;

    invoke-virtual {v0}, Lcom/google/protobuf/GeneratedMessageLite;->createBuilder()Lcom/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Builder;

    return-object v0
.end method

.method private setCallstackSampling(Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling;)V
    .registers 2

    .line 3403
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 3404
    iput-object p1, p0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;->callstackSampling_:Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling;

    .line 3405
    iget p1, p0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;->bitField0_:I

    or-int/lit8 p1, p1, 0x2

    iput p1, p0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;->bitField0_:I

    return-void
.end method

.method private setTimebase(Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;)V
    .registers 2

    .line 3329
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 3330
    iput-object p1, p0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;->timebase_:Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;

    .line 3331
    iget p1, p0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;->bitField0_:I

    or-int/lit8 p1, p1, 0x1

    iput p1, p0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;->bitField0_:I

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 23

    .line 5781
    sget-object v0, Lperfetto/protos/PerfEventConfigOuterClass$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual/range {p1 .. p1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_76

    .line 5842
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0

    :pswitch_12
    return-object v1

    :pswitch_13
    const/4 v0, 0x1

    .line 5836
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    return-object v0

    .line 5821
    :pswitch_19
    sget-object v0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez v0, :cond_34

    .line 5823
    const-class v1, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;

    monitor-enter v1

    .line 5824
    :try_start_20
    sget-object v0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez v0, :cond_30

    .line 5826
    new-instance v0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object v2, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;->DEFAULT_INSTANCE:Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;

    invoke-direct {v0, v2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 5829
    sput-object v0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception v0

    goto :goto_32

    .line 5831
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

    .line 5818
    :pswitch_35
    sget-object v0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;->DEFAULT_INSTANCE:Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;

    return-object v0

    .line 5789
    :pswitch_38
    const-string v1, "bitField0_"

    const-string v2, "allCpus_"

    const-string v3, "samplingFrequency_"

    const-string v4, "ringBufferPages_"

    const-string v5, "targetPid_"

    const-string v6, "targetCmdline_"

    const-string v7, "excludePid_"

    const-string v8, "excludeCmdline_"

    const-string v9, "ringBufferReadPeriodMs_"

    const-string v10, "remoteDescriptorTimeoutMs_"

    const-string v11, "unwindStateClearPeriodMs_"

    const-string v12, "additionalCmdlineCount_"

    const-string v13, "kernelFrames_"

    const-string v14, "maxDaemonMemoryKb_"

    const-string v15, "timebase_"

    const-string v16, "callstackSampling_"

    const-string v17, "maxEnqueuedFootprintKb_"

    const-string v18, "targetInstalledBy_"

    filled-new-array/range {v1 .. v18}, [Ljava/lang/Object;

    move-result-object v0

    .line 5809
    const-string v1, "\u0001\u0011\u0000\u0001\u0001\u0012\u0011\u0000\u0005\u0000\u0001\u1007\u0008\u0002\u100b\t\u0003\u100b\u0003\u0004\u0016\u0005\u001a\u0006\u0016\u0007\u001a\u0008\u100b\u0002\t\u100b\u0006\n\u100b\u0007\u000b\u100b\u000b\u000c\u1007\n\r\u100b\u0005\u000f\u1009\u0000\u0010\u1009\u0001\u0011\u1003\u0004\u0012\u001a"

    .line 5814
    sget-object v2, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;->DEFAULT_INSTANCE:Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;

    invoke-static {v2, v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 5786
    :pswitch_69
    new-instance v0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Builder;

    invoke-direct {v0, v1}, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Builder;-><init>(Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Builder-IA;)V

    return-object v0

    .line 5783
    :pswitch_6f
    new-instance v0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;

    invoke-direct {v0}, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;-><init>()V

    return-object v0

    nop

    :pswitch_data_76
    .packed-switch 0x1
        :pswitch_6f
        :pswitch_69
        :pswitch_38
        :pswitch_35
        :pswitch_19
        :pswitch_13
        :pswitch_12
    .end packed-switch
.end method
