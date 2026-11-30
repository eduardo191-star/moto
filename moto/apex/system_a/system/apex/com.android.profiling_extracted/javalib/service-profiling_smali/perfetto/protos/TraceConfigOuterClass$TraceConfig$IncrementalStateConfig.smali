.class public final Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "TraceConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field public static final CLEAR_PERIOD_MS_FIELD_NUMBER:I = 0x1

.field private static final DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig;

.field private static volatile PARSER:Lcom/google/protobuf/Parser;


# instance fields
.field private bitField0_:I

.field private clearPeriodMs_:I


# direct methods
.method static bridge synthetic -$$Nest$msetClearPeriodMs(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig;->setClearPeriodMs(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig;
    .registers 1

    .line 0
    sget-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 8845
    new-instance v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig;

    invoke-direct {v0}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig;-><init>()V

    .line 8848
    sput-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig;

    .line 8849
    const-class v1, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 8508
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    return-void
.end method

.method public static newBuilder()Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig$Builder;
    .registers 1

    .line 8672
    sget-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig;

    invoke-virtual {v0}, Lcom/google/protobuf/GeneratedMessageLite;->createBuilder()Lcom/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig$Builder;

    return-object v0
.end method

.method private setClearPeriodMs(I)V
    .registers 3

    .line 8573
    iget v0, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig;->bitField0_:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig;->bitField0_:I

    .line 8574
    iput p1, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig;->clearPeriodMs_:I

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 8796
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_56

    .line 8838
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 8832
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 8817
    :pswitch_19
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 8819
    const-class p1, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig;

    monitor-enter p1

    .line 8820
    :try_start_20
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 8822
    new-instance p0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig;

    invoke-direct {p0, p2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 8825
    sput-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 8827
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

    .line 8814
    :pswitch_35
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig;

    return-object p0

    .line 8804
    :pswitch_38
    const-string p0, "bitField0_"

    const-string p1, "clearPeriodMs_"

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    .line 8808
    const-string p1, "\u0001\u0001\u0000\u0001\u0001\u0001\u0001\u0000\u0000\u0000\u0001\u100b\u0000"

    .line 8810
    sget-object p2, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig;

    invoke-static {p2, p1, p0}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 8801
    :pswitch_49
    new-instance p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig$Builder;

    invoke-direct {p0, p1}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig$Builder;-><init>(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig$Builder-IA;)V

    return-object p0

    .line 8798
    :pswitch_4f
    new-instance p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig;

    invoke-direct {p0}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig;-><init>()V

    return-object p0

    nop

    :pswitch_data_56
    .packed-switch 0x1
        :pswitch_4f
        :pswitch_49
        :pswitch_38
        :pswitch_35
        :pswitch_19
        :pswitch_13
        :pswitch_12
    .end packed-switch
.end method
