.class Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PollIpSecStateRunnable;
.super Ljava/lang/Object;
.source "IpSecPacketLossDetector.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PollIpSecStateRunnable"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;


# direct methods
.method private constructor <init>(Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;)V
    .registers 2

    .line 464
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PollIpSecStateRunnable;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PollIpSecStateRunnable;-><init>(Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .line 467
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PollIpSecStateRunnable;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->isStarted()Z

    move-result v0

    .line 472
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PollIpSecStateRunnable;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;

    if-nez v0, :cond_10

    .line 468
    const-string p0, "Monitor stopped but PollIpSecStateRunnable not removed from Handler"

    invoke-virtual {v1, p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->logWtf(Ljava/lang/String;)V

    return-void

    .line 472
    :cond_10
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->getInboundTransformInternal()Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$IpSecTransformWrapper;

    move-result-object v0

    new-instance v1, Landroid/net/connectivity/com/android/modules/utils/HandlerExecutor;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PollIpSecStateRunnable;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;)Landroid/os/Handler;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/net/connectivity/com/android/modules/utils/HandlerExecutor;-><init>(Landroid/os/Handler;)V

    new-instance v2, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$IpSecTransformStateReceiver;

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PollIpSecStateRunnable;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;

    const/4 v4, 0x0

    invoke-direct {v2, v3, v4}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$IpSecTransformStateReceiver;-><init>(Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector-IA;)V

    .line 473
    invoke-virtual {v0, v1, v2}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$IpSecTransformWrapper;->requestIpSecTransformState(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 477
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PollIpSecStateRunnable;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->-$$Nest$fgetmDetectionMode(Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;)I

    move-result v0

    .line 479
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PollIpSecStateRunnable;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;

    if-nez v0, :cond_39

    .line 478
    invoke-static {v1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->-$$Nest$fgetmRapidModePollIpSecStateIntervalSec(Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;)I

    move-result v0

    goto :goto_3d

    .line 479
    :cond_39
    invoke-static {v1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->-$$Nest$fgetmPollIpSecStateIntervalSec(Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;)I

    move-result v0

    .line 482
    :goto_3d
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PollIpSecStateRunnable;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PollIpSecStateRunnable;

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PollIpSecStateRunnable;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;

    invoke-direct {v2, v3}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PollIpSecStateRunnable;-><init>(Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;)V

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PollIpSecStateRunnable;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->-$$Nest$fgetmCancellationToken(Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;)Ljava/lang/Object;

    move-result-object p0

    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    int-to-long v4, v0

    .line 485
    invoke-virtual {v3, v4, v5}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v3

    .line 482
    invoke-virtual {v1, v2, p0, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;Ljava/lang/Object;J)Z

    return-void
.end method
