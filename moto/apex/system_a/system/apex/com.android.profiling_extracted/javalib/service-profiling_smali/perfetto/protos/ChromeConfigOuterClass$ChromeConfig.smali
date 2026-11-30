.class public final Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "ChromeConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field public static final CLIENT_PRIORITY_FIELD_NUMBER:I = 0x4

.field public static final CONVERT_TO_LEGACY_JSON_FIELD_NUMBER:I = 0x3

.field private static final DEFAULT_INSTANCE:Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig;

.field public static final JSON_AGENT_LABEL_FILTER_FIELD_NUMBER:I = 0x5

.field private static volatile PARSER:Lcom/google/protobuf/Parser; = null

.field public static final PRIVACY_FILTERING_ENABLED_FIELD_NUMBER:I = 0x2

.field public static final TRACE_CONFIG_FIELD_NUMBER:I = 0x1


# instance fields
.field private bitField0_:I

.field private clientPriority_:I

.field private convertToLegacyJson_:Z

.field private jsonAgentLabelFilter_:Ljava/lang/String;

.field private privacyFilteringEnabled_:Z

.field private traceConfig_:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig;
    .registers 1

    .line 0
    sget-object v0, Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig;->DEFAULT_INSTANCE:Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 994
    new-instance v0, Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig;

    invoke-direct {v0}, Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig;-><init>()V

    .line 997
    sput-object v0, Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig;->DEFAULT_INSTANCE:Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig;

    .line 998
    const-class v1, Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 132
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 133
    const-string v0, ""

    iput-object v0, p0, Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig;->traceConfig_:Ljava/lang/String;

    .line 134
    iput-object v0, p0, Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig;->jsonAgentLabelFilter_:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 11

    .line 939
    sget-object p0, Lperfetto/protos/ChromeConfigOuterClass$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_62

    .line 987
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 981
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 966
    :pswitch_19
    sget-object p0, Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 968
    const-class p1, Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig;

    monitor-enter p1

    .line 969
    :try_start_20
    sget-object p0, Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 971
    new-instance p0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig;->DEFAULT_INSTANCE:Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig;

    invoke-direct {p0, p2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 974
    sput-object p0, Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 976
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

    .line 963
    :pswitch_35
    sget-object p0, Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig;->DEFAULT_INSTANCE:Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig;

    return-object p0

    .line 947
    :pswitch_38
    const-string v0, "bitField0_"

    const-string v1, "traceConfig_"

    const-string v2, "privacyFilteringEnabled_"

    const-string v3, "convertToLegacyJson_"

    const-string v4, "clientPriority_"

    .line 953
    invoke-static {}, Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$ClientPriority;->internalGetVerifier()Lcom/google/protobuf/Internal$EnumVerifier;

    move-result-object v5

    const-string v6, "jsonAgentLabelFilter_"

    filled-new-array/range {v0 .. v6}, [Ljava/lang/Object;

    move-result-object p0

    .line 956
    const-string p1, "\u0001\u0005\u0000\u0001\u0001\u0005\u0005\u0000\u0000\u0000\u0001\u1008\u0000\u0002\u1007\u0001\u0003\u1007\u0002\u0004\u100c\u0003\u0005\u1008\u0004"

    .line 959
    sget-object p2, Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig;->DEFAULT_INSTANCE:Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig;

    invoke-static {p2, p1, p0}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 944
    :pswitch_55
    new-instance p0, Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$Builder;

    invoke-direct {p0, p1}, Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$Builder;-><init>(Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig$Builder-IA;)V

    return-object p0

    .line 941
    :pswitch_5b
    new-instance p0, Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig;

    invoke-direct {p0}, Lperfetto/protos/ChromeConfigOuterClass$ChromeConfig;-><init>()V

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
