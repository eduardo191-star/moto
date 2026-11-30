.class public Lcom/android/server/wifi/usd/UsdNativeManager;
.super Ljava/lang/Object;
.source "UsdNativeManager.java"


# instance fields
.field private final mWifiNative:Lcom/android/server/wifi/WifiNative;


# direct methods
.method public constructor <init>(Lcom/android/server/wifi/WifiNative;)V
    .registers 2

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 96
    iput-object p1, p0, Lcom/android/server/wifi/usd/UsdNativeManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    return-void
.end method


# virtual methods
.method public cancelPublish(Ljava/lang/String;I)V
    .registers 3

    .line 141
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdNativeManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/WifiNative;->cancelUsdPublish(Ljava/lang/String;I)V

    return-void
.end method

.method public cancelSubscribe(Ljava/lang/String;I)V
    .registers 3

    .line 148
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdNativeManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/WifiNative;->cancelUsdSubscribe(Ljava/lang/String;I)V

    return-void
.end method

.method public getUsdCapabilities()Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;
    .registers 1

    .line 111
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdNativeManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiNative;->getUsdCapabilities()Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;

    move-result-object p0

    return-object p0
.end method

.method public publish(Ljava/lang/String;ILandroid/net/wifi/usd/PublishConfig;)Z
    .registers 4

    .line 119
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdNativeManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/WifiNative;->startUsdPublish(Ljava/lang/String;ILandroid/net/wifi/usd/PublishConfig;)Z

    move-result p0

    return p0
.end method

.method public registerUsdEventsCallback(Lcom/android/server/wifi/usd/UsdRequestManager$UsdNativeEventsCallback;)V
    .registers 2

    .line 104
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdNativeManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiNative;->registerUsdEventsCallback(Lcom/android/server/wifi/usd/UsdRequestManager$UsdNativeEventsCallback;)V

    return-void
.end method

.method public sendMessage(Ljava/lang/String;IILandroid/net/MacAddress;[B)Z
    .registers 6

    .line 156
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdNativeManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual/range {p0 .. p5}, Lcom/android/server/wifi/WifiNative;->sendUsdMessage(Ljava/lang/String;IILandroid/net/MacAddress;[B)Z

    move-result p0

    return p0
.end method

.method public subscribe(Ljava/lang/String;ILandroid/net/wifi/usd/SubscribeConfig;)Z
    .registers 4

    .line 127
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdNativeManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/WifiNative;->startUsdSubscribe(Ljava/lang/String;ILandroid/net/wifi/usd/SubscribeConfig;)Z

    move-result p0

    return p0
.end method

.method public updatePublish(Ljava/lang/String;I[B)V
    .registers 4

    .line 134
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdNativeManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/WifiNative;->updateUsdPublish(Ljava/lang/String;I[B)V

    return-void
.end method
