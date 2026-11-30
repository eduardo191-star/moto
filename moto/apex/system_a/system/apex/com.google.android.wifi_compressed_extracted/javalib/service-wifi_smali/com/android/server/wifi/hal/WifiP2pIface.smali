.class public Lcom/android/server/wifi/hal/WifiP2pIface;
.super Ljava/lang/Object;
.source "WifiP2pIface.java"

# interfaces
.implements Lcom/android/server/wifi/hal/WifiHal$WifiInterface;


# instance fields
.field private final mWifiP2pIface:Lcom/android/server/wifi/hal/IWifiP2pIface;


# direct methods
.method public constructor <init>(Lcom/android/wifi/x/android/hardware/wifi/IWifiP2pIface;)V
    .registers 2

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/hal/WifiP2pIface;->createWifiP2pIfaceAidlImplMockable(Lcom/android/wifi/x/android/hardware/wifi/IWifiP2pIface;)Lcom/android/server/wifi/hal/WifiP2pIfaceAidlImpl;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiP2pIface;->mWifiP2pIface:Lcom/android/server/wifi/hal/IWifiP2pIface;

    return-void
.end method

.method public constructor <init>(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiP2pIface;)V
    .registers 2

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/hal/WifiP2pIface;->createWifiP2pIfaceHidlImplMockable(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiP2pIface;)Lcom/android/server/wifi/hal/WifiP2pIfaceHidlImpl;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiP2pIface;->mWifiP2pIface:Lcom/android/server/wifi/hal/IWifiP2pIface;

    return-void
.end method

.method private handleNullIface(Ljava/lang/String;)V
    .registers 3

    .line 50
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Cannot call "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " because mWifiP2pIface is null"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiP2pIface"

    invoke-static {p1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method protected createWifiP2pIfaceAidlImplMockable(Lcom/android/wifi/x/android/hardware/wifi/IWifiP2pIface;)Lcom/android/server/wifi/hal/WifiP2pIfaceAidlImpl;
    .registers 2

    .line 46
    new-instance p0, Lcom/android/server/wifi/hal/WifiP2pIfaceAidlImpl;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiP2pIfaceAidlImpl;-><init>(Lcom/android/wifi/x/android/hardware/wifi/IWifiP2pIface;)V

    return-object p0
.end method

.method protected createWifiP2pIfaceHidlImplMockable(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiP2pIface;)Lcom/android/server/wifi/hal/WifiP2pIfaceHidlImpl;
    .registers 2

    .line 41
    new-instance p0, Lcom/android/server/wifi/hal/WifiP2pIfaceHidlImpl;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiP2pIfaceHidlImpl;-><init>(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiP2pIface;)V

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 60
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiP2pIface;->mWifiP2pIface:Lcom/android/server/wifi/hal/IWifiP2pIface;

    if-nez v0, :cond_b

    .line 61
    const-string v0, "getName"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiP2pIface;->handleNullIface(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    .line 64
    :cond_b
    invoke-interface {v0}, Lcom/android/server/wifi/hal/IWifiP2pIface;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
