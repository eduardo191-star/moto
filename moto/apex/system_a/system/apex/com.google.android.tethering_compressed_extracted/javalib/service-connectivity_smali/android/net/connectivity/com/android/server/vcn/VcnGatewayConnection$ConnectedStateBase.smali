.class abstract Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;
.super Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ActiveBaseState;
.source "VcnGatewayConnection.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x402
    name = "ConnectedStateBase"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;


# direct methods
.method public static synthetic $r8$lambda$nEtMUr1_vZoO711YA5E9ZI2w8fs(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->lambda$buildNetworkAgent$0(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;)V

    return-void
.end method

.method public static synthetic $r8$lambda$qbyKxGnE0ObJZn5Mlj4-hvvmYls(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;Ljava/lang/Integer;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->lambda$buildNetworkAgent$1(Ljava/lang/Integer;)V

    return-void
.end method

.method private constructor <init>(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)V
    .registers 3

    .line 1838
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ActiveBaseState;-><init>(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection-IA;)V

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;-><init>(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)V

    return-void
.end method

.method private synthetic lambda$buildNetworkAgent$0(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;)V
    .registers 4

    .line 1900
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmNetworkAgent(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;

    move-result-object v0

    .line 1905
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    if-eq v0, p1, :cond_10

    .line 1901
    const-string p0, "unwanted() called on stale NetworkAgent"

    invoke-static {v1, p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$mlogDbg(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Ljava/lang/String;)V

    return-void

    .line 1905
    :cond_10
    const-string p1, "NetworkAgent was unwanted"

    invoke-static {v1, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$mlogInfo(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Ljava/lang/String;)V

    .line 1908
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->teardownAsynchronously()V

    return-void
.end method

.method private synthetic lambda$buildNetworkAgent$1(Ljava/lang/Integer;)V
    .registers 5

    .line 1911
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmIsQuitting(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/vcn/util/OneWayBoolean;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/vcn/util/OneWayBoolean;->getValue()Z

    move-result v0

    if-eqz v0, :cond_d

    return-void

    .line 1916
    :cond_d
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x2

    if-eq v0, v1, :cond_7d

    .line 1931
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    if-eq v0, v2, :cond_30

    .line 1950
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Unknown validation status "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "; ignoring"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$mlogWtf(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Ljava/lang/String;)V

    return-void

    .line 1931
    :cond_30
    invoke-static {v1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmUnderlying(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    move-result-object p1

    if-eqz p1, :cond_48

    .line 1932
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmConnectivityManager(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/ConnectivityManager;

    move-result-object p1

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmUnderlying(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    move-result-object v0

    iget-object v0, v0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;->network:Landroid/net/Network;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/net/ConnectivityManager;->reportNetworkConnectivity(Landroid/net/Network;Z)V

    .line 1939
    :cond_48
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->setSafeModeAlarm()V

    .line 1940
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmNetworkAgent(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;

    move-result-object p1

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmVcnMetrics(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/metrics/VcnMetrics;

    move-result-object v0

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmId(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)I

    move-result v1

    const/4 v2, 0x3

    invoke-virtual {p1, v0, v1, v2}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;->logAndUpdateValidationStatus(Landroid/net/connectivity/com/android/server/vcn/metrics/VcnMetrics;II)V

    .line 1946
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmVcnMetrics(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/metrics/VcnMetrics;

    move-result-object p1

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmId(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)I

    move-result v0

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmNetworkAgent(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;

    move-result-object p0

    .line 1947
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;->getIdentityHashCode()I

    move-result p0

    .line 1946
    invoke-virtual {p1, v0, p0}, Landroid/net/connectivity/com/android/server/vcn/metrics/VcnMetrics;->logVcnNetworkNotValidated(II)V

    return-void

    .line 1918
    :cond_7d
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->clearFailedAttemptCounterAndSafeModeAlarm()V

    .line 1919
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmNetworkAgent(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;

    move-result-object p1

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmVcnMetrics(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/metrics/VcnMetrics;

    move-result-object v0

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmId(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)I

    move-result v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;->logAndUpdateValidationStatus(Landroid/net/connectivity/com/android/server/vcn/metrics/VcnMetrics;II)V

    .line 1925
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmVcnMetrics(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/metrics/VcnMetrics;

    move-result-object p1

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmId(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)I

    move-result v0

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmNetworkAgent(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;

    move-result-object p0

    .line 1926
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;->getIdentityHashCode()I

    move-result p0

    .line 1925
    invoke-virtual {p1, v0, p0}, Landroid/net/connectivity/com/android/server/vcn/metrics/VcnMetrics;->logVcnNetworkValidated(II)V

    return-void
.end method


# virtual methods
.method protected applyTransform(ILandroid/net/IpSecManager$IpSecTunnelInterface;Landroid/net/Network;Landroid/net/IpSecTransform;I)V
    .registers 9

    if-eqz p5, :cond_18

    const/4 v0, 0x1

    if-eq p5, v0, :cond_18

    .line 1989
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Applying transform for unexpected direction: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$mlogWtf(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Ljava/lang/String;)V

    .line 1993
    :cond_18
    :try_start_18
    invoke-virtual {p2, p3}, Landroid/net/IpSecManager$IpSecTunnelInterface;->setUnderlyingNetwork(Landroid/net/Network;)V

    .line 1996
    iget-object p3, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p3}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmIpSecManager(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/IpSecManager;

    move-result-object p3

    invoke-virtual {p3, p2, p5, p4}, Landroid/net/IpSecManager;->applyTunnelModeTransform(Landroid/net/IpSecManager$IpSecTunnelInterface;ILandroid/net/IpSecTransform;)V

    if-nez p5, :cond_38

    .line 1999
    iget-object p3, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p3}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmUnderlyingNetworkController(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;

    move-result-object p3

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmUnderlying(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    move-result-object v0

    invoke-virtual {p3, v0, p4}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->updateInboundTransform(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;Landroid/net/IpSecTransform;)V

    goto :goto_38

    :catch_36
    move-exception p2

    goto :goto_59

    .line 2004
    :cond_38
    :goto_38
    iget-object p3, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p3}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmConnectionConfig(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/vcn/VcnGatewayConnectionConfig;

    move-result-object p3

    invoke-virtual {p3}, Landroid/net/vcn/VcnGatewayConnectionConfig;->getAllExposedCapabilities()Ljava/util/Set;

    move-result-object p3

    if-nez p5, :cond_58

    const/4 p5, 0x2

    .line 2006
    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p3, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_58

    .line 2007
    iget-object p3, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p3}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmIpSecManager(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/IpSecManager;

    move-result-object p3

    invoke-virtual {p3, p2, p5, p4}, Landroid/net/IpSecManager;->applyTunnelModeTransform(Landroid/net/IpSecManager$IpSecTunnelInterface;ILandroid/net/IpSecTransform;)V
    :try_end_58
    .catch Ljava/io/IOException; {:try_start_18 .. :try_end_58} :catch_36
    .catch Ljava/lang/IllegalArgumentException; {:try_start_18 .. :try_end_58} :catch_36

    :cond_58
    return-void

    .line 2011
    :goto_59
    iget-object p3, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    new-instance p4, Ljava/lang/StringBuilder;

    const-string p5, "Transform application failed for network "

    invoke-direct {p4, p5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {p3, p4, p2}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$mlogInfo(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2012
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p0, p1, p2}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$msessionLost(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;ILjava/lang/Exception;)V

    return-void
.end method

.method protected buildNetworkAgent(Landroid/net/IpSecManager$IpSecTunnelInterface;Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionConfiguration;Landroid/net/ipsec/ike/IkeSessionConnectionInfo;)Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;
    .registers 17

    .line 1865
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmConnectionConfig(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/vcn/VcnGatewayConnectionConfig;

    move-result-object v0

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmUnderlying(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    move-result-object v1

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmIsMobileDataEnabled(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Z

    move-result v2

    .line 1866
    invoke-static {v0, v1, v2}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->buildNetworkCapabilities(Landroid/net/vcn/VcnGatewayConnectionConfig;Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;Z)Landroid/net/NetworkCapabilities;

    move-result-object v6

    .line 1867
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmConnectionConfig(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/vcn/VcnGatewayConnectionConfig;

    move-result-object v1

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmUnderlying(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    move-result-object v4

    move-object v2, p1

    move-object v3, p2

    move-object/from16 v5, p3

    .line 1868
    invoke-virtual/range {v0 .. v5}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->buildConnectedLinkProperties(Landroid/net/vcn/VcnGatewayConnectionConfig;Landroid/net/IpSecManager$IpSecTunnelInterface;Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionConfiguration;Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;Landroid/net/ipsec/ike/IkeSessionConnectionInfo;)Landroid/net/LinkProperties;

    move-result-object v7

    .line 1874
    new-instance p1, Landroid/net/NetworkAgentConfig$Builder;

    invoke-direct {p1}, Landroid/net/NetworkAgentConfig$Builder;-><init>()V

    const/4 v0, 0x0

    .line 1876
    invoke-virtual {p1, v0}, Landroid/net/NetworkAgentConfig$Builder;->setLegacyType(I)Landroid/net/NetworkAgentConfig$Builder;

    move-result-object p1

    const-string v1, "MOBILE"

    .line 1877
    invoke-virtual {p1, v1}, Landroid/net/NetworkAgentConfig$Builder;->setLegacyTypeName(Ljava/lang/String;)Landroid/net/NetworkAgentConfig$Builder;

    move-result-object p1

    .line 1878
    invoke-virtual {p1, v0}, Landroid/net/NetworkAgentConfig$Builder;->setLegacySubType(I)Landroid/net/NetworkAgentConfig$Builder;

    move-result-object p1

    const-string v0, "UNKNOWN"

    .line 1879
    invoke-virtual {p1, v0}, Landroid/net/NetworkAgentConfig$Builder;->setLegacySubTypeName(Ljava/lang/String;)Landroid/net/NetworkAgentConfig$Builder;

    move-result-object p1

    const-string v0, "VCN"

    .line 1880
    invoke-virtual {p1, v0}, Landroid/net/NetworkAgentConfig$Builder;->setLegacyExtraInfo(Ljava/lang/String;)Landroid/net/NetworkAgentConfig$Builder;

    move-result-object p1

    .line 1881
    invoke-virtual {p1}, Landroid/net/NetworkAgentConfig$Builder;->build()Landroid/net/NetworkAgentConfig;

    move-result-object v9

    .line 1883
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmDeps(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$Dependencies;

    move-result-object v3

    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmVcnContext(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/VcnContext;

    move-result-object v4

    invoke-static {}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v5

    .line 1889
    invoke-static {}, Landroid/net/connectivity/com/android/server/vcn/Vcn;->getNetworkScore()Landroid/net/NetworkScore;

    move-result-object v8

    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmVcnContext(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/VcnContext;

    move-result-object p1

    .line 1891
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->getVcnNetworkProvider()Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;

    move-result-object v10

    new-instance v11, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase$$ExternalSyntheticLambda0;

    invoke-direct {v11, p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;)V

    new-instance v12, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase$$ExternalSyntheticLambda1;

    invoke-direct {v12, p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase$$ExternalSyntheticLambda1;-><init>(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;)V

    .line 1884
    invoke-virtual/range {v3 .. v12}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$Dependencies;->newNetworkAgent(Landroid/net/connectivity/com/android/server/vcn/VcnContext;Ljava/lang/String;Landroid/net/NetworkCapabilities;Landroid/net/LinkProperties;Landroid/net/NetworkScore;Landroid/net/NetworkAgentConfig;Landroid/net/NetworkProvider;Ljava/util/function/Consumer;Ljava/util/function/Consumer;)Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;

    move-result-object p1

    .line 1958
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;->register()V

    .line 1959
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;->markConnected()V

    .line 1960
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmVcnMetrics(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/metrics/VcnMetrics;

    move-result-object v0

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmId(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)I

    move-result v1

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;->getIdentityHashCode()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/net/connectivity/com/android/server/vcn/metrics/VcnMetrics;->logVcnNetworkConnected(II)V

    .line 1962
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmVcnMetrics(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/metrics/VcnMetrics;

    move-result-object v0

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmId(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)I

    move-result p0

    const/4 v1, 0x1

    invoke-virtual {p1, v0, p0, v1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;->logAndUpdateValidationStatus(Landroid/net/connectivity/com/android/server/vcn/metrics/VcnMetrics;II)V

    return-object p1
.end method

.method protected clearFailedAttemptCounterAndSafeModeAlarm()V
    .registers 4

    .line 1969
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmVcnContext(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/VcnContext;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->ensureRunningOnLooperThread()V

    .line 1972
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fputmFailedAttempts(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;I)V

    .line 1973
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$mcancelSafeModeAlarm(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)V

    .line 1975
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmIsInSafeMode(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 1976
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmVcnMetrics(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/metrics/VcnMetrics;

    move-result-object v0

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmId(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/net/connectivity/com/android/server/vcn/metrics/VcnMetrics;->logExitSafeMode(I)V

    .line 1978
    :cond_2b
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fputmIsInSafeMode(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Z)V

    .line 1979
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmGatewayStatusCallback(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnGatewayStatusCallback;

    move-result-object p0

    invoke-interface {p0}, Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnGatewayStatusCallback;->onSafeModeStatusChanged()V

    return-void
.end method

.method protected setupInterface(ILandroid/net/IpSecManager$IpSecTunnelInterface;Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionConfiguration;Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionConfiguration;)V
    .registers 7

    .line 2022
    :try_start_0
    new-instance v0, Landroid/util/ArraySet;

    .line 2023
    invoke-virtual {p3}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionConfiguration;->getInternalAddresses()Ljava/util/List;

    move-result-object p3

    invoke-direct {v0, p3}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    .line 2024
    new-instance p3, Landroid/util/ArraySet;

    invoke-direct {p3}, Landroid/util/ArraySet;-><init>()V

    if-eqz p4, :cond_1a

    .line 2026
    invoke-virtual {p4}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionConfiguration;->getInternalAddresses()Ljava/util/List;

    move-result-object p4

    invoke-interface {p3, p4}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    goto :goto_1a

    :catch_18
    move-exception p2

    goto :goto_69

    .line 2029
    :cond_1a
    :goto_1a
    new-instance p4, Landroid/util/ArraySet;

    invoke-direct {p4}, Landroid/util/ArraySet;-><init>()V

    .line 2030
    invoke-interface {p4, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 2031
    invoke-interface {p4, p3}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z

    .line 2033
    new-instance v1, Landroid/util/ArraySet;

    invoke-direct {v1}, Landroid/util/ArraySet;-><init>()V

    .line 2034
    invoke-interface {v1, p3}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 2035
    invoke-interface {v1, v0}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z

    .line 2037
    invoke-interface {p4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_34
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result p4

    if-eqz p4, :cond_4c

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Landroid/net/LinkAddress;

    .line 2038
    invoke-virtual {p4}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v0

    invoke-virtual {p4}, Landroid/net/LinkAddress;->getPrefixLength()I

    move-result p4

    invoke-virtual {p2, v0, p4}, Landroid/net/IpSecManager$IpSecTunnelInterface;->addAddress(Ljava/net/InetAddress;I)V

    goto :goto_34

    .line 2041
    :cond_4c
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_50
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result p4

    if-eqz p4, :cond_68

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Landroid/net/LinkAddress;

    .line 2042
    invoke-virtual {p4}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v0

    invoke-virtual {p4}, Landroid/net/LinkAddress;->getPrefixLength()I

    move-result p4

    invoke-virtual {p2, v0, p4}, Landroid/net/IpSecManager$IpSecTunnelInterface;->removeAddress(Ljava/net/InetAddress;I)V
    :try_end_67
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_67} :catch_18

    goto :goto_50

    :cond_68
    return-void

    .line 2045
    :goto_69
    iget-object p3, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    new-instance p4, Ljava/lang/StringBuilder;

    const-string v0, "Adding address to tunnel failed for token "

    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {p3, p4, p2}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$mlogInfo(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2046
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p0, p1, p2}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$msessionLost(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;ILjava/lang/Exception;)V

    return-void
.end method

.method protected updateNetworkAgent(Landroid/net/IpSecManager$IpSecTunnelInterface;Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionConfiguration;Landroid/net/ipsec/ike/IkeSessionConnectionInfo;)V
    .registers 12

    .line 1844
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmConnectionConfig(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/vcn/VcnGatewayConnectionConfig;

    move-result-object v0

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmUnderlying(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    move-result-object v1

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmIsMobileDataEnabled(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Z

    move-result v2

    .line 1845
    invoke-static {v0, v1, v2}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->buildNetworkCapabilities(Landroid/net/vcn/VcnGatewayConnectionConfig;Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;Z)Landroid/net/NetworkCapabilities;

    move-result-object v0

    .line 1846
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmConnectionConfig(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/vcn/VcnGatewayConnectionConfig;

    move-result-object v2

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v3}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmUnderlying(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    move-result-object v5

    move-object v3, p1

    move-object v4, p3

    move-object v6, p4

    .line 1847
    invoke-virtual/range {v1 .. v6}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->buildConnectedLinkProperties(Landroid/net/vcn/VcnGatewayConnectionConfig;Landroid/net/IpSecManager$IpSecTunnelInterface;Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionConfiguration;Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;Landroid/net/ipsec/ike/IkeSessionConnectionInfo;)Landroid/net/LinkProperties;

    move-result-object p1

    .line 1854
    invoke-virtual {p2, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;->sendNetworkCapabilities(Landroid/net/NetworkCapabilities;)V

    .line 1855
    invoke-virtual {p2, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;->sendLinkProperties(Landroid/net/LinkProperties;)V

    .line 1858
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmUnderlying(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    move-result-object p1

    if-nez p1, :cond_39

    const/4 p0, 0x0

    goto :goto_45

    :cond_39
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmUnderlying(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    move-result-object p0

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;->network:Landroid/net/Network;

    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    .line 1857
    :goto_45
    invoke-virtual {p2, p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;->setUnderlyingNetworks(Ljava/util/List;)V

    return-void
.end method
