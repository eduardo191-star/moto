.class public final Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterRule;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "TraceConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field public static final ATRACE_PAYLOAD_STARTS_WITH_FIELD_NUMBER:I = 0x3

.field private static final DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterRule;

.field private static volatile PARSER:Lcom/google/protobuf/Parser; = null

.field public static final POLICY_FIELD_NUMBER:I = 0x1

.field public static final REGEX_PATTERN_FIELD_NUMBER:I = 0x2


# instance fields
.field private atracePayloadStartsWith_:Ljava/lang/String;

.field private bitField0_:I

.field private policy_:I

.field private regexPattern_:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterRule;
    .registers 1

    .line 0
    sget-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterRule;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterRule;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 10822
    new-instance v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterRule;

    invoke-direct {v0}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterRule;-><init>()V

    .line 10825
    sput-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterRule;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterRule;

    .line 10826
    const-class v1, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterRule;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 10217
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 10218
    const-string v0, ""

    iput-object v0, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterRule;->regexPattern_:Ljava/lang/String;

    .line 10219
    iput-object v0, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterRule;->atracePayloadStartsWith_:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 10769
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_5e

    .line 10815
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 10809
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 10794
    :pswitch_19
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterRule;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 10796
    const-class p1, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterRule;

    monitor-enter p1

    .line 10797
    :try_start_20
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterRule;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 10799
    new-instance p0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterRule;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterRule;

    invoke-direct {p0, p2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 10802
    sput-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterRule;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 10804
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

    .line 10791
    :pswitch_35
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterRule;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterRule;

    return-object p0

    .line 10777
    :pswitch_38
    const-string p0, "bitField0_"

    const-string p1, "policy_"

    .line 10780
    invoke-static {}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterPolicy;->internalGetVerifier()Lcom/google/protobuf/Internal$EnumVerifier;

    move-result-object p2

    const-string p3, "regexPattern_"

    const-string v0, "atracePayloadStartsWith_"

    filled-new-array {p0, p1, p2, p3, v0}, [Ljava/lang/Object;

    move-result-object p0

    .line 10784
    const-string p1, "\u0001\u0003\u0000\u0001\u0001\u0003\u0003\u0000\u0000\u0000\u0001\u100c\u0000\u0002\u1008\u0001\u0003\u1008\u0002"

    .line 10787
    sget-object p2, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterRule;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterRule;

    invoke-static {p2, p1, p0}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 10774
    :pswitch_51
    new-instance p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterRule$Builder;

    invoke-direct {p0, p1}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterRule$Builder;-><init>(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterRule$Builder-IA;)V

    return-object p0

    .line 10771
    :pswitch_57
    new-instance p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterRule;

    invoke-direct {p0}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TraceFilter$StringFilterRule;-><init>()V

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
