.class abstract Lcom/android/server/wifi/SupplicantStaNetworkCallbackHidlImpl;
.super Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetworkCallback$Stub;
.source "SupplicantStaNetworkCallbackHidlImpl.java"


# instance fields
.field private final mFrameworkNetworkId:I

.field private final mIfaceName:Ljava/lang/String;

.field private final mLock:Ljava/lang/Object;

.field private final mNetworkHal:Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;

.field private final mSsid:Ljava/lang/String;

.field private final mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;ILjava/lang/String;Ljava/lang/String;Ljava/lang/Object;Lcom/android/server/wifi/WifiMonitor;)V
    .registers 7

    .line 44
    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetworkCallback$Stub;-><init>()V

    .line 45
    iput-object p1, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackHidlImpl;->mNetworkHal:Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;

    .line 47
    iput p2, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackHidlImpl;->mFrameworkNetworkId:I

    .line 48
    iput-object p3, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackHidlImpl;->mSsid:Ljava/lang/String;

    .line 50
    iput-object p4, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackHidlImpl;->mIfaceName:Ljava/lang/String;

    .line 51
    iput-object p5, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackHidlImpl;->mLock:Ljava/lang/Object;

    .line 52
    iput-object p6, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackHidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    return-void
.end method


# virtual methods
.method public onNetworkEapIdentityRequest()V
    .registers 5

    .line 85
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 86
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackHidlImpl;->mNetworkHal:Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;

    const-string v2, "onNetworkEapIdentityRequest"

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->logCallback(Ljava/lang/String;)V

    .line 87
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackHidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackHidlImpl;->mIfaceName:Ljava/lang/String;

    iget v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackHidlImpl;->mFrameworkNetworkId:I

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackHidlImpl;->mSsid:Ljava/lang/String;

    invoke-virtual {v1, v2, v3, p0}, Lcom/android/server/wifi/WifiMonitor;->broadcastNetworkIdentityRequestEvent(Ljava/lang/String;ILjava/lang/String;)V

    .line 89
    monitor-exit v0

    return-void

    :catchall_17
    move-exception p0

    monitor-exit v0
    :try_end_19
    .catchall {:try_start_3 .. :try_end_19} :catchall_17

    throw p0
.end method

.method public onNetworkEapSimGsmAuthRequest(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetworkCallback$NetworkRequestEapSimGsmAuthParams;)V
    .registers 9

    .line 58
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 59
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackHidlImpl;->mNetworkHal:Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;

    const-string v2, "onNetworkEapSimGsmAuthRequest"

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->logCallback(Ljava/lang/String;)V

    .line 60
    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetworkCallback$NetworkRequestEapSimGsmAuthParams;->rands:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    .line 62
    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetworkCallback$NetworkRequestEapSimGsmAuthParams;->rands:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    move v4, v3

    :goto_1a
    if-ge v4, v2, :cond_30

    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, [B

    add-int/lit8 v6, v3, 0x1

    .line 63
    invoke-static {v5}, Lcom/android/server/wifi/util/NativeUtil;->hexStringFromByteArray([B)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v1, v3

    move v3, v6

    goto :goto_1a

    :catchall_2e
    move-exception p0

    goto :goto_3d

    .line 65
    :cond_30
    iget-object p1, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackHidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackHidlImpl;->mIfaceName:Ljava/lang/String;

    iget v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackHidlImpl;->mFrameworkNetworkId:I

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackHidlImpl;->mSsid:Ljava/lang/String;

    invoke-virtual {p1, v2, v3, p0, v1}, Lcom/android/server/wifi/WifiMonitor;->broadcastNetworkGsmAuthRequestEvent(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    .line 67
    monitor-exit v0

    return-void

    :goto_3d
    monitor-exit v0
    :try_end_3e
    .catchall {:try_start_3 .. :try_end_3e} :catchall_2e

    throw p0
.end method

.method public onNetworkEapSimUmtsAuthRequest(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetworkCallback$NetworkRequestEapSimUmtsAuthParams;)V
    .registers 6

    .line 73
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 74
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackHidlImpl;->mNetworkHal:Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;

    const-string v2, "onNetworkEapSimUmtsAuthRequest"

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->logCallback(Ljava/lang/String;)V

    .line 75
    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetworkCallback$NetworkRequestEapSimUmtsAuthParams;->rand:[B

    invoke-static {v1}, Lcom/android/server/wifi/util/NativeUtil;->hexStringFromByteArray([B)Ljava/lang/String;

    move-result-object v1

    .line 76
    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetworkCallback$NetworkRequestEapSimUmtsAuthParams;->autn:[B

    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->hexStringFromByteArray([B)Ljava/lang/String;

    move-result-object p1

    .line 77
    filled-new-array {v1, p1}, [Ljava/lang/String;

    move-result-object p1

    .line 78
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackHidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackHidlImpl;->mIfaceName:Ljava/lang/String;

    iget v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackHidlImpl;->mFrameworkNetworkId:I

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackHidlImpl;->mSsid:Ljava/lang/String;

    invoke-virtual {v1, v2, v3, p0, p1}, Lcom/android/server/wifi/WifiMonitor;->broadcastNetworkUmtsAuthRequestEvent(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    .line 80
    monitor-exit v0

    return-void

    :catchall_27
    move-exception p0

    monitor-exit v0
    :try_end_29
    .catchall {:try_start_3 .. :try_end_29} :catchall_27

    throw p0
.end method
