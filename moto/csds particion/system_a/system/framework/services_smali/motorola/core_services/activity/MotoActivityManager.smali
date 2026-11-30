.class public Lmotorola/core_services/activity/MotoActivityManager;
.super Ljava/lang/Object;
.source "MotoActivityManager.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lmotorola/core_services/activity/MotoActivityManager$AppLockObserverStub;,
        Lmotorola/core_services/activity/MotoActivityManager$OnAppLockStateChangeListener;
    }
.end annotation


# static fields
.field private static final CPU_CONSUMER_LIST:Ljava/lang/String; = "app_list"

.field private static final DEBUG:Z

.field private static final TAG:Ljava/lang/String;

.field private static sInstance:Lmotorola/core_services/activity/MotoActivityManager;


# instance fields
.field private isAppLockRegistered:Z

.field private mAppLockObserverStub:Lmotorola/core_services/activity/MotoActivityManager$AppLockObserverStub;

.field private mAppLockStateChangedListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lmotorola/core_services/activity/MotoActivityManager$OnAppLockStateChangeListener;",
            ">;"
        }
    .end annotation
.end field

.field private final mContext:Landroid/content/Context;

.field private mHandler:Landroid/os/Handler;

.field private final mService:Landroid/app/IActivityManager;


# direct methods
.method static bridge synthetic -$$Nest$fgetmAppLockStateChangedListeners(Lmotorola/core_services/activity/MotoActivityManager;)Ljava/util/List;
    .registers 1

    .line 0
    iget-object p0, p0, Lmotorola/core_services/activity/MotoActivityManager;->mAppLockStateChangedListeners:Ljava/util/List;

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 42
    const-class v0, Lmotorola/core_services/activity/MotoActivityManager;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lmotorola/core_services/activity/MotoActivityManager;->TAG:Ljava/lang/String;

    .line 44
    sget-boolean v0, Landroid/os/Build;->IS_DEBUGGABLE:Z

    sput-boolean v0, Lmotorola/core_services/activity/MotoActivityManager;->DEBUG:Z

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;Landroid/os/Handler;)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "handler"    # Landroid/os/Handler;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 86
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lmotorola/core_services/activity/MotoActivityManager;->mAppLockStateChangedListeners:Ljava/util/List;

    .line 88
    new-instance v0, Lmotorola/core_services/activity/MotoActivityManager$AppLockObserverStub;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lmotorola/core_services/activity/MotoActivityManager$AppLockObserverStub;-><init>(Lmotorola/core_services/activity/MotoActivityManager;Lmotorola/core_services/activity/MotoActivityManager$AppLockObserverStub-IA;)V

    iput-object v0, p0, Lmotorola/core_services/activity/MotoActivityManager;->mAppLockObserverStub:Lmotorola/core_services/activity/MotoActivityManager$AppLockObserverStub;

    .line 70
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lmotorola/core_services/activity/MotoActivityManager;->mContext:Landroid/content/Context;

    .line 71
    iget-object v0, p0, Lmotorola/core_services/activity/MotoActivityManager;->mContext:Landroid/content/Context;

    const-string v1, "activity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 72
    .local v0, "am":Landroid/app/ActivityManager;
    invoke-static {}, Landroid/app/ActivityManager;->getService()Landroid/app/IActivityManager;

    move-result-object v1

    iput-object v1, p0, Lmotorola/core_services/activity/MotoActivityManager;->mService:Landroid/app/IActivityManager;

    .line 73
    if-eqz p2, :cond_2c

    move-object v1, p2

    goto :goto_35

    :cond_2c
    new-instance v1, Landroid/os/Handler;

    invoke-virtual {p1}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    :goto_35
    iput-object v1, p0, Lmotorola/core_services/activity/MotoActivityManager;->mHandler:Landroid/os/Handler;

    .line 74
    return-void
.end method

.method public static getInstance(Landroid/content/Context;)Lmotorola/core_services/activity/MotoActivityManager;
    .registers 2
    .param p0, "context"    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 54
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lmotorola/core_services/activity/MotoActivityManager;->getInstance(Landroid/content/Context;Landroid/os/Handler;)Lmotorola/core_services/activity/MotoActivityManager;

    move-result-object v0

    return-object v0
.end method

