.class public final Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "JavaHprofConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field public static final CONTINUOUS_DUMP_CONFIG_FIELD_NUMBER:I = 0x3

.field private static final DEFAULT_INSTANCE:Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;

.field public static final DUMP_SMAPS_FIELD_NUMBER:I = 0x5

.field public static final IGNORED_TYPES_FIELD_NUMBER:I = 0x6

.field public static final MIN_ANONYMOUS_MEMORY_KB_FIELD_NUMBER:I = 0x4

.field private static volatile PARSER:Lcom/google/protobuf/Parser; = null

.field public static final PID_FIELD_NUMBER:I = 0x2

.field public static final PROCESS_CMDLINE_FIELD_NUMBER:I = 0x1

.field public static final TARGET_INSTALLED_BY_FIELD_NUMBER:I = 0x7


# instance fields
.field private bitField0_:I

.field private continuousDumpConfig_:Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig$ContinuousDumpConfig;

.field private dumpSmaps_:Z

.field private ignoredTypes_:Lcom/google/protobuf/Internal$ProtobufList;

.field private minAnonymousMemoryKb_:I

.field private pid_:Lcom/google/protobuf/Internal$LongList;

.field private processCmdline_:Lcom/google/protobuf/Internal$ProtobufList;

.field private targetInstalledBy_:Lcom/google/protobuf/Internal$ProtobufList;


# direct methods
.method static bridge synthetic -$$Nest$maddProcessCmdline(Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;->addProcessCmdline(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetDumpSmaps(Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;->setDumpSmaps(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;
    .registers 1

    .line 0
    sget-object v0, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;->DEFAULT_INSTANCE:Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 2874
    new-instance v0, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;

    invoke-direct {v0}, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;-><init>()V

    .line 2877
    sput-object v0, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;->DEFAULT_INSTANCE:Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;

    .line 2878
    const-class v1, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 338
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 339
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;->processCmdline_:Lcom/google/protobuf/Internal$ProtobufList;

    .line 340
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyLongList()Lcom/google/protobuf/Internal$LongList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;->pid_:Lcom/google/protobuf/Internal$LongList;

    .line 341
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;->targetInstalledBy_:Lcom/google/protobuf/Internal$ProtobufList;

    .line 342
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;->ignoredTypes_:Lcom/google/protobuf/Internal$ProtobufList;

    return-void
.end method

.method private addProcessCmdline(Ljava/lang/String;)V
    .registers 2

    .line 1142
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1143
    invoke-direct {p0}, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;->ensureProcessCmdlineIsMutable()V

    .line 1144
    iget-object p0, p0, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;->processCmdline_:Lcom/google/protobuf/Internal$ProtobufList;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private ensureProcessCmdlineIsMutable()V
    .registers 3

    .line 1077
    iget-object v0, p0, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;->processCmdline_:Lcom/google/protobuf/Internal$ProtobufList;

    .line 1078
    invoke-interface {v0}, Lcom/google/protobuf/Internal$ProtobufList;->isModifiable()Z

    move-result v1

    if-nez v1, :cond_e

    .line 1080
    invoke-static {v0}, Lcom/google/protobuf/GeneratedMessageLite;->mutableCopy(Lcom/google/protobuf/Internal$ProtobufList;)Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;->processCmdline_:Lcom/google/protobuf/Internal$ProtobufList;

    :cond_e
    return-void
.end method

.method public static newBuilder()Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig$Builder;
    .registers 1

    .line 1904
    sget-object v0, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;->DEFAULT_INSTANCE:Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;

    invoke-virtual {v0}, Lcom/google/protobuf/GeneratedMessageLite;->createBuilder()Lcom/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig$Builder;

    return-object v0
.end method

.method private setDumpSmaps(Z)V
    .registers 3

    .line 1672
    iget v0, p0, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;->bitField0_:I

    or-int/lit8 v0, v0, 0x4

    iput v0, p0, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;->bitField0_:I

    .line 1673
    iput-boolean p1, p0, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;->dumpSmaps_:Z

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 12

    .line 2818
    sget-object p0, Lperfetto/protos/JavaHprofConfigOuterClass$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_62

    .line 2867
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 2861
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 2846
    :pswitch_19
    sget-object p0, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 2848
    const-class p1, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;

    monitor-enter p1

    .line 2849
    :try_start_20
    sget-object p0, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 2851
    new-instance p0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;->DEFAULT_INSTANCE:Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;

    invoke-direct {p0, p2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 2854
    sput-object p0, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 2856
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

    .line 2843
    :pswitch_35
    sget-object p0, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;->DEFAULT_INSTANCE:Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;

    return-object p0

    .line 2826
    :pswitch_38
    const-string v0, "bitField0_"

    const-string v1, "processCmdline_"

    const-string v2, "pid_"

    const-string v3, "continuousDumpConfig_"

    const-string v4, "minAnonymousMemoryKb_"

    const-string v5, "dumpSmaps_"

    const-string v6, "ignoredTypes_"

    const-string v7, "targetInstalledBy_"

    filled-new-array/range {v0 .. v7}, [Ljava/lang/Object;

    move-result-object p0

    .line 2836
    const-string p1, "\u0001\u0007\u0000\u0001\u0001\u0007\u0007\u0000\u0004\u0000\u0001\u001a\u0002\u0015\u0003\u1009\u0000\u0004\u100b\u0001\u0005\u1007\u0002\u0006\u001a\u0007\u001a"

    .line 2839
    sget-object p2, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;->DEFAULT_INSTANCE:Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;

    invoke-static {p2, p1, p0}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 2823
    :pswitch_55
    new-instance p0, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig$Builder;

    invoke-direct {p0, p1}, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig$Builder;-><init>(Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig$Builder-IA;)V

    return-object p0

    .line 2820
    :pswitch_5b
    new-instance p0, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;

    invoke-direct {p0}, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;-><init>()V

    return-object p0

    nop

    :pswitch_data_62
    .packed-switch 0x1
        :pswitch_5b
        :pswitch_55
        :pswitch_38
        :pswitch_35
        :pswitch_19
        :pswitch_13
        :pswitch_12
    .end packed-switch
.end method
