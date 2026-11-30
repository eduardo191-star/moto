.class public Landroid/net/connectivity/com/android/server/L2capNetworkProvider;
.super Ljava/lang/Object;
.source "L2capNetworkProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;,
        Landroid/net/connectivity/com/android/server/L2capNetworkProvider$Dependencies;,
        Landroid/net/connectivity/com/android/server/L2capNetworkProvider$BlanketReservationOffer;,
        Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;
    }
.end annotation


# static fields
.field private static final COMMON_CAPABILITIES:Landroid/net/NetworkCapabilities;

.field private static final TAG:Ljava/lang/String; = "L2capNetworkProvider"

.field private static sTunIndex:I


# instance fields
.field private final mBlanketOffer:Landroid/net/connectivity/com/android/server/L2capNetworkProvider$BlanketReservationOffer;

.field private mBluetoothManager:Landroid/bluetooth/BluetoothManager;

.field private final mClientOffer:Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;

.field private final mContext:Landroid/content/Context;

.field private final mDeps:Landroid/net/connectivity/com/android/server/L2capNetworkProvider$Dependencies;

.field private final mHandler:Landroid/os/Handler;

.field private final mHandlerThread:Landroid/os/HandlerThread;

.field private final mProvider:Landroid/net/NetworkProvider;

.field private final mReservedServerOffers:Ljava/util/Set;


