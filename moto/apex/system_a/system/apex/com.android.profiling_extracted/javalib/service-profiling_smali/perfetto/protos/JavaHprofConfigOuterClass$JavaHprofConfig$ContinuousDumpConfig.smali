.class public final Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig$ContinuousDumpConfig;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "JavaHprofConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field private static final DEFAULT_INSTANCE:Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig$ContinuousDumpConfig;

.field public static final DUMP_INTERVAL_MS_FIELD_NUMBER:I = 0x2

.field public static final DUMP_PHASE_MS_FIELD_NUMBER:I = 0x1

.field private static volatile PARSER:Lcom/google/protobuf/Parser; = null

.field public static final SCAN_PIDS_ONLY_ON_START_FIELD_NUMBER:I = 0x3


# instance fields
.field private bitField0_:I

.field private dumpIntervalMs_:I

.field private dumpPhaseMs_:I

.field private scanPidsOnlyOnStart_:Z


# direct methods
.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig$ContinuousDumpConfig;
    .registers 1

    .line 0
    sget-object v0, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig$ContinuousDumpConfig;->DEFAULT_INSTANCE:Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig$ContinuousDumpConfig;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 934
    new-instance v0, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig$ContinuousDumpConfig;

    invoke-direct {v0}, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig$ContinuousDumpConfig;-><init>()V

    .line 937
    sput-object v0, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig$ContinuousDumpConfig;->DEFAULT_INSTANCE:Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig$ContinuousDumpConfig;

    .line 938
    const-class v1, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig$ContinuousDumpConfig;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 427
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 882
    sget-object p0, Lperfetto/protos/JavaHprofConfigOuterClass$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_5a

    .line 927
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 921
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 906
    :pswitch_19
    sget-object p0, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig$ContinuousDumpConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 908
    const-class p1, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig$ContinuousDumpConfig;

    monitor-enter p1

    .line 909
    :try_start_20
    sget-object p0, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig$ContinuousDumpConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 911
    new-instance p0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig$ContinuousDumpConfig;->DEFAULT_INSTANCE:Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig$ContinuousDumpConfig;

    invoke-direct {p0, p2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 914
    sput-object p0, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig$ContinuousDumpConfig;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 916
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

    .line 903
    :pswitch_35
    sget-object p0, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig$ContinuousDumpConfig;->DEFAULT_INSTANCE:Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig$ContinuousDumpConfig;

    return-object p0

    .line 890
    :pswitch_38
    const-string p0, "bitField0_"

    const-string p1, "dumpPhaseMs_"

    const-string p2, "dumpIntervalMs_"

    const-string p3, "scanPidsOnlyOnStart_"

    filled-new-array {p0, p1, p2, p3}, [Ljava/lang/Object;

    move-result-object p0

    .line 896
    const-string p1, "\u0001\u0003\u0000\u0001\u0001\u0003\u0003\u0000\u0000\u0000\u0001\u100b\u0000\u0002\u100b\u0001\u0003\u1007\u0002"

    .line 899
    sget-object p2, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig$ContinuousDumpConfig;->DEFAULT_INSTANCE:Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig$ContinuousDumpConfig;

    invoke-static {p2, p1, p0}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 887
    :pswitch_4d
    new-instance p0, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig$ContinuousDumpConfig$Builder;

    invoke-direct {p0, p1}, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig$ContinuousDumpConfig$Builder;-><init>(Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig$ContinuousDumpConfig$Builder-IA;)V

    return-object p0

    .line 884
    :pswitch_53
    new-instance p0, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig$ContinuousDumpConfig;

    invoke-direct {p0}, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig$ContinuousDumpConfig;-><init>()V

    return-object p0

    nop

    :pswitch_data_5a
    .packed-switch 0x1
        :pswitch_53
        :pswitch_4d
        :pswitch_38
        :pswitch_35
        :pswitch_19
        :pswitch_13
        :pswitch_12
    .end packed-switch
.end method
