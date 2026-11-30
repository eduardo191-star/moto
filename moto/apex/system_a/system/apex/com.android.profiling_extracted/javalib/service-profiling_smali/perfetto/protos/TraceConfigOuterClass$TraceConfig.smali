.class public final Lperfetto/protos/TraceConfigOuterClass$TraceConfig;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "TraceConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field public static final ACTIVATE_TRIGGERS_FIELD_NUMBER:I = 0x12

.field public static final ALLOW_USER_BUILD_TRACING_FIELD_NUMBER:I = 0x13

.field public static final ANDROID_REPORT_CONFIG_FIELD_NUMBER:I = 0x22

.field public static final BUFFERS_FIELD_NUMBER:I = 0x1

.field public static final BUGREPORT_FILENAME_FIELD_NUMBER:I = 0x26

.field public static final BUGREPORT_SCORE_FIELD_NUMBER:I = 0x1e

.field public static final BUILTIN_DATA_SOURCES_FIELD_NUMBER:I = 0x14

.field public static final CMD_TRACE_START_DELAY_FIELD_NUMBER:I = 0x23

.field public static final COMPRESSION_TYPE_FIELD_NUMBER:I = 0x18

.field public static final DATA_SOURCES_FIELD_NUMBER:I = 0x2

.field public static final DATA_SOURCE_STOP_TIMEOUT_MS_FIELD_NUMBER:I = 0x17

.field private static final DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig;

.field public static final DEFERRED_START_FIELD_NUMBER:I = 0xc

.field public static final DURATION_MS_FIELD_NUMBER:I = 0x3

.field public static final ENABLE_EXTRA_GUARDRAILS_FIELD_NUMBER:I = 0x4

.field public static final FILE_WRITE_PERIOD_MS_FIELD_NUMBER:I = 0x9

.field public static final FLUSH_PERIOD_MS_FIELD_NUMBER:I = 0xd

.field public static final FLUSH_TIMEOUT_MS_FIELD_NUMBER:I = 0xe

.field public static final GUARDRAIL_OVERRIDES_FIELD_NUMBER:I = 0xb

.field public static final INCIDENT_REPORT_CONFIG_FIELD_NUMBER:I = 0x19

.field public static final INCREMENTAL_STATE_CONFIG_FIELD_NUMBER:I = 0x15

.field public static final LOCKDOWN_MODE_FIELD_NUMBER:I = 0x5

.field public static final MAX_FILE_SIZE_BYTES_FIELD_NUMBER:I = 0xa

.field public static final NOTIFY_TRACEUR_FIELD_NUMBER:I = 0x10

.field public static final OUTPUT_PATH_FIELD_NUMBER:I = 0x1d

.field private static volatile PARSER:Lcom/google/protobuf/Parser; = null

.field public static final PREFER_SUSPEND_CLOCK_FOR_DURATION_FIELD_NUMBER:I = 0x24

.field public static final PRODUCERS_FIELD_NUMBER:I = 0x6

.field public static final SESSION_SEMAPHORES_FIELD_NUMBER:I = 0x27

.field public static final STATSD_LOGGING_FIELD_NUMBER:I = 0x1f

.field public static final STATSD_METADATA_FIELD_NUMBER:I = 0x7

.field public static final TRACE_FILTER_FIELD_NUMBER:I = 0x21

.field public static final TRACE_UUID_LSB_FIELD_NUMBER:I = 0x1c

.field public static final TRACE_UUID_MSB_FIELD_NUMBER:I = 0x1b

.field public static final TRIGGER_CONFIG_FIELD_NUMBER:I = 0x11

.field public static final UNIQUE_SESSION_NAME_FIELD_NUMBER:I = 0x16

.field public static final WRITE_INTO_FILE_FIELD_NUMBER:I = 0x8


# instance fields
.field private activateTriggers_:Lcom/google/protobuf/Internal$ProtobufList;

.field private allowUserBuildTracing_:Z

.field private androidReportConfig_:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$AndroidReportConfig;

