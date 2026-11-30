.class public Lcom/android/server/nearby/managers/BroadcastProviderManager;
.super Ljava/lang/Object;
.source "BroadcastProviderManager.java"

# interfaces
.implements Lcom/android/server/nearby/provider/BleBroadcastProvider$BroadcastListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/nearby/managers/BroadcastProviderManager$BroadcastListenerDeathRecipient;
    }
.end annotation


# instance fields
.field private final mBleBroadcastProvider:Lcom/android/server/nearby/provider/BleBroadcastProvider;

.field private mBroadcastListener:Landroid/nearby/IBroadcastListener;

.field private mDeathRecipient:Lcom/android/server/nearby/managers/BroadcastProviderManager$BroadcastListenerDeathRecipient;

.field private final mExecutor:Ljava/util/concurrent/Executor;

.field private final mLock:Ljava/lang/Object;

.field private final mNearbyConfiguration:Lcom/android/server/nearby/NearbyConfiguration;


# direct methods
.method public static synthetic $r8$lambda$FZKfQOnI-8OLS5Y9ECHP-CK7m1I(Lcom/android/server/nearby/managers/BroadcastProviderManager;Landroid/nearby/IBroadcastListener;Landroid/nearby/BroadcastRequest;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/nearby/managers/BroadcastProviderManager;->lambda$startBroadcast$0(Landroid/nearby/IBroadcastListener;Landroid/nearby/BroadcastRequest;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/server/nearby/injector/Injector;)V
    .registers 5

    .line 59
    invoke-static {}, Lcom/android/server/nearby/util/ForegroundThread;->getExecutor()Ljava/util/concurrent/Executor;

    move-result-object p1

    new-instance v0, Lcom/android/server/nearby/provider/BleBroadcastProvider;

    .line 60
    invoke-static {}, Lcom/android/server/nearby/util/ForegroundThread;->getExecutor()Ljava/util/concurrent/Executor;

    move-result-object v1

    invoke-direct {v0, p2, v1}, Lcom/android/server/nearby/provider/BleBroadcastProvider;-><init>(Lcom/android/server/nearby/injector/Injector;Ljava/util/concurrent/Executor;)V

    .line 59
    invoke-direct {p0, p1, v0}, Lcom/android/server/nearby/managers/BroadcastProviderManager;-><init>(Ljava/util/concurrent/Executor;Lcom/android/server/nearby/provider/BleBroadcastProvider;)V

    return-void
.end method

.method constructor <init>(Ljava/util/concurrent/Executor;Lcom/android/server/nearby/provider/BleBroadcastProvider;)V
    .registers 3

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    iput-object p1, p0, Lcom/android/server/nearby/managers/BroadcastProviderManager;->mExecutor:Ljava/util/concurrent/Executor;

    .line 66
    iput-object p2, p0, Lcom/android/server/nearby/managers/BroadcastProviderManager;->mBleBroadcastProvider:Lcom/android/server/nearby/provider/BleBroadcastProvider;

    .line 67
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/nearby/managers/BroadcastProviderManager;->mLock:Ljava/lang/Object;

    .line 68
    new-instance p1, Lcom/android/server/nearby/NearbyConfiguration;

    invoke-direct {p1}, Lcom/android/server/nearby/NearbyConfiguration;-><init>()V

    iput-object p1, p0, Lcom/android/server/nearby/managers/BroadcastProviderManager;->mNearbyConfiguration:Lcom/android/server/nearby/NearbyConfiguration;

    const/4 p1, 0x0

    .line 69
    iput-object p1, p0, Lcom/android/server/nearby/managers/BroadcastProviderManager;->mBroadcastListener:Landroid/nearby/IBroadcastListener;

    .line 70
    iput-object p1, p0, Lcom/android/server/nearby/managers/BroadcastProviderManager;->mDeathRecipient:Lcom/android/server/nearby/managers/BroadcastProviderManager$BroadcastListenerDeathRecipient;

    return-void
.end method

.method private getAdvertisement(Landroid/nearby/PresenceBroadcastRequest;)Lcom/android/server/nearby/presence/Advertisement;
    .registers 3

    .line 126
    invoke-virtual {p1}, Landroid/nearby/PresenceBroadcastRequest;->getVersion()I

    move-result p0

    if-eqz p0, :cond_10

    const/4 v0, 0x1

    if-eq p0, v0, :cond_b

    const/4 p0, 0x0

    return-object p0

    .line 130
    :cond_b
    invoke-static {p1}, Lcom/android/server/nearby/presence/ExtendedAdvertisement;->createFromRequest(Landroid/nearby/PresenceBroadcastRequest;)Lcom/android/server/nearby/presence/ExtendedAdvertisement;

    move-result-object p0

    return-object p0

    .line 128
    :cond_10
    invoke-static {p1}, Lcom/android/server/nearby/presence/FastAdvertisement;->createFromRequest(Landroid/nearby/PresenceBroadcastRequest;)Lcom/android/server/nearby/presence/FastAdvertisement;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$startBroadcast$0(Landroid/nearby/IBroadcastListener;Landroid/nearby/BroadcastRequest;)V
    .registers 7

    if-nez p1, :cond_3

    return-void

    .line 82
    :cond_3
    iget-object v0, p0, Lcom/android/server/nearby/managers/BroadcastProviderManager;->mBroadcastListener:Landroid/nearby/IBroadcastListener;

    const-string v1, "BroadcastProvider"

    const/4 v2, 0x1

    if-eqz v0, :cond_13

    .line 83
    const-string p2, "We do not support multi clients yet, please stop previous broadcast first."

    invoke-static {v1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    invoke-direct {p0, p1, v2}, Lcom/android/server/nearby/managers/BroadcastProviderManager;->reportBroadcastStatus(Landroid/nearby/IBroadcastListener;I)V

    return-void

    .line 88
    :cond_13
    iget-object v0, p0, Lcom/android/server/nearby/managers/BroadcastProviderManager;->mNearbyConfiguration:Lcom/android/server/nearby/NearbyConfiguration;

    invoke-virtual {v0}, Lcom/android/server/nearby/NearbyConfiguration;->isTestAppSupported()Z

    move-result v0

    if-nez v0, :cond_2a

    .line 89
    new-instance v0, Lcom/android/server/nearby/NearbyConfiguration;

    invoke-direct {v0}, Lcom/android/server/nearby/NearbyConfiguration;-><init>()V

    .line 90
    invoke-virtual {v0}, Lcom/android/server/nearby/NearbyConfiguration;->isPresenceBroadcastLegacyEnabled()Z

    move-result v0

    if-nez v0, :cond_2a

    .line 91
    invoke-direct {p0, p1, v2}, Lcom/android/server/nearby/managers/BroadcastProviderManager;->reportBroadcastStatus(Landroid/nearby/IBroadcastListener;I)V

    return-void

    .line 95
    :cond_2a
    invoke-virtual {p2}, Landroid/nearby/BroadcastRequest;->getType()I

    move-result v0

    const/4 v3, 0x3

    if-eq v0, v3, :cond_35

    .line 96
    invoke-direct {p0, p1, v2}, Lcom/android/server/nearby/managers/BroadcastProviderManager;->reportBroadcastStatus(Landroid/nearby/IBroadcastListener;I)V

    return-void

    .line 99
    :cond_35
    check-cast p2, Landroid/nearby/PresenceBroadcastRequest;

    .line 101
    invoke-direct {p0, p2}, Lcom/android/server/nearby/managers/BroadcastProviderManager;->getAdvertisement(Landroid/nearby/PresenceBroadcastRequest;)Lcom/android/server/nearby/presence/Advertisement;

    move-result-object v0

    if-nez v0, :cond_46

    .line 103
    const-string p2, "Failed to start broadcast because broadcastRequest is illegal."

    invoke-static {v1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 104
    invoke-direct {p0, p1, v2}, Lcom/android/server/nearby/managers/BroadcastProviderManager;->reportBroadcastStatus(Landroid/nearby/IBroadcastListener;I)V

    return-void

    .line 107
    :cond_46
    new-instance v1, Lcom/android/server/nearby/managers/BroadcastProviderManager$BroadcastListenerDeathRecipient;

    invoke-direct {v1, p0, p1}, Lcom/android/server/nearby/managers/BroadcastProviderManager$BroadcastListenerDeathRecipient;-><init>(Lcom/android/server/nearby/managers/BroadcastProviderManager;Landroid/nearby/IBroadcastListener;)V

    .line 110
    :try_start_4b
    invoke-interface {p1}, Landroid/nearby/IBroadcastListener;->asBinder()Landroid/os/IBinder;

    move-result-object v2

    const/4 v3, 0x0

    invoke-interface {v2, v1, v3}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_53
    .catch Landroid/os/RemoteException; {:try_start_4b .. :try_end_53} :catch_54

    goto :goto_57

    .line 114
    :catch_54
    invoke-virtual {v1}, Lcom/android/server/nearby/managers/BroadcastProviderManager$BroadcastListenerDeathRecipient;->binderDied()V

    .line 116
    :goto_57
    iput-object p1, p0, Lcom/android/server/nearby/managers/BroadcastProviderManager;->mBroadcastListener:Landroid/nearby/IBroadcastListener;

    .line 117
    iput-object v1, p0, Lcom/android/server/nearby/managers/BroadcastProviderManager;->mDeathRecipient:Lcom/android/server/nearby/managers/BroadcastProviderManager$BroadcastListenerDeathRecipient;

    .line 118
    iget-object p1, p0, Lcom/android/server/nearby/managers/BroadcastProviderManager;->mBleBroadcastProvider:Lcom/android/server/nearby/provider/BleBroadcastProvider;

    invoke-virtual {p2}, Landroid/nearby/PresenceBroadcastRequest;->getVersion()I

    move-result p2

    .line 119
    invoke-virtual {v0}, Lcom/android/server/nearby/presence/Advertisement;->toBytes()[B

    move-result-object v0

    .line 118
    invoke-virtual {p1, p2, v0, p0}, Lcom/android/server/nearby/provider/BleBroadcastProvider;->start(I[BLcom/android/server/nearby/provider/BleBroadcastProvider$BroadcastListener;)V

    return-void
.end method

.method private reportBroadcastStatus(Landroid/nearby/IBroadcastListener;I)V
    .registers 3

    .line 171
    :try_start_0
    invoke-interface {p1, p2}, Landroid/nearby/IBroadcastListener;->onStatusChanged(I)V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    .line 173
    :catch_4
    const-string p0, "BroadcastProvider"

    const-string p1, "remote exception when reporting status"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public onStatusChanged(I)V
    .registers 4

    .line 160
    iget-object v0, p0, Lcom/android/server/nearby/managers/BroadcastProviderManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 161
    :try_start_3
    iget-object v1, p0, Lcom/android/server/nearby/managers/BroadcastProviderManager;->mBroadcastListener:Landroid/nearby/IBroadcastListener;

    .line 162
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_c

    if-eqz v1, :cond_b

    .line 165
    invoke-direct {p0, v1, p1}, Lcom/android/server/nearby/managers/BroadcastProviderManager;->reportBroadcastStatus(Landroid/nearby/IBroadcastListener;I)V

    :cond_b
    return-void

    :catchall_c
    move-exception p0

    .line 162
    :try_start_d
    monitor-exit v0
    :try_end_e
    .catchall {:try_start_d .. :try_end_e} :catchall_c

    throw p0
.end method

.method public startBroadcast(Landroid/nearby/BroadcastRequest;Landroid/nearby/IBroadcastListener;)V
    .registers 6

    .line 77
    iget-object v0, p0, Lcom/android/server/nearby/managers/BroadcastProviderManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 78
    :try_start_3
    iget-object v1, p0, Lcom/android/server/nearby/managers/BroadcastProviderManager;->mExecutor:Ljava/util/concurrent/Executor;

    new-instance v2, Lcom/android/server/nearby/managers/BroadcastProviderManager$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, p2, p1}, Lcom/android/server/nearby/managers/BroadcastProviderManager$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/nearby/managers/BroadcastProviderManager;Landroid/nearby/IBroadcastListener;Landroid/nearby/BroadcastRequest;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 121
    monitor-exit v0

    return-void

    :catchall_f
    move-exception p0

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw p0
.end method

.method public stopBroadcast(Landroid/nearby/IBroadcastListener;)V
    .registers 5

    .line 140
    iget-object v0, p0, Lcom/android/server/nearby/managers/BroadcastProviderManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    if-eqz p1, :cond_2b

    .line 142
    :try_start_5
    iget-object v1, p0, Lcom/android/server/nearby/managers/BroadcastProviderManager;->mNearbyConfiguration:Lcom/android/server/nearby/NearbyConfiguration;

    invoke-virtual {v1}, Lcom/android/server/nearby/NearbyConfiguration;->isTestAppSupported()Z

    move-result v1

    if-nez v1, :cond_1d

    iget-object v1, p0, Lcom/android/server/nearby/managers/BroadcastProviderManager;->mNearbyConfiguration:Lcom/android/server/nearby/NearbyConfiguration;

    .line 143
    invoke-virtual {v1}, Lcom/android/server/nearby/NearbyConfiguration;->isPresenceBroadcastLegacyEnabled()Z

    move-result v1

    if-nez v1, :cond_1d

    const/4 v1, 0x1

    .line 144
    invoke-direct {p0, p1, v1}, Lcom/android/server/nearby/managers/BroadcastProviderManager;->reportBroadcastStatus(Landroid/nearby/IBroadcastListener;I)V

    .line 145
    monitor-exit v0

    return-void

    :catchall_1b
    move-exception p0

    goto :goto_41

    .line 147
    :cond_1d
    iget-object v1, p0, Lcom/android/server/nearby/managers/BroadcastProviderManager;->mDeathRecipient:Lcom/android/server/nearby/managers/BroadcastProviderManager$BroadcastListenerDeathRecipient;

    if-eqz v1, :cond_2b

    .line 148
    invoke-interface {p1}, Landroid/nearby/IBroadcastListener;->asBinder()Landroid/os/IBinder;

    move-result-object p1

    iget-object v1, p0, Lcom/android/server/nearby/managers/BroadcastProviderManager;->mDeathRecipient:Lcom/android/server/nearby/managers/BroadcastProviderManager$BroadcastListenerDeathRecipient;

    const/4 v2, 0x0

    invoke-interface {p1, v1, v2}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    :cond_2b
    const/4 p1, 0x0

    .line 151
    iput-object p1, p0, Lcom/android/server/nearby/managers/BroadcastProviderManager;->mBroadcastListener:Landroid/nearby/IBroadcastListener;

    .line 152
    iput-object p1, p0, Lcom/android/server/nearby/managers/BroadcastProviderManager;->mDeathRecipient:Lcom/android/server/nearby/managers/BroadcastProviderManager$BroadcastListenerDeathRecipient;

    .line 153
    iget-object p1, p0, Lcom/android/server/nearby/managers/BroadcastProviderManager;->mExecutor:Ljava/util/concurrent/Executor;

    iget-object p0, p0, Lcom/android/server/nearby/managers/BroadcastProviderManager;->mBleBroadcastProvider:Lcom/android/server/nearby/provider/BleBroadcastProvider;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/android/server/nearby/managers/BroadcastProviderManager$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/server/nearby/managers/BroadcastProviderManager$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/nearby/provider/BleBroadcastProvider;)V

    invoke-interface {p1, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 154
    monitor-exit v0

    return-void

    :goto_41
    monitor-exit v0
    :try_end_42
    .catchall {:try_start_5 .. :try_end_42} :catchall_1b

    throw p0
.end method
