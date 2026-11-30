.class public final Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "DataSourceConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field public static final ANDROID_GAME_INTERVENTION_LIST_CONFIG_FIELD_NUMBER:I = 0x74

.field public static final ANDROID_INPUT_EVENT_CONFIG_FIELD_NUMBER:I = 0x80

.field public static final ANDROID_LOG_CONFIG_FIELD_NUMBER:I = 0x6b

.field public static final ANDROID_POLLED_STATE_CONFIG_FIELD_NUMBER:I = 0x72

.field public static final ANDROID_POWER_CONFIG_FIELD_NUMBER:I = 0x6a

.field public static final ANDROID_SDK_SYSPROP_GUARD_CONFIG_FIELD_NUMBER:I = 0x7c

.field public static final ANDROID_SYSTEM_PROPERTY_CONFIG_FIELD_NUMBER:I = 0x76

.field public static final CHROME_CONFIG_FIELD_NUMBER:I = 0x65

.field private static final DEFAULT_INSTANCE:Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;

.field public static final ENABLE_EXTRA_GUARDRAILS_FIELD_NUMBER:I = 0x6

.field public static final ETW_CONFIG_FIELD_NUMBER:I = 0x7d

.field public static final FOR_TESTING_FIELD_NUMBER:I = 0x3e9

.field public static final FTRACE_CONFIG_FIELD_NUMBER:I = 0x64

.field public static final GPU_COUNTER_CONFIG_FIELD_NUMBER:I = 0x6c

.field public static final HEAPPROFD_CONFIG_FIELD_NUMBER:I = 0x69

.field public static final INODE_FILE_CONFIG_FIELD_NUMBER:I = 0x66

.field public static final INTERCEPTOR_CONFIG_FIELD_NUMBER:I = 0x73

.field public static final JAVA_HPROF_CONFIG_FIELD_NUMBER:I = 0x6e

.field public static final LEGACY_CONFIG_FIELD_NUMBER:I = 0x3e8

.field public static final NAME_FIELD_NUMBER:I = 0x1

.field public static final NETWORK_PACKET_TRACE_CONFIG_FIELD_NUMBER:I = 0x78

.field public static final PACKAGES_LIST_CONFIG_FIELD_NUMBER:I = 0x6d

.field private static volatile PARSER:Lcom/google/protobuf/Parser; = null

.field public static final PERF_EVENT_CONFIG_FIELD_NUMBER:I = 0x6f

.field public static final PIXEL_MODEM_CONFIG_FIELD_NUMBER:I = 0x81

.field public static final PREFER_SUSPEND_CLOCK_FOR_DURATION_FIELD_NUMBER:I = 0x7a

.field public static final PROCESS_STATS_CONFIG_FIELD_NUMBER:I = 0x67

.field public static final PROTOLOG_CONFIG_FIELD_NUMBER:I = 0x7e

.field public static final SESSION_INITIATOR_FIELD_NUMBER:I = 0x8

.field public static final STATSD_TRACING_CONFIG_FIELD_NUMBER:I = 0x75

.field public static final STOP_TIMEOUT_MS_FIELD_NUMBER:I = 0x7

.field public static final SURFACEFLINGER_LAYERS_CONFIG_FIELD_NUMBER:I = 0x79

.field public static final SURFACEFLINGER_TRANSACTIONS_CONFIG_FIELD_NUMBER:I = 0x7b

.field public static final SYSTEM_INFO_CONFIG_FIELD_NUMBER:I = 0x77

.field public static final SYS_STATS_CONFIG_FIELD_NUMBER:I = 0x68

.field public static final TARGET_BUFFER_FIELD_NUMBER:I = 0x2

.field public static final TRACE_DURATION_MS_FIELD_NUMBER:I = 0x3

.field public static final TRACING_SESSION_ID_FIELD_NUMBER:I = 0x4

.field public static final TRACK_EVENT_CONFIG_FIELD_NUMBER:I = 0x71

.field public static final V8_CONFIG_FIELD_NUMBER:I = 0x7f