.field private bitField0_:I

.field private buffers_:Lcom/google/protobuf/Internal$ProtobufList;

.field private bugreportFilename_:Ljava/lang/String;

.field private bugreportScore_:I

.field private builtinDataSources_:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BuiltinDataSource;

.field private cmdTraceStartDelay_:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$CmdTraceStartDelay;

.field private compressionType_:I

.field private dataSourceStopTimeoutMs_:I

.field private dataSources_:Lcom/google/protobuf/Internal$ProtobufList;

.field private deferredStart_:Z

.field private durationMs_:I

.field private enableExtraGuardrails_:Z

.field private fileWritePeriodMs_:I

.field private flushPeriodMs_:I

.field private flushTimeoutMs_:I

.field private guardrailOverrides_:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$GuardrailOverrides;

.field private incidentReportConfig_:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncidentReportConfig;

.field private incrementalStateConfig_:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig;

.field private lockdownMode_:I

.field private maxFileSizeBytes_:J

.field private notifyTraceur_:Z

.field private outputPath_:Ljava/lang/String;

.field private preferSuspendClockForDuration_:Z

.field private producers_:Lcom/google/protobuf/Internal$ProtobufList;

.field private sessionSemaphores_:Lcom/google/protobuf/Internal$ProtobufList;

.field private statsdLogging_:I

.field private statsdMetadata_:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$StatsdMetadata;

.field private traceFilter_:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter;

.field private traceUuidLsb_:J

.field private traceUuidMsb_:J

.field private triggerConfig_:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TriggerConfig;

.field private uniqueSessionName_:Ljava/lang/String;

.field private writeIntoFile_:Z


