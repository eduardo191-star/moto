.class public final Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "SysStatsConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field public static final BUDDYINFO_PERIOD_MS_FIELD_NUMBER:I = 0x9

.field public static final CPUFREQ_PERIOD_MS_FIELD_NUMBER:I = 0x8

.field private static final DEFAULT_INSTANCE:Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig;

.field public static final DEVFREQ_PERIOD_MS_FIELD_NUMBER:I = 0x7

.field public static final DISKSTAT_PERIOD_MS_FIELD_NUMBER:I = 0xa

.field public static final MEMINFO_COUNTERS_FIELD_NUMBER:I = 0x2

.field public static final MEMINFO_PERIOD_MS_FIELD_NUMBER:I = 0x1

.field private static volatile PARSER:Lcom/google/protobuf/Parser; = null

.field public static final PSI_PERIOD_MS_FIELD_NUMBER:I = 0xb

.field public static final STAT_COUNTERS_FIELD_NUMBER:I = 0x6

.field public static final STAT_PERIOD_MS_FIELD_NUMBER:I = 0x5

.field public static final VMSTAT_COUNTERS_FIELD_NUMBER:I = 0x4

.field public static final VMSTAT_PERIOD_MS_FIELD_NUMBER:I = 0x3

.field private static final meminfoCounters_converter_:Lcom/google/protobuf/Internal$ListAdapter$Converter;

.field private static final statCounters_converter_:Lcom/google/protobuf/Internal$ListAdapter$Converter;

.field private static final vmstatCounters_converter_:Lcom/google/protobuf/Internal$ListAdapter$Converter;


# instance fields
.field private bitField0_:I

.field private buddyinfoPeriodMs_:I

.field private cpufreqPeriodMs_:I

.field private devfreqPeriodMs_:I

.field private diskstatPeriodMs_:I

.field private meminfoCounters_:Lcom/google/protobuf/Internal$IntList;

.field private meminfoPeriodMs_:I

.field private psiPeriodMs_:I

.field private statCounters_:Lcom/google/protobuf/Internal$IntList;

.field private statPeriodMs_:I

.field private vmstatCounters_:Lcom/google/protobuf/Internal$IntList;

.field private vmstatPeriodMs_:I


# direct methods
.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig;
    .registers 1

    .line 0
    sget-object v0, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig;->DEFAULT_INSTANCE:Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 457
    new-instance v0, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$1;

    invoke-direct {v0}, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$1;-><init>()V

    sput-object v0, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig;->meminfoCounters_converter_:Lcom/google/protobuf/Internal$ListAdapter$Converter;

    .line 634
    new-instance v0, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$2;

    invoke-direct {v0}, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$2;-><init>()V

    sput-object v0, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig;->vmstatCounters_converter_:Lcom/google/protobuf/Internal$ListAdapter$Converter;

    .line 776
    new-instance v0, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$3;

    invoke-direct {v0}, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$3;-><init>()V

    sput-object v0, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig;->statCounters_converter_:Lcom/google/protobuf/Internal$ListAdapter$Converter;

    .line 2017
    new-instance v0, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig;

    invoke-direct {v0}, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig;-><init>()V

    .line 2020
    sput-object v0, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig;->DEFAULT_INSTANCE:Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig;

    .line 2021
    const-class v1, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 279
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 280
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyIntList()Lcom/google/protobuf/Internal$IntList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig;->meminfoCounters_:Lcom/google/protobuf/Internal$IntList;

    .line 281
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyIntList()Lcom/google/protobuf/Internal$IntList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig;->vmstatCounters_:Lcom/google/protobuf/Internal$IntList;

    .line 282
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyIntList()Lcom/google/protobuf/Internal$IntList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig;->statCounters_:Lcom/google/protobuf/Internal$IntList;

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 20

    .line 1953
    sget-object v0, Lperfetto/protos/SysStatsConfigOuterClass$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual/range {p1 .. p1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_76

    .line 2010
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0

    :pswitch_12
    return-object v1

    :pswitch_13
    const/4 v0, 0x1

    .line 2004
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    return-object v0

    .line 1989
    :pswitch_19
    sget-object v0, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez v0, :cond_34

    .line 1991
    const-class v1, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig;

    monitor-enter v1

    .line 1992
    :try_start_20
    sget-object v0, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez v0, :cond_30

    .line 1994
    new-instance v0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object v2, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig;->DEFAULT_INSTANCE:Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig;

    invoke-direct {v0, v2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 1997
    sput-object v0, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception v0

    goto :goto_32

    .line 1999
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

    .line 1986
    :pswitch_35
    sget-object v0, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig;->DEFAULT_INSTANCE:Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig;

    return-object v0

    .line 1961
    :pswitch_38
    const-string v1, "bitField0_"

    const-string v2, "meminfoPeriodMs_"

    const-string v3, "meminfoCounters_"

    .line 1965
    invoke-static {}, Lperfetto/protos/SysStatsCounters$MeminfoCounters;->internalGetVerifier()Lcom/google/protobuf/Internal$EnumVerifier;

    move-result-object v4

    const-string v5, "vmstatPeriodMs_"

    const-string v6, "vmstatCounters_"

    .line 1968
    invoke-static {}, Lperfetto/protos/SysStatsCounters$VmstatCounters;->internalGetVerifier()Lcom/google/protobuf/Internal$EnumVerifier;

    move-result-object v7

    const-string v8, "statPeriodMs_"

    const-string v9, "statCounters_"

    .line 1971
    invoke-static {}, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;->internalGetVerifier()Lcom/google/protobuf/Internal$EnumVerifier;

    move-result-object v10

    const-string v11, "devfreqPeriodMs_"

    const-string v12, "cpufreqPeriodMs_"

    const-string v13, "buddyinfoPeriodMs_"

    const-string v14, "diskstatPeriodMs_"

    const-string v15, "psiPeriodMs_"

    filled-new-array/range {v1 .. v15}, [Ljava/lang/Object;

    move-result-object v0

    .line 1978
    const-string v1, "\u0001\u000b\u0000\u0001\u0001\u000b\u000b\u0000\u0003\u0000\u0001\u100b\u0000\u0002\u001e\u0003\u100b\u0001\u0004\u001e\u0005\u100b\u0002\u0006\u001e\u0007\u100b\u0003\u0008\u100b\u0004\t\u100b\u0005\n\u100b\u0006\u000b\u100b\u0007"

    .line 1982
    sget-object v2, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig;->DEFAULT_INSTANCE:Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig;

    invoke-static {v2, v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 1958
    :pswitch_69
    new-instance v0, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$Builder;

    invoke-direct {v0, v1}, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$Builder;-><init>(Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$Builder-IA;)V

    return-object v0

    .line 1955
    :pswitch_6f
    new-instance v0, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig;

    invoke-direct {v0}, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig;-><init>()V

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
