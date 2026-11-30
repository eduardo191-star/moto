.class Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ClientRequestInfo;
.super Ljava/lang/Object;
.source "L2capNetworkProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ClientRequestInfo"
.end annotation


# instance fields
.field public final connectThread:Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ConnectThread;

.field public network:Landroid/net/connectivity/com/android/server/net/L2capNetwork;

.field public final requests:Ljava/util/List;

.field public final specifier:Landroid/net/L2capNetworkSpecifier;


# direct methods
.method public constructor <init>(Landroid/net/NetworkRequest;Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ConnectThread;)V
    .registers 5

    .line 402
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 396
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ClientRequestInfo;->requests:Ljava/util/List;

    .line 403
    invoke-virtual {p1}, Landroid/net/NetworkRequest;->getNetworkSpecifier()Landroid/net/NetworkSpecifier;

    move-result-object v1

    check-cast v1, Landroid/net/L2capNetworkSpecifier;

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ClientRequestInfo;->specifier:Landroid/net/L2capNetworkSpecifier;

    .line 404
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 405
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ClientRequestInfo;->connectThread:Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$ConnectThread;

    return-void
.end method
