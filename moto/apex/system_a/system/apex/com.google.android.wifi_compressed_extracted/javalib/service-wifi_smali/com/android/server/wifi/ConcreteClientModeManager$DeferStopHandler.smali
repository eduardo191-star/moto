.class Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;
.super Landroid/os/Handler;
.source "ConcreteClientModeManager.java"


# instance fields
.field private mConnectivityManager:Landroid/net/ConnectivityManager;

.field private mDeferringStartTimeMillis:J

.field private mImsMmTelManager:Landroid/telephony/ims/ImsMmTelManager;

.field private mImsNetworks:Ljava/util/List;

.field private final mImsRegistrationCallback:Landroid/telephony/ims/RegistrationManager$RegistrationCallback;

.field private mIsDeferring:Z

.field private mIsImsNetworkUnregistered:Z

.field private mLooper:Landroid/os/Looper;

.field private mMaximumDeferringTimeMillis:I

.field private final mRunnable:Ljava/lang/Runnable;

.field final synthetic this$0:Lcom/android/server/wifi/ConcreteClientModeManager;


# direct methods
.method public static synthetic $r8$lambda$o_C6pMIKdmPD3iIhzSAjzIjJHrU(Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->lambda$new$0()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmIsDeferring(Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->mIsDeferring:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmIsImsNetworkUnregistered(Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->mIsImsNetworkUnregistered:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mcheckAndContinueToStopWifi(Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->checkAndContinueToStopWifi()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcontinueToStopWifi(Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->continueToStopWifi()V

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/ConcreteClientModeManager;Landroid/os/Looper;)V
    .registers 7

    .line 337
    iput-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    .line 338
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    const/4 v0, 0x0

    .line 265
    iput-boolean v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->mIsDeferring:Z

    const/4 v1, 0x0

    .line 266
    iput-object v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->mImsMmTelManager:Landroid/telephony/ims/ImsMmTelManager;

    .line 267
    iput-object v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->mLooper:Landroid/os/Looper;

    .line 268
    new-instance v2, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;)V

    iput-object v2, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->mRunnable:Ljava/lang/Runnable;

    .line 269
    iput v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->mMaximumDeferringTimeMillis:I

    const-wide/16 v2, 0x0

    .line 270
    iput-wide v2, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->mDeferringStartTimeMillis:J

    .line 271
    iput-object v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->mConnectivityManager:Landroid/net/ConnectivityManager;

    .line 272
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->mImsNetworks:Ljava/util/List;

    .line 273
    iput-boolean v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->mIsImsNetworkUnregistered:Z

    .line 275
    new-instance v0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler$1;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler$1;-><init>(Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;)V

    iput-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->mImsRegistrationCallback:Landroid/telephony/ims/RegistrationManager$RegistrationCallback;

    .line 339
    iput-object p2, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->mLooper:Landroid/os/Looper;

    .line 340
    invoke-static {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmContext(Lcom/android/server/wifi/ConcreteClientModeManager;)Landroid/content/Context;

    move-result-object p1

    const-class p2, Landroid/net/ConnectivityManager;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/ConnectivityManager;

    iput-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->mConnectivityManager:Landroid/net/ConnectivityManager;

    return-void
.end method

.method private checkAndContinueToStopWifi()V
    .registers 5

    .line 390
    iget-boolean v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->mIsImsNetworkUnregistered:Z

    if-nez v0, :cond_5

    goto :goto_3b

    .line 392
    :cond_5
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->mImsNetworks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler$ImsNetworkCallback;

    .line 393
    invoke-virtual {v1}, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler$ImsNetworkCallback;->isNetworkLost()Z

    move-result v1

    if-nez v1, :cond_b

    goto :goto_3b

    .line 397
    :cond_1e
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmContext(Lcom/android/server/wifi/ConcreteClientModeManager;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f050027

    .line 398
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    if-eqz v0, :cond_3c

    .line 399
    iget-object v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->mRunnable:Ljava/lang/Runnable;

    int-to-long v2, v0

    invoke-virtual {p0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result v0

    if-nez v0, :cond_3b

    goto :goto_3c

    :cond_3b
    :goto_3b
    return-void

    .line 400
    :cond_3c
    :goto_3c
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->continueToStopWifi()V

    return-void
.end method

.method private continueToStopWifi()V
    .registers 8

    .line 405
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mgetTag(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "The target role change info "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v2}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmTargetRoleChangeInfo(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 407
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmClock(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/Clock;

    move-result-object v0

    .line 408
    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->mDeferringStartTimeMillis:J

    sub-long/2addr v0, v2

    long-to-int v0, v0

    .line 409
    iget v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->mMaximumDeferringTimeMillis:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-lez v1, :cond_35

    if-lt v0, v1, :cond_35

    move v1, v2

    goto :goto_36

    :cond_35
    move v1, v3

    .line 411
    :goto_36
    iget-object v4, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v4}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmTargetRoleChangeInfo(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;

    move-result-object v4

    .line 415
    iget-object v5, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    if-nez v4, :cond_5e

    .line 412
    invoke-static {v5}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mgetTag(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "Continue to stop wifi"

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 413
    iget-object v2, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v2}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmStateMachine(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->captureObituaryAndQuitNow()V

    .line 414
    iget-object v2, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v2}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v2

    iget-boolean v4, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->mIsDeferring:Z

    invoke-virtual {v2, v4, v1, v0}, Lcom/android/server/wifi/WifiMetrics;->noteWifiOff(ZZI)V

    goto :goto_cc

    .line 415
    :cond_5e
    invoke-static {v5}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmTargetRoleChangeInfo(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;

    move-result-object v4

    iget-object v4, v4, Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;->role:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    sget-object v5, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SCAN_ONLY:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    .line 433
    iget-object v6, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    if-ne v4, v5, :cond_c4

    .line 416
    invoke-static {v6}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/WifiNative;

    move-result-object v4

    iget-object v5, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v5}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmClientInterfaceName(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v6}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmTargetRoleChangeInfo(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;

    move-result-object v6

    iget-object v6, v6, Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;->requestorWs:Landroid/os/WorkSource;

    invoke-virtual {v4, v5, v6}, Lcom/android/server/wifi/WifiNative;->switchClientInterfaceToScanMode(Ljava/lang/String;Landroid/os/WorkSource;)Z

    move-result v4

    .line 427
    iget-object v5, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    if-nez v4, :cond_aa

    .line 418
    invoke-static {v5}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmModeListener(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/ActiveModeManager$Listener;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-interface {v0, v1}, Lcom/android/server/wifi/ActiveModeManager$Listener;->onStartFailure(Lcom/android/server/wifi/ActiveModeManager;)V

    .line 419
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmRole(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v1

    const/4 v4, 0x4

    invoke-static {v0, v1, v4, v3}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mupdateConnectModeState(Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ActiveModeManager$ClientRole;II)V

    .line 421
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmRole(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v1

    invoke-static {v0, v1, v2, v4}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mupdateConnectModeState(Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ActiveModeManager$ClientRole;II)V

    .line 423
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    const-string v1, "Wi-Fi BugReport (STA interface failure):"

    const-string v2, "Fail to switch to scan-only mode in started state"

    invoke-static {v0, v1, v2}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mtakeBugReportInterfaceFailureIfNeeded(Lcom/android/server/wifi/ConcreteClientModeManager;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_cc

    .line 427
    :cond_aa
    invoke-static {v5}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmStateMachine(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    move-result-object v2

    iget-object v4, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v4}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmTargetRoleChangeInfo(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;

    move-result-object v4

    const/4 v5, 0x6

    invoke-virtual {v2, v5, v4}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(ILjava/lang/Object;)V

    .line 430
    iget-object v2, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v2}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v2

    iget-boolean v4, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->mIsDeferring:Z

    invoke-virtual {v2, v4, v1, v0}, Lcom/android/server/wifi/WifiMetrics;->noteWifiOff(ZZI)V

    goto :goto_cc

    .line 433
    :cond_c4
    invoke-static {v6}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmRole(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v0

    const/4 v1, 0x3

    invoke-static {v6, v0, v1, v3}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mupdateConnectModeState(Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ActiveModeManager$ClientRole;II)V

    .line 437
    :goto_cc
    iget-boolean v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->mIsDeferring:Z

    if-nez v0, :cond_d1

    return-void

    .line 439
    :cond_d1
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mgetTag(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Stop DeferWifiOff handler."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 440
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->mRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 441
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->mImsMmTelManager:Landroid/telephony/ims/ImsMmTelManager;

    if-eqz v0, :cond_f7

    .line 443
    :try_start_e5
    iget-object v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->mImsRegistrationCallback:Landroid/telephony/ims/RegistrationManager$RegistrationCallback;

    invoke-virtual {v0, v1}, Landroid/telephony/ims/ImsMmTelManager;->unregisterImsRegistrationCallback(Landroid/telephony/ims/RegistrationManager$RegistrationCallback;)V
    :try_end_ea
    .catch Ljava/lang/RuntimeException; {:try_start_e5 .. :try_end_ea} :catch_eb

    goto :goto_f7

    :catch_eb
    move-exception v0

    .line 445
    iget-object v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mgetTag(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "unregisterImsRegistrationCallback failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 449
    :cond_f7
    :goto_f7
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->mConnectivityManager:Landroid/net/ConnectivityManager;

    if-eqz v0, :cond_120

    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->mImsNetworks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_120

    .line 450
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->mImsNetworks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_109
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_11b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler$ImsNetworkCallback;

    .line 451
    iget-object v2, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->mConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v2, v1}, Landroid/net/ConnectivityManager;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V

    goto :goto_109

    .line 453
    :cond_11b
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->mImsNetworks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 456
    :cond_120
    iput-boolean v3, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->mIsDeferring:Z

    .line 457
    iput-boolean v3, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->mIsImsNetworkUnregistered:Z

    return-void
.end method

.method private synthetic lambda$new$0()V
    .registers 1

    .line 268
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->continueToStopWifi()V

    return-void
.end method

.method private registerImsNetworkCallback(I)V
    .registers 6

    .line 379
    new-instance v0, Landroid/net/NetworkRequest$Builder;

    invoke-direct {v0}, Landroid/net/NetworkRequest$Builder;-><init>()V

    .line 380
    invoke-virtual {v0, p1}, Landroid/net/NetworkRequest$Builder;->addCapability(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v0

    const/4 v1, 0x0

    .line 381
    invoke-virtual {v0, v1}, Landroid/net/NetworkRequest$Builder;->addTransportType(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v0

    .line 382
    invoke-virtual {v0}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    move-result-object v0

    .line 383
    new-instance v1, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler$ImsNetworkCallback;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler$ImsNetworkCallback;-><init>(Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;I)V

    .line 384
    iget-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->mConnectivityManager:Landroid/net/ConnectivityManager;

    new-instance v2, Landroid/os/Handler;

    iget-object v3, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->mLooper:Landroid/os/Looper;

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {p1, v0, v1, v2}, Landroid/net/ConnectivityManager;->registerNetworkCallback(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V

    .line 386
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->mImsNetworks:Ljava/util/List;

    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method


# virtual methods
.method public start(I)V
    .registers 5

    .line 344
    iget-boolean v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->mIsDeferring:Z

    if-eqz v0, :cond_5

    return-void

    .line 346
    :cond_5
    iput p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->mMaximumDeferringTimeMillis:I

    .line 347
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmClock(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/Clock;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->mDeferringStartTimeMillis:J

    if-nez p1, :cond_19

    .line 350
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->continueToStopWifi()V

    return-void

    .line 354
    :cond_19
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmActiveSubId(Lcom/android/server/wifi/ConcreteClientModeManager;)I

    move-result v0

    invoke-static {v0}, Landroid/telephony/ims/ImsMmTelManager;->createForSubscriptionId(I)Landroid/telephony/ims/ImsMmTelManager;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->mImsMmTelManager:Landroid/telephony/ims/ImsMmTelManager;

    if-eqz v0, :cond_86

    .line 355
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->mRunnable:Ljava/lang/Runnable;

    int-to-long v1, p1

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result v0

    if-nez v0, :cond_31

    goto :goto_86

    :cond_31
    const/4 v0, 0x1

    .line 361
    iput-boolean v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->mIsDeferring:Z

    .line 362
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mgetTag(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Start DeferWifiOff handler with deferring time "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " ms for subId: "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmActiveSubId(Lcom/android/server/wifi/ConcreteClientModeManager;)I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 365
    :try_start_59
    iget-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->mImsMmTelManager:Landroid/telephony/ims/ImsMmTelManager;

    new-instance v0, Lcom/android/wifi/x/com/android/modules/utils/HandlerExecutor;

    new-instance v1, Landroid/os/Handler;

    iget-object v2, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->mLooper:Landroid/os/Looper;

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {v0, v1}, Lcom/android/wifi/x/com/android/modules/utils/HandlerExecutor;-><init>(Landroid/os/Handler;)V

    iget-object v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->mImsRegistrationCallback:Landroid/telephony/ims/RegistrationManager$RegistrationCallback;

    invoke-virtual {p1, v0, v1}, Landroid/telephony/ims/ImsMmTelManager;->registerImsRegistrationCallback(Ljava/util/concurrent/Executor;Landroid/telephony/ims/RegistrationManager$RegistrationCallback;)V
    :try_end_6c
    .catch Ljava/lang/RuntimeException; {:try_start_59 .. :try_end_6c} :catch_76
    .catch Landroid/telephony/ims/ImsException; {:try_start_59 .. :try_end_6c} :catch_76

    const/4 p1, 0x4

    .line 374
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->registerImsNetworkCallback(I)V

    const/16 p1, 0xa

    .line 375
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->registerImsNetworkCallback(I)V

    return-void

    :catch_76
    move-exception p1

    .line 369
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mgetTag(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "registerImsRegistrationCallback failed"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 370
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->continueToStopWifi()V

    return-void

    .line 357
    :cond_86
    :goto_86
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->continueToStopWifi()V

    return-void
.end method
