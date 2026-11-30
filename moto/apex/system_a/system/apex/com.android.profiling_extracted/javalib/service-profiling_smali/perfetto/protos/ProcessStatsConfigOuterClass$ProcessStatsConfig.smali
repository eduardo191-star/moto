.class public final Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "ProcessStatsConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field private static final DEFAULT_INSTANCE:Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig;

.field private static volatile PARSER:Lcom/google/protobuf/Parser; = null

.field public static final PROC_STATS_CACHE_TTL_MS_FIELD_NUMBER:I = 0x6

.field public static final PROC_STATS_POLL_MS_FIELD_NUMBER:I = 0x4

.field public static final QUIRKS_FIELD_NUMBER:I = 0x1

.field public static final RECORD_PROCESS_AGE_FIELD_NUMBER:I = 0xb

.field public static final RECORD_PROCESS_RUNTIME_FIELD_NUMBER:I = 0xc

.field public static final RECORD_THREAD_NAMES_FIELD_NUMBER:I = 0x3

.field public static final RESOLVE_PROCESS_FDS_FIELD_NUMBER:I = 0x9

.field public static final SCAN_ALL_PROCESSES_ON_START_FIELD_NUMBER:I = 0x2

.field public static final SCAN_SMAPS_ROLLUP_FIELD_NUMBER:I = 0xa

.field private static final quirks_converter_:Lcom/google/protobuf/Internal$ListAdapter$Converter;


# instance fields
.field private bitField0_:I

.field private procStatsCacheTtlMs_:I

.field private procStatsPollMs_:I

.field private quirks_:Lcom/google/protobuf/Internal$IntList;

.field private recordProcessAge_:Z

.field private recordProcessRuntime_:Z

.field private recordThreadNames_:Z

.field private resolveProcessFds_:Z

.field private scanAllProcessesOnStart_:Z

.field private scanSmapsRollup_:Z


# direct methods
.method static bridge synthetic -$$Nest$msetScanAllProcessesOnStart(Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig;->setScanAllProcessesOnStart(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig;
    .registers 1

    .line 0
    sget-object v0, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig;->DEFAULT_INSTANCE:Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 335
    new-instance v0, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$1;

    invoke-direct {v0}, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$1;-><init>()V

    sput-object v0, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig;->quirks_converter_:Lcom/google/protobuf/Internal$ListAdapter$Converter;

    .line 1581
    new-instance v0, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig;

    invoke-direct {v0}, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig;-><init>()V

    .line 1584
    sput-object v0, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig;->DEFAULT_INSTANCE:Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig;

    .line 1585
    const-class v1, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 222
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 223
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyIntList()Lcom/google/protobuf/Internal$IntList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig;->quirks_:Lcom/google/protobuf/Internal$IntList;

    return-void
.end method

.method public static newBuilder()Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Builder;
    .registers 1

    .line 951
    sget-object v0, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig;->DEFAULT_INSTANCE:Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig;

    invoke-virtual {v0}, Lcom/google/protobuf/GeneratedMessageLite;->createBuilder()Lcom/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Builder;

    return-object v0
.end method

.method private setScanAllProcessesOnStart(Z)V
    .registers 3

    .line 451
    iget v0, p0, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig;->bitField0_:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig;->bitField0_:I

    .line 452
    iput-boolean p1, p0, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig;->scanAllProcessesOnStart_:Z

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 15

    .line 1521
    sget-object p0, Lperfetto/protos/ProcessStatsConfigOuterClass$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_6a

    .line 1574
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 1568
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 1553
    :pswitch_19
    sget-object p0, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 1555
    const-class p1, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig;

    monitor-enter p1

    .line 1556
    :try_start_20
    sget-object p0, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 1558
    new-instance p0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig;->DEFAULT_INSTANCE:Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig;

    invoke-direct {p0, p2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 1561
    sput-object p0, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 1563
    :cond_30
    :goto_30
    monitor-exit p1

    goto :goto_34

    :goto_32
    monitor-exit p1
    :try_end_33
    .catchall {:try_start_20 .. :try_end_33} :catchall_2e

    throw p0

    :cond_34
    :goto_34
    return-object p0

    .line 1550
    :pswitch_35
    sget-object p0, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig;->DEFAULT_INSTANCE:Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig;

    return-object p0

    .line 1529
    :pswitch_38
    const-string v0, "bitField0_"

    const-string v1, "quirks_"

    .line 1532
    invoke-static {}, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Quirks;->internalGetVerifier()Lcom/google/protobuf/Internal$EnumVerifier;

    move-result-object v2

    const-string v3, "scanAllProcessesOnStart_"

    const-string v4, "recordThreadNames_"

    const-string v5, "procStatsPollMs_"

    const-string v6, "procStatsCacheTtlMs_"

    const-string v7, "resolveProcessFds_"

    const-string v8, "scanSmapsRollup_"

    const-string v9, "recordProcessAge_"

    const-string v10, "recordProcessRuntime_"

    filled-new-array/range {v0 .. v10}, [Ljava/lang/Object;

    move-result-object p0

    .line 1542
    const-string p1, "\u0001\t\u0000\u0001\u0001\u000c\t\u0000\u0001\u0000\u0001\u001e\u0002\u1007\u0000\u0003\u1007\u0001\u0004\u100b\u0002\u0006\u100b\u0003\t\u1007\u0004\n\u1007\u0005\u000b\u1007\u0006\u000c\u1007\u0007"

    .line 1546
    sget-object p2, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig;->DEFAULT_INSTANCE:Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig;

    invoke-static {p2, p1, p0}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 1526
    :pswitch_5d
    new-instance p0, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Builder;

    invoke-direct {p0, p1}, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Builder;-><init>(Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Builder-IA;)V

    return-object p0

    .line 1523
    :pswitch_63
    new-instance p0, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig;

    invoke-direct {p0}, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig;-><init>()V

    return-object p0

    nop

    :pswitch_data_6a
    .packed-switch 0x1
        :pswitch_63
        :pswitch_5d
        :pswitch_38
        :pswitch_35
        :pswitch_19
        :pswitch_13
        :pswitch_12
    .end packed-switch
.end method