.method public static getInstance(Landroid/content/Context;Landroid/os/Handler;)Lmotorola/core_services/activity/MotoActivityManager;
    .registers 4
    .param p0, "context"    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "handler"    # Landroid/os/Handler;

    .line 59
    const-class v0, Lmotorola/core_services/activity/MotoActivityManager;

    monitor-enter v0

    .line 60
    :try_start_3
    sget-object v1, Lmotorola/core_services/activity/MotoActivityManager;->sInstance:Lmotorola/core_services/activity/MotoActivityManager;

    if-nez v1, :cond_11

    .line 61
    new-instance v1, Lmotorola/core_services/activity/MotoActivityManager;

    invoke-direct {v1, p0, p1}, Lmotorola/core_services/activity/MotoActivityManager;-><init>(Landroid/content/Context;Landroid/os/Handler;)V

    sput-object v1, Lmotorola/core_services/activity/MotoActivityManager;->sInstance:Lmotorola/core_services/activity/MotoActivityManager;

    goto :goto_11

    .line 63
    :catchall_f
    move-exception v1

    goto :goto_15

    :cond_11
    :goto_11
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_f

    .line 64
    sget-object v0, Lmotorola/core_services/activity/MotoActivityManager;->sInstance:Lmotorola/core_services/activity/MotoActivityManager;

    return-object v0

    .line 63
    :goto_15
    :try_start_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_15 .. :try_end_16} :catchall_f

    throw v1
.end method


# virtual methods
.method public addLockedApps(Ljava/util/List;I)V
    .registers 4
    .param p2, "userId"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I)V"
        }
    .end annotation

    .line 181
    .local p1, "pkgList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :try_start_0
    iget-object v0, p0, Lmotorola/core_services/activity/MotoActivityManager;->mService:Landroid/app/IActivityManager;

    invoke-interface {v0, p1, p2}, Landroid/app/IActivityManager;->addLockedApps(Ljava/util/List;I)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_6

    .line 184
    goto :goto_7

    .line 182
    :catch_6
    move-exception v0

    .line 185
    :goto_7
    return-void
.end method

.method public getAppLockStateSupportedKeys()Ljava/util/List;
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 259
    :try_start_0
    iget-object v0, p0, Lmotorola/core_services/activity/MotoActivityManager;->mService:Landroid/app/IActivityManager;

    invoke-interface {v0}, Landroid/app/IActivityManager;->getAppLockStateSupportedKeys()Ljava/util/List;

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 260
    :catch_7
    move-exception v0

    .line 261
    .local v0, "e":Landroid/os/RemoteException;
    const/4 v1, 0x0

    return-object v1
.end method

.method public getLockedApps(I)Ljava/util/List;
    .registers 4
    .param p1, "userId"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 168
    :try_start_0
    iget-object v0, p0, Lmotorola/core_services/activity/MotoActivityManager;->mService:Landroid/app/IActivityManager;

    invoke-interface {v0, p1}, Landroid/app/IActivityManager;->getLockedApps(I)Ljava/util/List;

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 169
    :catch_7
    move-exception v0

    .line 170
    .local v0, "e":Landroid/os/RemoteException;
    const/4 v1, 0x0

    return-object v1
.end method

.method public isUnlockAppLock(ILjava/lang/String;)Z
    .registers 5
    .param p1, "userId"    # I
    .param p2, "pkgName"    # Ljava/lang/String;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 246
    :try_start_0
    iget-object v0, p0, Lmotorola/core_services/activity/MotoActivityManager;->mService:Landroid/app/IActivityManager;

    invoke-interface {v0, p1, p2}, Landroid/app/IActivityManager;->isUnlockAppLock(ILjava/lang/String;)Z

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 247
    :catch_7
    move-exception v0

    .line 248
    .local v0, "e":Landroid/os/RemoteException;
    const/4 v1, 0x0

    return v1
.end method

.method public lockAppLock(I)V
    .registers 3
    .param p1, "userId"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 233
    :try_start_0
    iget-object v0, p0, Lmotorola/core_services/activity/MotoActivityManager;->mService:Landroid/app/IActivityManager;

    invoke-interface {v0, p1}, Landroid/app/IActivityManager;->lockAppLock(I)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_6

    .line 236
    goto :goto_7

    .line 234
    :catch_6
    move-exception v0

    .line 237
    :goto_7
    return-void
