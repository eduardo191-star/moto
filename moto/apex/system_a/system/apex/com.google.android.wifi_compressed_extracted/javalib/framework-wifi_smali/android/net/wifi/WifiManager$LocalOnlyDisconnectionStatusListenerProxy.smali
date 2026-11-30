.class Landroid/net/wifi/WifiManager$LocalOnlyDisconnectionStatusListenerProxy;
.super Landroid/net/wifi/ILocalOnlyDisconnectionStatusListener$Stub;
.source "WifiManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/wifi/WifiManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "LocalOnlyDisconnectionStatusListenerProxy"
.end annotation


# instance fields
.field private final blacklist mExecutor:Ljava/util/concurrent/Executor;

.field private final blacklist mListener:Landroid/net/wifi/WifiManager$LocalOnlyDisconnectionStatusListener;


# direct methods
.method public static synthetic blacklist $r8$lambda$R6lnTxQVWU8s7SNJ-Ikfi8mqpYg(Landroid/net/wifi/WifiManager$LocalOnlyDisconnectionStatusListenerProxy;Landroid/net/wifi/WifiNetworkSpecifier;ZI)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Landroid/net/wifi/WifiManager$LocalOnlyDisconnectionStatusListenerProxy;->lambda$onDisconnectionStatus$0(Landroid/net/wifi/WifiNetworkSpecifier;ZI)V

    return-void
.end method

.method constructor blacklist <init>(Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$LocalOnlyDisconnectionStatusListener;)V
    .registers 3
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "listener"    # Landroid/net/wifi/WifiManager$LocalOnlyDisconnectionStatusListener;

    .line 10536
    invoke-direct {p0}, Landroid/net/wifi/ILocalOnlyDisconnectionStatusListener$Stub;-><init>()V

    .line 10537
    iput-object p1, p0, Landroid/net/wifi/WifiManager$LocalOnlyDisconnectionStatusListenerProxy;->mExecutor:Ljava/util/concurrent/Executor;

    .line 10538
    iput-object p2, p0, Landroid/net/wifi/WifiManager$LocalOnlyDisconnectionStatusListenerProxy;->mListener:Landroid/net/wifi/WifiManager$LocalOnlyDisconnectionStatusListener;

    .line 10539
    return-void
.end method

.method private synthetic blacklist lambda$onDisconnectionStatus$0(Landroid/net/wifi/WifiNetworkSpecifier;ZI)V
    .registers 5
    .param p1, "wifiNetworkSpecifier"    # Landroid/net/wifi/WifiNetworkSpecifier;
    .param p2, "isTriggeredByUser"    # Z
    .param p3, "reason"    # I

    .line 10546
    iget-object v0, p0, Landroid/net/wifi/WifiManager$LocalOnlyDisconnectionStatusListenerProxy;->mListener:Landroid/net/wifi/WifiManager$LocalOnlyDisconnectionStatusListener;

    invoke-interface {v0, p1, p2, p3}, Landroid/net/wifi/WifiManager$LocalOnlyDisconnectionStatusListener;->onDisconnectionStatus(Landroid/net/wifi/WifiNetworkSpecifier;ZI)V

    return-void
.end method


# virtual methods
.method public blacklist onDisconnectionStatus(Landroid/net/wifi/WifiNetworkSpecifier;ZI)V
    .registers 6
    .param p1, "wifiNetworkSpecifier"    # Landroid/net/wifi/WifiNetworkSpecifier;
    .param p2, "isTriggeredByUser"    # Z
    .param p3, "reason"    # I

    .line 10545
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    .line 10546
    iget-object v0, p0, Landroid/net/wifi/WifiManager$LocalOnlyDisconnectionStatusListenerProxy;->mExecutor:Ljava/util/concurrent/Executor;

    new-instance v1, Landroid/net/wifi/WifiManager$LocalOnlyDisconnectionStatusListenerProxy$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2, p3}, Landroid/net/wifi/WifiManager$LocalOnlyDisconnectionStatusListenerProxy$$ExternalSyntheticLambda0;-><init>(Landroid/net/wifi/WifiManager$LocalOnlyDisconnectionStatusListenerProxy;Landroid/net/wifi/WifiNetworkSpecifier;ZI)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 10548
    return-void
.end method
