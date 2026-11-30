.class public Lcom/android/server/wifi/scanner/WificondChannelHelper;
.super Lcom/android/server/wifi/scanner/KnownBandsChannelHelper;
.source "WificondChannelHelper.java"


# instance fields
.field private final mWifiNative:Lcom/android/server/wifi/WifiNative;


# direct methods
.method public constructor <init>(Lcom/android/server/wifi/WifiNative;)V
    .registers 8

    .line 33
    invoke-direct {p0}, Lcom/android/server/wifi/scanner/KnownBandsChannelHelper;-><init>()V

    .line 34
    iput-object p1, p0, Lcom/android/server/wifi/scanner/WificondChannelHelper;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    const/4 p1, 0x0

    .line 35
    new-array v1, p1, [I

    move-object v2, v1

    move-object v3, v1

    move-object v4, v1

    move-object v5, v1

    move-object v0, p0

    .line 36
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/wifi/scanner/KnownBandsChannelHelper;->setBandChannels([I[I[I[I[I)V

    .line 37
    invoke-virtual {v0}, Lcom/android/server/wifi/scanner/WificondChannelHelper;->updateChannels()V

    return-void
.end method


# virtual methods
.method public updateChannels()V
    .registers 9

    .line 42
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WificondChannelHelper;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    const/4 v1, 0x1

    .line 43
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiNative;->getChannelsForBand(I)[I

    move-result-object v3

    .line 44
    const-string v0, "WificondChannelHelper"

    if-nez v3, :cond_10

    const-string v1, "Failed to get channels for 2.4GHz band"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 45
    :cond_10
    iget-object v1, p0, Lcom/android/server/wifi/scanner/WificondChannelHelper;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiNative;->getChannelsForBand(I)[I

    move-result-object v4

    if-nez v4, :cond_1e

    .line 46
    const-string v1, "Failed to get channels for 5GHz band"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 47
    :cond_1e
    iget-object v1, p0, Lcom/android/server/wifi/scanner/WificondChannelHelper;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    const/4 v2, 0x4

    .line 48
    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiNative;->getChannelsForBand(I)[I

    move-result-object v5

    if-nez v5, :cond_2c

    .line 49
    const-string v1, "Failed to get channels for 5GHz DFS only band"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 50
    :cond_2c
    iget-object v1, p0, Lcom/android/server/wifi/scanner/WificondChannelHelper;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    const/16 v2, 0x8

    .line 51
    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiNative;->getChannelsForBand(I)[I

    move-result-object v6

    if-nez v6, :cond_3b

    .line 52
    const-string v1, "Failed to get channels for 6GHz band"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 53
    :cond_3b
    iget-object v1, p0, Lcom/android/server/wifi/scanner/WificondChannelHelper;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    const/16 v2, 0x10

    .line 54
    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiNative;->getChannelsForBand(I)[I

    move-result-object v7

    if-nez v7, :cond_4a

    .line 55
    const-string v1, "Failed to get channels for 60GHz band"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4a
    if-eqz v3, :cond_70

    if-eqz v4, :cond_70

    if-eqz v5, :cond_70

    if-eqz v6, :cond_70

    if-nez v7, :cond_55

    goto :goto_70

    .line 60
    :cond_55
    array-length v1, v3

    if-gtz v1, :cond_64

    array-length v1, v4

    if-gtz v1, :cond_64

    array-length v1, v5

    if-gtz v1, :cond_64

    array-length v1, v6

    if-gtz v1, :cond_64

    array-length v1, v7

    if-lez v1, :cond_66

    :cond_64
    move-object v2, p0

    goto :goto_6c

    .line 64
    :cond_66
    const-string p0, "Got zero length for all channel lists"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 62
    :goto_6c
    invoke-virtual/range {v2 .. v7}, Lcom/android/server/wifi/scanner/KnownBandsChannelHelper;->setBandChannels([I[I[I[I[I)V

    return-void

    .line 59
    :cond_70
    :goto_70
    const-string p0, "Failed to get all channels for band, not updating band channel lists"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
