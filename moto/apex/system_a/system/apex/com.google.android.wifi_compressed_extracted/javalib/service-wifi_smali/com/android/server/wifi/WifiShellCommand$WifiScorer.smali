.class public Lcom/android/server/wifi/WifiShellCommand$WifiScorer;
.super Landroid/net/wifi/IWifiConnectedNetworkScorer$Stub;
.source "WifiShellCommand.java"


# instance fields
.field private final mCountDownLatch:Ljava/util/concurrent/CountDownLatch;

.field private mScoreUpdateObserver:Landroid/net/wifi/IScoreUpdateObserver;

.field private mSessionId:Ljava/lang/Integer;

.field private final mWifiService:Lcom/android/server/wifi/WifiServiceImpl;


# direct methods
.method public constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;Ljava/util/concurrent/CountDownLatch;)V
    .registers 3

    .line 498
    invoke-direct {p0}, Landroid/net/wifi/IWifiConnectedNetworkScorer$Stub;-><init>()V

    .line 499
    iput-object p1, p0, Lcom/android/server/wifi/WifiShellCommand$WifiScorer;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    .line 500
    iput-object p2, p0, Lcom/android/server/wifi/WifiShellCommand$WifiScorer;->mCountDownLatch:Ljava/util/concurrent/CountDownLatch;

    return-void
.end method


# virtual methods
.method public getScoreUpdateObserver()Landroid/net/wifi/IScoreUpdateObserver;
    .registers 1

    .line 546
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand$WifiScorer;->mScoreUpdateObserver:Landroid/net/wifi/IScoreUpdateObserver;

    return-object p0
.end method

.method public getSessionId()Ljava/lang/Integer;
    .registers 1

    .line 542
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand$WifiScorer;->mSessionId:Ljava/lang/Integer;

    return-object p0
.end method

.method public onL3DataStallSuspected(I)V
    .registers 3

    .line 538
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "onL3DataStallSuspected: sessionId="

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "ShellCommand"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onNetworkSwitchAccepted(IILjava/lang/String;)V
    .registers 5

    .line 521
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "onNetworkSwitchAccepted: sessionId="

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " targetNetworkId="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " targetBssid="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "ShellCommand"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onNetworkSwitchRejected(IILjava/lang/String;)V
    .registers 5

    .line 530
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "onNetworkSwitchRejected: sessionId="

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " targetNetworkId="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " targetBssid="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "ShellCommand"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onSetScoreUpdateObserver(Landroid/net/wifi/IScoreUpdateObserver;)V
    .registers 2

    .line 515
    iput-object p1, p0, Lcom/android/server/wifi/WifiShellCommand$WifiScorer;->mScoreUpdateObserver:Landroid/net/wifi/IScoreUpdateObserver;

    .line 516
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand$WifiScorer;->mCountDownLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method public onStart(Landroid/net/wifi/WifiConnectedSessionInfo;)V
    .registers 2

    .line 505
    invoke-virtual {p1}, Landroid/net/wifi/WifiConnectedSessionInfo;->getSessionId()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/WifiShellCommand$WifiScorer;->mSessionId:Ljava/lang/Integer;

    .line 506
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand$WifiScorer;->mCountDownLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method public onStop(I)V
    .registers 2

    .line 511
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand$WifiScorer;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiServiceImpl;->clearWifiConnectedNetworkScorer()V

    return-void
.end method
