.class public final Lperfetto/protos/TestConfigOuterClass$TestConfig$DummyFields;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "TestConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field private static final DEFAULT_INSTANCE:Lperfetto/protos/TestConfigOuterClass$TestConfig$DummyFields;

.field public static final FIELD_BYTES_FIELD_NUMBER:I = 0xe

.field public static final FIELD_DOUBLE_FIELD_NUMBER:I = 0x9

.field public static final FIELD_FIXED32_FIELD_NUMBER:I = 0x7

.field public static final FIELD_FIXED64_FIELD_NUMBER:I = 0x5

.field public static final FIELD_FLOAT_FIELD_NUMBER:I = 0xa

.field public static final FIELD_INT32_FIELD_NUMBER:I = 0x2

.field public static final FIELD_INT64_FIELD_NUMBER:I = 0x4

.field public static final FIELD_SFIXED32_FIELD_NUMBER:I = 0x8

.field public static final FIELD_SFIXED64_FIELD_NUMBER:I = 0x6

.field public static final FIELD_SINT32_FIELD_NUMBER:I = 0xc

.field public static final FIELD_SINT64_FIELD_NUMBER:I = 0xb

.field public static final FIELD_STRING_FIELD_NUMBER:I = 0xd

.field public static final FIELD_UINT32_FIELD_NUMBER:I = 0x1

.field public static final FIELD_UINT64_FIELD_NUMBER:I = 0x3

.field private static volatile PARSER:Lcom/google/protobuf/Parser;


# instance fields
.field private bitField0_:I

.field private fieldBytes_:Lcom/google/protobuf/ByteString;

.field private fieldDouble_:D

.field private fieldFixed32_:I

.field private fieldFixed64_:J

.field private fieldFloat_:F

.field private fieldInt32_:I

.field private fieldInt64_:J

.field private fieldSfixed32_:I

.field private fieldSfixed64_:J

.field private fieldSint32_:I

.field private fieldSint64_:J

.field private fieldString_:Ljava/lang/String;

.field private fieldUint32_:I

.field private fieldUint64_:J


