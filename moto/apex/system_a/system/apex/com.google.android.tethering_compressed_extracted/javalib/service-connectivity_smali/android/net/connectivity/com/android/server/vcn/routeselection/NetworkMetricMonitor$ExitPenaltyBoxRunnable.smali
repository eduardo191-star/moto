.class public Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$ExitPenaltyBoxRunnable;
.super Ljava/lang/Object;
.source "NetworkMetricMonitor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ExitPenaltyBoxRunnable"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;


# direct methods
.method public constructor <init>(Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;)V
    .registers 2

    .line 146
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$ExitPenaltyBoxRunnable;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 149
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$ExitPenaltyBoxRunnable;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->-$$Nest$fgetmIsPenalized(Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;)Z

    move-result v0

    .line 154
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$ExitPenaltyBoxRunnable;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;

    if-nez v0, :cond_10

    .line 150
    const-string p0, "Monitor not being penalized but ExitPenaltyBoxRunnable was scheduled"

    invoke-virtual {v1, p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->logWtf(Ljava/lang/String;)V

    return-void

    :cond_10
    const/4 v0, 0x0

    .line 154
    invoke-static {v1, v0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->-$$Nest$fputmIsPenalized(Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;Z)V

    .line 155
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$ExitPenaltyBoxRunnable;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->-$$Nest$fgetmCallback(Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;)Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$NetworkMetricMonitorCallback;

    move-result-object p0

    invoke-interface {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$NetworkMetricMonitorCallback;->onIsPenalizedChanged()V

    return-void
.end method
