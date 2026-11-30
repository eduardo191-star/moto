.class public final Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "TraceConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field public static final CLEAR_BEFORE_CLONE_FIELD_NUMBER:I = 0x6

.field private static final DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;

.field public static final FILL_POLICY_FIELD_NUMBER:I = 0x4

.field private static volatile PARSER:Lcom/google/protobuf/Parser; = null

.field public static final SIZE_KB_FIELD_NUMBER:I = 0x1

.field public static final TRANSFER_ON_CLONE_FIELD_NUMBER:I = 0x5


# instance fields
.field private bitField0_:I

.field private clearBeforeClone_:Z

.field private fillPolicy_:I

.field private sizeKb_:I

.field private transferOnClone_:Z


# direct methods
.method static bridge synthetic -$$Nest$msetFillPolicy(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;->setFillPolicy(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetSizeKb(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;->setSizeKb(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;
    .registers 1

    .line 0
    sget-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 1871
    new-instance v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;

    invoke-direct {v0}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;-><init>()V

    .line 1874
    sput-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;

    .line 1875
    const-class v1, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 1176
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    return-void
.end method

.method public static newBuilder()Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$Builder;
    .registers 1

    .line 1578
    sget-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;

    invoke-virtual {v0}, Lcom/google/protobuf/GeneratedMessageLite;->createBuilder()Lcom/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$Builder;

    return-object v0
.end method

.method private setFillPolicy(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;)V
    .registers 2

    .line 1356
    invoke-virtual {p1}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;->getNumber()I

    move-result p1

    iput p1, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;->fillPolicy_:I

    .line 1357
    iget p1, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;->bitField0_:I

    or-int/lit8 p1, p1, 0x2

    iput p1, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;->bitField0_:I

    return-void
.end method

.method private setSizeKb(I)V
    .registers 3

    .line 1321
    iget v0, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;->bitField0_:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;->bitField0_:I

    .line 1322
    iput p1, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;->sizeKb_:I

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10

    .line 1817
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_60

    .line 1864
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 1858
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 1843
    :pswitch_19
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 1845
    const-class p1, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;

    monitor-enter p1

    .line 1846
    :try_start_20
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 1848
    new-instance p0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;

    invoke-direct {p0, p2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 1851
    sput-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 1853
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

    .line 1840
    :pswitch_35
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;

    return-object p0

    .line 1825
    :pswitch_38
    const-string v0, "bitField0_"

    const-string v1, "sizeKb_"

    const-string v2, "fillPolicy_"

    .line 1829
    invoke-static {}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;->internalGetVerifier()Lcom/google/protobuf/Internal$EnumVerifier;

    move-result-object v3

    const-string v4, "transferOnClone_"

    const-string v5, "clearBeforeClone_"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/Object;

    move-result-object p0

    .line 1833
    const-string p1, "\u0001\u0004\u0000\u0001\u0001\u0006\u0004\u0000\u0000\u0000\u0001\u100b\u0000\u0004\u100c\u0001\u0005\u1007\u0002\u0006\u1007\u0003"

    .line 1836
    sget-object p2, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;

    invoke-static {p2, p1, p0}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 1822
    :pswitch_53
    new-instance p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$Builder;

    invoke-direct {p0, p1}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$Builder;-><init>(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$Builder-IA;)V

    return-object p0

    .line 1819
    :pswitch_59
    new-instance p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;

    invoke-direct {p0}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;-><init>()V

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
