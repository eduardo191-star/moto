.class Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;
.super Ljava/lang/Object;
.source "L2capNetworkProvider.java"

# interfaces
.implements Landroid/net/NetworkProvider$NetworkOfferCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/L2capNetworkProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ClientOffer"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ClientRequestInfo;,
        Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ConnectThread;
    }
.end annotation


# static fields
.field public static final CAPABILITIES:Landroid/net/NetworkCapabilities;

.field public static final SCORE:Landroid/net/NetworkScore;


# instance fields
.field private final mClientNetworkRequests:Ljava/util/Map;

.field final synthetic this$0:Landroid/net/connectivity/com/android/server/L2capNetworkProvider;


# direct methods
.method public static synthetic $r8$lambda$bdYHn_c1qkw0hyvtyQTo-6wp5X0(Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;Landroid/net/L2capNetworkSpecifier;Landroid/net/connectivity/com/android/server/net/L2capNetwork;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;->lambda$createClientNetwork$0(Landroid/net/L2capNetworkSpecifier;Landroid/net/connectivity/com/android/server/net/L2capNetwork;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcreateClientNetwork(Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;Landroid/net/L2capNetworkSpecifier;Landroid/bluetooth/BluetoothSocket;)Z
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;->createClientNetwork(Landroid/net/L2capNetworkSpecifier;Landroid/bluetooth/BluetoothSocket;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mdeclareAllNetworkRequestsUnfulfillable(Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;Landroid/net/L2capNetworkSpecifier;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;->declareAllNetworkRequestsUnfulfillable(Landroid/net/L2capNetworkSpecifier;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 375
    new-instance v0, Landroid/net/NetworkScore$Builder;

    invoke-direct {v0}, Landroid/net/NetworkScore$Builder;-><init>()V

    invoke-virtual {v0}, Landroid/net/NetworkScore$Builder;->build()Landroid/net/NetworkScore;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;->SCORE:Landroid/net/NetworkScore;

    .line 380
    new-instance v0, Landroid/net/L2capNetworkSpecifier$Builder;

    invoke-direct {v0}, Landroid/net/L2capNetworkSpecifier$Builder;-><init>()V

    const/4 v1, 0x1

    .line 381
    invoke-virtual {v0, v1}, Landroid/net/L2capNetworkSpecifier$Builder;->setRole(I)Landroid/net/L2capNetworkSpecifier$Builder;

    move-result-object v0

    .line 382
    invoke-virtual {v0}, Landroid/net/L2capNetworkSpecifier$Builder;->build()Landroid/net/L2capNetworkSpecifier;

    move-result-object v0

    .line 383
    new-instance v1, Landroid/net/NetworkCapabilities$Builder;

    invoke-static {}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$sfgetCOMMON_CAPABILITIES()Landroid/net/NetworkCapabilities;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/net/NetworkCapabilities$Builder;-><init>(Landroid/net/NetworkCapabilities;)V

    .line 384
    invoke-virtual {v1, v0}, Landroid/net/NetworkCapabilities$Builder;->setNetworkSpecifier(Landroid/net/NetworkSpecifier;)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    .line 385
    invoke-virtual {v0}, Landroid/net/NetworkCapabilities$Builder;->build()Landroid/net/NetworkCapabilities;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;->CAPABILITIES:Landroid/net/NetworkCapabilities;

    return-void
.end method

.method private constructor <init>(Landroid/net/connectivity/com/android/server/L2capNetworkProvider;)V
    .registers 2

    .line 374
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;->this$0:Landroid/net/connectivity/com/android/server/L2capNetworkProvider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 388
    new-instance p1, Landroid/util/ArrayMap;

    invoke-direct {p1}, Landroid/util/ArrayMap;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;->mClientNetworkRequests:Ljava/util/Map;

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/server/L2capNetworkProvider;Landroid/net/connectivity/com/android/server/L2capNetworkProvider-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;-><init>(Landroid/net/connectivity/com/android/server/L2capNetworkProvider;)V

    return-void
.end method

.method private createClientNetwork(Landroid/net/L2capNetworkSpecifier;Landroid/bluetooth/BluetoothSocket;)Z
    .registers 8

    .line 456
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;->this$0:Landroid/net/connectivity/com/android/server/L2capNetworkProvider;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/L2capNetworkProvider;)Landroid/os/Handler;

    move-result-object v0

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 458
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;->mClientNetworkRequests:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ClientRequestInfo;

    const/4 v1, 0x0

    if-nez v0, :cond_15

    return v1

    .line 461
    :cond_15
    new-instance v2, Landroid/net/NetworkCapabilities$Builder;

    sget-object v3, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;->CAPABILITIES:Landroid/net/NetworkCapabilities;

    invoke-direct {v2, v3}, Landroid/net/NetworkCapabilities$Builder;-><init>(Landroid/net/NetworkCapabilities;)V

    .line 462
    invoke-virtual {v2, p1}, Landroid/net/NetworkCapabilities$Builder;->setNetworkSpecifier(Landroid/net/NetworkSpecifier;)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v2

    .line 463
    invoke-virtual {v2}, Landroid/net/NetworkCapabilities$Builder;->build()Landroid/net/NetworkCapabilities;

    move-result-object v2

    .line 465
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;->this$0:Landroid/net/connectivity/com/android/server/L2capNetworkProvider;

    new-instance v4, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$$ExternalSyntheticLambda0;

    invoke-direct {v4, p0, p1}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;Landroid/net/L2capNetworkSpecifier;)V

    invoke-static {v3, p2, v2, v4}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$mcreateL2capNetwork(Landroid/net/connectivity/com/android/server/L2capNetworkProvider;Landroid/bluetooth/BluetoothSocket;Landroid/net/NetworkCapabilities;Landroid/net/connectivity/com/android/server/net/L2capNetwork$ICallback;)Landroid/net/connectivity/com/android/server/net/L2capNetwork;

    move-result-object p0

    if-nez p0, :cond_32

    return v1

    .line 471
    :cond_32
    iput-object p0, v0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ClientRequestInfo;->network:Landroid/net/connectivity/com/android/server/net/L2capNetwork;

    const/4 p0, 0x1

    return p0
.end method

.method private declareAllNetworkRequestsUnfulfillable(Landroid/net/L2capNetworkSpecifier;)V
    .registers 4

    .line 577
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;->this$0:Landroid/net/connectivity/com/android/server/L2capNetworkProvider;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/L2capNetworkProvider;)Landroid/os/Handler;

    move-result-object v0

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 578
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;->mClientNetworkRequests:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ClientRequestInfo;

    if-nez p1, :cond_14

    goto :goto_33

    .line 583
    :cond_14
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;->releaseClientNetworkRequest(Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ClientRequestInfo;)V

    .line 584
    iget-object p1, p1, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ClientRequestInfo;->requests:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_33

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/NetworkRequest;

    .line 585
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;->this$0:Landroid/net/connectivity/com/android/server/L2capNetworkProvider;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$fgetmProvider(Landroid/net/connectivity/com/android/server/L2capNetworkProvider;)Landroid/net/NetworkProvider;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/net/NetworkProvider;->declareNetworkRequestUnfulfillable(Landroid/net/NetworkRequest;)V

    goto :goto_1d

    :cond_33
    :goto_33
    return-void
.end method

.method private synthetic lambda$createClientNetwork$0(Landroid/net/L2capNetworkSpecifier;Landroid/net/connectivity/com/android/server/net/L2capNetwork;)V
    .registers 3

    .line 466
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;->this$0:Landroid/net/connectivity/com/android/server/L2capNetworkProvider;

    invoke-static {p2}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/L2capNetworkProvider;)Landroid/os/Handler;

    move-result-object p2

    invoke-static {p2}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 467
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;->declareAllNetworkRequestsUnfulfillable(Landroid/net/L2capNetworkSpecifier;)V

    return-void
.end method

.method private releaseClientNetworkRequest(Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ClientRequestInfo;)V
    .registers 3

    .line 561
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;->this$0:Landroid/net/connectivity/com/android/server/L2capNetworkProvider;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/L2capNetworkProvider;)Landroid/os/Handler;

    move-result-object v0

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 562
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;->mClientNetworkRequests:Ljava/util/Map;

    iget-object v0, p1, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ClientRequestInfo;->specifier:Landroid/net/L2capNetworkSpecifier;

    invoke-interface {p0, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 563
    iget-object p0, p1, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ClientRequestInfo;->connectThread:Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ConnectThread;

    invoke-virtual {p0}, Ljava/lang/Thread;->isAlive()Z

    move-result p0

    if-eqz p0, :cond_1d

    .line 568
    iget-object p0, p1, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ClientRequestInfo;->connectThread:Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ConnectThread;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ConnectThread;->abort()V

    .line 571
    :cond_1d
    iget-object p0, p1, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ClientRequestInfo;->network:Landroid/net/connectivity/com/android/server/net/L2capNetwork;

    if-eqz p0, :cond_24

    .line 572
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/net/L2capNetwork;->tearDown()V

    :cond_24
    return-void
.end method


# virtual methods
.method public onNetworkNeeded(Landroid/net/NetworkRequest;)V
    .registers 6

    .line 480
    invoke-virtual {p1}, Landroid/net/NetworkRequest;->getNetworkSpecifier()Landroid/net/NetworkSpecifier;

    move-result-object v0

    check-cast v0, Landroid/net/L2capNetworkSpecifier;

    if-nez v0, :cond_9

    return-void

    .line 482
    :cond_9
    invoke-virtual {v0}, Landroid/net/L2capNetworkSpecifier;->isValidClientRequestSpecifier()Z

    move-result v1

    if-nez v1, :cond_25

    .line 483
    invoke-static {}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Ignoring invalid client request: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 488
    :cond_25
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;->mClientNetworkRequests:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ClientRequestInfo;

    if-eqz v1, :cond_4a

    .line 490
    invoke-static {}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "The request is already being tracked. NetworkRequest: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 491
    iget-object p0, v1, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ClientRequestInfo;->requests:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    .line 498
    :cond_4a
    new-instance v1, Landroid/net/L2capNetworkSpecifier$Builder;

    invoke-direct {v1}, Landroid/net/L2capNetworkSpecifier$Builder;-><init>()V

    .line 500
    invoke-virtual {v0}, Landroid/net/L2capNetworkSpecifier;->getRole()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/net/L2capNetworkSpecifier$Builder;->setRole(I)Landroid/net/L2capNetworkSpecifier$Builder;

    move-result-object v1

    .line 501
    invoke-virtual {v0}, Landroid/net/L2capNetworkSpecifier;->getRemoteAddress()Landroid/net/MacAddress;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/net/L2capNetworkSpecifier$Builder;->setRemoteAddress(Landroid/net/MacAddress;)Landroid/net/L2capNetworkSpecifier$Builder;

    move-result-object v1

    .line 502
    invoke-virtual {v0}, Landroid/net/L2capNetworkSpecifier;->getPsm()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/net/L2capNetworkSpecifier$Builder;->setPsm(I)Landroid/net/L2capNetworkSpecifier$Builder;

    move-result-object v1

    const/4 v2, 0x0

    .line 503
    invoke-virtual {v1, v2}, Landroid/net/L2capNetworkSpecifier$Builder;->setHeaderCompression(I)Landroid/net/L2capNetworkSpecifier$Builder;

    move-result-object v1

    .line 504
    invoke-virtual {v1}, Landroid/net/L2capNetworkSpecifier$Builder;->build()Landroid/net/L2capNetworkSpecifier;

    move-result-object v1

    .line 505
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;->mClientNetworkRequests:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_7a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_96

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/L2capNetworkSpecifier;

    .line 506
    invoke-virtual {v3, v1}, Landroid/net/L2capNetworkSpecifier;->canBeSatisfiedBy(Landroid/net/NetworkSpecifier;)Z

    move-result v3

    if-eqz v3, :cond_7a

    .line 509
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;->this$0:Landroid/net/connectivity/com/android/server/L2capNetworkProvider;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$fgetmProvider(Landroid/net/connectivity/com/android/server/L2capNetworkProvider;)Landroid/net/NetworkProvider;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/net/NetworkProvider;->declareNetworkRequestUnfulfillable(Landroid/net/NetworkRequest;)V

    return-void

    .line 515
    :cond_96
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;->this$0:Landroid/net/connectivity/com/android/server/L2capNetworkProvider;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$fgetmBluetoothManager(Landroid/net/connectivity/com/android/server/L2capNetworkProvider;)Landroid/bluetooth/BluetoothManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothManager;->getAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v1

    if-nez v1, :cond_b5

    .line 517
    invoke-static {}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Failed to get BluetoothAdapter"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 518
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;->this$0:Landroid/net/connectivity/com/android/server/L2capNetworkProvider;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$fgetmProvider(Landroid/net/connectivity/com/android/server/L2capNetworkProvider;)Landroid/net/NetworkProvider;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/net/NetworkProvider;->declareNetworkRequestUnfulfillable(Landroid/net/NetworkRequest;)V

    return-void

    .line 522
    :cond_b5
    invoke-virtual {v0}, Landroid/net/L2capNetworkSpecifier;->getRemoteAddress()Landroid/net/MacAddress;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/MacAddress;->toByteArray()[B

    move-result-object v2

    .line 523
    invoke-virtual {v1, v2}, Landroid/bluetooth/BluetoothAdapter;->getRemoteDevice([B)Landroid/bluetooth/BluetoothDevice;

    move-result-object v1

    .line 526
    :try_start_c1
    invoke-virtual {v0}, Landroid/net/L2capNetworkSpecifier;->getPsm()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/bluetooth/BluetoothDevice;->createInsecureL2capChannel(I)Landroid/bluetooth/BluetoothSocket;

    move-result-object v1
    :try_end_c9
    .catch Ljava/io/IOException; {:try_start_c1 .. :try_end_c9} :catch_dc

    .line 533
    new-instance v2, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ConnectThread;

    invoke-direct {v2, p0, v0, v1}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ConnectThread;-><init>(Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;Landroid/net/L2capNetworkSpecifier;Landroid/bluetooth/BluetoothSocket;)V

    .line 534
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 535
    new-instance v1, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ClientRequestInfo;

    invoke-direct {v1, p1, v2}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ClientRequestInfo;-><init>(Landroid/net/NetworkRequest;Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ConnectThread;)V

    .line 536
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;->mClientNetworkRequests:Ljava/util/Map;

    invoke-interface {p0, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :catch_dc
    move-exception v0

    .line 528
    invoke-static {}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Failed to createInsecureL2capChannel"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 529
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;->this$0:Landroid/net/connectivity/com/android/server/L2capNetworkProvider;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$fgetmProvider(Landroid/net/connectivity/com/android/server/L2capNetworkProvider;)Landroid/net/NetworkProvider;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/net/NetworkProvider;->declareNetworkRequestUnfulfillable(Landroid/net/NetworkRequest;)V

    return-void
.end method

.method public onNetworkUnneeded(Landroid/net/NetworkRequest;)V
    .registers 4

    .line 542
    invoke-virtual {p1}, Landroid/net/NetworkRequest;->getNetworkSpecifier()Landroid/net/NetworkSpecifier;

    move-result-object v0

    check-cast v0, Landroid/net/L2capNetworkSpecifier;

    .line 545
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;->mClientNetworkRequests:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ClientRequestInfo;

    if-nez v0, :cond_11

    goto :goto_1e

    .line 548
    :cond_11
    iget-object v1, v0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ClientRequestInfo;->requests:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 549
    iget-object p1, v0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ClientRequestInfo;->requests:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_1f

    :goto_1e
    return-void

    .line 552
    :cond_1f
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;->releaseClientNetworkRequest(Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ClientRequestInfo;)V

    return-void
.end method
