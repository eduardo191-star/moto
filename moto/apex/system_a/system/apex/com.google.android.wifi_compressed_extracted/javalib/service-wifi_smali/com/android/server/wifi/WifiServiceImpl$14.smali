.class Lcom/android/server/wifi/WifiServiceImpl$14;
.super Landroid/content/BroadcastReceiver;
.source "WifiServiceImpl.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiServiceImpl;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;)V
    .registers 2

    .line 6220
    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$14;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 6223
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getActiveDataSubscriptionId()I

    move-result p1

    .line 6224
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "ACTION_CARRIER_CONFIG_CHANGED, active subId: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "WifiService"

    invoke-static {v0, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6226
    iget-object p2, p0, Lcom/android/server/wifi/WifiServiceImpl$14;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {p2}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmTetheredSoftApTracker(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiServiceImpl$TetheredSoftApTracker;

    move-result-object p2

    .line 6227
    invoke-virtual {p2, p1}, Lcom/android/server/wifi/WifiServiceImpl$TetheredSoftApTracker;->updateSoftApCapabilityWhenCarrierConfigChanged(I)V

    .line 6228
    iget-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$14;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmActiveModeWarden(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object p1

    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$14;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmTetheredSoftApTracker(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiServiceImpl$TetheredSoftApTracker;

    move-result-object p0

    .line 6229
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->getSoftApCapability()Landroid/net/wifi/SoftApCapability;

    move-result-object p0

    const/4 p2, 0x1

    .line 6228
    invoke-virtual {p1, p0, p2}, Lcom/android/server/wifi/ActiveModeWarden;->updateSoftApCapability(Landroid/net/wifi/SoftApCapability;I)V

    return-void
.end method
