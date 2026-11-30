.class public final synthetic Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Landroid/net/IpConfiguration;

.field public final synthetic f$3:Landroid/net/NetworkCapabilities;

.field public final synthetic f$4:Landroid/net/IpConfiguration;

.field public final synthetic f$5:Landroid/net/connectivity/com/android/server/ethernet/EthernetCallback;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;Ljava/lang/String;Landroid/net/IpConfiguration;Landroid/net/NetworkCapabilities;Landroid/net/IpConfiguration;Landroid/net/connectivity/com/android/server/ethernet/EthernetCallback;)V
    .registers 7

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda10;->f$0:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda10;->f$1:Ljava/lang/String;

    iput-object p3, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda10;->f$2:Landroid/net/IpConfiguration;

    iput-object p4, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda10;->f$3:Landroid/net/NetworkCapabilities;

    iput-object p5, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda10;->f$4:Landroid/net/IpConfiguration;

    iput-object p6, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda10;->f$5:Landroid/net/connectivity/com/android/server/ethernet/EthernetCallback;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda10;->f$0:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda10;->f$1:Ljava/lang/String;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda10;->f$2:Landroid/net/IpConfiguration;

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda10;->f$3:Landroid/net/NetworkCapabilities;

    iget-object v4, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda10;->f$4:Landroid/net/IpConfiguration;

    iget-object v5, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda10;->f$5:Landroid/net/connectivity/com/android/server/ethernet/EthernetCallback;

    invoke-static/range {v0 .. v5}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->$r8$lambda$C34aF88nX5FmFrTUpsTwvpZjeIc(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;Ljava/lang/String;Landroid/net/IpConfiguration;Landroid/net/NetworkCapabilities;Landroid/net/IpConfiguration;Landroid/net/connectivity/com/android/server/ethernet/EthernetCallback;)V

    return-void
.end method