# direct methods
.method static bridge synthetic -$$Nest$maddBuffers(Lperfetto/protos/TraceConfigOuterClass$TraceConfig;Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->addBuffers(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$maddDataSources(Lperfetto/protos/TraceConfigOuterClass$TraceConfig;Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->addDataSources(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetDataSourceStopTimeoutMs(Lperfetto/protos/TraceConfigOuterClass$TraceConfig;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->setDataSourceStopTimeoutMs(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetDurationMs(Lperfetto/protos/TraceConfigOuterClass$TraceConfig;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->setDurationMs(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetFlushTimeoutMs(Lperfetto/protos/TraceConfigOuterClass$TraceConfig;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->setFlushTimeoutMs(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetIncrementalStateConfig(Lperfetto/protos/TraceConfigOuterClass$TraceConfig;Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->setIncrementalStateConfig(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/TraceConfigOuterClass$TraceConfig;
    .registers 1

    .line 0
    sget-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 18646
    new-instance v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;

    invoke-direct {v0}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;-><init>()V

    .line 18649
    sput-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig;

    .line 18650
    const-class v1, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 3

    .line 802
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 803
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->buffers_:Lcom/google/protobuf/Internal$ProtobufList;

    .line 804
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->dataSources_:Lcom/google/protobuf/Internal$ProtobufList;

    .line 805
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->producers_:Lcom/google/protobuf/Internal$ProtobufList;

    .line 806
    const-string v0, ""

    iput-object v0, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->outputPath_:Ljava/lang/String;

    .line 807
    iput-object v0, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->bugreportFilename_:Ljava/lang/String;

    .line 808
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v1

    iput-object v1, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->activateTriggers_:Lcom/google/protobuf/Internal$ProtobufList;

    .line 809
    iput-object v0, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->uniqueSessionName_:Ljava/lang/String;

    .line 810
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->sessionSemaphores_:Lcom/google/protobuf/Internal$ProtobufList;

    return-void
.end method

.method private addBuffers(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;)V
    .registers 2

    .line 13702
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 13703
    invoke-direct {p0}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->ensureBuffersIsMutable()V

    .line 13704
    iget-object p0, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->buffers_:Lcom/google/protobuf/Internal$ProtobufList;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private addDataSources(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;)V
    .registers 2

    .line 13796
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 13797
    invoke-direct {p0}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->ensureDataSourcesIsMutable()V

    .line 13798
    iget-object p0, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->dataSources_:Lcom/google/protobuf/Internal$ProtobufList;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private ensureBuffersIsMutable()V
    .registers 3

    .line 13682
    iget-object v0, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->buffers_:Lcom/google/protobuf/Internal$ProtobufList;

    .line 13683
    invoke-interface {v0}, Lcom/google/protobuf/Internal$ProtobufList;->isModifiable()Z

    move-result v1

    if-nez v1, :cond_e

    .line 13685
    invoke-static {v0}, Lcom/google/protobuf/GeneratedMessageLite;->mutableCopy(Lcom/google/protobuf/Internal$ProtobufList;)Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->buffers_:Lcom/google/protobuf/Internal$ProtobufList;

    :cond_e
    return-void
.end method

.method private ensureDataSourcesIsMutable()V
    .registers 3

    .line 13776
    iget-object v0, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->dataSources_:Lcom/google/protobuf/Internal$ProtobufList;

    .line 13777
    invoke-interface {v0}, Lcom/google/protobuf/Internal$ProtobufList;->isModifiable()Z

    move-result v1

    if-nez v1, :cond_e

    .line 13779
    invoke-static {v0}, Lcom/google/protobuf/GeneratedMessageLite;->mutableCopy(Lcom/google/protobuf/Internal$ProtobufList;)Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->dataSources_:Lcom/google/protobuf/Internal$ProtobufList;

    :cond_e
    return-void
.end method

.method public static newBuilder()Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;
    .registers 1

    .line 16073
    sget-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig;

    invoke-virtual {v0}, Lcom/google/protobuf/GeneratedMessageLite;->createBuilder()Lcom/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;

    return-object v0
.end method

.method private setDataSourceStopTimeoutMs(I)V
    .registers 3

    .line 14847
    iget v0, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->bitField0_:I

    or-int/lit16 v0, v0, 0x4000

    iput v0, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->bitField0_:I

    .line 14848
    iput p1, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->dataSourceStopTimeoutMs_:I

    return-void
.end method

.method private setDurationMs(I)V
    .registers 3

    .line 13925
    iget v0, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->bitField0_:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->bitField0_:I

    .line 13926
    iput p1, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->durationMs_:I

    return-void
.end method

.method private setFlushTimeoutMs(I)V
    .registers 3

    .line 14793
    iget v0, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->bitField0_:I

    or-int/lit16 v0, v0, 0x2000

    iput v0, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->bitField0_:I

    .line 14794
    iput p1, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->flushTimeoutMs_:I

    return-void
.end method

.method private setIncrementalStateConfig(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig;)V
    .registers 3

    .line 15334
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 15335
    iput-object p1, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->incrementalStateConfig_:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig;

    .line 15336
    iget p1, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->bitField0_:I

    const/high16 v0, 0x80000

    or-int/2addr p1, v0

    iput p1, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->bitField0_:I

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 48

    .line 18549
    sget-object v0, Lperfetto/protos/TraceConfigOuterClass$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual/range {p1 .. p1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_ae

    .line 18639
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0

    :pswitch_12
    return-object v1

    :pswitch_13
    const/4 v0, 0x1

    .line 18633
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    return-object v0

    .line 18618
    :pswitch_19
    sget-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez v0, :cond_34

    .line 18620
    const-class v1, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;

    monitor-enter v1

    .line 18621
    :try_start_20
    sget-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez v0, :cond_30

    .line 18623
    new-instance v0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object v2, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig;

    invoke-direct {v0, v2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 18626
    sput-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception v0

    goto :goto_32

    .line 18628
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

    .line 18615
    :pswitch_35
    sget-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig;

    return-object v0

    .line 18557
    :pswitch_38
    const-string v1, "bitField0_"

    const-string v2, "buffers_"

    const-class v3, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;

    const-string v4, "dataSources_"

    const-class v5, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;

    const-string v6, "durationMs_"

    const-string v7, "enableExtraGuardrails_"

    const-string v8, "lockdownMode_"

    .line 18566
    invoke-static {}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$LockdownModeOperation;->internalGetVerifier()Lcom/google/protobuf/Internal$EnumVerifier;

    move-result-object v9

    const-string v10, "producers_"

    const-class v11, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$ProducerConfig;

    const-string v12, "statsdMetadata_"

    const-string v13, "writeIntoFile_"

    const-string v14, "fileWritePeriodMs_"

    const-string v15, "maxFileSizeBytes_"

    const-string v16, "guardrailOverrides_"

    const-string v17, "deferredStart_"

    const-string v18, "flushPeriodMs_"

    const-string v19, "flushTimeoutMs_"

    const-string v20, "notifyTraceur_"

    const-string v21, "triggerConfig_"

    const-string v22, "activateTriggers_"

    const-string v23, "allowUserBuildTracing_"

    const-string v24, "builtinDataSources_"

    const-string v25, "incrementalStateConfig_"

    const-string v26, "uniqueSessionName_"

    const-string v27, "dataSourceStopTimeoutMs_"

    const-string v28, "compressionType_"

    .line 18586
    invoke-static {}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$CompressionType;->internalGetVerifier()Lcom/google/protobuf/Internal$EnumVerifier;

    move-result-object v29

    const-string v30, "incidentReportConfig_"

    const-string v31, "traceUuidMsb_"

    const-string v32, "traceUuidLsb_"

    const-string v33, "outputPath_"

    const-string v34, "bugreportScore_"

    const-string v35, "statsdLogging_"

    .line 18593
    invoke-static {}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$StatsdLogging;->internalGetVerifier()Lcom/google/protobuf/Internal$EnumVerifier;

    move-result-object v36

    const-string v37, "traceFilter_"

    const-string v38, "androidReportConfig_"

    const-string v39, "cmdTraceStartDelay_"

    const-string v40, "preferSuspendClockForDuration_"

    const-string v41, "bugreportFilename_"

    const-string v42, "sessionSemaphores_"

    const-class v43, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$SessionSemaphore;

    filled-new-array/range {v1 .. v43}, [Ljava/lang/Object;

    move-result-object v0

    .line 18602
    const-string v1, "\u0001#\u0000\u0001\u0001\'#\u0000\u0005\u0000\u0001\u001b\u0002\u001b\u0003\u100b\u0001\u0004\u1007\u0003\u0005\u100c\u0004\u0006\u001b\u0007\u1009\u0005\u0008\u1007\u0006\t\u100b\u0008\n\u1003\t\u000b\u1009\n\u000c\u1007\u000b\r\u100b\u000c\u000e\u100b\r\u0010\u1007\u000f\u0011\u1009\u0012\u0012\u001a\u0013\u1007\u0014\u0014\u1009\u0000\u0015\u1009\u0013\u0016\u1008\u0015\u0017\u100b\u000e\u0018\u100c\u0016\u0019\u1009\u0017\u001b\u1002\u0019\u001c\u1002\u001a\u001d\u1008\u0007\u001e\u1004\u0010\u001f\u100c\u0018!\u1009\u001b\"\u1009\u001c#\u1009\u001d$\u1007\u0002&\u1008\u0011\'\u001b"

    .line 18611
    sget-object v2, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig;

    invoke-static {v2, v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 18554
    :pswitch_a1
    new-instance v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;

    invoke-direct {v0, v1}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;-><init>(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder-IA;)V

    return-object v0

    .line 18551
    :pswitch_a7
    new-instance v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;

    invoke-direct {v0}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;-><init>()V

    return-object v0

    nop

    :pswitch_data_ae
    .packed-switch 0x1
        :pswitch_a7
        :pswitch_a1
        :pswitch_38
        :pswitch_35
        :pswitch_19
        :pswitch_13
        :pswitch_12
    .end packed-switch
.end method
