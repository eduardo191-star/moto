.class public Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlVendorImpl;
.super Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;
.source "SupplicantP2pIfaceHalAidlVendorImpl.java"


# instance fields
.field private final mSupplicantDeathRecipient:Landroid/os/IBinder$DeathRecipient;


# direct methods
.method public static synthetic $r8$lambda$2M4tfGEuN2KkF2-qUORUove3O1A(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlVendorImpl;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlVendorImpl;->lambda$new$0()V

    return-void
.end method

.method public constructor <init>(Lcom/android/server/wifi/p2p/WifiP2pMonitor;Lcom/android/server/wifi/WifiInjector;)V
    .registers 4

    const/4 v0, 0x0

    .line 46
    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;-><init>(Lcom/android/server/wifi/p2p/WifiP2pMonitor;Lcom/android/server/wifi/WifiInjector;Z)V

    .line 34
    new-instance p1, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlVendorImpl$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlVendorImpl$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlVendorImpl;)V

    iput-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlVendorImpl;->mSupplicantDeathRecipient:Landroid/os/IBinder$DeathRecipient;

    return-void
.end method

.method private synthetic lambda$new$0()V
    .registers 3

    .line 36
    const-string v0, "SupplicantP2pIfaceHalAidlVendorImpl"

    const-string v1, "ISupplicant/ISupplicantP2pIface died"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 37
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 38
    :try_start_a
    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mWaitForDeathLatch:Ljava/util/concurrent/CountDownLatch;

    if-eqz v1, :cond_14

    .line 39
    invoke-virtual {v1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    goto :goto_14

    :catchall_12
    move-exception p0

    goto :goto_19

    .line 41
    :cond_14
    :goto_14
    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->supplicantServiceDiedHandler()V

    .line 42
    monitor-exit v0

    return-void

    :goto_19
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_a .. :try_end_1a} :catchall_12

    throw p0
.end method


# virtual methods
.method protected getCurrentServiceBinderMockable()Landroid/os/IBinder;
    .registers 2

    .line 86
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 87
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;

    if-nez p0, :cond_c

    const/4 p0, 0x0

    .line 88
    monitor-exit v0

    return-object p0

    :catchall_a
    move-exception p0

    goto :goto_12

    .line 90
    :cond_c
    invoke-interface {p0}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 91
    :goto_12
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_a

    throw p0
.end method

.method public initialize()Z
    .registers 6

    .line 55
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 57
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;

    const/4 v2, 0x1

    if-eqz v1, :cond_13

    .line 58
    const-string p0, "SupplicantP2pIfaceHalAidlVendorImpl"

    const-string v1, "Service is already initialized."

    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 59
    monitor-exit v0

    return v2

    :catchall_11
    move-exception p0

    goto :goto_48

    .line 61
    :cond_13
    iput-boolean v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mInitializationStarted:Z

    const/4 v1, 0x0

    .line 62
    iput-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    .line 63
    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->getSupplicantMockable()Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;

    const/4 v3, 0x0

    if-nez v1, :cond_2a

    .line 65
    const-string p0, "SupplicantP2pIfaceHalAidlVendorImpl"

    const-string v1, "Unable to obtain ISupplicant binder."

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 66
    monitor-exit v0

    return v3

    .line 68
    :cond_2a
    const-string v1, "SupplicantP2pIfaceHalAidlVendorImpl"

    const-string v4, "Obtained ISupplicant binder."

    invoke-static {v1, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_31
    .catchall {:try_start_3 .. :try_end_31} :catchall_11

    .line 71
    :try_start_31
    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlVendorImpl;->getCurrentServiceBinderMockable()Landroid/os/IBinder;

    move-result-object v1
    :try_end_35
    .catch Landroid/os/RemoteException; {:try_start_31 .. :try_end_35} :catch_40
    .catchall {:try_start_31 .. :try_end_35} :catchall_11

    if-nez v1, :cond_39

    .line 73
    :try_start_37
    monitor-exit v0
    :try_end_38
    .catchall {:try_start_37 .. :try_end_38} :catchall_11

    return v3

    .line 75
    :cond_39
    :try_start_39
    iget-object v4, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlVendorImpl;->mSupplicantDeathRecipient:Landroid/os/IBinder$DeathRecipient;

    invoke-interface {v1, v4, v3}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_3e
    .catch Landroid/os/RemoteException; {:try_start_39 .. :try_end_3e} :catch_40
    .catchall {:try_start_39 .. :try_end_3e} :catchall_11

    .line 76
    :try_start_3e
    monitor-exit v0

    return v2

    :catch_40
    move-exception v1

    .line 78
    const-string v2, "initialize"

    invoke-virtual {p0, v1, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 79
    monitor-exit v0

    return v3

    .line 81
    :goto_48
    monitor-exit v0
    :try_end_49
    .catchall {:try_start_3e .. :try_end_49} :catchall_11

    throw p0
.end method

.method public isInitializationComplete()Z
    .registers 2

    .line 109
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 110
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;

    if-eqz p0, :cond_9

    const/4 p0, 0x1

    goto :goto_a

    :cond_9
    const/4 p0, 0x0

    :goto_a
    monitor-exit v0

    return p0

    :catchall_c
    move-exception p0

    .line 111
    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw p0
.end method

.method public isInitializationStarted()Z
    .registers 2

    .line 99
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 100
    :try_start_3
    iget-boolean p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mInitializationStarted:Z

    monitor-exit v0

    return p0

    :catchall_7
    move-exception p0

    .line 101
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method protected setCurrentUserIdentity(I)Z
    .registers 2

    .line 117
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkNewerThanB()Z

    const/4 p0, 0x1

    return p0
.end method
