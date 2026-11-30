.class public Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlMainlineImpl;
.super Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;
.source "SupplicantP2pIfaceHalAidlMainlineImpl.java"


# instance fields
.field private mIMainlineSupplicant:Landroid/system/wifi/mainline_supplicant/IMainlineSupplicant;

.field private final mIsServiceAvailable:Z

.field private mSupplicantDeathRecipient:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlMainlineImpl$SupplicantDeathRecipient;

.field private final mWifiContext:Landroid/net/wifi/WifiContext;


# direct methods
.method public constructor <init>(Lcom/android/server/wifi/p2p/WifiP2pMonitor;Lcom/android/server/wifi/WifiInjector;)V
    .registers 4

    const/4 v0, 0x1

    .line 48
    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;-><init>(Lcom/android/server/wifi/p2p/WifiP2pMonitor;Lcom/android/server/wifi/WifiInjector;Z)V

    .line 49
    invoke-virtual {p2}, Lcom/android/server/wifi/WifiInjector;->getContext()Landroid/net/wifi/WifiContext;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlMainlineImpl;->mWifiContext:Landroid/net/wifi/WifiContext;

    .line 50
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlMainlineImpl;->isServiceAvailableMockable(Landroid/net/wifi/WifiContext;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlMainlineImpl;->mIsServiceAvailable:Z

    .line 51
    new-instance p1, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlMainlineImpl$SupplicantDeathRecipient;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlMainlineImpl$SupplicantDeathRecipient;-><init>(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlMainlineImpl;Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlMainlineImpl-IA;)V

    iput-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlMainlineImpl;->mSupplicantDeathRecipient:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlMainlineImpl$SupplicantDeathRecipient;

    return-void
.end method


# virtual methods
.method protected getCurrentServiceBinderMockable()Landroid/os/IBinder;
    .registers 2

    .line 56
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 57
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlMainlineImpl;->mIMainlineSupplicant:Landroid/system/wifi/mainline_supplicant/IMainlineSupplicant;

    if-nez p0, :cond_c

    const/4 p0, 0x0

    .line 58
    monitor-exit v0

    return-object p0

    :catchall_a
    move-exception p0

    goto :goto_12

    .line 60
    :cond_c
    invoke-interface {p0}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 61
    :goto_12
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_a

    throw p0
.end method

.method protected getNewServiceBinderMockable()Landroid/system/wifi/mainline_supplicant/IMainlineSupplicant;
    .registers 1

    .line 66
    const-string p0, "wifi_mainline_supplicant"

    .line 67
    invoke-static {p0}, Lcom/android/server/wifi/mainline_supplicant/ServiceManagerWrapper;->waitForService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object p0

    .line 66
    invoke-static {p0}, Landroid/system/wifi/mainline_supplicant/IMainlineSupplicant$Stub;->asInterface(Landroid/os/IBinder;)Landroid/system/wifi/mainline_supplicant/IMainlineSupplicant;

    move-result-object p0

    return-object p0
.end method

.method public initialize()Z
    .registers 7

    .line 116
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 118
    :try_start_3
    iget-boolean v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlMainlineImpl;->mIsServiceAvailable:Z

    const/4 v2, 0x0

    if-nez v1, :cond_13

    .line 119
    const-string p0, "SupplicantP2pIfaceHalAidlMainlineImpl"

    const-string v1, "Service cannot be accessed."

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    monitor-exit v0

    return v2

    :catchall_11
    move-exception p0

    goto :goto_7f

    .line 123
    :cond_13
    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlMainlineImpl;->isInitializationComplete()Z

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_23

    .line 124
    const-string p0, "SupplicantP2pIfaceHalAidlMainlineImpl"

    const-string v1, "Service is already initialized, skipping initialize"

    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 125
    monitor-exit v0

    return v3

    .line 127
    :cond_23
    iput-boolean v3, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mInitializationStarted:Z

    const/4 v1, 0x0

    .line 128
    iput-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    .line 129
    iput-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlMainlineImpl;->mIMainlineSupplicant:Landroid/system/wifi/mainline_supplicant/IMainlineSupplicant;

    .line 130
    iput-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;

    .line 132
    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlMainlineImpl;->getNewServiceBinderMockable()Landroid/system/wifi/mainline_supplicant/IMainlineSupplicant;

    move-result-object v4

    iput-object v4, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlMainlineImpl;->mIMainlineSupplicant:Landroid/system/wifi/mainline_supplicant/IMainlineSupplicant;

    if-nez v4, :cond_3d

    .line 134
    const-string p0, "SupplicantP2pIfaceHalAidlMainlineImpl"

    const-string v1, "Unable to retrieve binder from the ServiceManager."

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 135
    monitor-exit v0
    :try_end_3c
    .catchall {:try_start_3 .. :try_end_3c} :catchall_11

    return v2

    .line 139
    :cond_3d
    :try_start_3d
    invoke-interface {v4}, Landroid/system/wifi/mainline_supplicant/IMainlineSupplicant;->getVendorSupplicant()Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;

    move-result-object v4

    iput-object v4, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;

    if-nez v4, :cond_54

    .line 141
    const-string v3, "SupplicantP2pIfaceHalAidlMainlineImpl"

    const-string v4, "Unable to obtain ISupplicant binder."

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 142
    iput-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlMainlineImpl;->mIMainlineSupplicant:Landroid/system/wifi/mainline_supplicant/IMainlineSupplicant;
    :try_end_4e
    .catch Landroid/os/RemoteException; {:try_start_3d .. :try_end_4e} :catch_52
    .catch Landroid/os/ServiceSpecificException; {:try_start_3d .. :try_end_4e} :catch_50
    .catchall {:try_start_3d .. :try_end_4e} :catchall_11

    .line 143
    :try_start_4e
    monitor-exit v0
    :try_end_4f
    .catchall {:try_start_4e .. :try_end_4f} :catchall_11

    return v2

    :catch_50
    move-exception v1

    goto :goto_71

    :catch_52
    move-exception v1

    goto :goto_78

    .line 145
    :cond_54
    :try_start_54
    const-string v4, "SupplicantP2pIfaceHalAidlMainlineImpl"

    const-string v5, "Obtained ISupplicant binder."

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 147
    iput-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mWaitForDeathLatch:Ljava/util/concurrent/CountDownLatch;

    .line 148
    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlMainlineImpl;->mIMainlineSupplicant:Landroid/system/wifi/mainline_supplicant/IMainlineSupplicant;

    invoke-interface {v1}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    iget-object v4, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlMainlineImpl;->mSupplicantDeathRecipient:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlMainlineImpl$SupplicantDeathRecipient;

    .line 149
    invoke-interface {v1, v4, v2}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_68
    .catch Landroid/os/RemoteException; {:try_start_54 .. :try_end_68} :catch_52
    .catch Landroid/os/ServiceSpecificException; {:try_start_54 .. :try_end_68} :catch_50
    .catchall {:try_start_54 .. :try_end_68} :catchall_11

    .line 157
    :try_start_68
    const-string p0, "SupplicantP2pIfaceHalAidlMainlineImpl"

    const-string v1, "Service was started successfully"

    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 158
    monitor-exit v0

    return v3

    .line 154
    :goto_71
    const-string v3, "initialize"

    invoke-virtual {p0, v1, v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    .line 155
    monitor-exit v0

    return v2

    .line 151
    :goto_78
    const-string v3, "initialize"

    invoke-virtual {p0, v1, v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 152
    monitor-exit v0

    return v2

    .line 159
    :goto_7f
    monitor-exit v0
    :try_end_80
    .catchall {:try_start_68 .. :try_end_80} :catchall_11

    throw p0
.end method

.method public isInitializationComplete()Z
    .registers 3

    .line 171
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 172
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlMainlineImpl;->mIMainlineSupplicant:Landroid/system/wifi/mainline_supplicant/IMainlineSupplicant;

    if-eqz v1, :cond_f

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;

    if-eqz p0, :cond_f

    const/4 p0, 0x1

    goto :goto_10

    :catchall_d
    move-exception p0

    goto :goto_12

    :cond_f
    const/4 p0, 0x0

    :goto_10
    monitor-exit v0

    return p0

    .line 173
    :goto_12
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_d

    throw p0
.end method

.method public isInitializationStarted()Z
    .registers 2

    .line 164
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 165
    :try_start_3
    iget-boolean p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mInitializationStarted:Z

    monitor-exit v0

    return p0

    :catchall_7
    move-exception p0

    .line 166
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method protected isServiceAvailableMockable(Landroid/net/wifi/WifiContext;)Z
    .registers 2

    .line 111
    invoke-static {p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl;->isServiceAvailable(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method protected setCurrentUserIdentity(I)Z
    .registers 7

    .line 179
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 180
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlMainlineImpl;->mIMainlineSupplicant:Landroid/system/wifi/mainline_supplicant/IMainlineSupplicant;

    const/4 v2, 0x0

    if-nez v1, :cond_13

    .line 181
    const-string p0, "SupplicantP2pIfaceHalAidlMainlineImpl"

    const-string p1, "mIMainlineSupplicant is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 182
    monitor-exit v0

    return v2

    :catchall_11
    move-exception p0

    goto :goto_4d

    .line 186
    :cond_13
    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->getCachedServiceVersion()I

    move-result v1
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_11

    const/4 v3, 0x5

    const/4 v4, 0x1

    if-lt v1, v3, :cond_34

    .line 188
    :try_start_1b
    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;->setCurrentUserIdentity(I)V
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_1b .. :try_end_20} :catch_24
    .catch Landroid/os/ServiceSpecificException; {:try_start_1b .. :try_end_20} :catch_22
    .catchall {:try_start_1b .. :try_end_20} :catchall_11

    .line 189
    :try_start_20
    monitor-exit v0

    return v4

    :catch_22
    move-exception p1

    goto :goto_26

    :catch_24
    move-exception p1

    goto :goto_2d

    .line 194
    :goto_26
    const-string v1, "setCurrentUserIdentity"

    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    .line 195
    monitor-exit v0

    return v2

    .line 191
    :goto_2d
    const-string v1, "setCurrentUserIdentity"

    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 192
    monitor-exit v0
    :try_end_33
    .catchall {:try_start_20 .. :try_end_33} :catchall_11

    return v2

    .line 199
    :cond_34
    :try_start_34
    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlMainlineImpl;->mIMainlineSupplicant:Landroid/system/wifi/mainline_supplicant/IMainlineSupplicant;

    invoke-interface {v1, p1}, Landroid/system/wifi/mainline_supplicant/IMainlineSupplicant;->setCurrentUserIdentity(I)V
    :try_end_39
    .catch Landroid/os/RemoteException; {:try_start_34 .. :try_end_39} :catch_3d
    .catch Landroid/os/ServiceSpecificException; {:try_start_34 .. :try_end_39} :catch_3b
    .catchall {:try_start_34 .. :try_end_39} :catchall_11

    .line 200
    :try_start_39
    monitor-exit v0

    return v4

    :catch_3b
    move-exception p1

    goto :goto_3f

    :catch_3d
    move-exception p1

    goto :goto_46

    .line 205
    :goto_3f
    const-string v1, "setCurrentUserIdentity"

    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    .line 206
    monitor-exit v0

    return v2

    .line 202
    :goto_46
    const-string v1, "setCurrentUserIdentity"

    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 203
    monitor-exit v0

    return v2

    .line 208
    :goto_4d
    monitor-exit v0
    :try_end_4e
    .catchall {:try_start_39 .. :try_end_4e} :catchall_11

    throw p0
.end method

.method protected supplicantServiceDiedHandler()V
    .registers 3

    .line 102
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 103
    :try_start_3
    invoke-super {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->supplicantServiceDiedHandler()V

    const/4 v1, 0x0

    .line 105
    iput-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlMainlineImpl;->mIMainlineSupplicant:Landroid/system/wifi/mainline_supplicant/IMainlineSupplicant;

    .line 106
    monitor-exit v0

    return-void

    :catchall_b
    move-exception p0

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw p0
.end method
