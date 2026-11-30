.class public final Lperfetto/protos/NetworkTraceConfig$NetworkPacketTraceConfig;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "NetworkTraceConfig.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field public static final AGGREGATION_THRESHOLD_FIELD_NUMBER:I = 0x2

.field private static final DEFAULT_INSTANCE:Lperfetto/protos/NetworkTraceConfig$NetworkPacketTraceConfig;

.field public static final DROP_LOCAL_PORT_FIELD_NUMBER:I = 0x4

.field public static final DROP_REMOTE_PORT_FIELD_NUMBER:I = 0x5

.field public static final DROP_TCP_FLAGS_FIELD_NUMBER:I = 0x6

.field public static final INTERN_LIMIT_FIELD_NUMBER:I = 0x3

.field private static volatile PARSER:Lcom/google/protobuf/Parser; = null

.field public static final POLL_MS_FIELD_NUMBER:I = 0x1


# instance fields
.field private aggregationThreshold_:I

.field private bitField0_:I

.field private dropLocalPort_:Z

.field private dropRemotePort_:Z

.field private dropTcpFlags_:Z

.field private internLimit_:I

.field private pollMs_:I


# direct methods
.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/NetworkTraceConfig$NetworkPacketTraceConfig;
    .registers 1

    .line 0
    sget-object v0, Lperfetto/protos/NetworkTraceConfig$NetworkPacketTraceConfig;->DEFAULT_INSTANCE:Lperfetto/protos/NetworkTraceConfig$NetworkPacketTraceConfig;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 1010
    new-instance v0, Lperfetto/protos/NetworkTraceConfig$NetworkPacketTraceConfig;

    invoke-direct {v0}, Lperfetto/protos/NetworkTraceConfig$NetworkPacketTraceConfig;-><init>()V

    .line 1013
    sput-object v0, Lperfetto/protos/NetworkTraceConfig$NetworkPacketTraceConfig;->DEFAULT_INSTANCE:Lperfetto/protos/NetworkTraceConfig$NetworkPacketTraceConfig;

    .line 1014
    const-class v1, Lperfetto/protos/NetworkTraceConfig$NetworkPacketTraceConfig;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 160
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 11

    .line 954
    sget-object p0, Lperfetto/protos/NetworkTraceConfig$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_60

    .line 1003
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 997
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 982
    :pswitch_19
    sget-object p0, Lperfetto/protos/NetworkTraceConfig$NetworkPacketTraceConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 984
    const-class p1, Lperfetto/protos/NetworkTraceConfig$NetworkPacketTraceConfig;

    monitor-enter p1

    .line 985
    :try_start_20
    sget-object p0, Lperfetto/protos/NetworkTraceConfig$NetworkPacketTraceConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 987
    new-instance p0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lperfetto/protos/NetworkTraceConfig$NetworkPacketTraceConfig;->DEFAULT_INSTANCE:Lperfetto/protos/NetworkTraceConfig$NetworkPacketTraceConfig;

    invoke-direct {p0, p2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 990
    sput-object p0, Lperfetto/protos/NetworkTraceConfig$NetworkPacketTraceConfig;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 992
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

    .line 979
    :pswitch_35
    sget-object p0, Lperfetto/protos/NetworkTraceConfig$NetworkPacketTraceConfig;->DEFAULT_INSTANCE:Lperfetto/protos/NetworkTraceConfig$NetworkPacketTraceConfig;

    return-object p0

    .line 962
    :pswitch_38
    const-string v0, "bitField0_"

    const-string v1, "pollMs_"

    const-string v2, "aggregationThreshold_"

    const-string v3, "internLimit_"

    const-string v4, "dropLocalPort_"

    const-string v5, "dropRemotePort_"

    const-string v6, "dropTcpFlags_"

    filled-new-array/range {v0 .. v6}, [Ljava/lang/Object;

    move-result-object p0

    .line 971
    const-string p1, "\u0001\u0006\u0000\u0001\u0001\u0006\u0006\u0000\u0000\u0000\u0001\u100b\u0000\u0002\u100b\u0001\u0003\u100b\u0002\u0004\u1007\u0003\u0005\u1007\u0004\u0006\u1007\u0005"

    .line 975
    sget-object p2, Lperfetto/protos/NetworkTraceConfig$NetworkPacketTraceConfig;->DEFAULT_INSTANCE:Lperfetto/protos/NetworkTraceConfig$NetworkPacketTraceConfig;

    invoke-static {p2, p1, p0}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 959
    :pswitch_53
    new-instance p0, Lperfetto/protos/NetworkTraceConfig$NetworkPacketTraceConfig$Builder;

    invoke-direct {p0, p1}, Lperfetto/protos/NetworkTraceConfig$NetworkPacketTraceConfig$Builder;-><init>(Lperfetto/protos/NetworkTraceConfig$NetworkPacketTraceConfig$Builder-IA;)V

    return-object p0

    .line 956
    :pswitch_59
    new-instance p0, Lperfetto/protos/NetworkTraceConfig$NetworkPacketTraceConfig;

    invoke-direct {p0}, Lperfetto/protos/NetworkTraceConfig$NetworkPacketTraceConfig;-><init>()V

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
