.class public final Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdPullAtomConfig;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "StatsdTracingConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field private static final DEFAULT_INSTANCE:Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdPullAtomConfig;

.field public static final PACKAGES_FIELD_NUMBER:I = 0x4

.field private static volatile PARSER:Lcom/google/protobuf/Parser; = null

.field public static final PULL_ATOM_ID_FIELD_NUMBER:I = 0x1

.field public static final PULL_FREQUENCY_MS_FIELD_NUMBER:I = 0x3

.field public static final RAW_PULL_ATOM_ID_FIELD_NUMBER:I = 0x2

.field private static final pullAtomId_converter_:Lcom/google/protobuf/Internal$ListAdapter$Converter;


# instance fields
.field private bitField0_:I

.field private packages_:Lcom/google/protobuf/Internal$ProtobufList;

.field private pullAtomId_:Lcom/google/protobuf/Internal$IntList;

.field private pullFrequencyMs_:I

.field private rawPullAtomId_:Lcom/google/protobuf/Internal$IntList;


# direct methods
.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdPullAtomConfig;
    .registers 1

    .line 0
    sget-object v0, Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdPullAtomConfig;->DEFAULT_INSTANCE:Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdPullAtomConfig;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 996
    new-instance v0, Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdPullAtomConfig$1;

    invoke-direct {v0}, Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdPullAtomConfig$1;-><init>()V

    sput-object v0, Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdPullAtomConfig;->pullAtomId_converter_:Lcom/google/protobuf/Internal$ListAdapter$Converter;

    .line 1693
    new-instance v0, Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdPullAtomConfig;

    invoke-direct {v0}, Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdPullAtomConfig;-><init>()V

    .line 1696
    sput-object v0, Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdPullAtomConfig;->DEFAULT_INSTANCE:Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdPullAtomConfig;

    .line 1697
    const-class v1, Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdPullAtomConfig;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 987
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 988
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyIntList()Lcom/google/protobuf/Internal$IntList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdPullAtomConfig;->pullAtomId_:Lcom/google/protobuf/Internal$IntList;

    .line 989
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyIntList()Lcom/google/protobuf/Internal$IntList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdPullAtomConfig;->rawPullAtomId_:Lcom/google/protobuf/Internal$IntList;

    .line 990
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdPullAtomConfig;->packages_:Lcom/google/protobuf/Internal$ProtobufList;

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10

    .line 1639
    sget-object p0, Lperfetto/protos/StatsdTracingConfigOuterClass$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_60

    .line 1686
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 1680
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 1665
    :pswitch_19
    sget-object p0, Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdPullAtomConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 1667
    const-class p1, Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdPullAtomConfig;

    monitor-enter p1

    .line 1668
    :try_start_20
    sget-object p0, Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdPullAtomConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 1670
    new-instance p0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdPullAtomConfig;->DEFAULT_INSTANCE:Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdPullAtomConfig;

    invoke-direct {p0, p2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 1673
    sput-object p0, Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdPullAtomConfig;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 1675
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

    .line 1662
    :pswitch_35
    sget-object p0, Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdPullAtomConfig;->DEFAULT_INSTANCE:Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdPullAtomConfig;

    return-object p0

    .line 1647
    :pswitch_38
    const-string v0, "bitField0_"

    const-string v1, "pullAtomId_"

    .line 1650
    invoke-static {}, Lperfetto/protos/AtomIds$AtomId;->internalGetVerifier()Lcom/google/protobuf/Internal$EnumVerifier;

    move-result-object v2

    const-string v3, "rawPullAtomId_"

    const-string v4, "pullFrequencyMs_"

    const-string v5, "packages_"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/Object;

    move-result-object p0

    .line 1655
    const-string p1, "\u0001\u0004\u0000\u0001\u0001\u0004\u0004\u0000\u0003\u0000\u0001\u001e\u0002\u0016\u0003\u1004\u0000\u0004\u001a"

    .line 1658
    sget-object p2, Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdPullAtomConfig;->DEFAULT_INSTANCE:Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdPullAtomConfig;

    invoke-static {p2, p1, p0}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 1644
    :pswitch_53
    new-instance p0, Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdPullAtomConfig$Builder;

    invoke-direct {p0, p1}, Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdPullAtomConfig$Builder;-><init>(Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdPullAtomConfig$Builder-IA;)V

    return-object p0

    .line 1641
    :pswitch_59
    new-instance p0, Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdPullAtomConfig;

    invoke-direct {p0}, Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdPullAtomConfig;-><init>()V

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
