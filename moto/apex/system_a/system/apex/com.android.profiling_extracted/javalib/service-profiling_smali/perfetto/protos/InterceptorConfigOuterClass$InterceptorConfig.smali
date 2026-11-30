.class public final Lperfetto/protos/InterceptorConfigOuterClass$InterceptorConfig;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "InterceptorConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field public static final CONSOLE_CONFIG_FIELD_NUMBER:I = 0x64

.field private static final DEFAULT_INSTANCE:Lperfetto/protos/InterceptorConfigOuterClass$InterceptorConfig;

.field public static final NAME_FIELD_NUMBER:I = 0x1

.field private static volatile PARSER:Lcom/google/protobuf/Parser;


# instance fields
.field private bitField0_:I

.field private consoleConfig_:Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig;

.field private name_:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/InterceptorConfigOuterClass$InterceptorConfig;
    .registers 1

    .line 0
    sget-object v0, Lperfetto/protos/InterceptorConfigOuterClass$InterceptorConfig;->DEFAULT_INSTANCE:Lperfetto/protos/InterceptorConfigOuterClass$InterceptorConfig;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 484
    new-instance v0, Lperfetto/protos/InterceptorConfigOuterClass$InterceptorConfig;

    invoke-direct {v0}, Lperfetto/protos/InterceptorConfigOuterClass$InterceptorConfig;-><init>()V

    .line 487
    sput-object v0, Lperfetto/protos/InterceptorConfigOuterClass$InterceptorConfig;->DEFAULT_INSTANCE:Lperfetto/protos/InterceptorConfigOuterClass$InterceptorConfig;

    .line 488
    const-class v1, Lperfetto/protos/InterceptorConfigOuterClass$InterceptorConfig;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 69
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 70
    const-string v0, ""

    iput-object v0, p0, Lperfetto/protos/InterceptorConfigOuterClass$InterceptorConfig;->name_:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 433
    sget-object p0, Lperfetto/protos/InterceptorConfigOuterClass$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_58

    .line 477
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 471
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 456
    :pswitch_19
    sget-object p0, Lperfetto/protos/InterceptorConfigOuterClass$InterceptorConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 458
    const-class p1, Lperfetto/protos/InterceptorConfigOuterClass$InterceptorConfig;

    monitor-enter p1

    .line 459
    :try_start_20
    sget-object p0, Lperfetto/protos/InterceptorConfigOuterClass$InterceptorConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 461
    new-instance p0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lperfetto/protos/InterceptorConfigOuterClass$InterceptorConfig;->DEFAULT_INSTANCE:Lperfetto/protos/InterceptorConfigOuterClass$InterceptorConfig;

    invoke-direct {p0, p2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 464
    sput-object p0, Lperfetto/protos/InterceptorConfigOuterClass$InterceptorConfig;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 466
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

    .line 453
    :pswitch_35
    sget-object p0, Lperfetto/protos/InterceptorConfigOuterClass$InterceptorConfig;->DEFAULT_INSTANCE:Lperfetto/protos/InterceptorConfigOuterClass$InterceptorConfig;

    return-object p0

    .line 441
    :pswitch_38
    const-string p0, "bitField0_"

    const-string p1, "name_"

    const-string p2, "consoleConfig_"

    filled-new-array {p0, p1, p2}, [Ljava/lang/Object;

    move-result-object p0

    .line 446
    const-string p1, "\u0001\u0002\u0000\u0001\u0001d\u0002\u0000\u0000\u0000\u0001\u1008\u0000d\u1009\u0001"

    .line 449
    sget-object p2, Lperfetto/protos/InterceptorConfigOuterClass$InterceptorConfig;->DEFAULT_INSTANCE:Lperfetto/protos/InterceptorConfigOuterClass$InterceptorConfig;

    invoke-static {p2, p1, p0}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 438
    :pswitch_4b
    new-instance p0, Lperfetto/protos/InterceptorConfigOuterClass$InterceptorConfig$Builder;

    invoke-direct {p0, p1}, Lperfetto/protos/InterceptorConfigOuterClass$InterceptorConfig$Builder;-><init>(Lperfetto/protos/InterceptorConfigOuterClass$InterceptorConfig$Builder-IA;)V

    return-object p0

    .line 435
    :pswitch_51
    new-instance p0, Lperfetto/protos/InterceptorConfigOuterClass$InterceptorConfig;

    invoke-direct {p0}, Lperfetto/protos/InterceptorConfigOuterClass$InterceptorConfig;-><init>()V

    return-object p0

    nop

    :pswitch_data_58
    .packed-switch 0x1
        :pswitch_51
        :pswitch_4b
        :pswitch_38
        :pswitch_35
        :pswitch_19
        :pswitch_13
        :pswitch_12
    .end packed-switch
.end method
