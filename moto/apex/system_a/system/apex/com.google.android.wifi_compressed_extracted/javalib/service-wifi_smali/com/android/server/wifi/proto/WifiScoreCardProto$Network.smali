.class public final Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;
.super Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;
.source "WifiScoreCardProto.java"

# interfaces
.implements Lcom/android/wifi/x/com/google/protobuf/MessageLiteOrBuilder;


# static fields
.field public static final ACCESS_POINTS_FIELD_NUMBER:I = 0x3

.field private static final DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;

.field public static final NETWORK_AGENT_ID_FIELD_NUMBER:I = 0x5

.field public static final NETWORK_CONFIG_ID_FIELD_NUMBER:I = 0x4

.field public static final NETWORK_STATS_FIELD_NUMBER:I = 0x6

.field private static volatile PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser; = null

.field public static final SECURITY_TYPE_FIELD_NUMBER:I = 0x2

.field public static final SSID_FIELD_NUMBER:I = 0x1


# instance fields
.field private accessPoints_:Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;

.field private bitField0_:I

.field private networkAgentId_:I

.field private networkConfigId_:I

.field private networkStats_:Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;

.field private securityType_:I

.field private ssid_:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$maddAccessPoints(Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;->addAccessPoints(Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetNetworkAgentId(Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;->setNetworkAgentId(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetNetworkConfigId(Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;->setNetworkConfigId(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetNetworkStats(Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;->setNetworkStats(Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetSsid(Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;->setSsid(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 2388
    new-instance v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;

    invoke-direct {v0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;-><init>()V

    .line 2391
    sput-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;

    .line 2392
    const-class v1, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;

    invoke-static {v1, v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 1315
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 1316
    const-string v0, ""

    iput-object v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;->ssid_:Ljava/lang/String;

    .line 1317
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;->accessPoints_:Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;

    return-void
.end method

.method private addAccessPoints(Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;)V
    .registers 2

    .line 1538
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1539
    invoke-direct {p0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;->ensureAccessPointsIsMutable()V

    .line 1540
    iget-object p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;->accessPoints_:Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private ensureAccessPointsIsMutable()V
    .registers 3

    .line 1508
    iget-object v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;->accessPoints_:Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;

    .line 1509
    invoke-interface {v0}, Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;->isModifiable()Z

    move-result v1

    if-nez v1, :cond_e

    .line 1511
    invoke-static {v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->mutableCopy(Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;)Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;->accessPoints_:Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;

    :cond_e
    return-void
.end method

.method public static newBuilder()Lcom/android/server/wifi/proto/WifiScoreCardProto$Network$Builder;
    .registers 1

    .line 1836
    sget-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network$Builder;

    return-object v0
.end method

.method private setNetworkAgentId(I)V
    .registers 3

    .line 1676
    iget v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;->bitField0_:I

    or-int/lit8 v0, v0, 0x8

    iput v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;->bitField0_:I

    .line 1677
    iput p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;->networkAgentId_:I

    return-void
.end method

.method private setNetworkConfigId(I)V
    .registers 3

    .line 1626
    iget v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;->bitField0_:I

    or-int/lit8 v0, v0, 0x4

    iput v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;->bitField0_:I

    .line 1627
    iput p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;->networkConfigId_:I

    return-void
.end method

.method private setNetworkStats(Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;)V
    .registers 2

    .line 1724
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1725
    iput-object p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;->networkStats_:Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;

    .line 1726
    iget p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;->bitField0_:I

    or-int/lit8 p1, p1, 0x10

    iput p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;->bitField0_:I

    return-void
.end method

.method private setSsid(Ljava/lang/String;)V
    .registers 3

    .line 1370
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1371
    iget v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;->bitField0_:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;->bitField0_:I

    .line 1372
    iput-object p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;->ssid_:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 13

    .line 2331
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_60

    .line 2381
    throw p1

    :pswitch_d
    const/4 p0, 0x1

    .line 2374
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 2359
    :pswitch_13
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    if-nez p0, :cond_2f

    .line 2361
    const-class p1, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;

    monitor-enter p1

    .line 2362
    :try_start_1a
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    if-nez p0, :cond_2b

    .line 2364
    new-instance p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;

    invoke-direct {p0, p2}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)V

    .line 2367
    sput-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    goto :goto_2b

    :catchall_28
    move-exception v0

    move-object p0, v0

    goto :goto_2d

    .line 2369
    :cond_2b
    :goto_2b
    monitor-exit p1

    return-object p0

    :goto_2d
    monitor-exit p1
    :try_end_2e
    .catchall {:try_start_1a .. :try_end_2e} :catchall_28

    throw p0

    :cond_2f
    return-object p0

    .line 2356
    :pswitch_30
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;

    return-object p0

    .line 2339
    :pswitch_33
    const-string v0, "bitField0_"

    const-string v1, "ssid_"

    const-string v2, "securityType_"

    .line 2343
    invoke-static {}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;->internalGetVerifier()Lcom/android/wifi/x/com/google/protobuf/Internal$EnumVerifier;

    move-result-object v3

    const-string v4, "accessPoints_"

    const-class v5, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;

    const-string v6, "networkConfigId_"

    const-string v7, "networkAgentId_"

    const-string v8, "networkStats_"

    filled-new-array/range {v0 .. v8}, [Ljava/lang/Object;

    move-result-object p0

    .line 2350
    const-string p1, "\u0001\u0006\u0000\u0001\u0001\u0006\u0006\u0000\u0001\u0000\u0001\u1008\u0000\u0002\u180c\u0001\u0003\u001b\u0004\u1004\u0002\u0005\u1004\u0003\u0006\u1009\u0004"

    .line 2353
    sget-object p2, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;

    invoke-static {p2, p1, p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/wifi/x/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 2336
    :pswitch_54
    new-instance p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network$Builder;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network$Builder;-><init>(Lcom/android/server/wifi/proto/WifiScoreCardProto-IA;)V

    return-object p0

    .line 2333
    :pswitch_5a
    new-instance p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;

    invoke-direct {p0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;-><init>()V

    return-object p0

    :pswitch_data_60
    .packed-switch 0x1
        :pswitch_5a
        :pswitch_54
        :pswitch_33
        :pswitch_30
        :pswitch_13
        :pswitch_d
    .end packed-switch
.end method

.method public getNetworkAgentId()I
    .registers 1

    .line 1665
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;->networkAgentId_:I

    return p0
.end method

.method public getNetworkConfigId()I
    .registers 1

    .line 1615
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;->networkConfigId_:I

    return p0
.end method
