.class Landroid/net/wifi/WifiManager$ScoreUpdateObserverProxy;
.super Ljava/lang/Object;
.source "WifiManager.java"

# interfaces
.implements Landroid/net/wifi/WifiManager$ScoreUpdateObserver;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/wifi/WifiManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ScoreUpdateObserverProxy"
.end annotation


# instance fields
.field private final blacklist mScoreUpdateObserver:Landroid/net/wifi/IScoreUpdateObserver;


# direct methods
.method private constructor blacklist <init>(Landroid/net/wifi/WifiManager;Landroid/net/wifi/IScoreUpdateObserver;)V
    .registers 3
    .param p2, "observer"    # Landroid/net/wifi/IScoreUpdateObserver;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 11074
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11075
    iput-object p2, p0, Landroid/net/wifi/WifiManager$ScoreUpdateObserverProxy;->mScoreUpdateObserver:Landroid/net/wifi/IScoreUpdateObserver;

    .line 11076
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/net/wifi/WifiManager;Landroid/net/wifi/IScoreUpdateObserver;Landroid/net/wifi/WifiManager-IA;)V
    .registers 4

    invoke-direct {p0, p1, p2}, Landroid/net/wifi/WifiManager$ScoreUpdateObserverProxy;-><init>(Landroid/net/wifi/WifiManager;Landroid/net/wifi/IScoreUpdateObserver;)V

    return-void
.end method


# virtual methods
.method public whitelist blocklistCurrentBssid(I)V
    .registers 4
    .param p1, "sessionId"    # I

    .line 11122
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 11126
    :try_start_6
    iget-object v0, p0, Landroid/net/wifi/WifiManager$ScoreUpdateObserverProxy;->mScoreUpdateObserver:Landroid/net/wifi/IScoreUpdateObserver;

    invoke-interface {v0, p1}, Landroid/net/wifi/IScoreUpdateObserver;->blocklistCurrentBssid(I)V
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_b} :catch_d

    .line 11129
    nop

    .line 11130
    return-void

    .line 11127
    :catch_d
    move-exception v0

    .line 11128
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 11123
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_13
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist notifyScoreUpdate(II)V
    .registers 5
    .param p1, "sessionId"    # I
    .param p2, "score"    # I

    .line 11081
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager$ScoreUpdateObserverProxy;->mScoreUpdateObserver:Landroid/net/wifi/IScoreUpdateObserver;

    invoke-interface {v0, p1, p2}, Landroid/net/wifi/IScoreUpdateObserver;->notifyScoreUpdate(II)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 11084
    nop

    .line 11085
    return-void

    .line 11082
    :catch_7
    move-exception v0

    .line 11083
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist notifyStatusUpdate(IZ)V
    .registers 5
    .param p1, "sessionId"    # I
    .param p2, "isUsable"    # Z

    .line 11098
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 11102
    :try_start_6
    iget-object v0, p0, Landroid/net/wifi/WifiManager$ScoreUpdateObserverProxy;->mScoreUpdateObserver:Landroid/net/wifi/IScoreUpdateObserver;

    invoke-interface {v0, p1, p2}, Landroid/net/wifi/IScoreUpdateObserver;->notifyStatusUpdate(IZ)V
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_b} :catch_d

    .line 11105
    nop

    .line 11106
    return-void

    .line 11103
    :catch_d
    move-exception v0

    .line 11104
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 11099
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_13
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist requestNudOperation(I)V
    .registers 4
    .param p1, "sessionId"    # I

    .line 11110
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 11114
    :try_start_6
    iget-object v0, p0, Landroid/net/wifi/WifiManager$ScoreUpdateObserverProxy;->mScoreUpdateObserver:Landroid/net/wifi/IScoreUpdateObserver;

    invoke-interface {v0, p1}, Landroid/net/wifi/IScoreUpdateObserver;->requestNudOperation(I)V
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_b} :catch_d

    .line 11117
    nop

    .line 11118
    return-void

    .line 11115
    :catch_d
    move-exception v0

    .line 11116
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 11111
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_13
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public blacklist setPreEvaluationEnabled(Z)V
    .registers 4
    .param p1, "enabled"    # Z

    .line 11144
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager$ScoreUpdateObserverProxy;->mScoreUpdateObserver:Landroid/net/wifi/IScoreUpdateObserver;

    invoke-interface {v0, p1}, Landroid/net/wifi/IScoreUpdateObserver;->setPreEvaluationEnabled(Z)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 11147
    nop

    .line 11148
    return-void

    .line 11145
    :catch_7
    move-exception v0

    .line 11146
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist triggerUpdateOfWifiUsabilityStats(I)V
    .registers 4
    .param p1, "sessionId"    # I

    .line 11090
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager$ScoreUpdateObserverProxy;->mScoreUpdateObserver:Landroid/net/wifi/IScoreUpdateObserver;

    invoke-interface {v0, p1}, Landroid/net/wifi/IScoreUpdateObserver;->triggerUpdateOfWifiUsabilityStats(I)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 11093
    nop

    .line 11094
    return-void

    .line 11091
    :catch_7
    move-exception v0

    .line 11092
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist unblockAllBssids()V
    .registers 3

    .line 11135
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager$ScoreUpdateObserverProxy;->mScoreUpdateObserver:Landroid/net/wifi/IScoreUpdateObserver;

    invoke-interface {v0}, Landroid/net/wifi/IScoreUpdateObserver;->unblockAllBssids()V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 11138
    nop

    .line 11139
    return-void

    .line 11136
    :catch_7
    move-exception v0

    .line 11137
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method
