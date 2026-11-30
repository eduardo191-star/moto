.class public final synthetic Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/net/connectivity/com/android/server/net/L2capNetwork$ICallback;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;

.field public final synthetic f$1:Landroid/net/L2capNetworkSpecifier;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;Landroid/net/L2capNetworkSpecifier;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$$ExternalSyntheticLambda0;->f$1:Landroid/net/L2capNetworkSpecifier;

    return-void
.end method


# virtual methods
.method public final onTeardownRequested(Landroid/net/connectivity/com/android/server/net/L2capNetwork;)V
    .registers 3

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer$$ExternalSyntheticLambda0;->f$1:Landroid/net/L2capNetworkSpecifier;

    invoke-static {v0, p0, p1}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;->$r8$lambda$bdYHn_c1qkw0hyvtyQTo-6wp5X0(Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ClientOffer;Landroid/net/L2capNetworkSpecifier;Landroid/net/connectivity/com/android/server/net/L2capNetwork;)V

    return-void
.end method
