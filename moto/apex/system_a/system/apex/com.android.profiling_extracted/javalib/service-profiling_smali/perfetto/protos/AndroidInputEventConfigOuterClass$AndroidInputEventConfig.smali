.class public final Lperfetto/protos/AndroidInputEventConfigOuterClass$AndroidInputEventConfig;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "AndroidInputEventConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field private static final DEFAULT_INSTANCE:Lperfetto/protos/AndroidInputEventConfigOuterClass$AndroidInputEventConfig;

.field public static final MODE_FIELD_NUMBER:I = 0x1

.field private static volatile PARSER:Lcom/google/protobuf/Parser; = null

.field public static final RULES_FIELD_NUMBER:I = 0x2

.field public static final TRACE_DISPATCHER_INPUT_EVENTS_FIELD_NUMBER:I = 0x3

.field public static final TRACE_DISPATCHER_WINDOW_DISPATCH_FIELD_NUMBER:I = 0x4


# instance fields
.field private bitField0_:I

.field private mode_:I

.field private rules_:Lcom/google/protobuf/Internal$ProtobufList;

.field private traceDispatcherInputEvents_:Z

.field private traceDispatcherWindowDispatch_:Z


# direct methods
.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/AndroidInputEventConfigOuterClass$AndroidInputEventConfig;
    .registers 1

    .line 0
    sget-object v0, Lperfetto/protos/AndroidInputEventConfigOuterClass$AndroidInputEventConfig;->DEFAULT_INSTANCE:Lperfetto/protos/AndroidInputEventConfigOuterClass$AndroidInputEventConfig;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 2968
    new-instance v0, Lperfetto/protos/AndroidInputEventConfigOuterClass$AndroidInputEventConfig;

    invoke-direct {v0}, Lperfetto/protos/AndroidInputEventConfigOuterClass$AndroidInputEventConfig;-><init>()V

    .line 2971
    sput-object v0, Lperfetto/protos/AndroidInputEventConfigOuterClass$AndroidInputEventConfig;->DEFAULT_INSTANCE:Lperfetto/protos/AndroidInputEventConfigOuterClass$AndroidInputEventConfig;

    .line 2972
    const-class v1, Lperfetto/protos/AndroidInputEventConfigOuterClass$AndroidInputEventConfig;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 146
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 147
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/AndroidInputEventConfigOuterClass$AndroidInputEventConfig;->rules_:Lcom/google/protobuf/Internal$ProtobufList;

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 11

    .line 2913
    sget-object p0, Lperfetto/protos/AndroidInputEventConfigOuterClass$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_62

    .line 2961
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 2955
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 2940
    :pswitch_19
    sget-object p0, Lperfetto/protos/AndroidInputEventConfigOuterClass$AndroidInputEventConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 2942
    const-class p1, Lperfetto/protos/AndroidInputEventConfigOuterClass$AndroidInputEventConfig;

    monitor-enter p1

    .line 2943
    :try_start_20
    sget-object p0, Lperfetto/protos/AndroidInputEventConfigOuterClass$AndroidInputEventConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 2945
    new-instance p0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lperfetto/protos/AndroidInputEventConfigOuterClass$AndroidInputEventConfig;->DEFAULT_INSTANCE:Lperfetto/protos/AndroidInputEventConfigOuterClass$AndroidInputEventConfig;

    invoke-direct {p0, p2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 2948
    sput-object p0, Lperfetto/protos/AndroidInputEventConfigOuterClass$AndroidInputEventConfig;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 2950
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

    .line 2937
    :pswitch_35
    sget-object p0, Lperfetto/protos/AndroidInputEventConfigOuterClass$AndroidInputEventConfig;->DEFAULT_INSTANCE:Lperfetto/protos/AndroidInputEventConfigOuterClass$AndroidInputEventConfig;

    return-object p0

    .line 2921
    :pswitch_38
    const-string v0, "bitField0_"

    const-string v1, "mode_"

    .line 2924
    invoke-static {}, Lperfetto/protos/AndroidInputEventConfigOuterClass$AndroidInputEventConfig$TraceMode;->internalGetVerifier()Lcom/google/protobuf/Internal$EnumVerifier;

    move-result-object v2

    const-string v3, "rules_"

    const-class v4, Lperfetto/protos/AndroidInputEventConfigOuterClass$AndroidInputEventConfig$TraceRule;

    const-string v5, "traceDispatcherInputEvents_"

    const-string v6, "traceDispatcherWindowDispatch_"

    filled-new-array/range {v0 .. v6}, [Ljava/lang/Object;

    move-result-object p0

    .line 2930
    const-string p1, "\u0001\u0004\u0000\u0001\u0001\u0004\u0004\u0000\u0001\u0000\u0001\u100c\u0000\u0002\u001b\u0003\u1007\u0001\u0004\u1007\u0002"

    .line 2933
    sget-object p2, Lperfetto/protos/AndroidInputEventConfigOuterClass$AndroidInputEventConfig;->DEFAULT_INSTANCE:Lperfetto/protos/AndroidInputEventConfigOuterClass$AndroidInputEventConfig;

    invoke-static {p2, p1, p0}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 2918
    :pswitch_55
    new-instance p0, Lperfetto/protos/AndroidInputEventConfigOuterClass$AndroidInputEventConfig$Builder;

    invoke-direct {p0, p1}, Lperfetto/protos/AndroidInputEventConfigOuterClass$AndroidInputEventConfig$Builder;-><init>(Lperfetto/protos/AndroidInputEventConfigOuterClass$AndroidInputEventConfig$Builder-IA;)V

    return-object p0

    .line 2915
    :pswitch_5b
    new-instance p0, Lperfetto/protos/AndroidInputEventConfigOuterClass$AndroidInputEventConfig;

    invoke-direct {p0}, Lperfetto/protos/AndroidInputEventConfigOuterClass$AndroidInputEventConfig;-><init>()V

    return-object p0

    nop

    :pswitch_data_62
    .packed-switch 0x1
        :pswitch_5b
        :pswitch_55
        :pswitch_38
        :pswitch_35
        :pswitch_19
        :pswitch_13
        :pswitch_12
    .end packed-switch
.end method
