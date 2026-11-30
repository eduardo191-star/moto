.class public final Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$PrintFilter;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "FtraceConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field private static final DEFAULT_INSTANCE:Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$PrintFilter;

.field private static volatile PARSER:Lcom/google/protobuf/Parser; = null

.field public static final RULES_FIELD_NUMBER:I = 0x1


# instance fields
.field private rules_:Lcom/google/protobuf/Internal$ProtobufList;


# direct methods
.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$PrintFilter;
    .registers 1

    .line 0
    sget-object v0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$PrintFilter;->DEFAULT_INSTANCE:Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$PrintFilter;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 2812
    new-instance v0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$PrintFilter;

    invoke-direct {v0}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$PrintFilter;-><init>()V

    .line 2815
    sput-object v0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$PrintFilter;->DEFAULT_INSTANCE:Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$PrintFilter;

    .line 2816
    const-class v1, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$PrintFilter;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 1284
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 1285
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$PrintFilter;->rules_:Lcom/google/protobuf/Internal$ProtobufList;

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 2763
    sget-object p0, Lperfetto/protos/FtraceConfigOuterClass$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_56

    .line 2805
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 2799
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 2784
    :pswitch_19
    sget-object p0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$PrintFilter;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 2786
    const-class p1, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$PrintFilter;

    monitor-enter p1

    .line 2787
    :try_start_20
    sget-object p0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$PrintFilter;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 2789
    new-instance p0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$PrintFilter;->DEFAULT_INSTANCE:Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$PrintFilter;

    invoke-direct {p0, p2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 2792
    sput-object p0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$PrintFilter;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 2794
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

    .line 2781
    :pswitch_35
    sget-object p0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$PrintFilter;->DEFAULT_INSTANCE:Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$PrintFilter;

    return-object p0

    .line 2771
    :pswitch_38
    const-string p0, "rules_"

    const-class p1, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$PrintFilter$Rule;

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    .line 2775
    const-string p1, "\u0001\u0001\u0000\u0000\u0001\u0001\u0001\u0000\u0001\u0000\u0001\u001b"

    .line 2777
    sget-object p2, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$PrintFilter;->DEFAULT_INSTANCE:Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$PrintFilter;

    invoke-static {p2, p1, p0}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 2768
    :pswitch_49
    new-instance p0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$PrintFilter$Builder;

    invoke-direct {p0, p1}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$PrintFilter$Builder;-><init>(Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$PrintFilter$Builder-IA;)V

    return-object p0

    .line 2765
    :pswitch_4f
    new-instance p0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$PrintFilter;

    invoke-direct {p0}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$PrintFilter;-><init>()V

    return-object p0

    nop

    :pswitch_data_56
    .packed-switch 0x1
        :pswitch_4f
        :pswitch_49
        :pswitch_38
        :pswitch_35
        :pswitch_19
        :pswitch_13
        :pswitch_12
    .end packed-switch
.end method
