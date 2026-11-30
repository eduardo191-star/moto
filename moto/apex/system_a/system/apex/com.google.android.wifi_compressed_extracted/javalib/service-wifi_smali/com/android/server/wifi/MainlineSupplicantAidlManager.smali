.class public Lcom/android/server/wifi/MainlineSupplicantAidlManager;
.super Ljava/lang/Object;
.source "MainlineSupplicantAidlManager.java"


# instance fields
.field private mDeathEventHandler:Ljava/util/Set;

.field private final mHandler:Lcom/android/server/wifi/WifiThreadRunner;

.field private mIMainlineSupplicant:Landroid/system/wifi/mainline_supplicant/IMainlineSupplicant;

.field private mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;

.field private final mIsServiceAvailable:Z

.field private final mLock:Ljava/lang/Object;

.field private final mSupplicantDeathRecipient:Lcom/android/server/wifi/MainlineSupplicantAidlManager$SupplicantDeathRecipient;

.field private mWaitForDeathLatch:Ljava/util/concurrent/CountDownLatch;

.field private final mWifiContext:Landroid/net/wifi/WifiContext;


# direct methods
.method public static synthetic $r8$lambda$JR8AtM_D7PuiShP8sf-9ofYQQmc(Lcom/android/server/wifi/MainlineSupplicantAidlManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/MainlineSupplicantAidlManager;->lambda$supplicantServiceDiedHandler$0()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmLock(Lcom/android/server/wifi/MainlineSupplicantAidlManager;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/MainlineSupplicantAidlManager;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWaitForDeathLatch(Lcom/android/server/wifi/MainlineSupplicantAidlManager;)Ljava/util/concurrent/CountDownLatch;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/MainlineSupplicantAidlManager;->mWaitForDeathLatch:Ljava/util/concurrent/CountDownLatch;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetCurrentServiceBinderMockable(Lcom/android/server/wifi/MainlineSupplicantAidlManager;)Landroid/os/IBinder;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/MainlineSupplicantAidlManager;->getCurrentServiceBinderMockable()Landroid/os/IBinder;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$msupplicantServiceDiedHandler(Lcom/android/server/wifi/MainlineSupplicantAidlManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/MainlineSupplicantAidlManager;->supplicantServiceDiedHandler()V

    return-void
.end method

.method public constructor <init>(Lcom/android/server/wifi/WifiInjector;)V
    .registers 5

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/MainlineSupplicantAidlManager;->mLock:Ljava/lang/Object;

    .line 57
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/MainlineSupplicantAidlManager;->mDeathEventHandler:Ljava/util/Set;

    .line 67
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getContext()Landroid/net/wifi/WifiContext;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/MainlineSupplicantAidlManager;->mWifiContext:Landroid/net/wifi/WifiContext;

    .line 68
    new-instance v1, Lcom/android/server/wifi/MainlineSupplicantAidlManager$SupplicantDeathRecipient;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/android/server/wifi/MainlineSupplicantAidlManager$SupplicantDeathRecipient;-><init>(Lcom/android/server/wifi/MainlineSupplicantAidlManager;Lcom/android/server/wifi/MainlineSupplicantAidlManager-IA;)V

    iput-object v1, p0, Lcom/android/server/wifi/MainlineSupplicantAidlManager;->mSupplicantDeathRecipient:Lcom/android/server/wifi/MainlineSupplicantAidlManager$SupplicantDeathRecipient;

    .line 69
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/MainlineSupplicantAidlManager;->isServiceAvailableMockable(Landroid/net/wifi/WifiContext;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/wifi/MainlineSupplicantAidlManager;->mIsServiceAvailable:Z

    .line 70
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getWifiThreadRunner()Lcom/android/server/wifi/WifiThreadRunner;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/MainlineSupplicantAidlManager;->mHandler:Lcom/android/server/wifi/WifiThreadRunner;

    return-void
.end method

.method private clearState()V
    .registers 3

    .line 135
    iget-object v0, p0, Lcom/android/server/wifi/MainlineSupplicantAidlManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 136
    :try_start_4
    iput-object v1, p0, Lcom/android/server/wifi/MainlineSupplicantAidlManager;->mIMainlineSupplicant:Landroid/system/wifi/mainline_supplicant/IMainlineSupplicant;

    .line 137
    iput-object v1, p0, Lcom/android/server/wifi/MainlineSupplicantAidlManager;->mWaitForDeathLatch:Ljava/util/concurrent/CountDownLatch;

    .line 138
    iput-object v1, p0, Lcom/android/server/wifi/MainlineSupplicantAidlManager;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;

    .line 140
    monitor-exit v0

    return-void

    :catchall_c
    move-exception p0

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_4 .. :try_end_e} :catchall_c

    throw p0
.end method

.method private getCurrentServiceBinderMockable()Landroid/os/IBinder;
    .registers 2

    .line 74
    iget-object v0, p0, Lcom/android/server/wifi/MainlineSupplicantAidlManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 75
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/MainlineSupplicantAidlManager;->mIMainlineSupplicant:Landroid/system/wifi/mainline_supplicant/IMainlineSupplicant;

    if-nez p0, :cond_c

    const/4 p0, 0x0

    .line 76
    monitor-exit v0

    return-object p0

    :catchall_a
    move-exception p0

    goto :goto_12

    .line 78
    :cond_c
    invoke-interface {p0}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 79
    :goto_12
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_a

    throw p0
.end method

.method public static isServiceAvailable(Landroid/net/wifi/WifiContext;)Z
    .registers 2

    .line 263
    invoke-virtual {p0}, Landroid/net/wifi/WifiContext;->getResourceCache()Landroid/net/wifi/util/WifiResourceCache;

    move-result-object p0

    const v0, 0x7f020038

    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    .line 266
    invoke-static {}, Landroid/net/wifi/util/BuildProperties;->getInstance()Landroid/net/wifi/util/BuildProperties;

    if-eqz p0, :cond_13

    .line 268
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkAtLeastB()Z

    :cond_13
    const/4 p0, 0x0

    return p0
.end method

.method private synthetic lambda$supplicantServiceDiedHandler$0()V
    .registers 2

    .line 129
    iget-object p0, p0, Lcom/android/server/wifi/MainlineSupplicantAidlManager;->mDeathEventHandler:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/WifiNative$SupplicantDeathEventHandler;

    .line 130
    invoke-interface {v0}, Lcom/android/server/wifi/WifiNative$SupplicantDeathEventHandler;->onDeath()V

    goto :goto_6

    :cond_16
    return-void
.end method

.method private supplicantServiceDiedHandler()V
    .registers 3

    .line 125
    iget-object v0, p0, Lcom/android/server/wifi/MainlineSupplicantAidlManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 126
    :try_start_3
    invoke-direct {p0}, Lcom/android/server/wifi/MainlineSupplicantAidlManager;->clearState()V

    .line 127
    monitor-exit v0
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_14

    .line 128
    iget-object v0, p0, Lcom/android/server/wifi/MainlineSupplicantAidlManager;->mHandler:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v1, Lcom/android/server/wifi/MainlineSupplicantAidlManager$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/MainlineSupplicantAidlManager$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/MainlineSupplicantAidlManager;)V

    const-string p0, "MainlineSupplicantAidlManager#supplicantServiceDiedHandler"

    invoke-virtual {v0, v1, p0}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return-void

    :catchall_14
    move-exception p0

    .line 127
    :try_start_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_15 .. :try_end_16} :catchall_14

    throw p0
.end method


# virtual methods
.method protected isServiceAvailableMockable(Landroid/net/wifi/WifiContext;)Z
    .registers 2

    .line 243
    invoke-static {p1}, Lcom/android/server/wifi/MainlineSupplicantAidlManager;->isServiceAvailable(Landroid/net/wifi/WifiContext;)Z

    move-result p0

    return p0
.end method

.method public unregisterDeathHandler(Lcom/android/server/wifi/WifiNative$SupplicantDeathEventHandler;)V
    .registers 2

    .line 349
    iget-object p0, p0, Lcom/android/server/wifi/MainlineSupplicantAidlManager;->mDeathEventHandler:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method