.field public static final VULKAN_MEMORY_CONFIG_FIELD_NUMBER:I = 0x70


# instance fields
.field private androidGameInterventionListConfig_:Lperfetto/protos/AndroidGameInterventionListConfigOuterClass$AndroidGameInterventionListConfig;

.field private androidInputEventConfig_:Lperfetto/protos/AndroidInputEventConfigOuterClass$AndroidInputEventConfig;

.field private androidLogConfig_:Lperfetto/protos/AndroidLogConfigOuterClass$AndroidLogConfig;

.field private androidPolledStateConfig_:Lperfetto/protos/AndroidPolledStateConfigOuterClass$AndroidPolledStateConfig;

.field private androidPowerConfig_:Lperfetto/protos/AndroidPowerConfigOuterClass$AndroidPowerConfig;

.field private androidSdkSyspropGuardConfig_:Lperfetto/protos/AndroidSdkSyspropGuardConfigOuterClass$AndroidSdkSyspropGuardConfig;

.field private androidSystemPropertyConfig_:Lperfetto/protos/AndroidSystemPropertyConfigOuterClass$AndroidSystemPropertyConfig;

.field private bitField0_:I

.field private bitField1_:I

.field private chromeConfig_:Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig;

.field private enableExtraGuardrails_:Z

.field private etwConfig_:Lperfetto/protos/EtwConfigOuterClass$EtwConfig;

.field private forTesting_:Lperfetto/protos/TestConfigOuterClass$TestConfig;

.field private ftraceConfig_:Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;

.field private gpuCounterConfig_:Lperfetto/protos/GpuCounterConfigOuterClass$GpuCounterConfig;

.field private heapprofdConfig_:Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;

.field private inodeFileConfig_:Lperfetto/protos/InodeFileConfigOuterClass$InodeFileConfig;

.field private interceptorConfig_:Lperfetto/protos/InterceptorConfigOuterClass$InterceptorConfig;

.field private javaHprofConfig_:Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;

.field private legacyConfig_:Ljava/lang/String;

.field private name_:Ljava/lang/String;

.field private networkPacketTraceConfig_:Lperfetto/protos/NetworkTraceConfig$NetworkPacketTraceConfig;

.field private packagesListConfig_:Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig;

.field private perfEventConfig_:Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;

.field private pixelModemConfig_:Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig;

.field private preferSuspendClockForDuration_:Z

.field private processStatsConfig_:Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig;

.field private protologConfig_:Lperfetto/protos/ProtologConfig$ProtoLogConfig;

.field private sessionInitiator_:I

.field private statsdTracingConfig_:Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdTracingConfig;

.field private stopTimeoutMs_:I

.field private surfaceflingerLayersConfig_:Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig;

.field private surfaceflingerTransactionsConfig_:Lperfetto/protos/SurfaceflingerTransactionsConfig$SurfaceFlingerTransactionsConfig;

.field private sysStatsConfig_:Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig;

.field private systemInfoConfig_:Lperfetto/protos/SystemInfo$SystemInfoConfig;

.field private targetBuffer_:I

.field private traceDurationMs_:I

.field private tracingSessionId_:J

.field private trackEventConfig_:Lperfetto/protos/TrackEventConfigOuterClass$TrackEventConfig;

.field private v8Config_:Lperfetto/protos/V8ConfigOuterClass$V8Config;

.field private vulkanMemoryConfig_:Lperfetto/protos/VulkanMemoryConfigOuterClass$VulkanMemoryConfig;


