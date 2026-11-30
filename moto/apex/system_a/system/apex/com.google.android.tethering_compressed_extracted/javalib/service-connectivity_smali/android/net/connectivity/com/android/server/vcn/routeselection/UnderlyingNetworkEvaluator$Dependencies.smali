.class public Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator$Dependencies;
.super Ljava/lang/Object;
.source "UnderlyingNetworkEvaluator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Dependencies"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 142
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public newIpSecPacketLossDetector(Landroid/net/connectivity/com/android/server/vcn/VcnContext;Landroid/net/Network;Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$NetworkMetricMonitorCallback;)Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;
    .registers 5

    .line 150
    new-instance p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;

    invoke-direct {p0, p1, p2, p3, p4}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;-><init>(Landroid/net/connectivity/com/android/server/vcn/VcnContext;Landroid/net/Network;Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$NetworkMetricMonitorCallback;)V

    return-object p0
.end method
