.class public final Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "ConsoleConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field private static final DEFAULT_INSTANCE:Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig;

.field public static final ENABLE_COLORS_FIELD_NUMBER:I = 0x2

.field public static final OUTPUT_FIELD_NUMBER:I = 0x1

.field private static volatile PARSER:Lcom/google/protobuf/Parser;


# instance fields
.field private bitField0_:I

.field private enableColors_:Z

.field private output_:I


# direct methods
.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig;
    .registers 1

    .line 0
    sget-object v0, Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig;->DEFAULT_INSTANCE:Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 436
    new-instance v0, Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig;

    invoke-direct {v0}, Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig;-><init>()V

    .line 439
    sput-object v0, Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig;->DEFAULT_INSTANCE:Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig;

    .line 440
    const-class v1, Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 45
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 384
    sget-object p0, Lperfetto/protos/ConsoleConfigOuterClass$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_5c

    .line 429
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 423
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 408
    :pswitch_19
    sget-object p0, Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 410
    const-class p1, Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig;

    monitor-enter p1

    .line 411
    :try_start_20
    sget-object p0, Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 413
    new-instance p0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig;->DEFAULT_INSTANCE:Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig;

    invoke-direct {p0, p2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 416
    sput-object p0, Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 418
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

    .line 405
    :pswitch_35
    sget-object p0, Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig;->DEFAULT_INSTANCE:Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig;

    return-object p0

    .line 392
    :pswitch_38
    const-string p0, "bitField0_"

    const-string p1, "output_"

    .line 395
    invoke-static {}, Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Output;->internalGetVerifier()Lcom/google/protobuf/Internal$EnumVerifier;

    move-result-object p2

    const-string p3, "enableColors_"

    filled-new-array {p0, p1, p2, p3}, [Ljava/lang/Object;

    move-result-object p0

    .line 398
    const-string p1, "\u0001\u0002\u0000\u0001\u0001\u0002\u0002\u0000\u0000\u0000\u0001\u100c\u0000\u0002\u1007\u0001"

    .line 401
    sget-object p2, Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig;->DEFAULT_INSTANCE:Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig;

    invoke-static {p2, p1, p0}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 389
    :pswitch_4f
    new-instance p0, Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Builder;

    invoke-direct {p0, p1}, Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Builder;-><init>(Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig$Builder-IA;)V

    return-object p0

    .line 386
    :pswitch_55
    new-instance p0, Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig;

    invoke-direct {p0}, Lperfetto/protos/ConsoleConfigOuterClass$ConsoleConfig;-><init>()V

    return-object p0

    nop

    :pswitch_data_5c
    .packed-switch 0x1
        :pswitch_55
        :pswitch_4f
        :pswitch_38
        :pswitch_35
        :pswitch_19
        :pswitch_13
        :pswitch_12
    .end packed-switch
.end method
