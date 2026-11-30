.class Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;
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
    name = "ReservedServerOffer"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer$AcceptThread;
    }
.end annotation


# instance fields
.field private final mAcceptThread:Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer$AcceptThread;

.field private final mL2capNetworks:Ljava/util/Set;

.field private final mReservedCapabilities:Landroid/net/NetworkCapabilities;

.field final synthetic this$0:Landroid/net/connectivity/com/android/server/L2capNetworkProvider;


# direct methods
.method public static synthetic $r8$lambda$H7COHg9fezz6dJBePc24upUo1F0(Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;Landroid/net/connectivity/com/android/server/net/L2capNetwork;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;->lambda$createServerNetwork$0(Landroid/net/connectivity/com/android/server/net/L2capNetwork;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcreateServerNetwork(Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;Landroid/bluetooth/BluetoothSocket;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;->createServerNetwork(Landroid/bluetooth/BluetoothSocket;)Z

    move-result p0

    return p0
.end method

.method public constructor <init>(Landroid/net/connectivity/com/android/server/L2capNetworkProvider;Landroid/net/NetworkCapabilities;Landroid/bluetooth/BluetoothServerSocket;)V
    .registers 4

    .line 344
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;->this$0:Landroid/net/connectivity/com/android/server/L2capNetworkProvider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 251
    new-instance p1, Landroid/util/ArraySet;

    invoke-direct {p1}, Landroid/util/ArraySet;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;->mL2capNetworks:Ljava/util/Set;

    .line 345
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;->mReservedCapabilities:Landroid/net/NetworkCapabilities;

    .line 346
    new-instance p1, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer$AcceptThread;

    invoke-direct {p1, p0, p3}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer$AcceptThread;-><init>(Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;Landroid/bluetooth/BluetoothServerSocket;)V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;->mAcceptThread:Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer$AcceptThread;

    .line 347
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private createServerNetwork(Landroid/bluetooth/BluetoothSocket;)Z
    .registers 6

    .line 313
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;->this$0:Landroid/net/connectivity/com/android/server/L2capNetworkProvider;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/L2capNetworkProvider;)Landroid/os/Handler;

    move-result-object v0

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 315
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;->this$0:Landroid/net/connectivity/com/android/server/L2capNetworkProvider;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$fgetmReservedServerOffers(Landroid/net/connectivity/com/android/server/L2capNetworkProvider;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_17

    return v1

    .line 317
    :cond_17
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothSocket;->isConnected()Z

    move-result v0

    if-nez v0, :cond_27

    .line 318
    invoke-static {}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    const-string p1, "BluetoothSocket must be connected"

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 322
    :cond_27
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;->this$0:Landroid/net/connectivity/com/android/server/L2capNetworkProvider;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;->mReservedCapabilities:Landroid/net/NetworkCapabilities;

    new-instance v3, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;)V

    invoke-static {v0, p1, v2, v3}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$mcreateL2capNetwork(Landroid/net/connectivity/com/android/server/L2capNetworkProvider;Landroid/bluetooth/BluetoothSocket;Landroid/net/NetworkCapabilities;Landroid/net/connectivity/com/android/server/net/L2capNetwork$ICallback;)Landroid/net/connectivity/com/android/server/net/L2capNetwork;

    move-result-object p1

    if-nez p1, :cond_40

    .line 335
    invoke-static {}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Failed to create L2capNetwork"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 339
    :cond_40
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;->mL2capNetworks:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/4 p0, 0x1

    return p0
.end method

.method private synthetic lambda$createServerNetwork$0(Landroid/net/connectivity/com/android/server/net/L2capNetwork;)V
    .registers 3

    .line 324
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;->this$0:Landroid/net/connectivity/com/android/server/L2capNetworkProvider;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/L2capNetworkProvider;)Landroid/os/Handler;

    move-result-object v0

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 329
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;->mL2capNetworks:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_12

    return-void

    .line 331
    :cond_12
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/net/L2capNetwork;->tearDown()V

    return-void
.end method


# virtual methods
.method public getReservedCapabilities()Landroid/net/NetworkCapabilities;
    .registers 1

    .line 351
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;->mReservedCapabilities:Landroid/net/NetworkCapabilities;

    return-object p0
.end method

.method public onNetworkNeeded(Landroid/net/NetworkRequest;)V
    .registers 2

    .line 0
    return-void
.end method

.method public onNetworkUnneeded(Landroid/net/NetworkRequest;)V
    .registers 2

    .line 0
    return-void
.end method

.method public tearDown()V
    .registers 2

    .line 366
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;->this$0:Landroid/net/connectivity/com/android/server/L2capNetworkProvider;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/L2capNetworkProvider;)Landroid/os/Handler;

    move-result-object v0

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 367
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;->mAcceptThread:Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer$AcceptThread;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer$AcceptThread;->tearDown()V

    .line 368
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;->mL2capNetworks:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_14
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_24

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/net/L2capNetwork;

    .line 369
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/net/L2capNetwork;->tearDown()V

    goto :goto_14

    :cond_24
    return-void
.end method
