.class public Lcom/android/server/wifi/WifiNative$SoftApHalCallbackFromWificond;
.super Ljava/lang/Object;
.source "WifiNative.java"

# interfaces
.implements Landroid/net/wifi/nl80211/WifiNl80211Manager$SoftApCallback;


# instance fields
.field private mIfaceName:Ljava/lang/String;

.field private mSoftApHalCallback:Lcom/android/server/wifi/WifiNative$SoftApHalCallback;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiNative;Ljava/lang/String;Lcom/android/server/wifi/WifiNative$SoftApHalCallback;)V
    .registers 4

    .line 370
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 371
    iput-object p2, p0, Lcom/android/server/wifi/WifiNative$SoftApHalCallbackFromWificond;->mIfaceName:Ljava/lang/String;

    .line 372
    iput-object p3, p0, Lcom/android/server/wifi/WifiNative$SoftApHalCallbackFromWificond;->mSoftApHalCallback:Lcom/android/server/wifi/WifiNative$SoftApHalCallback;

    return-void
.end method


# virtual methods
.method public onConnectedClientsChanged(Landroid/net/wifi/nl80211/NativeWifiClient;Z)V
    .registers 5

    .line 388
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative$SoftApHalCallbackFromWificond;->mSoftApHalCallback:Lcom/android/server/wifi/WifiNative$SoftApHalCallback;

    iget-object p0, p0, Lcom/android/server/wifi/WifiNative$SoftApHalCallbackFromWificond;->mIfaceName:Ljava/lang/String;

    .line 389
    invoke-virtual {p1}, Landroid/net/wifi/nl80211/NativeWifiClient;->getMacAddress()Landroid/net/MacAddress;

    move-result-object p1

    const/4 v1, 0x0

    .line 388
    invoke-interface {v0, p0, p1, p2, v1}, Lcom/android/server/wifi/WifiNative$SoftApHalCallback;->onConnectedClientsChanged(Ljava/lang/String;Landroid/net/MacAddress;ZI)V

    return-void
.end method

.method public onFailure()V
    .registers 1

    .line 377
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative$SoftApHalCallbackFromWificond;->mSoftApHalCallback:Lcom/android/server/wifi/WifiNative$SoftApHalCallback;

    invoke-interface {p0}, Lcom/android/server/wifi/WifiNative$SoftApHalCallback;->onFailure()V

    return-void
.end method

.method public onSoftApChannelSwitched(II)V
    .registers 11

    .line 382
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative$SoftApHalCallbackFromWificond;->mSoftApHalCallback:Lcom/android/server/wifi/WifiNative$SoftApHalCallback;

    iget-object v1, p0, Lcom/android/server/wifi/WifiNative$SoftApHalCallbackFromWificond;->mIfaceName:Ljava/lang/String;

    const/4 v6, 0x0

    .line 383
    sget-object v7, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    const/4 v4, 0x0

    const/4 v5, 0x0

    move v2, p1

    move v3, p2

    .line 382
    invoke-interface/range {v0 .. v7}, Lcom/android/server/wifi/WifiNative$SoftApHalCallback;->onInfoChanged(Ljava/lang/String;IIILandroid/net/MacAddress;Landroid/net/MacAddress;Ljava/util/List;)V

    return-void
.end method
