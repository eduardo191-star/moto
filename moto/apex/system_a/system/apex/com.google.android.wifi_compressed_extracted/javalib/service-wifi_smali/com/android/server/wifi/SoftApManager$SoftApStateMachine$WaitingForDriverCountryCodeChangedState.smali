.class Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;
.super Lcom/android/server/wifi/RunnerState;
.source "SoftApManager.java"


# instance fields
.field private final mCountryCodeChangeListener:Lcom/android/server/wifi/WifiCountryCode$ChangeListener;

.field final synthetic this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;


# direct methods
.method public static synthetic $r8$lambda$1Qs4NYLSg0POqGifPFkl6AbE8eQ(Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->lambda$new$0(Ljava/lang/String;)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;I)V
    .registers 3

    .line 1493
    iput-object p1, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    .line 1494
    iget-object p1, p1, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {p1}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/SoftApManager;)Lcom/android/server/wifi/WifiInjector;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getWifiHandlerLocalLog()Lcom/android/wifi/x/android/util/LocalLog;

    move-result-object p1

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/RunnerState;-><init>(ILcom/android/wifi/x/android/util/LocalLog;)V

    .line 1490
    new-instance p1, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;)V

    iput-object p1, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->mCountryCodeChangeListener:Lcom/android/server/wifi/WifiCountryCode$ChangeListener;

    return-void
.end method

