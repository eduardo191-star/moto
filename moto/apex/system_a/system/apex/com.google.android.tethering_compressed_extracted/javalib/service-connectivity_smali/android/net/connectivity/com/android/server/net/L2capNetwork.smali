.class public Landroid/net/connectivity/com/android/server/net/L2capNetwork;
.super Ljava/lang/Object;
.source "L2capNetwork.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/net/L2capNetwork$ICallback;,
        Landroid/net/connectivity/com/android/server/net/L2capNetwork$L2capIpClient;
    }
.end annotation


# static fields
.field private static final NETWORK_SCORE:Landroid/net/NetworkScore;


# instance fields
.field private final mForwarder:Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder;

.field private final mHandler:Landroid/os/Handler;

.field private final mLogTag:Ljava/lang/String;

.field private final mNetworkAgent:Landroid/net/NetworkAgent;

.field private final mNetworkCapabilities:Landroid/net/NetworkCapabilities;


# direct methods
.method public static synthetic $r8$lambda$eKzJiLVcM02iVRB-oaTWvPBgtC8(Landroid/net/connectivity/com/android/server/net/L2capNetwork;Landroid/net/connectivity/com/android/server/net/L2capNetwork$ICallback;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/net/L2capNetwork;->lambda$new$0(Landroid/net/connectivity/com/android/server/net/L2capNetwork$ICallback;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmLogTag(Landroid/net/connectivity/com/android/server/net/L2capNetwork;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/L2capNetwork;->mLogTag:Ljava/lang/String;

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 44
    new-instance v0, Landroid/net/NetworkScore$Builder;

    invoke-direct {v0}, Landroid/net/NetworkScore$Builder;-><init>()V

    invoke-virtual {v0}, Landroid/net/NetworkScore$Builder;->build()Landroid/net/NetworkScore;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/net/L2capNetwork;->NETWORK_SCORE:Landroid/net/NetworkScore;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Landroid/os/Handler;Landroid/content/Context;Landroid/net/NetworkProvider;Landroid/bluetooth/BluetoothSocket;Landroid/os/ParcelFileDescriptor;Landroid/net/NetworkCapabilities;Landroid/net/LinkProperties;Landroid/net/connectivity/com/android/server/L2capNetworkProvider$Dependencies;Landroid/net/connectivity/com/android/server/net/L2capNetwork$ICallback;)V
    .registers 22

    .line 121
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 122
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/L2capNetwork;->mLogTag:Ljava/lang/String;

    .line 123
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/net/L2capNetwork;->mHandler:Landroid/os/Handler;

    move-object/from16 v0, p7

    .line 124
    iput-object v0, p0, Landroid/net/connectivity/com/android/server/net/L2capNetwork;->mNetworkCapabilities:Landroid/net/NetworkCapabilities;

    .line 126
    invoke-virtual {v0}, Landroid/net/NetworkCapabilities;->getNetworkSpecifier()Landroid/net/NetworkSpecifier;

    move-result-object v2

    check-cast v2, Landroid/net/L2capNetworkSpecifier;

    .line 127
    invoke-virtual {v2}, Landroid/net/L2capNetworkSpecifier;->getHeaderCompression()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_1b

    const/4 v2, 0x1

    :goto_19
    move v9, v2

    goto :goto_1d

    :cond_1b
    const/4 v2, 0x0

    goto :goto_19

    .line 129
    :goto_1d
    new-instance v10, Landroid/net/connectivity/com/android/server/net/L2capNetwork$$ExternalSyntheticLambda0;

    move-object/from16 v2, p10

    invoke-direct {v10, p0, v2}, Landroid/net/connectivity/com/android/server/net/L2capNetwork$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/net/L2capNetwork;Landroid/net/connectivity/com/android/server/net/L2capNetwork$ICallback;)V

    move-object v6, p2

    move-object/from16 v8, p5

    move-object/from16 v7, p6

    move-object/from16 v5, p9

    invoke-virtual/range {v5 .. v10}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$Dependencies;->createL2capPacketForwarder(Landroid/os/Handler;Landroid/os/ParcelFileDescriptor;Landroid/bluetooth/BluetoothSocket;ZLandroid/net/connectivity/com/android/server/net/L2capPacketForwarder$ICallback;)Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder;

    move-result-object v3

    iput-object v3, p0, Landroid/net/connectivity/com/android/server/net/L2capNetwork;->mForwarder:Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder;

    .line 133
    new-instance v3, Landroid/net/NetworkAgentConfig$Builder;

    invoke-direct {v3}, Landroid/net/NetworkAgentConfig$Builder;-><init>()V

    invoke-virtual {v3}, Landroid/net/NetworkAgentConfig$Builder;->build()Landroid/net/NetworkAgentConfig;

    move-result-object v8

    .line 134
    new-instance v0, Landroid/net/connectivity/com/android/server/net/L2capNetwork$1;

    invoke-virtual {p2}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v3

    sget-object v7, Landroid/net/connectivity/com/android/server/net/L2capNetwork;->NETWORK_SCORE:Landroid/net/NetworkScore;

    move-object v1, p0

    move-object v4, p1

    move-object v9, p4

    move-object/from16 v5, p7

    move-object/from16 v6, p8

    move-object v10, v2

    move-object v2, p3

    invoke-direct/range {v0 .. v10}, Landroid/net/connectivity/com/android/server/net/L2capNetwork$1;-><init>(Landroid/net/connectivity/com/android/server/net/L2capNetwork;Landroid/content/Context;Landroid/os/Looper;Ljava/lang/String;Landroid/net/NetworkCapabilities;Landroid/net/LinkProperties;Landroid/net/NetworkScore;Landroid/net/NetworkAgentConfig;Landroid/net/NetworkProvider;Landroid/net/connectivity/com/android/server/net/L2capNetwork$ICallback;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/net/L2capNetwork;->mNetworkAgent:Landroid/net/NetworkAgent;

    .line 143
    invoke-virtual {v0}, Landroid/net/NetworkAgent;->register()Landroid/net/Network;

    .line 144
    invoke-virtual {v0}, Landroid/net/NetworkAgent;->markConnected()V

    return-void
.end method

.method public static create(Landroid/os/Handler;Landroid/content/Context;Landroid/net/NetworkProvider;Ljava/lang/String;Landroid/bluetooth/BluetoothSocket;Landroid/os/ParcelFileDescriptor;Landroid/net/NetworkCapabilities;Landroid/net/connectivity/com/android/server/L2capNetworkProvider$Dependencies;Landroid/net/connectivity/com/android/server/net/L2capNetwork$ICallback;)Landroid/net/connectivity/com/android/server/net/L2capNetwork;
    .registers 22

    .line 153
    const-string v0, "L2capNetwork[%s]"

    filled-new-array/range {p3 .. p3}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v0, p3

    move-object/from16 v11, p7

    .line 159
    invoke-virtual {v11, v3, p1, v0}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$Dependencies;->createL2capIpClient(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;)Landroid/net/connectivity/com/android/server/net/L2capNetwork$L2capIpClient;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/net/L2capNetwork$L2capIpClient;->start()Landroid/net/LinkProperties;

    move-result-object v10

    if-nez v10, :cond_1a

    const/4 p0, 0x0

    return-object p0

    .line 162
    :cond_1a
    new-instance v2, Landroid/net/connectivity/com/android/server/net/L2capNetwork;

    move-object v4, p0

    move-object v5, p1

    move-object v6, p2

    move-object/from16 v7, p4

    move-object/from16 v8, p5

    move-object/from16 v9, p6

    move-object/from16 v12, p8

    invoke-direct/range {v2 .. v12}, Landroid/net/connectivity/com/android/server/net/L2capNetwork;-><init>(Ljava/lang/String;Landroid/os/Handler;Landroid/content/Context;Landroid/net/NetworkProvider;Landroid/bluetooth/BluetoothSocket;Landroid/os/ParcelFileDescriptor;Landroid/net/NetworkCapabilities;Landroid/net/LinkProperties;Landroid/net/connectivity/com/android/server/L2capNetworkProvider$Dependencies;Landroid/net/connectivity/com/android/server/net/L2capNetwork$ICallback;)V

    return-object v2
.end method

.method private synthetic lambda$new$0(Landroid/net/connectivity/com/android/server/net/L2capNetwork$ICallback;)V
    .registers 2

    .line 130
    invoke-interface {p1, p0}, Landroid/net/connectivity/com/android/server/net/L2capNetwork$ICallback;->onTeardownRequested(Landroid/net/connectivity/com/android/server/net/L2capNetwork;)V

    return-void
.end method


# virtual methods
.method public tearDown()V
    .registers 2

    .line 173
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/L2capNetwork;->mNetworkAgent:Landroid/net/NetworkAgent;

    invoke-virtual {v0}, Landroid/net/NetworkAgent;->unregister()V

    .line 174
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/L2capNetwork;->mForwarder:Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/net/L2capPacketForwarder;->tearDown()V

    return-void
.end method
