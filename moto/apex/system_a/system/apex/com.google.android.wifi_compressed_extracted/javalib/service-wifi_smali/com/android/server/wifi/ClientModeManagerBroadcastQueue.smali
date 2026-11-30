.class public Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;
.super Ljava/lang/Object;
.source "ClientModeManagerBroadcastQueue.java"


# instance fields
.field private final mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

.field private final mBufferedBroadcasts:Ljava/util/Map;

.field private final mContext:Landroid/content/Context;

.field private mVerboseLoggingEnabled:Z


# direct methods
.method public static synthetic $r8$lambda$bF8rN2MjEISBgn-XmrcAtkmnRFg(Lcom/android/server/wifi/ClientModeManager;)Ljava/util/List;
    .registers 1

    .line 91
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method static bridge synthetic -$$Nest$msendAllBroadcasts(Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;Lcom/android/server/wifi/ClientModeManager;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;->sendAllBroadcasts(Lcom/android/server/wifi/ClientModeManager;)V

    return-void
.end method

.method public constructor <init>(Lcom/android/server/wifi/ActiveModeWarden;Landroid/content/Context;)V
    .registers 4

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;->mBufferedBroadcasts:Ljava/util/Map;

    const/4 v0, 0x0

    .line 55
    iput-boolean v0, p0, Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;->mVerboseLoggingEnabled:Z

    .line 59
    iput-object p1, p0, Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    .line 60
    iput-object p2, p0, Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;->mContext:Landroid/content/Context;

    .line 62
    new-instance p2, Lcom/android/server/wifi/ClientModeManagerBroadcastQueue$ModeChangeCallback;

    const/4 v0, 0x0

    invoke-direct {p2, p0, v0}, Lcom/android/server/wifi/ClientModeManagerBroadcastQueue$ModeChangeCallback;-><init>(Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;Lcom/android/server/wifi/ClientModeManagerBroadcastQueue-IA;)V

    invoke-virtual {p1, p2}, Lcom/android/server/wifi/ActiveModeWarden;->registerModeChangeCallback(Lcom/android/server/wifi/ActiveModeWarden$ModeChangeCallback;)V

    .line 63
    new-instance p2, Lcom/android/server/wifi/ClientModeManagerBroadcastQueue$PrimaryClientModeManagerChangedCallback;

    invoke-direct {p2, p0, v0}, Lcom/android/server/wifi/ClientModeManagerBroadcastQueue$PrimaryClientModeManagerChangedCallback;-><init>(Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;Lcom/android/server/wifi/ClientModeManagerBroadcastQueue-IA;)V

    invoke-virtual {p1, p2}, Lcom/android/server/wifi/ActiveModeWarden;->registerPrimaryClientModeManagerChangedCallback(Lcom/android/server/wifi/ActiveModeWarden$PrimaryClientModeManagerChangedCallback;)V

    return-void
.end method

.method private sendAllBroadcasts(Lcom/android/server/wifi/ClientModeManager;)V
    .registers 4

    .line 98
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;->mBufferedBroadcasts:Ljava/util/Map;

    .line 99
    sget-object v1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 98
    invoke-interface {v0, p1, v1}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 100
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/ClientModeManagerBroadcastQueue$QueuedBroadcast;

    .line 101
    invoke-interface {v1}, Lcom/android/server/wifi/ClientModeManagerBroadcastQueue$QueuedBroadcast;->send()V

    goto :goto_e

    .line 104
    :cond_1e
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;->clearQueue(Lcom/android/server/wifi/ClientModeManager;)V

    return-void
.end method


# virtual methods
.method public clearQueue(Lcom/android/server/wifi/ClientModeManager;)V
    .registers 2

    .line 114
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;->mBufferedBroadcasts:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public fakeDisconnectionBroadcasts()V
    .registers 3

    .line 122
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;->mContext:Landroid/content/Context;

    sget-object v1, Landroid/net/NetworkInfo$DetailedState;->DISCONNECTED:Landroid/net/NetworkInfo$DetailedState;

    iget-boolean p0, p0, Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;->mVerboseLoggingEnabled:Z

    invoke-static {v0, v1, p0}, Lcom/android/server/wifi/ClientModeImpl;->sendNetworkChangeBroadcast(Landroid/content/Context;Landroid/net/NetworkInfo$DetailedState;Z)V

    return-void
.end method

.method public queueOrSendBroadcast(Lcom/android/server/wifi/ClientModeManager;Lcom/android/server/wifi/ClientModeManagerBroadcastQueue$QueuedBroadcast;)V
    .registers 5

    .line 80
    invoke-interface {p1}, Lcom/android/server/wifi/ClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v0

    sget-object v1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-eq v0, v1, :cond_2a

    .line 81
    invoke-interface {p1}, Lcom/android/server/wifi/ClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v0

    sget-object v1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SCAN_ONLY:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    if-ne v0, v1, :cond_11

    goto :goto_2a

    .line 88
    :cond_11
    invoke-interface {p1}, Lcom/android/server/wifi/ClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v0

    sget-object v1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_TRANSIENT:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

    if-ne v0, v1, :cond_29

    .line 90
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;->mBufferedBroadcasts:Ljava/util/Map;

    new-instance v0, Lcom/android/server/wifi/ClientModeManagerBroadcastQueue$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/server/wifi/ClientModeManagerBroadcastQueue$$ExternalSyntheticLambda0;-><init>()V

    .line 91
    invoke-interface {p0, p1, v0}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    .line 92
    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_29
    return-void

    .line 87
    :cond_2a
    :goto_2a
    invoke-interface {p2}, Lcom/android/server/wifi/ClientModeManagerBroadcastQueue$QueuedBroadcast;->send()V

    return-void
.end method

.method public setVerboseLoggingEnabled(Z)V
    .registers 2

    .line 68
    iput-boolean p1, p0, Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;->mVerboseLoggingEnabled:Z

    return-void
.end method
