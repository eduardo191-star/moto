.class public final Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;
.super Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;
.source "ConnectivityStateSample.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample$Builder;
    }
.end annotation


# static fields
.field public static final CONNECTION_DURATION_PER_TRANSPORTS_FIELD_NUMBER:I = 0x2

.field private static final DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;

.field public static final NETWORKS_FIELD_NUMBER:I = 0x4

.field public static final NETWORK_COUNT_PER_TRANSPORTS_FIELD_NUMBER:I = 0x1

.field public static final NETWORK_REQUEST_COUNT_FIELD_NUMBER:I = 0x3

.field private static volatile PARSER:Landroid/net/connectivity/com/google/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/connectivity/com/google/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final SATELLITE_ACCESS_INFO_FIELD_NUMBER:I = 0x5


# instance fields
.field private bitField0_:I

.field private connectionDurationPerTransports_:Landroid/net/connectivity/com/android/metrics/ConnectionDurationPerTransports;

.field private networkCountPerTransports_:Landroid/net/connectivity/com/android/metrics/NetworkCountPerTransports;

.field private networkRequestCount_:Landroid/net/connectivity/com/android/metrics/NetworkRequestCount;

.field private networks_:Landroid/net/connectivity/com/android/metrics/NetworkList;

.field private satelliteAccessInfo_:Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo;