.method private synthetic lambda$new$0(Ljava/lang/String;)V
    .registers 3

    .line 1491
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    const/16 v0, 0x11

    invoke-virtual {p0, v0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(ILjava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public enterImpl()V
    .registers 4

    .line 1499
    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {v0}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/SoftApManager;)Lcom/android/server/wifi/WifiInjector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getWifiCountryCode()Lcom/android/server/wifi/WifiCountryCode;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->mCountryCodeChangeListener:Lcom/android/server/wifi/WifiCountryCode$ChangeListener;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiCountryCode;->registerListener(Lcom/android/server/wifi/WifiCountryCode$ChangeListener;)V

    .line 1500
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    const/16 v0, 0x12

    const-wide/16 v1, 0x1388

    invoke-virtual {p0, v0, v1, v2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessageDelayed(IJ)V

    return-void
.end method

.method public exitImpl()V
    .registers 3

    .line 1505
    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {v0}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/SoftApManager;)Lcom/android/server/wifi/WifiInjector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getWifiCountryCode()Lcom/android/server/wifi/WifiCountryCode;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->mCountryCodeChangeListener:Lcom/android/server/wifi/WifiCountryCode$ChangeListener;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiCountryCode;->unregisterListener(Lcom/android/server/wifi/WifiCountryCode$ChangeListener;)V

    .line 1506
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    const/16 v0, 0x12

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->removeMessages(I)V
    invoke-static {p0, v0}, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->access$000(Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;I)V

    return-void
.end method

.method public getMessageLogRec(I)Ljava/lang/String;
    .registers 5

    .line 1584
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Lcom/android/server/wifi/SoftApManager;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class v2, Lcom/android/server/wifi/RunnerState;

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    .line 1585
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->getWhatToString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public processMessageImpl(Landroid/os/Message;)Z
    .registers 13

    .line 1511
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0x11

    const/4 v2, 0x1

    if-ne v0, v1, :cond_202

    .line 1512
    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {v0}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmCountryCode(Lcom/android/server/wifi/SoftApManager;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_43

    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {v0}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmCountryCode(Lcom/android/server/wifi/SoftApManager;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    .line 1513
    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_43

    .line 1514
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {p0}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$mgetTag(Lcom/android/server/wifi/SoftApManager;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Ignore country code changed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 1517
    :cond_43
    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {v0}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$mgetTag(Lcom/android/server/wifi/SoftApManager;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Driver country code change to "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", continue starting."

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1519
    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fputmCountryCode(Lcom/android/server/wifi/SoftApManager;Ljava/lang/String;)V

    .line 1520
    iget-object p1, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    iget-object p1, p1, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {p1}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmCurrentSoftApCapability(Lcom/android/server/wifi/SoftApManager;)Landroid/net/wifi/SoftApCapability;

    move-result-object p1

    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {v0}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmCountryCode(Lcom/android/server/wifi/SoftApManager;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/net/wifi/SoftApCapability;->setCountryCode(Ljava/lang/String;)V

    .line 1521
    iget-object p1, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    iget-object p1, p1, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {p1}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmCurrentSoftApCapability(Lcom/android/server/wifi/SoftApManager;)Landroid/net/wifi/SoftApCapability;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    iget-object v1, v1, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {v1}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmContext(Lcom/android/server/wifi/SoftApManager;)Landroid/net/wifi/WifiContext;

    move-result-object v1

    iget-object v3, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    iget-object v3, v3, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {v3}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/SoftApManager;)Lcom/android/server/wifi/WifiNative;

    move-result-object v3

    const/4 v4, 0x0

    .line 1522
    invoke-static {v0, v1, v3, v4}, Lcom/android/server/wifi/util/ApConfigUtil;->updateSoftApCapabilityWithAvailableChannelList(Landroid/net/wifi/SoftApCapability;Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/WifiNative;Landroid/util/SparseArray;)Landroid/net/wifi/SoftApCapability;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fputmCurrentSoftApCapability(Lcom/android/server/wifi/SoftApManager;Landroid/net/wifi/SoftApCapability;)V

    .line 1524
    iget-object p1, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    iget-object p1, p1, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {p1}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$mupdateSafeChannelFrequencyList(Lcom/android/server/wifi/SoftApManager;)V

    .line 1525
    iget-object p1, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    iget-object p1, p1, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {p1}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmCurrentSoftApConfiguration(Lcom/android/server/wifi/SoftApManager;)Landroid/net/wifi/SoftApConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getBands()[I

    move-result-object p1

    .line 1526
    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    invoke-static {v0}, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->-$$Nest$misBridgedApAvailable(Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;)Z

    move-result v0

    if-eqz v0, :cond_f5

    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {v0}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmIsUsingPersistentSoftApConfiguration(Lcom/android/server/wifi/SoftApManager;)Z

    move-result v0

    if-eqz v0, :cond_f5

    .line 1527
    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {v0}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmCurrentSoftApConfiguration(Lcom/android/server/wifi/SoftApManager;)Landroid/net/wifi/SoftApConfiguration;

    move-result-object v1

    iget-object v3, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    iget-object v3, v3, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {v3}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmCurrentSoftApCapability(Lcom/android/server/wifi/SoftApManager;)Landroid/net/wifi/SoftApCapability;

    move-result-object v3

    iget-object v4, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    iget-object v4, v4, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {v4}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmContext(Lcom/android/server/wifi/SoftApManager;)Landroid/net/wifi/WifiContext;

    move-result-object v4

    iget-object v5, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    iget-object v5, v5, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {v5}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/SoftApManager;)Lcom/android/server/wifi/WifiInjector;

    move-result-object v5

    .line 1532
    invoke-virtual {v5}, Lcom/android/server/wifi/WifiInjector;->getDeviceConfigFacade()Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object v5

    .line 1533
    invoke-virtual {v5}, Lcom/android/server/wifi/DeviceConfigFacade;->getFeatureFlags()Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    move-result-object v5

    .line 1528
    invoke-static {v1, v3, v4, v5}, Lcom/android/server/wifi/util/ApConfigUtil;->maybeUpgradeToDualBand(Landroid/net/wifi/SoftApConfiguration;Landroid/net/wifi/SoftApCapability;Landroid/net/wifi/WifiContext;Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;)Landroid/net/wifi/SoftApConfiguration;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fputmCurrentSoftApConfiguration(Lcom/android/server/wifi/SoftApManager;Landroid/net/wifi/SoftApConfiguration;)V

    .line 1535
    :cond_f5
    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/SoftApManager;->isBridgedMode()Z

    move-result v0

    if-eqz v0, :cond_213

    .line 1536
    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {v0}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmCurrentSoftApConfiguration(Lcom/android/server/wifi/SoftApManager;)Landroid/net/wifi/SoftApConfiguration;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    iget-object v1, v1, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {v1}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmCurrentSoftApCapability(Lcom/android/server/wifi/SoftApManager;)Landroid/net/wifi/SoftApCapability;

    move-result-object v1

    iget-object v3, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    iget-object v3, v3, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {v3}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmCoexManager(Lcom/android/server/wifi/SoftApManager;)Lcom/android/server/wifi/coex/CoexManager;

    move-result-object v3

    iget-object v4, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    iget-object v4, v4, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {v4}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmContext(Lcom/android/server/wifi/SoftApManager;)Landroid/net/wifi/WifiContext;

    move-result-object v4

    .line 1537
    invoke-static {v0, v1, v3, v4}, Lcom/android/server/wifi/util/ApConfigUtil;->removeUnavailableBandsFromConfig(Landroid/net/wifi/SoftApConfiguration;Landroid/net/wifi/SoftApCapability;Lcom/android/server/wifi/coex/CoexManager;Landroid/net/wifi/WifiContext;)Landroid/net/wifi/SoftApConfiguration;

    move-result-object v0

    .line 1545
    iget-object v1, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    if-nez v0, :cond_137

    .line 1541
    iget-object p1, v1, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    const/4 v0, 0x4

    invoke-static {p1, v0}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$mhandleStartSoftApFailure(Lcom/android/server/wifi/SoftApManager;I)V

    .line 1542
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    invoke-static {p0}, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->-$$Nest$fgetmIdleState(Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;)Lcom/android/wifi/x/com/android/internal/util/State;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    return v2

    .line 1545
    :cond_137
    iget-object v1, v1, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {v1, v0}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fputmCurrentSoftApConfiguration(Lcom/android/server/wifi/SoftApManager;Landroid/net/wifi/SoftApConfiguration;)V

    .line 1546
    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {v0}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmCurrentSoftApConfiguration(Lcom/android/server/wifi/SoftApManager;)Landroid/net/wifi/SoftApConfiguration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/SoftApConfiguration;->getBands()[I

    move-result-object v0

    array-length v0, v0

    array-length v1, p1

    if-eq v0, v1, :cond_213

    .line 1547
    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {v0}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$mgetTag(Lcom/android/server/wifi/SoftApManager;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Restarting AP interface to accommodate band change from "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1548
    invoke-static {p1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " to "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    iget-object p1, p1, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {p1}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmCurrentSoftApConfiguration(Lcom/android/server/wifi/SoftApManager;)Landroid/net/wifi/SoftApConfiguration;

    move-result-object p1

    .line 1549
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getBands()[I

    move-result-object p1

    invoke-static {p1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1547
    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1550
    iget-object p1, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    iget-object p1, p1, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {p1}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/SoftApManager;)Lcom/android/server/wifi/WifiNative;

    move-result-object p1

    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {v0}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmApInterfaceName(Lcom/android/server/wifi/SoftApManager;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/WifiNative;->teardownInterface(Ljava/lang/String;)V

    .line 1551
    iget-object p1, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    iget-object p1, p1, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {p1}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/SoftApManager;)Lcom/android/server/wifi/WifiNative;

    move-result-object v3

    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    invoke-static {v0}, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->-$$Nest$fgetmWifiNativeInterfaceCallback(Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;)Lcom/android/server/wifi/WifiNative$InterfaceCallback;

    move-result-object v4

    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {v0}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmRequestorWs(Lcom/android/server/wifi/SoftApManager;)Landroid/os/WorkSource;

    move-result-object v5

    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {v0}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmCurrentSoftApConfiguration(Lcom/android/server/wifi/SoftApManager;)Landroid/net/wifi/SoftApConfiguration;

    move-result-object v0

    .line 1553
    invoke-virtual {v0}, Landroid/net/wifi/SoftApConfiguration;->getBand()I

    move-result v6

    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {v0}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$misBridgeRequired(Lcom/android/server/wifi/SoftApManager;)Z

    move-result v7

    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    iget-object v8, v0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    .line 1554
    invoke-static {v8}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$mgetVendorData(Lcom/android/server/wifi/SoftApManager;)Ljava/util/List;

    move-result-object v9

    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {v0}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmIsUsingMlo(Lcom/android/server/wifi/SoftApManager;)Z

    move-result v10

    .line 1551
    invoke-virtual/range {v3 .. v10}, Lcom/android/server/wifi/WifiNative;->setupInterfaceForSoftApMode(Lcom/android/server/wifi/WifiNative$InterfaceCallback;Landroid/os/WorkSource;IZLcom/android/server/wifi/SoftApManager;Ljava/util/List;Z)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fputmApInterfaceName(Lcom/android/server/wifi/SoftApManager;Ljava/lang/String;)V

    .line 1555
    iget-object p1, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    iget-object p1, p1, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {p1}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmApInterfaceName(Lcom/android/server/wifi/SoftApManager;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_213

    .line 1556
    iget-object p1, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    iget-object p1, p1, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {p1}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$mgetTag(Lcom/android/server/wifi/SoftApManager;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "setup failure when creating single AP iface"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1557
    iget-object p1, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    iget-object p1, p1, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    const/4 v0, 0x2

    invoke-static {p1, v0}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$mhandleStartSoftApFailure(Lcom/android/server/wifi/SoftApManager;I)V

    .line 1558
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    invoke-static {p0}, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->-$$Nest$fgetmIdleState(Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;)Lcom/android/wifi/x/com/android/internal/util/State;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    return v2

    .line 1567
    :cond_202
    iget-object v1, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    const/16 v3, 0x12

    if-ne v0, v3, :cond_236

    .line 1564
    iget-object p1, v1, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {p1}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$mgetTag(Lcom/android/server/wifi/SoftApManager;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "Timed out waiting for driver country code change, continue starting anyway."

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1572
    :cond_213
    iget-object p1, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    iget-object p1, p1, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {p1}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$mstartSoftAp(Lcom/android/server/wifi/SoftApManager;)I

    move-result p1

    .line 1578
    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    if-eq p1, v2, :cond_22e

    .line 1574
    iget-object v0, v0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {v0, p1}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$mhandleStartSoftApFailure(Lcom/android/server/wifi/SoftApManager;I)V

    .line 1575
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    invoke-static {p0}, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->-$$Nest$fgetmIdleState(Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;)Lcom/android/wifi/x/com/android/internal/util/State;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    return v2

    .line 1578
    :cond_22e
    invoke-static {v0}, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->-$$Nest$fgetmStartedState(Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;)Lcom/android/wifi/x/com/android/internal/util/State;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    return v2

    .line 1567
    :cond_236
    iget-object v0, v1, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {v0}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$mgetTag(Lcom/android/server/wifi/SoftApManager;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Defer "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    iget v4, p1, Landroid/os/Message;->what:I

    invoke-virtual {v3, v4}, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->getWhatToString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " while waiting for driver country code change."

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1569
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->deferMessage(Landroid/os/Message;)V

    return v2
.end method
