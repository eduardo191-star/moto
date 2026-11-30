.class public Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$IpSecTransformWrapper;
.super Ljava/lang/Object;
.source "NetworkMetricMonitor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "IpSecTransformWrapper"
.end annotation


# instance fields
.field public final ipSecTransform:Landroid/net/IpSecTransform;


# direct methods
.method public constructor <init>(Landroid/net/IpSecTransform;)V
    .registers 2

    .line 224
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 225
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$IpSecTransformWrapper;->ipSecTransform:Landroid/net/IpSecTransform;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 3

    .line 247
    instance-of v0, p1, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$IpSecTransformWrapper;

    if-nez v0, :cond_6

    const/4 p0, 0x0

    return p0

    .line 251
    :cond_6
    check-cast p1, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$IpSecTransformWrapper;

    .line 253
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$IpSecTransformWrapper;->ipSecTransform:Landroid/net/IpSecTransform;

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$IpSecTransformWrapper;->ipSecTransform:Landroid/net/IpSecTransform;

    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public hashCode()I
    .registers 1

    .line 242
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$IpSecTransformWrapper;->ipSecTransform:Landroid/net/IpSecTransform;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public requestIpSecTransformState(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 3

    .line 232
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$IpSecTransformWrapper;->ipSecTransform:Landroid/net/IpSecTransform;

    invoke-virtual {p0, p1, p2}, Landroid/net/IpSecTransform;->requestIpSecTransformState(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    return-void
.end method