# direct methods
.method public static synthetic $r8$lambda$tQ_xj5g2mxNanowgNSxlj_fre1I(Landroid/net/connectivity/com/android/server/L2capNetworkProvider;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->lambda$start$0()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmBluetoothManager(Landroid/net/connectivity/com/android/server/L2capNetworkProvider;)Landroid/bluetooth/BluetoothManager;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->mBluetoothManager:Landroid/bluetooth/BluetoothManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/L2capNetworkProvider;)Landroid/os/Handler;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmProvider(Landroid/net/connectivity/com/android/server/L2capNetworkProvider;)Landroid/net/NetworkProvider;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->mProvider:Landroid/net/NetworkProvider;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmReservedServerOffers(Landroid/net/connectivity/com/android/server/L2capNetworkProvider;)Ljava/util/Set;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->mReservedServerOffers:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcreateL2capNetwork(Landroid/net/connectivity/com/android/server/L2capNetworkProvider;Landroid/bluetooth/BluetoothSocket;Landroid/net/NetworkCapabilities;Landroid/net/connectivity/com/android/server/net/L2capNetwork$ICallback;)Landroid/net/connectivity/com/android/server/net/L2capNetwork;
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->createL2capNetwork(Landroid/bluetooth/BluetoothSocket;Landroid/net/NetworkCapabilities;Landroid/net/connectivity/com/android/server/net/L2capNetwork$ICallback;)Landroid/net/connectivity/com/android/server/net/L2capNetwork;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mdestroyAndUnregisterReservedOffer(Landroid/net/connectivity/com/android/server/L2capNetworkProvider;Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->destroyAndUnregisterReservedOffer(Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetCOMMON_CAPABILITIES()Landroid/net/NetworkCapabilities;
    .registers 1

    .line 0
    sget-object v0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->COMMON_CAPABILITIES:Landroid/net/NetworkCapabilities;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smcloseBluetoothSocket(Landroid/bluetooth/BluetoothSocket;)V
    .registers 1

    .line 0
    invoke-static {p0}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->closeBluetoothSocket(Landroid/bluetooth/BluetoothSocket;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 78
    invoke-static {}, Landroid/net/NetworkCapabilities$Builder;->withoutDefaultCapabilities()Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/4 v1, 0x2

    .line 79
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addTransportType(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0x25

    .line 80
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0x14

    .line 81
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0xb

    .line 82
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0x12

    .line 83
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0x15

    .line 84
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0x1c

    .line 85
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0xf

    .line 86
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    .line 87
    invoke-virtual {v0}, Landroid/net/NetworkCapabilities$Builder;->build()Landroid/net/NetworkCapabilities;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->COMMON_CAPABILITIES:Landroid/net/NetworkCapabilities;

    const/4 v0, 0x0

    .line 102
    sput v0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->sTunIndex:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 637
    new-instance v0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$Dependencies;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$Dependencies;-><init>()V

    invoke-direct {p0, v0, p1}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;-><init>(Landroid/net/connectivity/com/android/server/L2capNetworkProvider$Dependencies;Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/net/connectivity/com/android/server/L2capNetworkProvider$Dependencies;Landroid/content/Context;)V
    .registers 5

    .line 640
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 94
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->mReservedServerOffers:Ljava/util/Set;

    .line 641
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->mDeps:Landroid/net/connectivity/com/android/server/L2capNetworkProvider$Dependencies;

    .line 642
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->mContext:Landroid/content/Context;

    .line 643
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$Dependencies;->getHandlerThread()Landroid/os/HandlerThread;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->mHandlerThread:Landroid/os/HandlerThread;

    .line 644
    new-instance v0, Landroid/os/Handler;

    invoke-virtual {p1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->mHandler:Landroid/os/Handler;

    .line 645
    new-instance v0, Landroid/net/NetworkProvider;

    invoke-virtual {p1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p1

    sget-object v1, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->TAG:Ljava/lang/String;

    invoke-direct {v0, p2, p1, v1}, Landroid/net/NetworkProvider;-><init>(Landroid/content/Context;Landroid/os/Looper;Ljava/lang/String;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->mProvider:Landroid/net/NetworkProvider;

    .line 646
    new-instance p1, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$BlanketReservationOffer;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$BlanketReservationOffer;-><init>(Landroid/net/connectivity/com/android/server/L2capNetworkProvider;Landroid/net/connectivity/com/android/server/L2capNetworkProvider-IA;)V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->mBlanketOffer:Landroid/net/connectivity/com/android/server/L2capNetworkProvider$BlanketReservationOffer;

    .line 647
    new-instance p1, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;

    invoke-direct {p1, p0, p2}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;-><init>(Landroid/net/connectivity/com/android/server/L2capNetworkProvider;Landroid/net/connectivity/com/android/server/L2capNetworkProvider-IA;)V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->mClientOffer:Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;

    return-void
.end method

.method private static closeBluetoothSocket(Landroid/bluetooth/BluetoothSocket;)V
    .registers 3

    .line 238
    :try_start_0
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothSocket;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    :catch_4
    move-exception p0

    .line 240
    sget-object v0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->TAG:Ljava/lang/String;

    const-string v1, "Failed to close BluetoothSocket"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private createL2capNetwork(Landroid/bluetooth/BluetoothSocket;Landroid/net/NetworkCapabilities;Landroid/net/connectivity/com/android/server/net/L2capNetwork$ICallback;)Landroid/net/connectivity/com/android/server/net/L2capNetwork;
    .registers 15

    .line 225
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->mHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 226
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "l2cap-tun"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v1, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->sTunIndex:I

    add-int/lit8 v2, v1, 0x1

    sput v2, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->sTunIndex:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 227
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->mDeps:Landroid/net/connectivity/com/android/server/L2capNetworkProvider$Dependencies;

    invoke-virtual {v0, v5}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$Dependencies;->createTunInterface(Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;

    move-result-object v7

    if-nez v7, :cond_27

    const/4 p0, 0x0

    return-object p0

    .line 232
    :cond_27
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->mHandler:Landroid/os/Handler;

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->mContext:Landroid/content/Context;

    iget-object v4, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->mProvider:Landroid/net/NetworkProvider;

    iget-object v9, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->mDeps:Landroid/net/connectivity/com/android/server/L2capNetworkProvider$Dependencies;

    move-object v6, p1

    move-object v8, p2

    move-object v10, p3

    invoke-static/range {v2 .. v10}, Landroid/net/connectivity/com/android/server/net/L2capNetwork;->create(Landroid/os/Handler;Landroid/content/Context;Landroid/net/NetworkProvider;Ljava/lang/String;Landroid/bluetooth/BluetoothSocket;Landroid/os/ParcelFileDescriptor;Landroid/net/NetworkCapabilities;Landroid/net/connectivity/com/android/server/L2capNetworkProvider$Dependencies;Landroid/net/connectivity/com/android/server/net/L2capNetwork$ICallback;)Landroid/net/connectivity/com/android/server/net/L2capNetwork;

    move-result-object p0

    return-object p0
.end method

.method private destroyAndUnregisterReservedOffer(Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;)V
    .registers 3

    .line 213
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->mHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 215
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->mReservedServerOffers:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e

    return-void

    .line 216
    :cond_e
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->mReservedServerOffers:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 218
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;->tearDown()V

    .line 219
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->mProvider:Landroid/net/NetworkProvider;

    invoke-virtual {p0, p1}, Landroid/net/NetworkProvider;->unregisterNetworkOffer(Landroid/net/NetworkProvider$NetworkOfferCallback;)V

    return-void
.end method

.method private synthetic lambda$start$0()V
    .registers 6

    .line 657
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 658
    const-string v1, "android.hardware.bluetooth_le"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_f

    return-void

    .line 661
    :cond_f
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->mContext:Landroid/content/Context;

    const-class v1, Landroid/bluetooth/BluetoothManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/bluetooth/BluetoothManager;

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->mBluetoothManager:Landroid/bluetooth/BluetoothManager;

    if-nez v0, :cond_25

    .line 664
    sget-object p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->TAG:Ljava/lang/String;

    const-string v0, "BluetoothManager not found"

    invoke-static {p0, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 667
    :cond_25
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->mContext:Landroid/content/Context;

    const-class v1, Landroid/net/ConnectivityManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->mProvider:Landroid/net/NetworkProvider;

    invoke-virtual {v0, v1}, Landroid/net/ConnectivityManager;->registerNetworkProvider(Landroid/net/NetworkProvider;)I

    .line 668
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->mProvider:Landroid/net/NetworkProvider;

    sget-object v1, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$BlanketReservationOffer;->SCORE:Landroid/net/NetworkScore;

    sget-object v2, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$BlanketReservationOffer;->CAPABILITIES:Landroid/net/NetworkCapabilities;

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->mHandler:Landroid/os/Handler;

    .line 669
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$$ExternalSyntheticLambda1;

    invoke-direct {v4, v3}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$$ExternalSyntheticLambda1;-><init>(Landroid/os/Handler;)V

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->mBlanketOffer:Landroid/net/connectivity/com/android/server/L2capNetworkProvider$BlanketReservationOffer;

    .line 668
    invoke-virtual {v0, v1, v2, v4, v3}, Landroid/net/NetworkProvider;->registerNetworkOffer(Landroid/net/NetworkScore;Landroid/net/NetworkCapabilities;Ljava/util/concurrent/Executor;Landroid/net/NetworkProvider$NetworkOfferCallback;)V

    .line 670
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->mProvider:Landroid/net/NetworkProvider;

    sget-object v1, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;->SCORE:Landroid/net/NetworkScore;

    sget-object v2, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;->CAPABILITIES:Landroid/net/NetworkCapabilities;

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->mHandler:Landroid/os/Handler;

    .line 671
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$$ExternalSyntheticLambda1;

    invoke-direct {v4, v3}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$$ExternalSyntheticLambda1;-><init>(Landroid/os/Handler;)V

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->mClientOffer:Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;

    .line 670
    invoke-virtual {v0, v1, v2, v4, p0}, Landroid/net/NetworkProvider;->registerNetworkOffer(Landroid/net/NetworkScore;Landroid/net/NetworkCapabilities;Ljava/util/concurrent/Executor;Landroid/net/NetworkProvider$NetworkOfferCallback;)V

    return-void
.end method


# virtual methods
.method public start()V
    .registers 3

    .line 656
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/L2capNetworkProvider;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
