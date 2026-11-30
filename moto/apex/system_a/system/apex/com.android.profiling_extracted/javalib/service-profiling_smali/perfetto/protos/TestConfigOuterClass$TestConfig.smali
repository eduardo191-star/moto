.class public final Lperfetto/protos/TestConfigOuterClass$TestConfig;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "TestConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field private static final DEFAULT_INSTANCE:Lperfetto/protos/TestConfigOuterClass$TestConfig;

.field public static final DUMMY_FIELDS_FIELD_NUMBER:I = 0x6

.field public static final MAX_MESSAGES_PER_SECOND_FIELD_NUMBER:I = 0x2

.field public static final MESSAGE_COUNT_FIELD_NUMBER:I = 0x1

.field public static final MESSAGE_SIZE_FIELD_NUMBER:I = 0x4

.field private static volatile PARSER:Lcom/google/protobuf/Parser; = null

.field public static final SEED_FIELD_NUMBER:I = 0x3

.field public static final SEND_BATCH_ON_REGISTER_FIELD_NUMBER:I = 0x5


# instance fields
.field private bitField0_:I

.field private dummyFields_:Lperfetto/protos/TestConfigOuterClass$TestConfig$DummyFields;

.field private maxMessagesPerSecond_:I

.field private messageCount_:I

.field private messageSize_:I

.field private seed_:I

.field private sendBatchOnRegister_:Z


# direct methods
.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/TestConfigOuterClass$TestConfig;
    .registers 1

    .line 0
    sget-object v0, Lperfetto/protos/TestConfigOuterClass$TestConfig;->DEFAULT_INSTANCE:Lperfetto/protos/TestConfigOuterClass$TestConfig;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 2356
    new-instance v0, Lperfetto/protos/TestConfigOuterClass$TestConfig;

    invoke-direct {v0}, Lperfetto/protos/TestConfigOuterClass$TestConfig;-><init>()V

    .line 2359
    sput-object v0, Lperfetto/protos/TestConfigOuterClass$TestConfig;->DEFAULT_INSTANCE:Lperfetto/protos/TestConfigOuterClass$TestConfig;

    .line 2360
    const-class v1, Lperfetto/protos/TestConfigOuterClass$TestConfig;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 147
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 11

    .line 2300
    sget-object p0, Lperfetto/protos/TestConfigOuterClass$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_60

    .line 2349
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 2343
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 2328
    :pswitch_19
    sget-object p0, Lperfetto/protos/TestConfigOuterClass$TestConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 2330
    const-class p1, Lperfetto/protos/TestConfigOuterClass$TestConfig;

    monitor-enter p1

    .line 2331
    :try_start_20
    sget-object p0, Lperfetto/protos/TestConfigOuterClass$TestConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 2333
    new-instance p0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lperfetto/protos/TestConfigOuterClass$TestConfig;->DEFAULT_INSTANCE:Lperfetto/protos/TestConfigOuterClass$TestConfig;

    invoke-direct {p0, p2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 2336
    sput-object p0, Lperfetto/protos/TestConfigOuterClass$TestConfig;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 2338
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

    .line 2325
    :pswitch_35
    sget-object p0, Lperfetto/protos/TestConfigOuterClass$TestConfig;->DEFAULT_INSTANCE:Lperfetto/protos/TestConfigOuterClass$TestConfig;

    return-object p0

    .line 2308
    :pswitch_38
    const-string v0, "bitField0_"

    const-string v1, "messageCount_"

    const-string v2, "maxMessagesPerSecond_"

    const-string v3, "seed_"

    const-string v4, "messageSize_"

    const-string v5, "sendBatchOnRegister_"

    const-string v6, "dummyFields_"

    filled-new-array/range {v0 .. v6}, [Ljava/lang/Object;

    move-result-object p0

    .line 2317
    const-string p1, "\u0001\u0006\u0000\u0001\u0001\u0006\u0006\u0000\u0000\u0000\u0001\u100b\u0000\u0002\u100b\u0001\u0003\u100b\u0002\u0004\u100b\u0003\u0005\u1007\u0004\u0006\u1009\u0005"

    .line 2321
    sget-object p2, Lperfetto/protos/TestConfigOuterClass$TestConfig;->DEFAULT_INSTANCE:Lperfetto/protos/TestConfigOuterClass$TestConfig;

    invoke-static {p2, p1, p0}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 2305
    :pswitch_53
    new-instance p0, Lperfetto/protos/TestConfigOuterClass$TestConfig$Builder;

    invoke-direct {p0, p1}, Lperfetto/protos/TestConfigOuterClass$TestConfig$Builder;-><init>(Lperfetto/protos/TestConfigOuterClass$TestConfig$Builder-IA;)V

    return-object p0

    .line 2302
    :pswitch_59
    new-instance p0, Lperfetto/protos/TestConfigOuterClass$TestConfig;

    invoke-direct {p0}, Lperfetto/protos/TestConfigOuterClass$TestConfig;-><init>()V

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
