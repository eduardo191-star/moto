.class public final Lperfetto/protos/EtwConfigOuterClass$EtwConfig;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "EtwConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field private static final DEFAULT_INSTANCE:Lperfetto/protos/EtwConfigOuterClass$EtwConfig;

.field public static final KERNEL_FLAGS_FIELD_NUMBER:I = 0x1

.field private static volatile PARSER:Lcom/google/protobuf/Parser;

.field private static final kernelFlags_converter_:Lcom/google/protobuf/Internal$ListAdapter$Converter;


# instance fields
.field private kernelFlags_:Lcom/google/protobuf/Internal$IntList;


# direct methods
.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/EtwConfigOuterClass$EtwConfig;
    .registers 1

    .line 0
    sget-object v0, Lperfetto/protos/EtwConfigOuterClass$EtwConfig;->DEFAULT_INSTANCE:Lperfetto/protos/EtwConfigOuterClass$EtwConfig;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 159
    new-instance v0, Lperfetto/protos/EtwConfigOuterClass$EtwConfig$1;

    invoke-direct {v0}, Lperfetto/protos/EtwConfigOuterClass$EtwConfig$1;-><init>()V

    sput-object v0, Lperfetto/protos/EtwConfigOuterClass$EtwConfig;->kernelFlags_converter_:Lcom/google/protobuf/Internal$ListAdapter$Converter;

    .line 548
    new-instance v0, Lperfetto/protos/EtwConfigOuterClass$EtwConfig;

    invoke-direct {v0}, Lperfetto/protos/EtwConfigOuterClass$EtwConfig;-><init>()V

    .line 551
    sput-object v0, Lperfetto/protos/EtwConfigOuterClass$EtwConfig;->DEFAULT_INSTANCE:Lperfetto/protos/EtwConfigOuterClass$EtwConfig;

    .line 552
    const-class v1, Lperfetto/protos/EtwConfigOuterClass$EtwConfig;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 64
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 65
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyIntList()Lcom/google/protobuf/Internal$IntList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/EtwConfigOuterClass$EtwConfig;->kernelFlags_:Lcom/google/protobuf/Internal$IntList;

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 499
    sget-object p0, Lperfetto/protos/EtwConfigOuterClass$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_58

    .line 541
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 535
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 520
    :pswitch_19
    sget-object p0, Lperfetto/protos/EtwConfigOuterClass$EtwConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 522
    const-class p1, Lperfetto/protos/EtwConfigOuterClass$EtwConfig;

    monitor-enter p1

    .line 523
    :try_start_20
    sget-object p0, Lperfetto/protos/EtwConfigOuterClass$EtwConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 525
    new-instance p0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lperfetto/protos/EtwConfigOuterClass$EtwConfig;->DEFAULT_INSTANCE:Lperfetto/protos/EtwConfigOuterClass$EtwConfig;

    invoke-direct {p0, p2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 528
    sput-object p0, Lperfetto/protos/EtwConfigOuterClass$EtwConfig;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 530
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

    .line 517
    :pswitch_35
    sget-object p0, Lperfetto/protos/EtwConfigOuterClass$EtwConfig;->DEFAULT_INSTANCE:Lperfetto/protos/EtwConfigOuterClass$EtwConfig;

    return-object p0

    .line 507
    :pswitch_38
    const-string p0, "kernelFlags_"

    .line 509
    invoke-static {}, Lperfetto/protos/EtwConfigOuterClass$EtwConfig$KernelFlag;->internalGetVerifier()Lcom/google/protobuf/Internal$EnumVerifier;

    move-result-object p1

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    .line 511
    const-string p1, "\u0001\u0001\u0000\u0000\u0001\u0001\u0001\u0000\u0001\u0000\u0001\u001e"

    .line 513
    sget-object p2, Lperfetto/protos/EtwConfigOuterClass$EtwConfig;->DEFAULT_INSTANCE:Lperfetto/protos/EtwConfigOuterClass$EtwConfig;

    invoke-static {p2, p1, p0}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 504
    :pswitch_4b
    new-instance p0, Lperfetto/protos/EtwConfigOuterClass$EtwConfig$Builder;

    invoke-direct {p0, p1}, Lperfetto/protos/EtwConfigOuterClass$EtwConfig$Builder;-><init>(Lperfetto/protos/EtwConfigOuterClass$EtwConfig$Builder-IA;)V

    return-object p0

    .line 501
    :pswitch_51
    new-instance p0, Lperfetto/protos/EtwConfigOuterClass$EtwConfig;

    invoke-direct {p0}, Lperfetto/protos/EtwConfigOuterClass$EtwConfig;-><init>()V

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