# direct methods
.method static bridge synthetic -$$Nest$msetFtraceConfig(Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->setFtraceConfig(Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetHeapprofdConfig(Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->setHeapprofdConfig(Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetJavaHprofConfig(Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->setJavaHprofConfig(Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetName(Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->setName(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetPackagesListConfig(Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->setPackagesListConfig(Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetPerfEventConfig(Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->setPerfEventConfig(Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetProcessStatsConfig(Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->setProcessStatsConfig(Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetTargetBuffer(Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->setTargetBuffer(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;
    .registers 1

    .line 0
    sget-object v0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->DEFAULT_INSTANCE:Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 6687
    new-instance v0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;

    invoke-direct {v0}, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;-><init>()V

    .line 6690
    sput-object v0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->DEFAULT_INSTANCE:Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;

    .line 6691
    const-class v1, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 871
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 872
    const-string v0, ""

    iput-object v0, p0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->name_:Ljava/lang/String;

    .line 873
    iput-object v0, p0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->legacyConfig_:Ljava/lang/String;

    return-void
.end method

.method public static newBuilder()Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;
    .registers 1

    .line 3714
    sget-object v0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->DEFAULT_INSTANCE:Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;

    invoke-virtual {v0}, Lcom/google/protobuf/GeneratedMessageLite;->createBuilder()Lcom/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;

    return-object v0
.end method

.method private setFtraceConfig(Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;)V
    .registers 2

    .line 1512
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1513
    iput-object p1, p0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->ftraceConfig_:Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;

    .line 1514
    iget p1, p0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->bitField0_:I

    or-int/lit16 p1, p1, 0x100

    iput p1, p0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->bitField0_:I

    return-void
.end method

.method private setHeapprofdConfig(Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;)V
    .registers 2

    .line 1779
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1780
    iput-object p1, p0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->heapprofdConfig_:Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;

    .line 1781
    iget p1, p0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->bitField0_:I

    or-int/lit16 p1, p1, 0x1000

    iput p1, p0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->bitField0_:I

    return-void
.end method

.method private setJavaHprofConfig(Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;)V
    .registers 2

    .line 1850
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1851
    iput-object p1, p0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->javaHprofConfig_:Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;

    .line 1852
    iget p1, p0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->bitField0_:I

    or-int/lit16 p1, p1, 0x2000

    iput p1, p0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->bitField0_:I

    return-void
.end method

.method private setName(Ljava/lang/String;)V
    .registers 3

    .line 1032
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1033
    iget v0, p0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->bitField0_:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->bitField0_:I

    .line 1034
    iput-object p1, p0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->name_:Ljava/lang/String;

    return-void
.end method

.method private setPackagesListConfig(Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig;)V
    .registers 3

    .line 2182
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2183
    iput-object p1, p0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->packagesListConfig_:Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig;

    .line 2184
    iget p1, p0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->bitField0_:I

    const/high16 v0, 0x40000

    or-int/2addr p1, v0

    iput p1, p0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->bitField0_:I

    return-void
.end method

.method private setPerfEventConfig(Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;)V
    .registers 3

    .line 2248
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2249
    iput-object p1, p0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->perfEventConfig_:Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;

    .line 2250
    iget p1, p0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->bitField0_:I

    const/high16 v0, 0x80000

    or-int/2addr p1, v0

    iput p1, p0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->bitField0_:I

    return-void
.end method

.method private setProcessStatsConfig(Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig;)V
    .registers 2

    .line 1644
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1645
    iput-object p1, p0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->processStatsConfig_:Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig;

    .line 1646
    iget p1, p0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->bitField0_:I

    or-int/lit16 p1, p1, 0x400

    iput p1, p0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->bitField0_:I

    return-void
.end method

.method private setTargetBuffer(I)V
    .registers 3

    .line 1115
    iget v0, p0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->bitField0_:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->bitField0_:I

    .line 1116
    iput p1, p0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->targetBuffer_:I

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 47

    .line 6592
    sget-object v0, Lperfetto/protos/DataSourceConfigOuterClass$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual/range {p1 .. p1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_a8

    .line 6680
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0

    :pswitch_12
    return-object v1

    :pswitch_13
    const/4 v0, 0x1

    .line 6674
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    return-object v0

    .line 6659
    :pswitch_19
    sget-object v0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez v0, :cond_34

    .line 6661
    const-class v1, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;

    monitor-enter v1

    .line 6662
    :try_start_20
    sget-object v0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez v0, :cond_30

    .line 6664
    new-instance v0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object v2, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->DEFAULT_INSTANCE:Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;

    invoke-direct {v0, v2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 6667
    sput-object v0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception v0

    goto :goto_32

    .line 6669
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

    .line 6656
    :pswitch_35
    sget-object v0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->DEFAULT_INSTANCE:Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;

    return-object v0

    .line 6600
    :pswitch_38
    const-string v1, "bitField0_"

    const-string v2, "bitField1_"

    const-string v3, "name_"

    const-string v4, "targetBuffer_"

    const-string v5, "traceDurationMs_"

    const-string v6, "tracingSessionId_"

    const-string v7, "enableExtraGuardrails_"

    const-string v8, "stopTimeoutMs_"

    const-string v9, "sessionInitiator_"

    .line 6610
    invoke-static {}, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$SessionInitiator;->internalGetVerifier()Lcom/google/protobuf/Internal$EnumVerifier;

    move-result-object v10

    const-string v11, "ftraceConfig_"

    const-string v12, "chromeConfig_"

    const-string v13, "inodeFileConfig_"

    const-string v14, "processStatsConfig_"

    const-string v15, "sysStatsConfig_"

    const-string v16, "heapprofdConfig_"

    const-string v17, "androidPowerConfig_"

    const-string v18, "androidLogConfig_"

    const-string v19, "gpuCounterConfig_"

    const-string v20, "packagesListConfig_"

    const-string v21, "javaHprofConfig_"

    const-string v22, "perfEventConfig_"

    const-string v23, "vulkanMemoryConfig_"

    const-string v24, "trackEventConfig_"

    const-string v25, "androidPolledStateConfig_"

    const-string v26, "interceptorConfig_"

    const-string v27, "androidGameInterventionListConfig_"

    const-string v28, "statsdTracingConfig_"

    const-string v29, "androidSystemPropertyConfig_"

    const-string v30, "systemInfoConfig_"

    const-string v31, "networkPacketTraceConfig_"

    const-string v32, "surfaceflingerLayersConfig_"

    const-string v33, "preferSuspendClockForDuration_"

    const-string v34, "surfaceflingerTransactionsConfig_"

    const-string v35, "androidSdkSyspropGuardConfig_"

    const-string v36, "etwConfig_"

    const-string v37, "protologConfig_"

    const-string v38, "v8Config_"

    const-string v39, "androidInputEventConfig_"

    const-string v40, "pixelModemConfig_"

    const-string v41, "legacyConfig_"

    const-string v42, "forTesting_"

    filled-new-array/range {v1 .. v42}, [Ljava/lang/Object;

    move-result-object v0

    .line 6644
    const-string v1, "\u0001\'\u0000\u0002\u0001\u03e9\'\u0000\u0000\u0000\u0001\u1008\u0000\u0002\u100b\u0001\u0003\u100b\u0002\u0004\u1003\u0007\u0006\u1007\u0005\u0007\u100b\u0004\u0008\u100c\u0006d\u1009\u0008e\u1009\u001af\u1009\tg\u1009\nh\u1009\u000bi\u1009\u000cj\u1009\u000ek\u1009\u000fl\u1009\u0010m\u1009\u0012n\u1009\ro\u1009\u0013p\u1009\u0014q\u1009\u0015r\u1009\u0016s\u1009\u001ct\u1009\u0011u\u1009\u0018v\u1009\u0017w\u1009\u0019x\u1009\u001dy\u1009\u001ez\u1007\u0003{\u1009\u001f|\u1009 }\u1009!~\u1009\"\u007f\u1009\u001b\u0080\u1009#\u0081\u1009$\u03e8\u1008%\u03e9\u1009&"

    .line 6652
    sget-object v2, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->DEFAULT_INSTANCE:Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;

    invoke-static {v2, v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 6597
    :pswitch_9b
    new-instance v0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;

    invoke-direct {v0, v1}, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;-><init>(Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder-IA;)V

    return-object v0

    .line 6594
    :pswitch_a1
    new-instance v0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;

    invoke-direct {v0}, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;-><init>()V

    return-object v0

    nop

    :pswitch_data_a8
    .packed-switch 0x1
        :pswitch_a1
        :pswitch_9b
        :pswitch_38
        :pswitch_35
        :pswitch_19
        :pswitch_13
        :pswitch_12
    .end packed-switch
.end method
