.class Lcom/android/server/wifi/WifiServiceImpl$WifiPhoneStateListener;
.super Landroid/telephony/PhoneStateListener;
.source "WifiServiceImpl.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiServiceImpl;


# direct methods
.method public static synthetic $r8$lambda$e_LtuZON6gHCQRI4C4USFuqSAmA(Lcom/android/server/wifi/WifiServiceImpl$WifiPhoneStateListener;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiServiceImpl$WifiPhoneStateListener;->lambda$onActiveDataSubscriptionIdChanged$0(I)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;Landroid/os/Looper;)V
    .registers 4

    .line 426
    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$WifiPhoneStateListener;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    .line 427
    new-instance p1, Lcom/android/wifi/x/com/android/modules/utils/HandlerExecutor;

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {p1, v0}, Lcom/android/wifi/x/com/android/modules/utils/HandlerExecutor;-><init>(Landroid/os/Handler;)V

    invoke-direct {p0, p1}, Landroid/telephony/PhoneStateListener;-><init>(Ljava/util/concurrent/Executor;)V

    return-void
.end method

.method private synthetic lambda$onActiveDataSubscriptionIdChanged$0(I)V
    .registers 4

    .line 434
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "OBSERVED active data subscription change, subId: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiService"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 435
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$WifiPhoneStateListener;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmTetheredSoftApTracker(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiServiceImpl$TetheredSoftApTracker;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiServiceImpl$TetheredSoftApTracker;->updateSoftApCapabilityWhenCarrierConfigChanged(I)V

    .line 436
    iget-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$WifiPhoneStateListener;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmActiveModeWarden(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object p1

    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$WifiPhoneStateListener;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmTetheredSoftApTracker(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiServiceImpl$TetheredSoftApTracker;

    move-result-object p0

    .line 437
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->getSoftApCapability()Landroid/net/wifi/SoftApCapability;

    move-result-object p0

    const/4 v0, 0x1

    .line 436
    invoke-virtual {p1, p0, v0}, Lcom/android/server/wifi/ActiveModeWarden;->updateSoftApCapability(Landroid/net/wifi/SoftApCapability;I)V

    return-void
.end method


# virtual methods
.method public onActiveDataSubscriptionIdChanged(I)V
    .registers 4

    .line 433
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$WifiPhoneStateListener;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmWifiThreadRunner(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiThreadRunner;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/WifiServiceImpl$WifiPhoneStateListener$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/WifiServiceImpl$WifiPhoneStateListener$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/WifiServiceImpl$WifiPhoneStateListener;I)V

    .line 439
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const-string p1, "#onActiveDataSubscriptionIdChanged"

    invoke-virtual {p0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 433
    invoke-virtual {v0, v1, p0}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return-void
.end method