.end method

.method public lockAppLockByApp(ILjava/lang/String;)V
    .registers 4
    .param p1, "userId"    # I
    .param p2, "pkgName"    # Ljava/lang/String;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 220
    :try_start_0
    iget-object v0, p0, Lmotorola/core_services/activity/MotoActivityManager;->mService:Landroid/app/IActivityManager;

    invoke-interface {v0, p1, p2}, Landroid/app/IActivityManager;->lockAppLockByApp(ILjava/lang/String;)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_6

    .line 223
    goto :goto_7

    .line 221
    :catch_6
    move-exception v0

    .line 224
    :goto_7
    return-void
.end method

.method public registerAppLockStateChangedListener(Lmotorola/core_services/activity/MotoActivityManager$OnAppLockStateChangeListener;)V
    .registers 5
    .param p1, "listener"    # Lmotorola/core_services/activity/MotoActivityManager$OnAppLockStateChangeListener;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 112
    if-eqz p1, :cond_2f

    .line 115
    iget-object v0, p0, Lmotorola/core_services/activity/MotoActivityManager;->mAppLockStateChangedListeners:Ljava/util/List;

    monitor-enter v0

    .line 116
    :try_start_5
    iget-object v1, p0, Lmotorola/core_services/activity/MotoActivityManager;->mAppLockStateChangedListeners:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_15

    .line 117
    iget-object v1, p0, Lmotorola/core_services/activity/MotoActivityManager;->mAppLockStateChangedListeners:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_15

    .line 127
    :catchall_13
    move-exception v1

    goto :goto_2d

    .line 119
    :cond_15
    :goto_15
    iget-boolean v1, p0, Lmotorola/core_services/activity/MotoActivityManager;->isAppLockRegistered:Z
    :try_end_17
    .catchall {:try_start_5 .. :try_end_17} :catchall_13

    if-nez v1, :cond_2b

    .line 121
    :try_start_19
    iget-object v1, p0, Lmotorola/core_services/activity/MotoActivityManager;->mService:Landroid/app/IActivityManager;

    iget-object v2, p0, Lmotorola/core_services/activity/MotoActivityManager;->mAppLockObserverStub:Lmotorola/core_services/activity/MotoActivityManager$AppLockObserverStub;

    invoke-interface {v1, v2}, Landroid/app/IActivityManager;->registerAppLockState(Landroid/os/IRemoteCallback;)V

    .line 122
    const/4 v1, 0x1

    iput-boolean v1, p0, Lmotorola/core_services/activity/MotoActivityManager;->isAppLockRegistered:Z
    :try_end_23
    .catch Landroid/os/RemoteException; {:try_start_19 .. :try_end_23} :catch_24
    .catchall {:try_start_19 .. :try_end_23} :catchall_13

    .line 125
    goto :goto_2b

    .line 123
    :catch_24
    move-exception v1

    nop

    .line 124
    .local v1, "ex":Landroid/os/RemoteException;
    :try_start_26
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v2

    .end local p0    # "this":Lmotorola/core_services/activity/MotoActivityManager;
    .end local p1    # "listener":Lmotorola/core_services/activity/MotoActivityManager$OnAppLockStateChangeListener;
    throw v2

    .line 127
    .end local v1    # "ex":Landroid/os/RemoteException;
    .restart local p0    # "this":Lmotorola/core_services/activity/MotoActivityManager;
    .restart local p1    # "listener":Lmotorola/core_services/activity/MotoActivityManager$OnAppLockStateChangeListener;
    :cond_2b
    :goto_2b
    monitor-exit v0

    .line 128
    return-void

    .line 127
    :goto_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_26 .. :try_end_2e} :catchall_13

    throw v1

    .line 113
    :cond_2f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "listener must not be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public removeLockedApps(Ljava/util/List;I)V
    .registers 4
    .param p2, "userId"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I)V"
        }
    .end annotation

    .line 194
    .local p1, "pkgList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :try_start_0
    iget-object v0, p0, Lmotorola/core_services/activity/MotoActivityManager;->mService:Landroid/app/IActivityManager;

    invoke-interface {v0, p1, p2}, Landroid/app/IActivityManager;->removeLockedApps(Ljava/util/List;I)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_6

    .line 197
    goto :goto_7

    .line 195
    :catch_6
    move-exception v0

    .line 198
    :goto_7
    return-void
