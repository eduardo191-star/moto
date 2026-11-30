.class public final synthetic Landroid/net/wifi/WifiManager$LocalOnlyDisconnectionStatusListenerProxy$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic blacklist f$0:Landroid/net/wifi/WifiManager$LocalOnlyDisconnectionStatusListenerProxy;

.field public final synthetic blacklist f$1:Landroid/net/wifi/WifiNetworkSpecifier;

.field public final synthetic blacklist f$2:Z

.field public final synthetic blacklist f$3:I


# direct methods
.method public synthetic constructor blacklist <init>(Landroid/net/wifi/WifiManager$LocalOnlyDisconnectionStatusListenerProxy;Landroid/net/wifi/WifiNetworkSpecifier;ZI)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/wifi/WifiManager$LocalOnlyDisconnectionStatusListenerProxy$$ExternalSyntheticLambda0;->f$0:Landroid/net/wifi/WifiManager$LocalOnlyDisconnectionStatusListenerProxy;

    iput-object p2, p0, Landroid/net/wifi/WifiManager$LocalOnlyDisconnectionStatusListenerProxy$$ExternalSyntheticLambda0;->f$1:Landroid/net/wifi/WifiNetworkSpecifier;

    iput-boolean p3, p0, Landroid/net/wifi/WifiManager$LocalOnlyDisconnectionStatusListenerProxy$$ExternalSyntheticLambda0;->f$2:Z

    iput p4, p0, Landroid/net/wifi/WifiManager$LocalOnlyDisconnectionStatusListenerProxy$$ExternalSyntheticLambda0;->f$3:I

    return-void
.end method


# virtual methods
.method public final whitelist test-api run()V
    .registers 5

    .line 0
    iget-object v0, p0, Landroid/net/wifi/WifiManager$LocalOnlyDisconnectionStatusListenerProxy$$ExternalSyntheticLambda0;->f$0:Landroid/net/wifi/WifiManager$LocalOnlyDisconnectionStatusListenerProxy;

    iget-object v1, p0, Landroid/net/wifi/WifiManager$LocalOnlyDisconnectionStatusListenerProxy$$ExternalSyntheticLambda0;->f$1:Landroid/net/wifi/WifiNetworkSpecifier;

    iget-boolean v2, p0, Landroid/net/wifi/WifiManager$LocalOnlyDisconnectionStatusListenerProxy$$ExternalSyntheticLambda0;->f$2:Z

    iget v3, p0, Landroid/net/wifi/WifiManager$LocalOnlyDisconnectionStatusListenerProxy$$ExternalSyntheticLambda0;->f$3:I

    invoke-static {v0, v1, v2, v3}, Landroid/net/wifi/WifiManager$LocalOnlyDisconnectionStatusListenerProxy;->$r8$lambda$R6lnTxQVWU8s7SNJ-Ikfi8mqpYg(Landroid/net/wifi/WifiManager$LocalOnlyDisconnectionStatusListenerProxy;Landroid/net/wifi/WifiNetworkSpecifier;ZI)V

    return-void
.end method
