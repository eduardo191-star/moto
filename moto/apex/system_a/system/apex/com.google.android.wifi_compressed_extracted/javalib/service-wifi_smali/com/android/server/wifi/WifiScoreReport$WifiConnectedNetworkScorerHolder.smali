.class final Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;
.super Ljava/lang/Object;
.source "WifiScoreReport.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# instance fields
.field private final mBinder:Landroid/os/IBinder;

.field private final mScorer:Landroid/net/wifi/IWifiConnectedNetworkScorer;

.field private mSessionId:I

.field private mShouldCheckIpLayerOnce:Z

.field final synthetic this$0:Lcom/android/server/wifi/WifiScoreReport;


# direct methods
.method public static synthetic $r8$lambda$xrcy-kSltXY-yYbaSe7_xBNRues(Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;->lambda$binderDied$0()V

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/WifiScoreReport;Landroid/os/IBinder;Landroid/net/wifi/IWifiConnectedNetworkScorer;)V
    .registers 4

    .line 462
    iput-object p1, p0, Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, -0x1

    .line 459
    iput p1, p0, Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;->mSessionId:I

    const/4 p1, 0x0

    .line 460
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;->mShouldCheckIpLayerOnce:Z

    .line 463
    iput-object p2, p0, Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;->mBinder:Landroid/os/IBinder;

    .line 464
    iput-object p3, p0, Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;->mScorer:Landroid/net/wifi/IWifiConnectedNetworkScorer;

    return-void
.end method

.method private synthetic lambda$binderDied$0()V
    .registers 1

    .line 485
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$mrevertToDefaultConnectedScorer(Lcom/android/server/wifi/WifiScoreReport;)V

    return-void
.end method


