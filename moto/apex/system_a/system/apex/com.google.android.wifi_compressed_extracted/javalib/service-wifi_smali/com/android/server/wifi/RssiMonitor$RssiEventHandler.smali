.class Lcom/android/server/wifi/RssiMonitor$RssiEventHandler;
.super Ljava/lang/Object;
.source "RssiMonitor.java"

# interfaces
.implements Lcom/android/server/wifi/WifiNative$WifiRssiEventHandler;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/RssiMonitor;


# direct methods
.method public static synthetic $r8$lambda$UTuOdS0tFysXKrDQfaf1ieXxBRc(Lcom/android/server/wifi/RssiMonitor$RssiEventHandler;B)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/RssiMonitor$RssiEventHandler;->lambda$onRssiThresholdBreached$0(B)V

    return-void
.end method

.method public static synthetic $r8$lambda$qWKHqmTr0eyzGB6Ce1Oq5dVAVJk(Lcom/android/server/wifi/RssiMonitor$RssiEventHandler;B)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/RssiMonitor$RssiEventHandler;->lambda$onRssiThresholdBreached$1(B)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/RssiMonitor;)V
    .registers 2

    .line 70
    iput-object p1, p0, Lcom/android/server/wifi/RssiMonitor$RssiEventHandler;->this$0:Lcom/android/server/wifi/RssiMonitor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private synthetic lambda$onRssiThresholdBreached$0(B)V
    .registers 2

    .line 83
    iget-object p0, p0, Lcom/android/server/wifi/RssiMonitor$RssiEventHandler;->this$0:Lcom/android/server/wifi/RssiMonitor;

    invoke-static {p0, p1}, Lcom/android/server/wifi/RssiMonitor;->-$$Nest$mprocessClientRssiThresholdBreached(Lcom/android/server/wifi/RssiMonitor;I)V

    return-void
.end method

.method private synthetic lambda$onRssiThresholdBreached$1(B)V
    .registers 2

    .line 86
    iget-object p0, p0, Lcom/android/server/wifi/RssiMonitor$RssiEventHandler;->this$0:Lcom/android/server/wifi/RssiMonitor;

    invoke-static {p0, p1}, Lcom/android/server/wifi/RssiMonitor;->-$$Nest$mhandleRssiBreachRestartRssiMonitor(Lcom/android/server/wifi/RssiMonitor;B)V

    return-void
.end method


# virtual methods
.method public onRssiThresholdBreached(B)V
    .registers 5

    .line 73
    iget-object v0, p0, Lcom/android/server/wifi/RssiMonitor$RssiEventHandler;->this$0:Lcom/android/server/wifi/RssiMonitor;

    invoke-static {v0}, Lcom/android/server/wifi/RssiMonitor;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/RssiMonitor;)Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 74
    iget-object v0, p0, Lcom/android/server/wifi/RssiMonitor$RssiEventHandler;->this$0:Lcom/android/server/wifi/RssiMonitor;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onRssiThresholdBreach event. Cur Rssi = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/wifi/RssiMonitor;->-$$Nest$mlogd(Lcom/android/server/wifi/RssiMonitor;Ljava/lang/String;)V

    .line 81
    :cond_1b
    iget-object v0, p0, Lcom/android/server/wifi/RssiMonitor$RssiEventHandler;->this$0:Lcom/android/server/wifi/RssiMonitor;

    invoke-static {v0}, Lcom/android/server/wifi/RssiMonitor;->-$$Nest$fgetmEnableClientRssiMonitor(Lcom/android/server/wifi/RssiMonitor;)Z

    move-result v0

    if-eqz v0, :cond_40

    iget-object v0, p0, Lcom/android/server/wifi/RssiMonitor$RssiEventHandler;->this$0:Lcom/android/server/wifi/RssiMonitor;

    invoke-static {v0}, Lcom/android/server/wifi/RssiMonitor;->-$$Nest$fgetmWifiGlobals(Lcom/android/server/wifi/RssiMonitor;)Lcom/android/server/wifi/WifiGlobals;

    move-result-object v0

    .line 82
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiGlobals;->getClientRssiMonitorThresholdDbm()I

    move-result v0

    if-gt p1, v0, :cond_40

    .line 83
    iget-object v0, p0, Lcom/android/server/wifi/RssiMonitor$RssiEventHandler;->this$0:Lcom/android/server/wifi/RssiMonitor;

    invoke-static {v0}, Lcom/android/server/wifi/RssiMonitor;->-$$Nest$fgetmWifiThreadRunner(Lcom/android/server/wifi/RssiMonitor;)Lcom/android/server/wifi/WifiThreadRunner;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/RssiMonitor$RssiEventHandler$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/RssiMonitor$RssiEventHandler$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/RssiMonitor$RssiEventHandler;B)V

    const-string p0, "RssiMonitor#processClientRssiThresholdBreached"

    invoke-virtual {v0, v1, p0}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return-void

    .line 86
    :cond_40
    iget-object v0, p0, Lcom/android/server/wifi/RssiMonitor$RssiEventHandler;->this$0:Lcom/android/server/wifi/RssiMonitor;

    invoke-static {v0}, Lcom/android/server/wifi/RssiMonitor;->-$$Nest$fgetmWifiThreadRunner(Lcom/android/server/wifi/RssiMonitor;)Lcom/android/server/wifi/WifiThreadRunner;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/RssiMonitor$RssiEventHandler$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/RssiMonitor$RssiEventHandler$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/RssiMonitor$RssiEventHandler;B)V

    const-string p0, "RssiMonitor#handleRssiBreachRestartRssiMonitor"

    invoke-virtual {v0, v1, p0}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return-void
.end method
