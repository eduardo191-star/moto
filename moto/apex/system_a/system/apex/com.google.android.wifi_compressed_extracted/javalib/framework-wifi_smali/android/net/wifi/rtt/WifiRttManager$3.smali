.class Landroid/net/wifi/rtt/WifiRttManager$3;
.super Landroid/net/wifi/rtt/IContinuousRangingResultCallback$Stub;
.source "WifiRttManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/net/wifi/rtt/WifiRttManager;->startContinuousRanging(Landroid/os/WorkSource;Landroid/net/wifi/rtt/RangingRequest;Ljava/util/concurrent/Executor;Landroid/net/wifi/rtt/ContinuousRangingResultCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist val$callback:Landroid/net/wifi/rtt/ContinuousRangingResultCallback;

.field final synthetic blacklist val$executor:Ljava/util/concurrent/Executor;


# direct methods
.method constructor blacklist <init>(Landroid/net/wifi/rtt/WifiRttManager;Ljava/util/concurrent/Executor;Landroid/net/wifi/rtt/ContinuousRangingResultCallback;)V
    .registers 4
    .param p1, "this$0"    # Landroid/net/wifi/rtt/WifiRttManager;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 614
    iput-object p2, p0, Landroid/net/wifi/rtt/WifiRttManager$3;->val$executor:Ljava/util/concurrent/Executor;

    iput-object p3, p0, Landroid/net/wifi/rtt/WifiRttManager$3;->val$callback:Landroid/net/wifi/rtt/ContinuousRangingResultCallback;

    invoke-direct {p0}, Landroid/net/wifi/rtt/IContinuousRangingResultCallback$Stub;-><init>()V

    return-void
.end method

.method static synthetic blacklist lambda$onRangingFailure$0(Landroid/net/wifi/rtt/ContinuousRangingResultCallback;I)V
    .registers 2
    .param p0, "callback"    # Landroid/net/wifi/rtt/ContinuousRangingResultCallback;
    .param p1, "code"    # I

    .line 619
    invoke-virtual {p0, p1}, Landroid/net/wifi/rtt/ContinuousRangingResultCallback;->onRangingFailure(I)V

    return-void
.end method

.method static synthetic blacklist lambda$onRangingResults$1(Landroid/net/wifi/rtt/ContinuousRangingResultCallback;Ljava/util/List;)V
    .registers 2
    .param p0, "callback"    # Landroid/net/wifi/rtt/ContinuousRangingResultCallback;
    .param p1, "results"    # Ljava/util/List;

    .line 626
    invoke-virtual {p0, p1}, Landroid/net/wifi/rtt/ContinuousRangingResultCallback;->onRangingResults(Ljava/util/List;)V

    return-void
.end method

.method static synthetic blacklist lambda$onRangingStopped$2(Landroid/net/wifi/rtt/ContinuousRangingResultCallback;I)V
    .registers 2
    .param p0, "callback"    # Landroid/net/wifi/rtt/ContinuousRangingResultCallback;
    .param p1, "reason"    # I

    .line 633
    invoke-virtual {p0, p1}, Landroid/net/wifi/rtt/ContinuousRangingResultCallback;->onRangingStopped(I)V

    return-void
.end method


# virtual methods
.method public blacklist onRangingFailure(I)V
    .registers 5
    .param p1, "code"    # I

    .line 618
    invoke-static {}, Landroid/net/wifi/rtt/WifiRttManager$3;->clearCallingIdentity()J

    .line 619
    iget-object v0, p0, Landroid/net/wifi/rtt/WifiRttManager$3;->val$executor:Ljava/util/concurrent/Executor;

    iget-object v1, p0, Landroid/net/wifi/rtt/WifiRttManager$3;->val$callback:Landroid/net/wifi/rtt/ContinuousRangingResultCallback;

    new-instance v2, Landroid/net/wifi/rtt/WifiRttManager$3$$ExternalSyntheticLambda2;

    invoke-direct {v2, v1, p1}, Landroid/net/wifi/rtt/WifiRttManager$3$$ExternalSyntheticLambda2;-><init>(Landroid/net/wifi/rtt/ContinuousRangingResultCallback;I)V

    invoke-interface {v0, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 620
    return-void
.end method

.method public blacklist onRangingResults(Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/net/wifi/rtt/RangingResult;",
            ">;)V"
        }
    .end annotation

    .line 625
    .local p1, "results":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/rtt/RangingResult;>;"
    invoke-static {}, Landroid/net/wifi/rtt/WifiRttManager$3;->clearCallingIdentity()J

    .line 626
    iget-object v0, p0, Landroid/net/wifi/rtt/WifiRttManager$3;->val$executor:Ljava/util/concurrent/Executor;

    iget-object v1, p0, Landroid/net/wifi/rtt/WifiRttManager$3;->val$callback:Landroid/net/wifi/rtt/ContinuousRangingResultCallback;

    new-instance v2, Landroid/net/wifi/rtt/WifiRttManager$3$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1, p1}, Landroid/net/wifi/rtt/WifiRttManager$3$$ExternalSyntheticLambda1;-><init>(Landroid/net/wifi/rtt/ContinuousRangingResultCallback;Ljava/util/List;)V

    invoke-interface {v0, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 627
    return-void
.end method

.method public blacklist onRangingStopped(I)V
    .registers 5
    .param p1, "reason"    # I

    .line 632
    invoke-static {}, Landroid/net/wifi/rtt/WifiRttManager$3;->clearCallingIdentity()J

    .line 633
    iget-object v0, p0, Landroid/net/wifi/rtt/WifiRttManager$3;->val$executor:Ljava/util/concurrent/Executor;

    iget-object v1, p0, Landroid/net/wifi/rtt/WifiRttManager$3;->val$callback:Landroid/net/wifi/rtt/ContinuousRangingResultCallback;

    new-instance v2, Landroid/net/wifi/rtt/WifiRttManager$3$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1, p1}, Landroid/net/wifi/rtt/WifiRttManager$3$$ExternalSyntheticLambda0;-><init>(Landroid/net/wifi/rtt/ContinuousRangingResultCallback;I)V

    invoke-interface {v0, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 634
    return-void
.end method
