.class Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$IpSecTransformStateReceiver;
.super Ljava/lang/Object;
.source "IpSecPacketLossDetector.java"

# interfaces
.implements Landroid/os/OutcomeReceiver;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "IpSecTransformStateReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;


# direct methods
.method private constructor <init>(Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;)V
    .registers 2

    .line 496
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$IpSecTransformStateReceiver;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$IpSecTransformStateReceiver;-><init>(Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;)V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/RuntimeException;)V
    .registers 4

    .line 511
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$IpSecTransformStateReceiver;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->getVcnContext()Landroid/net/connectivity/com/android/server/vcn/VcnContext;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->ensureRunningOnLooperThread()V

    .line 514
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$IpSecTransformStateReceiver;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "TransformStateReceiver#onError "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->logW(Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic onError(Ljava/lang/Throwable;)V
    .registers 2

    .line 496
    check-cast p1, Ljava/lang/RuntimeException;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$IpSecTransformStateReceiver;->onError(Ljava/lang/RuntimeException;)V

    return-void
.end method

.method public onResult(Landroid/net/IpSecTransformState;)V
    .registers 3

    .line 500
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$IpSecTransformStateReceiver;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->getVcnContext()Landroid/net/connectivity/com/android/server/vcn/VcnContext;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->ensureRunningOnLooperThread()V

    .line 502
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$IpSecTransformStateReceiver;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->isStarted()Z

    move-result v0

    if-nez v0, :cond_12

    return-void

    .line 506
    :cond_12
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$IpSecTransformStateReceiver;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->-$$Nest$monIpSecTransformStateReceived(Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;Landroid/net/IpSecTransformState;)V

    return-void
.end method

.method public bridge synthetic onResult(Ljava/lang/Object;)V
    .registers 2

    .line 496
    check-cast p1, Landroid/net/IpSecTransformState;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$IpSecTransformStateReceiver;->onResult(Landroid/net/IpSecTransformState;)V

    return-void
.end method
