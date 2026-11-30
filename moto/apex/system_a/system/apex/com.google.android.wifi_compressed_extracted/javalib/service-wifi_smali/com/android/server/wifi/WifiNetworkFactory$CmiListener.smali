.class Lcom/android/server/wifi/WifiNetworkFactory$CmiListener;
.super Ljava/lang/Object;
.source "WifiNetworkFactory.java"

# interfaces
.implements Lcom/android/server/wifi/ClientModeImplListener;


# instance fields
.field private mConcurrentConnectionStartTimeMillis:J

.field private mHasAlreadyIncrementedConcurrentConnectionCount:Z

.field final synthetic this$0:Lcom/android/server/wifi/WifiNetworkFactory;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiNetworkFactory;)V
    .registers 4

    .line 550
    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory$CmiListener;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    .line 508
    iput-wide v0, p0, Lcom/android/server/wifi/WifiNetworkFactory$CmiListener;->mConcurrentConnectionStartTimeMillis:J

    const/4 p1, 0x0

    .line 510
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiNetworkFactory$CmiListener;->mHasAlreadyIncrementedConcurrentConnectionCount:Z

    .line 551
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkFactory$CmiListener;->checkForConcurrencyStartAndIncrementMetrics()V

    return-void
.end method

.method private checkForConcurrencyStartAndIncrementMetrics()V
    .registers 5

    .line 519
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory$CmiListener;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-static {v0}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$fgetmActiveModeWarden(Lcom/android/server/wifi/WifiNetworkFactory;)Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/ActiveModeWarden;->getClientModeManagers()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_f
    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/ClientModeManager;

    .line 520
    invoke-direct {p0, v2}, Lcom/android/server/wifi/WifiNetworkFactory$CmiListener;->isLocalOnlyOrPrimary(Lcom/android/server/wifi/ClientModeManager;)Z

    move-result v3

    if-eqz v3, :cond_f

    invoke-interface {v2}, Lcom/android/server/wifi/ClientMode;->isConnected()Z

    move-result v2

    if-eqz v2, :cond_f

    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    :cond_2a
    const/4 v0, 0x1

    if-le v1, v0, :cond_48

    .line 525
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory$CmiListener;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-static {v1}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$fgetmClock(Lcom/android/server/wifi/WifiNetworkFactory;)Lcom/android/server/wifi/Clock;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/android/server/wifi/WifiNetworkFactory$CmiListener;->mConcurrentConnectionStartTimeMillis:J

    .line 533
    iget-boolean v1, p0, Lcom/android/server/wifi/WifiNetworkFactory$CmiListener;->mHasAlreadyIncrementedConcurrentConnectionCount:Z

    if-nez v1, :cond_48

    .line 534
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory$CmiListener;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-static {v1}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/WifiNetworkFactory;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiMetrics;->incrementNetworkRequestApiNumConcurrentConnection()V

    .line 535
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiNetworkFactory$CmiListener;->mHasAlreadyIncrementedConcurrentConnectionCount:Z

    :cond_48
    return-void
.end method

.method private isLocalOnlyOrPrimary(Lcom/android/server/wifi/ClientModeManager;)Z
    .registers 3

    .line 513
    invoke-interface {p1}, Lcom/android/server/wifi/ClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object p0

    sget-object v0, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-eq p0, v0, :cond_13

    .line 514
    invoke-interface {p1}, Lcom/android/server/wifi/ClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object p0

    sget-object p1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_LOCAL_ONLY:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

    if-ne p0, p1, :cond_11

    goto :goto_13

    :cond_11
    const/4 p0, 0x0

    return p0

    :cond_13
    :goto_13
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public checkForConcurrencyEndAndIncrementMetrics()V
    .registers 9

    .line 541
    iget-wide v0, p0, Lcom/android/server/wifi/WifiNetworkFactory$CmiListener;->mConcurrentConnectionStartTimeMillis:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-eqz v0, :cond_27

    .line 542
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory$CmiListener;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-static {v0}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/WifiNetworkFactory;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory$CmiListener;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-static {v1}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$fgetmClock(Lcom/android/server/wifi/WifiNetworkFactory;)Lcom/android/server/wifi/Clock;

    move-result-object v1

    .line 544
    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v4

    iget-wide v6, p0, Lcom/android/server/wifi/WifiNetworkFactory$CmiListener;->mConcurrentConnectionStartTimeMillis:J

    sub-long/2addr v4, v6

    const-wide/16 v6, 0x3e8

    .line 543
    div-long/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->toIntExact(J)I

    move-result v1

    .line 542
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiMetrics;->incrementNetworkRequestApiConcurrentConnectionDurationSecHistogram(I)V

    .line 546
    iput-wide v2, p0, Lcom/android/server/wifi/WifiNetworkFactory$CmiListener;->mConcurrentConnectionStartTimeMillis:J

    :cond_27
    return-void
.end method

.method public onConnectionEnd(Lcom/android/server/wifi/ConcreteClientModeManager;)V
    .registers 2

    .line 563
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkFactory$CmiListener;->isLocalOnlyOrPrimary(Lcom/android/server/wifi/ClientModeManager;)Z

    move-result p1

    if-eqz p1, :cond_9

    .line 564
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiNetworkFactory$CmiListener;->checkForConcurrencyEndAndIncrementMetrics()V

    :cond_9
    return-void
.end method
