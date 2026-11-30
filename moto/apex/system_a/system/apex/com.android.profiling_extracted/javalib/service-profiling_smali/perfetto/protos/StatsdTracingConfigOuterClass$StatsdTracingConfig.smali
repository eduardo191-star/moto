.class public final Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdTracingConfig;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "StatsdTracingConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field private static final DEFAULT_INSTANCE:Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdTracingConfig;

.field private static volatile PARSER:Lcom/google/protobuf/Parser; = null

.field public static final PULL_CONFIG_FIELD_NUMBER:I = 0x3

.field public static final PUSH_ATOM_ID_FIELD_NUMBER:I = 0x1

.field public static final RAW_PUSH_ATOM_ID_FIELD_NUMBER:I = 0x2

.field private static final pushAtomId_converter_:Lcom/google/protobuf/Internal$ListAdapter$Converter;


# instance fields
.field private pullConfig_:Lcom/google/protobuf/Internal$ProtobufList;

.field private pushAtomId_:Lcom/google/protobuf/Internal$IntList;

.field private rawPushAtomId_:Lcom/google/protobuf/Internal$IntList;


# direct methods
.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdTracingConfig;
    .registers 1

    .line 0
    sget-object v0, Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdTracingConfig;->DEFAULT_INSTANCE:Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdTracingConfig;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 114
    new-instance v0, Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdTracingConfig$1;

    invoke-direct {v0}, Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdTracingConfig$1;-><init>()V

    sput-object v0, Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdTracingConfig;->pushAtomId_converter_:Lcom/google/protobuf/Internal$ListAdapter$Converter;

    .line 886
    new-instance v0, Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdTracingConfig;

    invoke-direct {v0}, Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdTracingConfig;-><init>()V

    .line 889
    sput-object v0, Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdTracingConfig;->DEFAULT_INSTANCE:Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdTracingConfig;

    .line 890
    const-class v1, Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdTracingConfig;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 106
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 107
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyIntList()Lcom/google/protobuf/Internal$IntList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdTracingConfig;->pushAtomId_:Lcom/google/protobuf/Internal$IntList;

    .line 108
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyIntList()Lcom/google/protobuf/Internal$IntList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdTracingConfig;->rawPushAtomId_:Lcom/google/protobuf/Internal$IntList;

    .line 109
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdTracingConfig;->pullConfig_:Lcom/google/protobuf/Internal$ProtobufList;

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 833
    sget-object p0, Lperfetto/protos/StatsdTracingConfigOuterClass$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_5e

    .line 879
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 873
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 858
    :pswitch_19
    sget-object p0, Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdTracingConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 860
    const-class p1, Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdTracingConfig;

    monitor-enter p1

    .line 861
    :try_start_20
    sget-object p0, Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdTracingConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 863
    new-instance p0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdTracingConfig;->DEFAULT_INSTANCE:Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdTracingConfig;

    invoke-direct {p0, p2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 866
    sput-object p0, Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdTracingConfig;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 868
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

    .line 855
    :pswitch_35
    sget-object p0, Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdTracingConfig;->DEFAULT_INSTANCE:Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdTracingConfig;

    return-object p0

    .line 841
    :pswitch_38
    const-string p0, "pushAtomId_"

    .line 843
    invoke-static {}, Lperfetto/protos/AtomIds$AtomId;->internalGetVerifier()Lcom/google/protobuf/Internal$EnumVerifier;

    move-result-object p1

    const-string p2, "rawPushAtomId_"

    const-string p3, "pullConfig_"

    const-class v0, Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdPullAtomConfig;

    filled-new-array {p0, p1, p2, p3, v0}, [Ljava/lang/Object;

    move-result-object p0

    .line 848
    const-string p1, "\u0001\u0003\u0000\u0000\u0001\u0003\u0003\u0000\u0003\u0000\u0001\u001e\u0002\u0016\u0003\u001b"

    .line 851
    sget-object p2, Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdTracingConfig;->DEFAULT_INSTANCE:Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdTracingConfig;

    invoke-static {p2, p1, p0}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 838
    :pswitch_51
    new-instance p0, Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdTracingConfig$Builder;

    invoke-direct {p0, p1}, Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdTracingConfig$Builder;-><init>(Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdTracingConfig$Builder-IA;)V

    return-object p0

    .line 835
    :pswitch_57
    new-instance p0, Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdTracingConfig;

    invoke-direct {p0}, Lperfetto/protos/StatsdTracingConfigOuterClass$StatsdTracingConfig;-><init>()V

    return-object p0

    nop

    :pswitch_data_5e
    .packed-switch 0x1
        :pswitch_57
        :pswitch_51
        :pswitch_38
        :pswitch_35
        :pswitch_19
        :pswitch_13
        :pswitch_12
    .end packed-switch
.end method
