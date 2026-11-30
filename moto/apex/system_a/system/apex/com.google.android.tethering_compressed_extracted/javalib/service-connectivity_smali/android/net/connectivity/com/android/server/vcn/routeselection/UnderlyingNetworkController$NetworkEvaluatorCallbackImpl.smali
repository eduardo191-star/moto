.class Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$NetworkEvaluatorCallbackImpl;
.super Ljava/lang/Object;
.source "UnderlyingNetworkController.java"

# interfaces
.implements Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator$NetworkEvaluatorCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "NetworkEvaluatorCallbackImpl"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;)V
    .registers 2

    .line 657
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$NetworkEvaluatorCallbackImpl;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEvaluationResultChanged()V
    .registers 2

    .line 660
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$NetworkEvaluatorCallbackImpl;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->-$$Nest$fgetmVcnContext(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;)Landroid/net/connectivity/com/android/server/vcn/VcnContext;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->ensureRunningOnLooperThread()V

    .line 661
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$NetworkEvaluatorCallbackImpl;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->-$$Nest$mreevaluateNetworks(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;)V

    return-void
.end method
