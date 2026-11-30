.class public final Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "FtraceConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field public static final ATRACE_APPS_FIELD_NUMBER:I = 0x3

.field public static final ATRACE_CATEGORIES_FIELD_NUMBER:I = 0x2

.field public static final BUFFER_SIZE_KB_FIELD_NUMBER:I = 0xa

.field public static final BUFFER_SIZE_LOWER_BOUND_FIELD_NUMBER:I = 0x1b

.field public static final COMPACT_SCHED_FIELD_NUMBER:I = 0xc

.field private static final DEFAULT_INSTANCE:Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;

.field public static final DISABLE_GENERIC_EVENTS_FIELD_NUMBER:I = 0x10

.field public static final DRAIN_BUFFER_PERCENT_FIELD_NUMBER:I = 0x1a

.field public static final DRAIN_PERIOD_MS_FIELD_NUMBER:I = 0xb

.field public static final ENABLE_FUNCTION_GRAPH_FIELD_NUMBER:I = 0x13

.field public static final FTRACE_EVENTS_FIELD_NUMBER:I = 0x1

.field public static final FUNCTION_FILTERS_FIELD_NUMBER:I = 0x14

.field public static final FUNCTION_GRAPH_ROOTS_FIELD_NUMBER:I = 0x15

.field public static final INITIALIZE_KSYMS_SYNCHRONOUSLY_FOR_TESTING_FIELD_NUMBER:I = 0xe

.field public static final INSTANCE_NAME_FIELD_NUMBER:I = 0x19

.field public static final KSYMS_MEM_POLICY_FIELD_NUMBER:I = 0x11

.field private static volatile PARSER:Lcom/google/protobuf/Parser; = null

.field public static final PRESERVE_FTRACE_BUFFER_FIELD_NUMBER:I = 0x17

.field public static final PRINT_FILTER_FIELD_NUMBER:I = 0x16

.field public static final SYMBOLIZE_KSYMS_FIELD_NUMBER:I = 0xd

.field public static final SYSCALL_EVENTS_FIELD_NUMBER:I = 0x12

.field public static final THROTTLE_RSS_STAT_FIELD_NUMBER:I = 0xf

.field public static final USE_MONOTONIC_RAW_CLOCK_FIELD_NUMBER:I = 0x18


# instance fields
.field private atraceApps_:Lcom/google/protobuf/Internal$ProtobufList;

.field private atraceCategories_:Lcom/google/protobuf/Internal$ProtobufList;

.field private bitField0_:I

.field private bufferSizeKb_:I

.field private bufferSizeLowerBound_:Z

.field private compactSched_:Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$CompactSchedConfig;

.field private disableGenericEvents_:Z

.field private drainBufferPercent_:I

.field private drainPeriodMs_:I

.field private enableFunctionGraph_:Z

.field private ftraceEvents_:Lcom/google/protobuf/Internal$ProtobufList;

.field private functionFilters_:Lcom/google/protobuf/Internal$ProtobufList;

.field private functionGraphRoots_:Lcom/google/protobuf/Internal$ProtobufList;

.field private initializeKsymsSynchronouslyForTesting_:Z

.field private instanceName_:Ljava/lang/String;

.field private ksymsMemPolicy_:I

.field private preserveFtraceBuffer_:Z

.field private printFilter_:Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$PrintFilter;

.field private symbolizeKsyms_:Z

.field private syscallEvents_:Lcom/google/protobuf/Internal$ProtobufList;

.field private throttleRssStat_:Z

.field private useMonotonicRawClock_:Z


