.class public final Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "PerfEventConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field public static final ADDITIONAL_CMDLINE_COUNT_FIELD_NUMBER:I = 0x5

.field private static final DEFAULT_INSTANCE:Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope;

.field public static final EXCLUDE_CMDLINE_FIELD_NUMBER:I = 0x4

.field public static final EXCLUDE_PID_FIELD_NUMBER:I = 0x3

.field private static volatile PARSER:Lcom/google/protobuf/Parser; = null

.field public static final PROCESS_SHARD_COUNT_FIELD_NUMBER:I = 0x6

.field public static final TARGET_CMDLINE_FIELD_NUMBER:I = 0x2

.field public static final TARGET_PID_FIELD_NUMBER:I = 0x1


# instance fields
.field private additionalCmdlineCount_:I

.field private bitField0_:I

.field private excludeCmdline_:Lcom/google/protobuf/Internal$ProtobufList;

.field private excludePid_:Lcom/google/protobuf/Internal$IntList;

.field private processShardCount_:I

.field private targetCmdline_:Lcom/google/protobuf/Internal$ProtobufList;

.field private targetPid_:Lcom/google/protobuf/Internal$IntList;


# direct methods
.method static bridge synthetic -$$Nest$maddTargetCmdline(Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope;->addTargetCmdline(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope;
    .registers 1

    .line 0
    sget-object v0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope;->DEFAULT_INSTANCE:Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 3274
    new-instance v0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope;

    invoke-direct {v0}, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope;-><init>()V

    .line 3277
    sput-object v0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope;->DEFAULT_INSTANCE:Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope;

    .line 3278
    const-class v1, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 1542
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 1543
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyIntList()Lcom/google/protobuf/Internal$IntList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope;->targetPid_:Lcom/google/protobuf/Internal$IntList;

    .line 1544
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope;->targetCmdline_:Lcom/google/protobuf/Internal$ProtobufList;

    .line 1545
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyIntList()Lcom/google/protobuf/Internal$IntList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope;->excludePid_:Lcom/google/protobuf/Internal$IntList;

    .line 1546
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope;->excludeCmdline_:Lcom/google/protobuf/Internal$ProtobufList;

    return-void
.end method

.method private addTargetCmdline(Ljava/lang/String;)V
    .registers 2

    .line 1856
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1857
    invoke-direct {p0}, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope;->ensureTargetCmdlineIsMutable()V

    .line 1858
    iget-object p0, p0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope;->targetCmdline_:Lcom/google/protobuf/Internal$ProtobufList;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private ensureTargetCmdlineIsMutable()V
    .registers 3

    .line 1791
    iget-object v0, p0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope;->targetCmdline_:Lcom/google/protobuf/Internal$ProtobufList;

    .line 1792
    invoke-interface {v0}, Lcom/google/protobuf/Internal$ProtobufList;->isModifiable()Z

    move-result v1

    if-nez v1, :cond_e

    .line 1794
    invoke-static {v0}, Lcom/google/protobuf/GeneratedMessageLite;->mutableCopy(Lcom/google/protobuf/Internal$ProtobufList;)Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope;->targetCmdline_:Lcom/google/protobuf/Internal$ProtobufList;

    :cond_e
    return-void
.end method

.method public static newBuilder()Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope$Builder;
    .registers 1

    .line 2407
    sget-object v0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope;->DEFAULT_INSTANCE:Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope;

    invoke-virtual {v0}, Lcom/google/protobuf/GeneratedMessageLite;->createBuilder()Lcom/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope$Builder;

    return-object v0
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 11

    .line 3219
    sget-object p0, Lperfetto/protos/PerfEventConfigOuterClass$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_60

    .line 3267
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 3261
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 3246
    :pswitch_19
    sget-object p0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 3248
    const-class p1, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope;

    monitor-enter p1

    .line 3249
    :try_start_20
    sget-object p0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 3251
    new-instance p0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope;->DEFAULT_INSTANCE:Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope;

    invoke-direct {p0, p2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 3254
    sput-object p0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 3256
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

    .line 3243
    :pswitch_35
    sget-object p0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope;->DEFAULT_INSTANCE:Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope;

    return-object p0

    .line 3227
    :pswitch_38
    const-string v0, "bitField0_"

    const-string v1, "targetPid_"

    const-string v2, "targetCmdline_"

    const-string v3, "excludePid_"

    const-string v4, "excludeCmdline_"

    const-string v5, "additionalCmdlineCount_"

    const-string v6, "processShardCount_"

    filled-new-array/range {v0 .. v6}, [Ljava/lang/Object;

    move-result-object p0

    .line 3236
    const-string p1, "\u0001\u0006\u0000\u0001\u0001\u0006\u0006\u0000\u0004\u0000\u0001\u0016\u0002\u001a\u0003\u0016\u0004\u001a\u0005\u100b\u0000\u0006\u100b\u0001"

    .line 3239
    sget-object p2, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope;->DEFAULT_INSTANCE:Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope;

    invoke-static {p2, p1, p0}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 3224
    :pswitch_53
    new-instance p0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope$Builder;

    invoke-direct {p0, p1}, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope$Builder;-><init>(Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope$Builder-IA;)V

    return-object p0

    .line 3221
    :pswitch_59
    new-instance p0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope;

    invoke-direct {p0}, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope;-><init>()V

    return-object p0

    nop

    :pswitch_data_60
    .packed-switch 0x1
        :pswitch_59
        :pswitch_53
        :pswitch_38
        :pswitch_35
        :pswitch_19
        :pswitch_13
        :pswitch_12
    .end packed-switch
.end method
