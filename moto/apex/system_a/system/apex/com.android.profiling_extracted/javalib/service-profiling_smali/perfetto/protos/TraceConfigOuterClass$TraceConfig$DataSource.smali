.class public final Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "TraceConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field public static final CONFIG_FIELD_NUMBER:I = 0x1

.field private static final DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;

.field private static volatile PARSER:Lcom/google/protobuf/Parser; = null

.field public static final PRODUCER_NAME_FILTER_FIELD_NUMBER:I = 0x2

.field public static final PRODUCER_NAME_REGEX_FILTER_FIELD_NUMBER:I = 0x3


# instance fields
.field private bitField0_:I

.field private config_:Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;

.field private producerNameFilter_:Lcom/google/protobuf/Internal$ProtobufList;

.field private producerNameRegexFilter_:Lcom/google/protobuf/Internal$ProtobufList;


# direct methods
.method static bridge synthetic -$$Nest$msetConfig(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;->setConfig(Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;
    .registers 1

    .line 0
    sget-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 2925
    new-instance v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;

    invoke-direct {v0}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;-><init>()V

    .line 2928
    sput-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;

    .line 2929
    const-class v1, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 2023
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 2024
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;->producerNameFilter_:Lcom/google/protobuf/Internal$ProtobufList;

    .line 2025
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;->producerNameRegexFilter_:Lcom/google/protobuf/Internal$ProtobufList;

    return-void
.end method

.method public static newBuilder()Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource$Builder;
    .registers 1

    .line 2471
    sget-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;

    invoke-virtual {v0}, Lcom/google/protobuf/GeneratedMessageLite;->createBuilder()Lcom/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource$Builder;

    return-object v0
.end method

.method private setConfig(Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;)V
    .registers 2

    .line 2066
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2067
    iput-object p1, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;->config_:Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;

    .line 2068
    iget p1, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;->bitField0_:I

    or-int/lit8 p1, p1, 0x1

    iput p1, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;->bitField0_:I

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 2873
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_5a

    .line 2918
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 2912
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 2897
    :pswitch_19
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 2899
    const-class p1, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;

    monitor-enter p1

    .line 2900
    :try_start_20
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 2902
    new-instance p0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;

    invoke-direct {p0, p2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 2905
    sput-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 2907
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

    .line 2894
    :pswitch_35
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;

    return-object p0

    .line 2881
    :pswitch_38
    const-string p0, "bitField0_"

    const-string p1, "config_"

    const-string p2, "producerNameFilter_"

    const-string p3, "producerNameRegexFilter_"

    filled-new-array {p0, p1, p2, p3}, [Ljava/lang/Object;

    move-result-object p0

    .line 2887
    const-string p1, "\u0001\u0003\u0000\u0001\u0001\u0003\u0003\u0000\u0002\u0000\u0001\u1009\u0000\u0002\u001a\u0003\u001a"

    .line 2890
    sget-object p2, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;

    invoke-static {p2, p1, p0}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 2878
    :pswitch_4d
    new-instance p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource$Builder;

    invoke-direct {p0, p1}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource$Builder;-><init>(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource$Builder-IA;)V

    return-object p0

    .line 2875
    :pswitch_53
    new-instance p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;

    invoke-direct {p0}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;-><init>()V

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
