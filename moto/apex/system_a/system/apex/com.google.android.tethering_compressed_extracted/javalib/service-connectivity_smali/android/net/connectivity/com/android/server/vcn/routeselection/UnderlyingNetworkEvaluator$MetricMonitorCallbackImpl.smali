.class Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator$MetricMonitorCallbackImpl;
.super Ljava/lang/Object;
.source "UnderlyingNetworkEvaluator.java"

# interfaces
.implements Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$NetworkMetricMonitorCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MetricMonitorCallbackImpl"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;


# direct methods
.method private constructor <init>(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;)V
    .registers 2

    .line 165
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator$MetricMonitorCallbackImpl;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator$MetricMonitorCallbackImpl;-><init>(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;)V

    return-void
.end method


# virtual methods
.method public onIsPenalizedChanged()V
    .registers 2

    .line 174
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator$MetricMonitorCallbackImpl;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->-$$Nest$fgetmVcnContext(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;)Landroid/net/connectivity/com/android/server/vcn/VcnContext;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->ensureRunningOnLooperThread()V

    .line 176
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator$MetricMonitorCallbackImpl;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->-$$Nest$mhandleIsPenalizedChanged(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;)V

    return-void
.end method
