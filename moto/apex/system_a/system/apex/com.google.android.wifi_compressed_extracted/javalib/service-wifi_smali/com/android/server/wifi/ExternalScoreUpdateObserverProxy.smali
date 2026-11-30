.class public Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;
.super Landroid/net/wifi/IScoreUpdateObserver$Stub;
.source "ExternalScoreUpdateObserverProxy.java"


# instance fields
.field private mCallback:Landroid/net/wifi/WifiManager$ScoreUpdateObserver;

.field mCountNullCallback:I

.field private final mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;


# direct methods
.method public static synthetic $r8$lambda$6wVUCySDdcq9I-kQGI4P-GTtoL4(Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;IZ)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;->lambda$notifyStatusUpdate$2(IZ)V

    return-void
.end method

.method public static synthetic $r8$lambda$PibGzmPeo4d3sHFH-nRV9mNGINc(Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;->lambda$blocklistCurrentBssid$4(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$SACQm2r5KC_aThXOopD9ZkiRLes(Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;->lambda$unblockAllBssids$5()V

    return-void
.end method

.method public static synthetic $r8$lambda$Sb7xFMnIK-lhRHV3HLY-r-Kv_6Y(Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;->lambda$triggerUpdateOfWifiUsabilityStats$1(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$YxdlgDm-_005WvAxvsIexMGFk4E(Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;->lambda$setPreEvaluationEnabled$6(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$ZUhrj0AjU1bjUK_pVWdQIHFe8i0(Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;II)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;->lambda$notifyScoreUpdate$0(II)V

    return-void
.end method

.method public static synthetic $r8$lambda$mHrIr_fPMe01u9ltBUDUrE083LQ(Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;->lambda$requestNudOperation$3(I)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/WifiThreadRunner;)V
    .registers 3

    .line 52
    invoke-direct {p0}, Landroid/net/wifi/IScoreUpdateObserver$Stub;-><init>()V

    const/4 v0, 0x0

    .line 48
    iput v0, p0, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;->mCountNullCallback:I

    .line 53
    iput-object p1, p0, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    return-void
.end method

.method private incrementAndMaybeLogWtf(Ljava/lang/String;)V
    .registers 3

    .line 78
    iget v0, p0, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;->mCountNullCallback:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;->mCountNullCallback:I

    const/4 p0, 0x3

    if-lt v0, p0, :cond_f

    .line 80
    const-string p0, "WifiExternalScoreUpdateObserverProxy"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_f
    return-void
.end method

.method private synthetic lambda$blocklistCurrentBssid$4(I)V
    .registers 4

    .line 145
    iget-object v0, p0, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;->mCallback:Landroid/net/wifi/WifiManager$ScoreUpdateObserver;

    if-nez v0, :cond_a

    .line 146
    const-string p1, "No callback registered, dropping blocklistCurrentBssid"

    invoke-direct {p0, p1}, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;->incrementAndMaybeLogWtf(Ljava/lang/String;)V

    return-void

    :cond_a
    const/4 v1, 0x0

    .line 149
    iput v1, p0, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;->mCountNullCallback:I

    .line 150
    invoke-interface {v0, p1}, Landroid/net/wifi/WifiManager$ScoreUpdateObserver;->blocklistCurrentBssid(I)V

    return-void
.end method

.method private synthetic lambda$notifyScoreUpdate$0(II)V
    .registers 5

    .line 87
    iget-object v0, p0, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;->mCallback:Landroid/net/wifi/WifiManager$ScoreUpdateObserver;

    if-nez v0, :cond_a

    .line 88
    const-string p1, "No callback registered, dropping notifyScoreUpdate"

    invoke-direct {p0, p1}, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;->incrementAndMaybeLogWtf(Ljava/lang/String;)V

    return-void

    :cond_a
    const/4 v1, 0x0

    .line 91
    iput v1, p0, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;->mCountNullCallback:I

    .line 92
    invoke-interface {v0, p1, p2}, Landroid/net/wifi/WifiManager$ScoreUpdateObserver;->notifyScoreUpdate(II)V

    return-void
.end method

.method private synthetic lambda$notifyStatusUpdate$2(IZ)V
    .registers 5

    .line 115
    iget-object v0, p0, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;->mCallback:Landroid/net/wifi/WifiManager$ScoreUpdateObserver;

    if-nez v0, :cond_a

    .line 116
    const-string p1, "No callback registered, dropping notifyStatusUpdate"

    invoke-direct {p0, p1}, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;->incrementAndMaybeLogWtf(Ljava/lang/String;)V

    return-void

    :cond_a
    const/4 v1, 0x0

    .line 119
    iput v1, p0, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;->mCountNullCallback:I

    .line 120
    invoke-interface {v0, p1, p2}, Landroid/net/wifi/WifiManager$ScoreUpdateObserver;->notifyStatusUpdate(IZ)V

    return-void
.end method

.method private synthetic lambda$requestNudOperation$3(I)V
    .registers 4

    .line 130
    iget-object v0, p0, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;->mCallback:Landroid/net/wifi/WifiManager$ScoreUpdateObserver;

    if-nez v0, :cond_a

    .line 131
    const-string p1, "No callback registered, dropping requestNudOperation"

    invoke-direct {p0, p1}, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;->incrementAndMaybeLogWtf(Ljava/lang/String;)V

    return-void

    :cond_a
    const/4 v1, 0x0

    .line 134
    iput v1, p0, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;->mCountNullCallback:I

    .line 135
    invoke-interface {v0, p1}, Landroid/net/wifi/WifiManager$ScoreUpdateObserver;->requestNudOperation(I)V

    return-void
.end method

.method private synthetic lambda$setPreEvaluationEnabled$6(Z)V
    .registers 4

    .line 169
    iget-object v0, p0, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;->mCallback:Landroid/net/wifi/WifiManager$ScoreUpdateObserver;

    if-nez v0, :cond_a

    .line 170
    const-string p1, "No callback registered, dropping setPreEvaluationEnabled"

    invoke-direct {p0, p1}, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;->incrementAndMaybeLogWtf(Ljava/lang/String;)V

    return-void

    :cond_a
    const/4 v1, 0x0

    .line 173
    iput v1, p0, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;->mCountNullCallback:I

    .line 174
    invoke-interface {v0, p1}, Landroid/net/wifi/WifiManager$ScoreUpdateObserver;->setPreEvaluationEnabled(Z)V

    return-void
.end method

.method private synthetic lambda$triggerUpdateOfWifiUsabilityStats$1(I)V
    .registers 4

    .line 99
    iget-object v0, p0, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;->mCallback:Landroid/net/wifi/WifiManager$ScoreUpdateObserver;

    if-nez v0, :cond_a

    .line 100
    const-string p1, "No callback registered, dropping triggerUpdateOfWifiUsability"

    invoke-direct {p0, p1}, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;->incrementAndMaybeLogWtf(Ljava/lang/String;)V

    return-void

    :cond_a
    const/4 v1, 0x0

    .line 104
    iput v1, p0, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;->mCountNullCallback:I

    .line 105
    invoke-interface {v0, p1}, Landroid/net/wifi/WifiManager$ScoreUpdateObserver;->triggerUpdateOfWifiUsabilityStats(I)V

    return-void
.end method

.method private synthetic lambda$unblockAllBssids$5()V
    .registers 3

    .line 157
    iget-object v0, p0, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;->mCallback:Landroid/net/wifi/WifiManager$ScoreUpdateObserver;

    if-nez v0, :cond_a

    .line 158
    const-string v0, "No callback registered, dropping unblockAllBssids"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;->incrementAndMaybeLogWtf(Ljava/lang/String;)V

    return-void

    :cond_a
    const/4 v1, 0x0

    .line 161
    iput v1, p0, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;->mCountNullCallback:I

    .line 162
    invoke-interface {v0}, Landroid/net/wifi/WifiManager$ScoreUpdateObserver;->unblockAllBssids()V

    return-void
.end method


# virtual methods
.method public blocklistCurrentBssid(I)V
    .registers 4

    .line 141
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 144
    iget-object v0, p0, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v1, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;I)V

    const-string p0, "WifiExternalScoreUpdateObserverProxy#blocklistCurrentBssid"

    invoke-virtual {v0, v1, p0}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return-void

    .line 142
    :cond_13
    invoke-static {}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline5;->m()V

    return-void
.end method

.method public notifyScoreUpdate(II)V
    .registers 5

    .line 86
    iget-object v0, p0, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v1, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;II)V

    const-string p0, "WifiExternalScoreUpdateObserverProxy#notifyScoreUpdate"

    invoke-virtual {v0, v1, p0}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return-void
.end method

.method public notifyStatusUpdate(IZ)V
    .registers 5

    .line 111
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 114
    iget-object v0, p0, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v1, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;IZ)V

    const-string p0, "WifiExternalScoreUpdateObserverProxy#notifyStatusUpdate"

    invoke-virtual {v0, v1, p0}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return-void

    .line 112
    :cond_13
    invoke-static {}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline5;->m()V

    return-void
.end method

.method public registerCallback(Landroid/net/wifi/WifiManager$ScoreUpdateObserver;)V
    .registers 4

    .line 60
    iget-object v0, p0, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;->mCallback:Landroid/net/wifi/WifiManager$ScoreUpdateObserver;

    if-eqz v0, :cond_b

    .line 61
    const-string v0, "WifiExternalScoreUpdateObserverProxy"

    const-string v1, "Replacing an existing callback (new primary CMM created)"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    :cond_b
    iput-object p1, p0, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;->mCallback:Landroid/net/wifi/WifiManager$ScoreUpdateObserver;

    return-void
.end method

.method public requestNudOperation(I)V
    .registers 4

    .line 126
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 129
    iget-object v0, p0, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v1, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;I)V

    const-string p0, "WifiExternalScoreUpdateObserverProxy#requestNudOperation"

    invoke-virtual {v0, v1, p0}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return-void

    .line 127
    :cond_13
    invoke-static {}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline5;->m()V

    return-void
.end method

.method public setPreEvaluationEnabled(Z)V
    .registers 4

    .line 168
    iget-object v0, p0, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v1, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;Z)V

    const-string p0, "WifiExternalScoreUpdateObserverProxy#setPreEvaluationEnabled"

    invoke-virtual {v0, v1, p0}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return-void
.end method

.method public triggerUpdateOfWifiUsabilityStats(I)V
    .registers 4

    .line 98
    iget-object v0, p0, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v1, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;I)V

    const-string p0, "WifiExternalScoreUpdateObserverProxy#triggerUpdateOfWifiUsabilityStats"

    invoke-virtual {v0, v1, p0}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return-void
.end method

.method public unblockAllBssids()V
    .registers 3

    .line 156
    iget-object v0, p0, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v1, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;)V

    const-string p0, "WifiExternalScoreUpdateObserverProxy#unblockAllBssids"

    invoke-virtual {v0, v1, p0}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return-void
.end method

.method public unregisterCallback(Landroid/net/wifi/WifiManager$ScoreUpdateObserver;)V
    .registers 3

    .line 72
    iget-object v0, p0, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;->mCallback:Landroid/net/wifi/WifiManager$ScoreUpdateObserver;

    if-ne v0, p1, :cond_7

    const/4 p1, 0x0

    .line 73
    iput-object p1, p0, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;->mCallback:Landroid/net/wifi/WifiManager$ScoreUpdateObserver;

    :cond_7
    return-void
.end method