# virtual methods
.method public binderDied()V
    .registers 3

    .line 485
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {v0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmWifiThreadRunner(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/WifiThreadRunner;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;)V

    const-string p0, "WifiConnectedNetworkScorerHolder#binderDied"

    invoke-virtual {v0, v1, p0}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return-void
.end method

.method public linkScorerToDeath()Z
    .registers 5

    const/4 v0, 0x0

    .line 472
    :try_start_1
    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;->mBinder:Landroid/os/IBinder;

    invoke-interface {v1, p0, v0}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_6} :catch_8

    const/4 p0, 0x1

    return p0

    :catch_8
    move-exception v1

    .line 474
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unable to linkToDeath Wifi connected network scorer "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;->mScorer:Landroid/net/wifi/IWifiConnectedNetworkScorer;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v2, "WifiScoreReport"

    invoke-static {v2, p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0
.end method

.method public onNetworkSwitchAccepted(IILjava/lang/String;)V
    .registers 5

    .line 544
    :try_start_0
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;->mScorer:Landroid/net/wifi/IWifiConnectedNetworkScorer;

    invoke-interface {v0, p1, p2, p3}, Landroid/net/wifi/IWifiConnectedNetworkScorer;->onNetworkSwitchAccepted(IILjava/lang/String;)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception p1

    .line 546
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Unable to notify network switch accepted for Wifi connected network scorer "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "WifiScoreReport"

    invoke-static {p3, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 548
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$mrevertToDefaultConnectedScorer(Lcom/android/server/wifi/WifiScoreReport;)V

    return-void
.end method

.method public onNetworkSwitchRejected(IILjava/lang/String;)V
    .registers 5

    .line 555
    :try_start_0
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;->mScorer:Landroid/net/wifi/IWifiConnectedNetworkScorer;

    invoke-interface {v0, p1, p2, p3}, Landroid/net/wifi/IWifiConnectedNetworkScorer;->onNetworkSwitchRejected(IILjava/lang/String;)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception p1

    .line 557
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Unable to notify network switch rejected for Wifi connected network scorer "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "WifiScoreReport"

    invoke-static {p3, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 559
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$mrevertToDefaultConnectedScorer(Lcom/android/server/wifi/WifiScoreReport;)V

    return-void
.end method

.method public reset()V
    .registers 3

    .line 493
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;->mBinder:Landroid/os/IBinder;

    const/4 v1, 0x0

    invoke-interface {v0, p0, v1}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    return-void
.end method

.method public startSession(IZZZ)V
    .registers 8

    const/4 v0, -0x1

    if-eq p1, v0, :cond_6a

    .line 504
    iget v1, p0, Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;->mSessionId:I

    const-string v2, "WifiScoreReport"

    if-eq v1, v0, :cond_27

    .line 506
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Stopping session "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;->mSessionId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " before starting "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 507
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;->stopSession()V

    .line 510
    :cond_27
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {v0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmWifiConnectedNetworkScorerHolder(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;

    move-result-object v0

    if-eq p0, v0, :cond_30

    return-void

    .line 513
    :cond_30
    iput p1, p0, Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;->mSessionId:I

    .line 514
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {v0, p1}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fputmSessionIdNoReset(Lcom/android/server/wifi/WifiScoreReport;I)V

    .line 516
    :try_start_37
    new-instance v0, Landroid/net/wifi/WifiConnectedSessionInfo$Builder;

    invoke-direct {v0, p1}, Landroid/net/wifi/WifiConnectedSessionInfo$Builder;-><init>(I)V

    .line 518
    invoke-virtual {v0, p2}, Landroid/net/wifi/WifiConnectedSessionInfo$Builder;->setUserSelected(Z)Landroid/net/wifi/WifiConnectedSessionInfo$Builder;

    move-result-object p1

    .line 519
    invoke-virtual {p1, p3}, Landroid/net/wifi/WifiConnectedSessionInfo$Builder;->setPreEvaluationActive(Z)Landroid/net/wifi/WifiConnectedSessionInfo$Builder;

    move-result-object p1

    .line 520
    invoke-virtual {p1, p4}, Landroid/net/wifi/WifiConnectedSessionInfo$Builder;->setCarrierNetwork(Z)Landroid/net/wifi/WifiConnectedSessionInfo$Builder;

    move-result-object p1

    .line 521
    invoke-virtual {p1}, Landroid/net/wifi/WifiConnectedSessionInfo$Builder;->build()Landroid/net/wifi/WifiConnectedSessionInfo;

    move-result-object p1

    .line 522
    iget-object p2, p0, Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;->mScorer:Landroid/net/wifi/IWifiConnectedNetworkScorer;

    invoke-interface {p2, p1}, Landroid/net/wifi/IWifiConnectedNetworkScorer;->onStart(Landroid/net/wifi/WifiConnectedSessionInfo;)V
    :try_end_51
    .catch Landroid/os/RemoteException; {:try_start_37 .. :try_end_51} :catch_52

    return-void

    :catch_52
    move-exception p1

    .line 524
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Unable to start Wifi connected network scorer "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v2, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 525
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$mrevertToDefaultConnectedScorer(Lcom/android/server/wifi/WifiScoreReport;)V

    return-void

    .line 502
    :cond_6a
    invoke-static {}, Lcom/android/server/wifi/util/Matrix$$ExternalSyntheticBUOutline0;->m()V

    return-void
.end method

.method public stopSession()V
    .registers 4

    .line 529
    iget v0, p0, Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;->mSessionId:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_6

    return-void

    .line 531
    :cond_6
    iput v1, p0, Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;->mSessionId:I

    const/4 v1, 0x0

    .line 532
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;->mShouldCheckIpLayerOnce:Z

    .line 534
    :try_start_b
    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;->mScorer:Landroid/net/wifi/IWifiConnectedNetworkScorer;

    invoke-interface {v1, v0}, Landroid/net/wifi/IWifiConnectedNetworkScorer;->onStop(I)V
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_10} :catch_11

    return-void

    :catch_11
    move-exception v0

    .line 536
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unable to stop Wifi connected network scorer "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "WifiScoreReport"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 537
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$mrevertToDefaultConnectedScorer(Lcom/android/server/wifi/WifiScoreReport;)V

    return-void
.end method