# direct methods
.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/TestConfigOuterClass$TestConfig$DummyFields;
    .registers 1

    .line 0
    sget-object v0, Lperfetto/protos/TestConfigOuterClass$TestConfig$DummyFields;->DEFAULT_INSTANCE:Lperfetto/protos/TestConfigOuterClass$TestConfig$DummyFields;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 1515
    new-instance v0, Lperfetto/protos/TestConfigOuterClass$TestConfig$DummyFields;

    invoke-direct {v0}, Lperfetto/protos/TestConfigOuterClass$TestConfig$DummyFields;-><init>()V

    .line 1518
    sput-object v0, Lperfetto/protos/TestConfigOuterClass$TestConfig$DummyFields;->DEFAULT_INSTANCE:Lperfetto/protos/TestConfigOuterClass$TestConfig$DummyFields;

    .line 1519
    const-class v1, Lperfetto/protos/TestConfigOuterClass$TestConfig$DummyFields;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 321
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 322
    const-string v0, ""

    iput-object v0, p0, Lperfetto/protos/TestConfigOuterClass$TestConfig$DummyFields;->fieldString_:Ljava/lang/String;

    .line 323
    sget-object v0, Lcom/google/protobuf/ByteString;->EMPTY:Lcom/google/protobuf/ByteString;

    iput-object v0, p0, Lperfetto/protos/TestConfigOuterClass$TestConfig$DummyFields;->fieldBytes_:Lcom/google/protobuf/ByteString;

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 20

    .line 1450
    sget-object v0, Lperfetto/protos/TestConfigOuterClass$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual/range {p1 .. p1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_70

    .line 1508
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0

    :pswitch_12
    return-object v1

    :pswitch_13
    const/4 v0, 0x1

    .line 1502
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    return-object v0

    .line 1487
    :pswitch_19
    sget-object v0, Lperfetto/protos/TestConfigOuterClass$TestConfig$DummyFields;->PARSER:Lcom/google/protobuf/Parser;

    if-nez v0, :cond_34

    .line 1489
    const-class v1, Lperfetto/protos/TestConfigOuterClass$TestConfig$DummyFields;

    monitor-enter v1

    .line 1490
    :try_start_20
    sget-object v0, Lperfetto/protos/TestConfigOuterClass$TestConfig$DummyFields;->PARSER:Lcom/google/protobuf/Parser;

    if-nez v0, :cond_30

    .line 1492
    new-instance v0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object v2, Lperfetto/protos/TestConfigOuterClass$TestConfig$DummyFields;->DEFAULT_INSTANCE:Lperfetto/protos/TestConfigOuterClass$TestConfig$DummyFields;

    invoke-direct {v0, v2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 1495
    sput-object v0, Lperfetto/protos/TestConfigOuterClass$TestConfig$DummyFields;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception v0

    goto :goto_32

    .line 1497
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

    .line 1484
    :pswitch_35
    sget-object v0, Lperfetto/protos/TestConfigOuterClass$TestConfig$DummyFields;->DEFAULT_INSTANCE:Lperfetto/protos/TestConfigOuterClass$TestConfig$DummyFields;

    return-object v0

    .line 1458
    :pswitch_38
    const-string v1, "bitField0_"

    const-string v2, "fieldUint32_"

    const-string v3, "fieldInt32_"

    const-string v4, "fieldUint64_"

    const-string v5, "fieldInt64_"

    const-string v6, "fieldFixed64_"

    const-string v7, "fieldSfixed64_"

    const-string v8, "fieldFixed32_"

    const-string v9, "fieldSfixed32_"

    const-string v10, "fieldDouble_"

    const-string v11, "fieldFloat_"

    const-string v12, "fieldSint64_"

    const-string v13, "fieldSint32_"

    const-string v14, "fieldString_"

    const-string v15, "fieldBytes_"

    filled-new-array/range {v1 .. v15}, [Ljava/lang/Object;

    move-result-object v0

    .line 1475
    const-string v1, "\u0001\u000e\u0000\u0001\u0001\u000e\u000e\u0000\u0000\u0000\u0001\u100b\u0000\u0002\u1004\u0001\u0003\u1003\u0002\u0004\u1002\u0003\u0005\u1005\u0004\u0006\u100e\u0005\u0007\u1006\u0006\u0008\u100d\u0007\t\u1000\u0008\n\u1001\t\u000b\u1010\n\u000c\u100f\u000b\r\u1008\u000c\u000e\u100a\r"

    .line 1480
    sget-object v2, Lperfetto/protos/TestConfigOuterClass$TestConfig$DummyFields;->DEFAULT_INSTANCE:Lperfetto/protos/TestConfigOuterClass$TestConfig$DummyFields;

    invoke-static {v2, v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 1455
    :pswitch_63
    new-instance v0, Lperfetto/protos/TestConfigOuterClass$TestConfig$DummyFields$Builder;

    invoke-direct {v0, v1}, Lperfetto/protos/TestConfigOuterClass$TestConfig$DummyFields$Builder;-><init>(Lperfetto/protos/TestConfigOuterClass$TestConfig$DummyFields$Builder-IA;)V

    return-object v0

    .line 1452
    :pswitch_69
    new-instance v0, Lperfetto/protos/TestConfigOuterClass$TestConfig$DummyFields;

    invoke-direct {v0}, Lperfetto/protos/TestConfigOuterClass$TestConfig$DummyFields;-><init>()V

    return-object v0

    nop

    :pswitch_data_70
    .packed-switch 0x1
        :pswitch_69
        :pswitch_63
        :pswitch_38
        :pswitch_35
        :pswitch_19
        :pswitch_13
        :pswitch_12
    .end packed-switch
.end method
