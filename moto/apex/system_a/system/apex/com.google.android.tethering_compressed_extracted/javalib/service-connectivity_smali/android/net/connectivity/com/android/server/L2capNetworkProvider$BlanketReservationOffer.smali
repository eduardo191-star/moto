.class Landroid/net/connectivity/com/android/server/L2capNetworkProvider$BlanketReservationOffer;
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
    name = "BlanketReservationOffer"
.end annotation


# static fields
.field public static final CAPABILITIES:Landroid/net/NetworkCapabilities;

.field public static final SCORE:Landroid/net/NetworkScore;


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/L2capNetworkProvider;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 112
    new-instance v0, Landroid/net/NetworkScore$Builder;

    invoke-direct {v0}, Landroid/net/NetworkScore$Builder;-><init>()V

    invoke-virtual {v0}, Landroid/net/NetworkScore$Builder;->build()Landroid/net/NetworkScore;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$BlanketReservationOffer;->SCORE:Landroid/net/NetworkScore;

    .line 118
    new-instance v0, Landroid/net/L2capNetworkSpecifier$Builder;

    invoke-direct {v0}, Landroid/net/L2capNetworkSpecifier$Builder;-><init>()V

    const/4 v1, 0x2

    .line 119
    invoke-virtual {v0, v1}, Landroid/net/L2capNetworkSpecifier$Builder;->setRole(I)Landroid/net/L2capNetworkSpecifier$Builder;

    move-result-object v0

    .line 120
    invoke-virtual {v0}, Landroid/net/L2capNetworkSpecifier$Builder;->build()Landroid/net/L2capNetworkSpecifier;

    move-result-object v0

    .line 121
    new-instance v1, Landroid/net/NetworkCapabilities$Builder;

    invoke-static {}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$sfgetCOMMON_CAPABILITIES()Landroid/net/NetworkCapabilities;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/net/NetworkCapabilities$Builder;-><init>(Landroid/net/NetworkCapabilities;)V

    .line 122
    invoke-virtual {v1, v0}, Landroid/net/NetworkCapabilities$Builder;->setNetworkSpecifier(Landroid/net/NetworkSpecifier;)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    .line 123
    invoke-virtual {v0}, Landroid/net/NetworkCapabilities$Builder;->build()Landroid/net/NetworkCapabilities;

    move-result-object v0

    const/4 v1, -0x1

    .line 125
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities;->setReservationId(I)V

    .line 126
    sput-object v0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$BlanketReservationOffer;->CAPABILITIES:Landroid/net/NetworkCapabilities;

    return-void
.end method

.method private constructor <init>(Landroid/net/connectivity/com/android/server/L2capNetworkProvider;)V
    .registers 2

    .line 111
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$BlanketReservationOffer;->this$0:Landroid/net/connectivity/com/android/server/L2capNetworkProvider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/server/L2capNetworkProvider;Landroid/net/connectivity/com/android/server/L2capNetworkProvider-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$BlanketReservationOffer;-><init>(Landroid/net/connectivity/com/android/server/L2capNetworkProvider;)V

    return-void
.end method

.method private createReservedServerOffer(Landroid/net/NetworkRequest;)Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;
    .registers 6

    .line 156
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$BlanketReservationOffer;->this$0:Landroid/net/connectivity/com/android/server/L2capNetworkProvider;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$fgetmBluetoothManager(Landroid/net/connectivity/com/android/server/L2capNetworkProvider;)Landroid/bluetooth/BluetoothManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothManager;->getAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_17

    .line 158
    invoke-static {}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Failed to get BluetoothAdapter"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 163
    :cond_17
    :try_start_17
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->listenUsingInsecureL2capChannel()Landroid/bluetooth/BluetoothServerSocket;

    move-result-object v0
    :try_end_1b
    .catch Ljava/io/IOException; {:try_start_17 .. :try_end_1b} :catch_61

    .line 172
    iget-object p1, p1, Landroid/net/NetworkRequest;->networkCapabilities:Landroid/net/NetworkCapabilities;

    .line 174
    invoke-virtual {p1}, Landroid/net/NetworkCapabilities;->getNetworkSpecifier()Landroid/net/NetworkSpecifier;

    move-result-object v1

    check-cast v1, Landroid/net/L2capNetworkSpecifier;

    .line 176
    new-instance v2, Landroid/net/L2capNetworkSpecifier$Builder;

    invoke-direct {v2}, Landroid/net/L2capNetworkSpecifier$Builder;-><init>()V

    const/4 v3, 0x2

    .line 177
    invoke-virtual {v2, v3}, Landroid/net/L2capNetworkSpecifier$Builder;->setRole(I)Landroid/net/L2capNetworkSpecifier$Builder;

    move-result-object v2

    .line 178
    invoke-virtual {v1}, Landroid/net/L2capNetworkSpecifier;->getHeaderCompression()I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/net/L2capNetworkSpecifier$Builder;->setHeaderCompression(I)Landroid/net/L2capNetworkSpecifier$Builder;

    move-result-object v1

    .line 179
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothServerSocket;->getPsm()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/net/L2capNetworkSpecifier$Builder;->setPsm(I)Landroid/net/L2capNetworkSpecifier$Builder;

    move-result-object v1

    .line 180
    invoke-virtual {v1}, Landroid/net/L2capNetworkSpecifier$Builder;->build()Landroid/net/L2capNetworkSpecifier;

    move-result-object v1

    .line 181
    new-instance v2, Landroid/net/NetworkCapabilities$Builder;

    invoke-static {}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$sfgetCOMMON_CAPABILITIES()Landroid/net/NetworkCapabilities;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/net/NetworkCapabilities$Builder;-><init>(Landroid/net/NetworkCapabilities;)V

    .line 183
    invoke-virtual {v2, v1}, Landroid/net/NetworkCapabilities$Builder;->setNetworkSpecifier(Landroid/net/NetworkSpecifier;)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v1

    .line 184
    invoke-virtual {v1}, Landroid/net/NetworkCapabilities$Builder;->build()Landroid/net/NetworkCapabilities;

    move-result-object v1

    .line 185
    invoke-virtual {p1}, Landroid/net/NetworkCapabilities;->getReservationId()I

    move-result p1

    invoke-virtual {v1, p1}, Landroid/net/NetworkCapabilities;->setReservationId(I)V

    .line 186
    new-instance p1, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$BlanketReservationOffer;->this$0:Landroid/net/connectivity/com/android/server/L2capNetworkProvider;

    invoke-direct {p1, p0, v1, v0}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;-><init>(Landroid/net/connectivity/com/android/server/L2capNetworkProvider;Landroid/net/NetworkCapabilities;Landroid/bluetooth/BluetoothServerSocket;)V

    return-object p1

    .line 165
    :catch_61
    invoke-static {}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Failed to open BluetoothServerSocket"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1
