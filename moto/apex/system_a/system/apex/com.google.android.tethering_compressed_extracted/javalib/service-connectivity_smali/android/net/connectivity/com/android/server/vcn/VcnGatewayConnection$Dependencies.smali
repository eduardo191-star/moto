.class public Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$Dependencies;
.super Ljava/lang/Object;
.source "VcnGatewayConnection.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Dependencies"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 2845
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getElapsedRealTime()J
    .registers 3

    .line 2929
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    return-wide v0
.end method

.method public getParallelTunnelCount(Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;Landroid/os/ParcelUuid;)I
    .registers 3

    .line 2946
    invoke-virtual {p1, p2}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;->getCarrierConfigForSubGrp(Landroid/os/ParcelUuid;)Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;

    move-result-object p0

    const/4 p1, 0x1

    if-eqz p0, :cond_e

    .line 2950
    const-string p2, "android.net.vcn.key_tunnel_aggregation_sa_count_max_int"

    .line 2951
    invoke-virtual {p0, p2, p1}, Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;->getInt(Ljava/lang/String;I)I

    move-result p0

    goto :goto_f

    :cond_e
    move p0, p1

    .line 2957
    :goto_f
    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public getUnderlyingIfaceMtu(Ljava/lang/String;)I
    .registers 4

    const/4 p0, 0x0

    .line 2935
    :try_start_1
    invoke-static {p1}, Ljava/net/NetworkInterface;->getByName(Ljava/lang/String;)Ljava/net/NetworkInterface;

    move-result-object p1

    if-nez p1, :cond_8

    return p0

    .line 2936
    :cond_8
    invoke-virtual {p1}, Ljava/net/NetworkInterface;->getMTU()I

    move-result p0
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_c} :catch_d

    return p0

    :catch_d
    move-exception p1

    .line 2938
    invoke-static {}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Could not get MTU of underlying network"

    invoke-static {v0, v1, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return p0
.end method

.method public isAirplaneModeOn(Landroid/net/connectivity/com/android/server/vcn/VcnContext;)Z
    .registers 3

    .line 2923
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string p1, "airplane_mode_on"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    if-eqz p0, :cond_13

    const/4 p0, 0x1

    return p0

    :cond_13
    return v0
.end method

.method public newIkeSession(Landroid/net/connectivity/com/android/server/vcn/VcnContext;Landroid/net/ipsec/ike/IkeSessionParams;Landroid/net/ipsec/ike/ChildSessionParams;Landroid/net/ipsec/ike/IkeSessionCallback;Landroid/net/ipsec/ike/ChildSessionCallback;)Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnIkeSession;
    .registers 6

    .line 2875
    new-instance p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnIkeSession;

    invoke-direct/range {p0 .. p5}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnIkeSession;-><init>(Landroid/net/connectivity/com/android/server/vcn/VcnContext;Landroid/net/ipsec/ike/IkeSessionParams;Landroid/net/ipsec/ike/ChildSessionParams;Landroid/net/ipsec/ike/IkeSessionCallback;Landroid/net/ipsec/ike/ChildSessionCallback;)V

    return-object p0
.end method

.method public newNetworkAgent(Landroid/net/connectivity/com/android/server/vcn/VcnContext;Ljava/lang/String;Landroid/net/NetworkCapabilities;Landroid/net/LinkProperties;Landroid/net/NetworkScore;Landroid/net/NetworkAgentConfig;Landroid/net/NetworkProvider;Ljava/util/function/Consumer;Ljava/util/function/Consumer;)Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;
    .registers 10

    .line 2909
    new-instance p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;

    invoke-direct/range {p0 .. p9}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;-><init>(Landroid/net/connectivity/com/android/server/vcn/VcnContext;Ljava/lang/String;Landroid/net/NetworkCapabilities;Landroid/net/LinkProperties;Landroid/net/NetworkScore;Landroid/net/NetworkAgentConfig;Landroid/net/NetworkProvider;Ljava/util/function/Consumer;Ljava/util/function/Consumer;)V

    return-object p0
.end method

.method public newUnderlyingNetworkController(Landroid/net/connectivity/com/android/server/vcn/VcnContext;Landroid/net/vcn/VcnGatewayConnectionConfig;ILandroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkControllerCallback;)Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;
    .registers 7

    .line 2859
    new-instance p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;

    invoke-direct/range {p0 .. p6}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;-><init>(Landroid/net/connectivity/com/android/server/vcn/VcnContext;Landroid/net/vcn/VcnGatewayConnectionConfig;ILandroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkControllerCallback;)V

    return-object p0
.end method

.method public newVcnMetrics()Landroid/net/connectivity/com/android/server/vcn/metrics/VcnMetrics;
    .registers 1

    .line 2848
    new-instance p0, Landroid/net/connectivity/com/android/server/vcn/metrics/VcnMetrics;

    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/metrics/VcnMetrics;-><init>()V

    return-object p0
.end method

.method public newWakeLock(Landroid/content/Context;ILjava/lang/String;)Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnWakeLock;
    .registers 4

    .line 2886
    new-instance p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnWakeLock;

    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnWakeLock;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    return-object p0
.end method

.method public newWakeupMessage(Landroid/net/connectivity/com/android/server/vcn/VcnContext;Landroid/os/Handler;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/net/connectivity/com/android/internal/util/WakeupMessage;
    .registers 5

    .line 2895
    new-instance p0, Landroid/net/connectivity/com/android/internal/util/WakeupMessage;

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {p0, p1, p2, p3, p4}, Landroid/net/connectivity/com/android/internal/util/WakeupMessage;-><init>(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-object p0
.end method
