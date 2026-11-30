.class final Lcom/android/server/wifi/WifiServiceImpl$TetheredSoftApTracker;
.super Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;
.source "WifiServiceImpl.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiServiceImpl;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;)V
    .registers 3

    .line 2845
    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$TetheredSoftApTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;-><init>(Lcom/android/server/wifi/WifiServiceImpl;Lcom/android/server/wifi/WifiServiceImpl-IA;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;Lcom/android/server/wifi/WifiServiceImpl-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiServiceImpl$TetheredSoftApTracker;-><init>(Lcom/android/server/wifi/WifiServiceImpl;)V

    return-void
.end method


# virtual methods
.method public updateSoftApCapabilityWhenCarrierConfigChanged(I)V
    .registers 4

    .line 2847
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$TetheredSoftApTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/WifiServiceImpl;)Landroid/net/wifi/WifiContext;

    move-result-object v0

    const-class v1, Landroid/telephony/CarrierConfigManager;

    .line 2848
    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiContext;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/CarrierConfigManager;

    if-nez v0, :cond_11

    goto :goto_3b

    .line 2850
    :cond_11
    invoke-virtual {v0, p1}, Landroid/telephony/CarrierConfigManager;->getConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object p1

    if-nez p1, :cond_18

    goto :goto_3b

    .line 2852
    :cond_18
    const-string v0, "wifi.hotspot_maximum_client_count"

    invoke-virtual {p1, v0}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result p1

    .line 2854
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$TetheredSoftApTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmResourceCache(Lcom/android/server/wifi/WifiServiceImpl;)Landroid/net/wifi/util/WifiResourceCache;

    move-result-object v0

    const v1, 0x7f05005d

    invoke-virtual {v0, v1}, Landroid/net/wifi/util/WifiResourceCache;->getInteger(I)I

    move-result v0

    if-lez p1, :cond_31

    .line 2857
    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 2860
    :cond_31
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->getSoftApCapability()Landroid/net/wifi/SoftApCapability;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/wifi/SoftApCapability;->getMaxSupportedClients()I

    move-result p1

    if-ne v0, p1, :cond_3c

    :goto_3b
    return-void

    .line 2863
    :cond_3c
    new-instance p1, Landroid/net/wifi/SoftApCapability;

    iget-object v1, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mSoftApCapability:Landroid/net/wifi/SoftApCapability;

    invoke-direct {p1, v1}, Landroid/net/wifi/SoftApCapability;-><init>(Landroid/net/wifi/SoftApCapability;)V

    .line 2864
    invoke-virtual {p1, v0}, Landroid/net/wifi/SoftApCapability;->setMaxSupportedClients(I)V

    .line 2866
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->onCapabilityChanged(Landroid/net/wifi/SoftApCapability;)V

    return-void
.end method