.end method

.method private getReservedOfferForRequest(Landroid/net/NetworkRequest;)Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;
    .registers 4

    .line 191
    iget-object p1, p1, Landroid/net/NetworkRequest;->networkCapabilities:Landroid/net/NetworkCapabilities;

    invoke-virtual {p1}, Landroid/net/NetworkCapabilities;->getReservationId()I

    move-result p1

    .line 192
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$BlanketReservationOffer;->this$0:Landroid/net/connectivity/com/android/server/L2capNetworkProvider;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$fgetmReservedServerOffers(Landroid/net/connectivity/com/android/server/L2capNetworkProvider;)Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_10
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_28

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;

    .line 195
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;->getReservedCapabilities()Landroid/net/NetworkCapabilities;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/NetworkCapabilities;->getReservationId()I

    move-result v1

    if-eq v1, p1, :cond_27

    goto :goto_10

    :cond_27
    return-object v0

    :cond_28
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public onNetworkNeeded(Landroid/net/NetworkRequest;)V
    .registers 7

    .line 134
    invoke-virtual {p1}, Landroid/net/NetworkRequest;->getNetworkSpecifier()Landroid/net/NetworkSpecifier;

    move-result-object v0

    check-cast v0, Landroid/net/L2capNetworkSpecifier;

    if-nez v0, :cond_9

    return-void

    .line 136
    :cond_9
    invoke-virtual {v0}, Landroid/net/L2capNetworkSpecifier;->isValidServerReservationSpecifier()Z

    move-result v0

    if-nez v0, :cond_25

    .line 137
    invoke-static {}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Ignoring invalid reservation request: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 141
    :cond_25
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$BlanketReservationOffer;->createReservedServerOffer(Landroid/net/NetworkRequest;)Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;

    move-result-object v0

    if-nez v0, :cond_3e

    .line 144
    invoke-static {}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Failed to create L2cap server offer"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 145
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$BlanketReservationOffer;->this$0:Landroid/net/connectivity/com/android/server/L2capNetworkProvider;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$fgetmProvider(Landroid/net/connectivity/com/android/server/L2capNetworkProvider;)Landroid/net/NetworkProvider;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/net/NetworkProvider;->declareNetworkRequestUnfulfillable(Landroid/net/NetworkRequest;)V

    return-void

    .line 149
    :cond_3e
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;->getReservedCapabilities()Landroid/net/NetworkCapabilities;

    move-result-object p1

    .line 150
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$BlanketReservationOffer;->this$0:Landroid/net/connectivity/com/android/server/L2capNetworkProvider;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$fgetmProvider(Landroid/net/connectivity/com/android/server/L2capNetworkProvider;)Landroid/net/NetworkProvider;

    move-result-object v1

    sget-object v2, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$BlanketReservationOffer;->SCORE:Landroid/net/NetworkScore;

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$BlanketReservationOffer;->this$0:Landroid/net/connectivity/com/android/server/L2capNetworkProvider;

    invoke-static {v3}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/L2capNetworkProvider;)Landroid/os/Handler;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$$ExternalSyntheticLambda1;

    invoke-direct {v4, v3}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$$ExternalSyntheticLambda1;-><init>(Landroid/os/Handler;)V

    invoke-virtual {v1, v2, p1, v4, v0}, Landroid/net/NetworkProvider;->registerNetworkOffer(Landroid/net/NetworkScore;Landroid/net/NetworkCapabilities;Ljava/util/concurrent/Executor;Landroid/net/NetworkProvider$NetworkOfferCallback;)V

    .line 151
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$BlanketReservationOffer;->this$0:Landroid/net/connectivity/com/android/server/L2capNetworkProvider;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$fgetmReservedServerOffers(Landroid/net/connectivity/com/android/server/L2capNetworkProvider;)Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public onNetworkUnneeded(Landroid/net/NetworkRequest;)V
    .registers 2

    .line 203
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$BlanketReservationOffer;->getReservedOfferForRequest(Landroid/net/NetworkRequest;)Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;

    move-result-object p1

    if-nez p1, :cond_7

    return-void

    .line 208
    :cond_7
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$BlanketReservationOffer;->this$0:Landroid/net/connectivity/com/android/server/L2capNetworkProvider;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;->-$$Nest$mdestroyAndUnregisterReservedOffer(Landroid/net/connectivity/com/android/server/L2capNetworkProvider;Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer;)V

    return-void
.end method
