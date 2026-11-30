.class abstract Lcom/android/server/wifi/SupplicantStaNetworkCallbackHidlV1_4Impl;
.super Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaNetworkCallback$Stub;
.source "SupplicantStaNetworkCallbackHidlV1_4Impl.java"


# instance fields
.field private mCallbackV10:Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$SupplicantStaNetworkHalCallback;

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
    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaNetworkCallback$Stub;-><init>()V

    .line 45
    iput-object p1, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackHidlV1_4Impl;->mNetworkHal:Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;

    .line 47
    iput p2, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackHidlV1_4Impl;->mFrameworkNetworkId:I

    .line 48
    iput-object p3, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackHidlV1_4Impl;->mSsid:Ljava/lang/String;

    .line 50
    iput-object p4, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackHidlV1_4Impl;->mIfaceName:Ljava/lang/String;

    .line 51
    iput-object p5, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackHidlV1_4Impl;->mLock:Ljava/lang/Object;

    .line 52
    iput-object p6, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackHidlV1_4Impl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    .line 54
    new-instance p4, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$SupplicantStaNetworkHalCallback;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {p4, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$SupplicantStaNetworkHalCallback;-><init>(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;ILjava/lang/String;)V

    iput-object p4, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackHidlV1_4Impl;->mCallbackV10:Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$SupplicantStaNetworkHalCallback;

    return-void
.end method


# virtual methods
.method public onNetworkEapIdentityRequest()V
    .registers 1

    .line 72
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackHidlV1_4Impl;->mCallbackV10:Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$SupplicantStaNetworkHalCallback;

    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaNetworkCallbackHidlImpl;->onNetworkEapIdentityRequest()V

    return-void
.end method

.method public onNetworkEapSimGsmAuthRequest(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetworkCallback$NetworkRequestEapSimGsmAuthParams;)V
    .registers 2

    .line 61
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackHidlV1_4Impl;->mCallbackV10:Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$SupplicantStaNetworkHalCallback;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaNetworkCallbackHidlImpl;->onNetworkEapSimGsmAuthRequest(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetworkCallback$NetworkRequestEapSimGsmAuthParams;)V

    return-void
.end method

.method public onNetworkEapSimUmtsAuthRequest(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetworkCallback$NetworkRequestEapSimUmtsAuthParams;)V
    .registers 2

    .line 67
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackHidlV1_4Impl;->mCallbackV10:Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$SupplicantStaNetworkHalCallback;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaNetworkCallbackHidlImpl;->onNetworkEapSimUmtsAuthRequest(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetworkCallback$NetworkRequestEapSimUmtsAuthParams;)V

    return-void
.end method

.method public onTransitionDisable(I)V
    .registers 5

    .line 77
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackHidlV1_4Impl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 78
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackHidlV1_4Impl;->mNetworkHal:Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;

    const-string v2, "onTransitionDisable"

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->logCallback(Ljava/lang/String;)V

    and-int/lit8 v1, p1, 0x1

    if-eqz v1, :cond_10

    const/4 v1, 0x1

    goto :goto_11

    :cond_10
    const/4 v1, 0x0

    :goto_11
    and-int/lit8 v2, p1, 0x2

    if-eqz v2, :cond_17

    or-int/lit8 v1, v1, 0x2

    :cond_17
    and-int/lit8 v2, p1, 0x4

    if-eqz v2, :cond_1d

    or-int/lit8 v1, v1, 0x4

    :cond_1d
    and-int/lit8 p1, p1, 0x8

    if-eqz p1, :cond_23

    or-int/lit8 v1, v1, 0x8

    :cond_23
    if-nez v1, :cond_29

    .line 92
    monitor-exit v0

    return-void

    :catchall_27
    move-exception p0

    goto :goto_34

    .line 94
    :cond_29
    iget-object p1, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackHidlV1_4Impl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackHidlV1_4Impl;->mIfaceName:Ljava/lang/String;

    iget p0, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackHidlV1_4Impl;->mFrameworkNetworkId:I

    invoke-virtual {p1, v2, p0, v1}, Lcom/android/server/wifi/WifiMonitor;->broadcastTransitionDisableEvent(Ljava/lang/String;II)V

    .line 96
    monitor-exit v0

    return-void

    :goto_34
    monitor-exit v0
    :try_end_35
    .catchall {:try_start_3 .. :try_end_35} :catchall_27

    throw p0
.end method