.end method

.method public unlockAppLock(ILjava/lang/String;)V
    .registers 4
    .param p1, "userId"    # I
    .param p2, "pkgName"    # Ljava/lang/String;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 207
    :try_start_0
    iget-object v0, p0, Lmotorola/core_services/activity/MotoActivityManager;->mService:Landroid/app/IActivityManager;

    invoke-interface {v0, p1, p2}, Landroid/app/IActivityManager;->unlockAppLock(ILjava/lang/String;)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_6

    .line 210
    goto :goto_7

    .line 208
    :catch_6
    move-exception v0

    .line 211
    :goto_7
    return-void
.end method

.method public unregisterAppLockStateChangedListener(Lmotorola/core_services/activity/MotoActivityManager$OnAppLockStateChangeListener;)V
    .registers 6
    .param p1, "listener"    # Lmotorola/core_services/activity/MotoActivityManager$OnAppLockStateChangeListener;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 137
    if-eqz p1, :cond_55

    .line 140
    iget-object v0, p0, Lmotorola/core_services/activity/MotoActivityManager;->mAppLockStateChangedListeners:Ljava/util/List;

    monitor-enter v0

    .line 141
    :try_start_5
    iget-object v1, p0, Lmotorola/core_services/activity/MotoActivityManager;->mAppLockStateChangedListeners:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_32

    .line 142
    iget-object v1, p0, Lmotorola/core_services/activity/MotoActivityManager;->mAppLockStateChangedListeners:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 143
    iget-object v1, p0, Lmotorola/core_services/activity/MotoActivityManager;->mAppLockStateChangedListeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_51

    .line 144
    iget-boolean v1, p0, Lmotorola/core_services/activity/MotoActivityManager;->isAppLockRegistered:Z
    :try_end_1c
    .catchall {:try_start_5 .. :try_end_1c} :catchall_29

    if-eqz v1, :cond_51

    .line 146
    :try_start_1e
    iget-object v1, p0, Lmotorola/core_services/activity/MotoActivityManager;->mService:Landroid/app/IActivityManager;

    iget-object v2, p0, Lmotorola/core_services/activity/MotoActivityManager;->mAppLockObserverStub:Lmotorola/core_services/activity/MotoActivityManager$AppLockObserverStub;

    invoke-interface {v1, v2}, Landroid/app/IActivityManager;->unregisterAppLockState(Landroid/os/IRemoteCallback;)V

    .line 147
    const/4 v1, 0x0

    iput-boolean v1, p0, Lmotorola/core_services/activity/MotoActivityManager;->isAppLockRegistered:Z
    :try_end_28
    .catch Landroid/os/RemoteException; {:try_start_1e .. :try_end_28} :catch_2b
    .catchall {:try_start_1e .. :try_end_28} :catchall_29

    .line 150
    goto :goto_51

    .line 158
    :catchall_29
    move-exception v1

    goto :goto_53

    .line 148
    :catch_2b
    move-exception v1

    nop

    .line 149
    .local v1, "ex":Landroid/os/RemoteException;
    :try_start_2d
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v2

    .end local p0    # "this":Lmotorola/core_services/activity/MotoActivityManager;
    .end local p1    # "listener":Lmotorola/core_services/activity/MotoActivityManager$OnAppLockStateChangeListener;
    throw v2

    .line 154
    .end local v1    # "ex":Landroid/os/RemoteException;
    .restart local p0    # "this":Lmotorola/core_services/activity/MotoActivityManager;
    .restart local p1    # "listener":Lmotorola/core_services/activity/MotoActivityManager$OnAppLockStateChangeListener;
    :cond_32
    sget-boolean v1, Lmotorola/core_services/activity/MotoActivityManager;->DEBUG:Z

    if-eqz v1, :cond_51

    .line 155
    sget-object v1, Lmotorola/core_services/activity/MotoActivityManager;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "The "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " have been unregistered"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 158
    :cond_51
    :goto_51
    monitor-exit v0

    .line 159
    return-void

    .line 158
    :goto_53
    monitor-exit v0
    :try_end_54
    .catchall {:try_start_2d .. :try_end_54} :catchall_29

    throw v1

    .line 138
    :cond_55
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "listener must not be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