# direct methods
.method static bridge synthetic -$$Nest$msetConnectionDurationPerTransports(Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;Landroid/net/connectivity/com/android/metrics/ConnectionDurationPerTransports;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;->setConnectionDurationPerTransports(Landroid/net/connectivity/com/android/metrics/ConnectionDurationPerTransports;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetNetworkCountPerTransports(Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;Landroid/net/connectivity/com/android/metrics/NetworkCountPerTransports;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;->setNetworkCountPerTransports(Landroid/net/connectivity/com/android/metrics/NetworkCountPerTransports;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetNetworkRequestCount(Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;Landroid/net/connectivity/com/android/metrics/NetworkRequestCount;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;->setNetworkRequestCount(Landroid/net/connectivity/com/android/metrics/NetworkRequestCount;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetNetworks(Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;Landroid/net/connectivity/com/android/metrics/NetworkList;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;->setNetworks(Landroid/net/connectivity/com/android/metrics/NetworkList;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetSatelliteAccessInfo(Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;->setSatelliteAccessInfo(Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;
    .registers 1

    .line 0
    sget-object v0, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 889
    new-instance v0, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;-><init>()V

    .line 892
    sput-object v0, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;

    .line 893
    const-class v1, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;

    invoke-static {v1, v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;-><init>()V

    return-void
.end method

.method public static newBuilder()Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample$Builder;
    .registers 1

    .line 445
    sget-object v0, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;

    invoke-virtual {v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->createBuilder()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample$Builder;

    return-object v0
.end method

.method private setConnectionDurationPerTransports(Landroid/net/connectivity/com/android/metrics/ConnectionDurationPerTransports;)V
    .registers 2

    .line 129
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 130
    iput-object p1, p0, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;->connectionDurationPerTransports_:Landroid/net/connectivity/com/android/metrics/ConnectionDurationPerTransports;

    .line 131
    iget p1, p0, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;->bitField0_:I

    or-int/lit8 p1, p1, 0x2

    iput p1, p0, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;->bitField0_:I

    return-void
.end method

.method private setNetworkCountPerTransports(Landroid/net/connectivity/com/android/metrics/NetworkCountPerTransports;)V
    .registers 2

    .line 61
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 62
    iput-object p1, p0, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;->networkCountPerTransports_:Landroid/net/connectivity/com/android/metrics/NetworkCountPerTransports;

    .line 63
    iget p1, p0, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;->bitField0_:I

    or-int/lit8 p1, p1, 0x1

    iput p1, p0, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;->bitField0_:I

    return-void
.end method

.method private setNetworkRequestCount(Landroid/net/connectivity/com/android/metrics/NetworkRequestCount;)V
    .registers 2

    .line 197
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 198
    iput-object p1, p0, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;->networkRequestCount_:Landroid/net/connectivity/com/android/metrics/NetworkRequestCount;

    .line 199
    iget p1, p0, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;->bitField0_:I

    or-int/lit8 p1, p1, 0x4

    iput p1, p0, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;->bitField0_:I

    return-void
.end method

.method private setNetworks(Landroid/net/connectivity/com/android/metrics/NetworkList;)V
    .registers 2

    .line 265
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 266
    iput-object p1, p0, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;->networks_:Landroid/net/connectivity/com/android/metrics/NetworkList;

    .line 267
    iget p1, p0, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;->bitField0_:I

    or-int/lit8 p1, p1, 0x8

    iput p1, p0, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;->bitField0_:I

    return-void
.end method

.method private setSatelliteAccessInfo(Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo;)V
    .registers 2

    .line 333
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 334
    iput-object p1, p0, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;->satelliteAccessInfo_:Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo;

    .line 335
    iget p1, p0, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;->bitField0_:I

    or-int/lit8 p1, p1, 0x10

    iput p1, p0, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;->bitField0_:I

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10

    .line 835
    sget-object p0, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_58

    .line 882
    throw p1

    :pswitch_d
    const/4 p0, 0x1

    .line 875
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 860
    :pswitch_13
    sget-object p0, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    if-nez p0, :cond_2f

    .line 862
    const-class p1, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;

    monitor-enter p1

    .line 863
    :try_start_1a
    sget-object p0, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    if-nez p0, :cond_2b

    .line 865
    new-instance p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;

    invoke-direct {p0, p2}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    .line 868
    sput-object p0, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    goto :goto_2b

    :catchall_28
    move-exception v0

    move-object p0, v0

    goto :goto_2d

    .line 870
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

    .line 857
    :pswitch_30
    sget-object p0, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;

    return-object p0

    .line 843
    :pswitch_33
    const-string v0, "bitField0_"

    const-string v1, "networkCountPerTransports_"

    const-string v2, "connectionDurationPerTransports_"

    const-string v3, "networkRequestCount_"

    const-string v4, "networks_"

    const-string v5, "satelliteAccessInfo_"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/Object;

    move-result-object p0

    .line 851
    const-string p1, "\u0001\u0005\u0000\u0001\u0001\u0005\u0005\u0000\u0000\u0000\u0001\u1009\u0000\u0002\u1009\u0001\u0003\u1009\u0002\u0004\u1009\u0003\u0005\u1009\u0004"

    .line 854
    sget-object p2, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;

    invoke-static {p2, p1, p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Landroid/net/connectivity/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 840
    :pswitch_4c
    new-instance p0, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample$Builder;

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample$Builder;-><init>(Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample-IA;)V

    return-object p0

    .line 837
    :pswitch_52
    new-instance p0, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;

    invoke-direct {p0}, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;-><init>()V

    return-object p0

    :pswitch_data_58
    .packed-switch 0x1
        :pswitch_52
        :pswitch_4c
        :pswitch_33
        :pswitch_30
        :pswitch_13
        :pswitch_d
    .end packed-switch
.end method

.method public getConnectionDurationPerTransports()Landroid/net/connectivity/com/android/metrics/ConnectionDurationPerTransports;
    .registers 1

    .line 118
    iget-object p0, p0, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;->connectionDurationPerTransports_:Landroid/net/connectivity/com/android/metrics/ConnectionDurationPerTransports;

    if-nez p0, :cond_8

    invoke-static {}, Landroid/net/connectivity/com/android/metrics/ConnectionDurationPerTransports;->getDefaultInstance()Landroid/net/connectivity/com/android/metrics/ConnectionDurationPerTransports;

    move-result-object p0

    :cond_8
    return-object p0
.end method

.method public getNetworkCountPerTransports()Landroid/net/connectivity/com/android/metrics/NetworkCountPerTransports;
    .registers 1

    .line 50
    iget-object p0, p0, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;->networkCountPerTransports_:Landroid/net/connectivity/com/android/metrics/NetworkCountPerTransports;

    if-nez p0, :cond_8

    invoke-static {}, Landroid/net/connectivity/com/android/metrics/NetworkCountPerTransports;->getDefaultInstance()Landroid/net/connectivity/com/android/metrics/NetworkCountPerTransports;

    move-result-object p0

    :cond_8
    return-object p0
.end method

.method public getNetworkRequestCount()Landroid/net/connectivity/com/android/metrics/NetworkRequestCount;
    .registers 1

    .line 186
    iget-object p0, p0, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;->networkRequestCount_:Landroid/net/connectivity/com/android/metrics/NetworkRequestCount;

    if-nez p0, :cond_8

    invoke-static {}, Landroid/net/connectivity/com/android/metrics/NetworkRequestCount;->getDefaultInstance()Landroid/net/connectivity/com/android/metrics/NetworkRequestCount;

    move-result-object p0

    :cond_8
    return-object p0
.end method

.method public getNetworks()Landroid/net/connectivity/com/android/metrics/NetworkList;
    .registers 1

    .line 254
    iget-object p0, p0, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;->networks_:Landroid/net/connectivity/com/android/metrics/NetworkList;

    if-nez p0, :cond_8

    invoke-static {}, Landroid/net/connectivity/com/android/metrics/NetworkList;->getDefaultInstance()Landroid/net/connectivity/com/android/metrics/NetworkList;

    move-result-object p0

    :cond_8
    return-object p0
.end method

.method public getSatelliteAccessInfo()Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo;
    .registers 1

    .line 322
    iget-object p0, p0, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;->satelliteAccessInfo_:Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo;

    if-nez p0, :cond_8

    invoke-static {}, Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo;->getDefaultInstance()Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo;

    move-result-object p0

    :cond_8
    return-object p0
.end method
