.class public final Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "TraceConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field public static final BYTECODE_FIELD_NUMBER:I = 0x1

.field public static final BYTECODE_V2_FIELD_NUMBER:I = 0x2

.field private static final DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter;

.field private static volatile PARSER:Lcom/google/protobuf/Parser; = null

.field public static final STRING_FILTER_CHAIN_FIELD_NUMBER:I = 0x3


# instance fields
.field private bitField0_:I

.field private bytecodeV2_:Lcom/google/protobuf/ByteString;

.field private bytecode_:Lcom/google/protobuf/ByteString;

.field private stringFilterChain_:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterChain;


# direct methods
.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter;
    .registers 1

    .line 0
    sget-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 11720
    new-instance v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter;

    invoke-direct {v0}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter;-><init>()V

    .line 11723
    sput-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter;

    .line 11724
    const-class v1, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 9884
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 9885
    sget-object v0, Lcom/google/protobuf/ByteString;->EMPTY:Lcom/google/protobuf/ByteString;

    iput-object v0, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter;->bytecode_:Lcom/google/protobuf/ByteString;

    .line 9886
    iput-object v0, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter;->bytecodeV2_:Lcom/google/protobuf/ByteString;

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 11668
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_5a

    .line 11713
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 11707
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 11692
    :pswitch_19
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 11694
    const-class p1, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter;

    monitor-enter p1

    .line 11695
    :try_start_20
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 11697
    new-instance p0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter;

    invoke-direct {p0, p2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 11700
    sput-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 11702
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

    .line 11689
    :pswitch_35
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter;

    return-object p0

    .line 11676
    :pswitch_38
    const-string p0, "bitField0_"

    const-string p1, "bytecode_"

    const-string p2, "bytecodeV2_"

    const-string p3, "stringFilterChain_"

    filled-new-array {p0, p1, p2, p3}, [Ljava/lang/Object;

    move-result-object p0

    .line 11682
    const-string p1, "\u0001\u0003\u0000\u0001\u0001\u0003\u0003\u0000\u0000\u0000\u0001\u100a\u0000\u0002\u100a\u0001\u0003\u1009\u0002"

    .line 11685
    sget-object p2, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter;

    invoke-static {p2, p1, p0}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 11673
    :pswitch_4d
    new-instance p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$Builder;

    invoke-direct {p0, p1}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$Builder;-><init>(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$Builder-IA;)V

    return-object p0

    .line 11670
    :pswitch_53
    new-instance p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter;

    invoke-direct {p0}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter;-><init>()V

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