# direct methods
.method static bridge synthetic -$$Nest$maddAtraceApps(Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->addAtraceApps(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$maddAtraceCategories(Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->addAtraceCategories(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$maddFtraceEvents(Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->addFtraceEvents(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetCompactSched(Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$CompactSchedConfig;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->setCompactSched(Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$CompactSchedConfig;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetDisableGenericEvents(Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->setDisableGenericEvents(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetThrottleRssStat(Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->setThrottleRssStat(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;
    .registers 1

    .line 0
    sget-object v0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->DEFAULT_INSTANCE:Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 7048
    new-instance v0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;

    invoke-direct {v0}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;-><init>()V

    .line 7051
    sput-object v0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->DEFAULT_INSTANCE:Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;

    .line 7052
    const-class v1, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 777
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 778
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->ftraceEvents_:Lcom/google/protobuf/Internal$ProtobufList;

    .line 779
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->atraceCategories_:Lcom/google/protobuf/Internal$ProtobufList;

    .line 780
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->atraceApps_:Lcom/google/protobuf/Internal$ProtobufList;

    .line 781
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->syscallEvents_:Lcom/google/protobuf/Internal$ProtobufList;

    .line 782
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->functionFilters_:Lcom/google/protobuf/Internal$ProtobufList;

    .line 783
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->functionGraphRoots_:Lcom/google/protobuf/Internal$ProtobufList;

    .line 784
    const-string v0, ""

    iput-object v0, p0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->instanceName_:Ljava/lang/String;

    return-void
.end method

.method private addAtraceApps(Ljava/lang/String;)V
    .registers 2

    .line 3150
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 3151
    invoke-direct {p0}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->ensureAtraceAppsIsMutable()V

    .line 3152
    iget-object p0, p0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->atraceApps_:Lcom/google/protobuf/Internal$ProtobufList;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private addAtraceCategories(Ljava/lang/String;)V
    .registers 2

    .line 3046
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 3047
    invoke-direct {p0}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->ensureAtraceCategoriesIsMutable()V

    .line 3048
    iget-object p0, p0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->atraceCategories_:Lcom/google/protobuf/Internal$ProtobufList;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private addFtraceEvents(Ljava/lang/String;)V
    .registers 2

    .line 2918
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2919
    invoke-direct {p0}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->ensureFtraceEventsIsMutable()V

    .line 2920
    iget-object p0, p0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->ftraceEvents_:Lcom/google/protobuf/Internal$ProtobufList;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private ensureAtraceAppsIsMutable()V
    .registers 3

    .line 3127
    iget-object v0, p0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->atraceApps_:Lcom/google/protobuf/Internal$ProtobufList;

    .line 3128
    invoke-interface {v0}, Lcom/google/protobuf/Internal$ProtobufList;->isModifiable()Z

    move-result v1

    if-nez v1, :cond_e

    .line 3130
    invoke-static {v0}, Lcom/google/protobuf/GeneratedMessageLite;->mutableCopy(Lcom/google/protobuf/Internal$ProtobufList;)Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->atraceApps_:Lcom/google/protobuf/Internal$ProtobufList;

    :cond_e
    return-void
.end method

.method private ensureAtraceCategoriesIsMutable()V
    .registers 3

    .line 3015
    iget-object v0, p0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->atraceCategories_:Lcom/google/protobuf/Internal$ProtobufList;

    .line 3016
    invoke-interface {v0}, Lcom/google/protobuf/Internal$ProtobufList;->isModifiable()Z

    move-result v1

    if-nez v1, :cond_e

    .line 3018
    invoke-static {v0}, Lcom/google/protobuf/GeneratedMessageLite;->mutableCopy(Lcom/google/protobuf/Internal$ProtobufList;)Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->atraceCategories_:Lcom/google/protobuf/Internal$ProtobufList;

    :cond_e
    return-void
.end method

.method private ensureFtraceEventsIsMutable()V
    .registers 3

    .line 2887
    iget-object v0, p0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->ftraceEvents_:Lcom/google/protobuf/Internal$ProtobufList;

    .line 2888
    invoke-interface {v0}, Lcom/google/protobuf/Internal$ProtobufList;->isModifiable()Z

    move-result v1

    if-nez v1, :cond_e

    .line 2890
    invoke-static {v0}, Lcom/google/protobuf/GeneratedMessageLite;->mutableCopy(Lcom/google/protobuf/Internal$ProtobufList;)Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->ftraceEvents_:Lcom/google/protobuf/Internal$ProtobufList;

    :cond_e
    return-void
.end method

.method public static newBuilder()Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;
    .registers 1

    .line 4911
    sget-object v0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->DEFAULT_INSTANCE:Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;

    invoke-virtual {v0}, Lcom/google/protobuf/GeneratedMessageLite;->createBuilder()Lcom/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;

    return-object v0
.end method

.method private setCompactSched(Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$CompactSchedConfig;)V
    .registers 2

    .line 3390
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 3391
    iput-object p1, p0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->compactSched_:Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$CompactSchedConfig;

    .line 3392
    iget p1, p0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->bitField0_:I

    or-int/lit8 p1, p1, 0x8

    iput p1, p0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->bitField0_:I

    return-void
.end method

.method private setDisableGenericEvents(Z)V
    .registers 3

    .line 3788
    iget v0, p0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->bitField0_:I

    or-int/lit16 v0, v0, 0x200

    iput v0, p0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->bitField0_:I

    .line 3789
    iput-boolean p1, p0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->disableGenericEvents_:Z

    return-void
.end method

.method private setThrottleRssStat(Z)V
    .registers 3

    .line 3709
    iget v0, p0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->bitField0_:I

    or-int/lit16 v0, v0, 0x100

    iput v0, p0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->bitField0_:I

    .line 3710
    iput-boolean p1, p0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->throttleRssStat_:Z

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 28

    .line 6974
    sget-object v0, Lperfetto/protos/FtraceConfigOuterClass$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual/range {p1 .. p1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_82

    .line 7041
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0

    :pswitch_12
    return-object v1

    :pswitch_13
    const/4 v0, 0x1

    .line 7035
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    return-object v0

    .line 7020
    :pswitch_19
    sget-object v0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez v0, :cond_34

    .line 7022
    const-class v1, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;

    monitor-enter v1

    .line 7023
    :try_start_20
    sget-object v0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez v0, :cond_30

    .line 7025
    new-instance v0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object v2, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->DEFAULT_INSTANCE:Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;

    invoke-direct {v0, v2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 7028
    sput-object v0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception v0

    goto :goto_32

    .line 7030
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

    .line 7017
    :pswitch_35
    sget-object v0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->DEFAULT_INSTANCE:Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;

    return-object v0

    .line 6982
    :pswitch_38
    const-string v1, "bitField0_"

    const-string v2, "ftraceEvents_"

    const-string v3, "atraceCategories_"

    const-string v4, "atraceApps_"

    const-string v5, "bufferSizeKb_"

    const-string v6, "drainPeriodMs_"

    const-string v7, "compactSched_"

    const-string v8, "symbolizeKsyms_"

    const-string v9, "initializeKsymsSynchronouslyForTesting_"

    const-string v10, "throttleRssStat_"

    const-string v11, "disableGenericEvents_"

    const-string v12, "ksymsMemPolicy_"

    .line 6995
    invoke-static {}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$KsymsMemPolicy;->internalGetVerifier()Lcom/google/protobuf/Internal$EnumVerifier;

    move-result-object v13

    const-string v14, "syscallEvents_"

    const-string v15, "enableFunctionGraph_"

    const-string v16, "functionFilters_"

    const-string v17, "functionGraphRoots_"

    const-string v18, "printFilter_"

    const-string v19, "preserveFtraceBuffer_"

    const-string v20, "useMonotonicRawClock_"

    const-string v21, "instanceName_"

    const-string v22, "drainBufferPercent_"

    const-string v23, "bufferSizeLowerBound_"

    filled-new-array/range {v1 .. v23}, [Ljava/lang/Object;

    move-result-object v0

    .line 7007
    const-string v1, "\u0001\u0015\u0000\u0001\u0001\u001b\u0015\u0000\u0006\u0000\u0001\u001a\u0002\u001a\u0003\u001a\n\u100b\u0000\u000b\u100b\u0001\u000c\u1009\u0003\r\u1007\u0005\u000e\u1007\u0007\u000f\u1007\u0008\u0010\u1007\t\u0011\u100c\u0006\u0012\u001a\u0013\u1007\n\u0014\u001a\u0015\u001a\u0016\u1009\u0004\u0017\u1007\u000b\u0018\u1007\u000c\u0019\u1008\r\u001a\u100b\u0002\u001b\u1007\u000e"

    .line 7013
    sget-object v2, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->DEFAULT_INSTANCE:Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;

    invoke-static {v2, v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 6979
    :pswitch_75
    new-instance v0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;

    invoke-direct {v0, v1}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;-><init>(Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder-IA;)V

    return-object v0

    .line 6976
    :pswitch_7b
    new-instance v0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;

    invoke-direct {v0}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;-><init>()V

    return-object v0

    nop

    :pswitch_data_82
    .packed-switch 0x1
        :pswitch_7b
        :pswitch_75
        :pswitch_38
        :pswitch_35
        :pswitch_19
        :pswitch_13
        :pswitch_12
    .end packed-switch
.end method
