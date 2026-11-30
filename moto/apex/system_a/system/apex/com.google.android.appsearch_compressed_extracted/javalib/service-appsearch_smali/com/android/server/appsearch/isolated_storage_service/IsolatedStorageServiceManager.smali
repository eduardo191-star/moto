.class public final Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field public static final ISOLATED_STORAGE_USER:Landroid/os/UserHandle;

.field public static final IS_DEBUG_BUILD:Z


# instance fields
.field public final mAppSearchConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

.field public final mContext:Landroid/content/Context;

.field public volatile mIsReconnecting:Z

.field public volatile mIsolatedStorageService:Lcom/android/server/appsearch/isolated_storage_service/IIsolatedStorageService;

.field public final mIsolatedStorageServiceDeathRecipient:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceDeathRecipient;

.field public final mLock:Ljava/util/concurrent/locks/ReentrantLock;

.field public mLogger:Lcom/android/server/appsearch/stats/PlatformLogger;

.field public final mScheduledExecutorService:Ljava/util/concurrent/ScheduledExecutorService;

.field public final mUserInstancesLocked:Ljava/util/Map;

.field public final mVmIsolatedStorageServiceDeathRecipient:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceDeathRecipient;

.field public mVmIsolatedStorageServiceLocked:Lcom/android/isolated_storage_service/IIsolatedStorageService;

.field public final mVmStateSignaler:Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;

.field public final mVmUnlocker:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$VmDataUnlocker;


# direct methods
.method public static -$$Nest$mreplaceVmIcingInstances(Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;)V
    .registers 9

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    const/4 v1, 0x1

    .line 5
    const/4 v2, 0x0

    .line 6
    :try_start_5
    iput-boolean v1, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mIsReconnecting:Z

    .line 7
    .line 8
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->reinitializeWithRetryLocked()Z

    .line 9
    .line 10
    .line 11
    move-result v1

    .line 12
    if-nez v1, :cond_1c

    .line 13
    .line 14
    const-string v1, "IsolatedStorageServiceM"

    .line 15
    .line 16
    const-string v3, "failed to re-initialize after 9 retries"

    .line 17
    .line 18
    invoke-static {v1, v3}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_14
    .catchall {:try_start_5 .. :try_end_14} :catchall_1a

    .line 19
    .line 20
    .line 21
    :try_start_14
    iput-boolean v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mIsReconnecting:Z

    .line 22
    .line 23
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_14 .. :try_end_17} :catchall_18

    .line 24
    return-void

    .line 25
    :catchall_18
    move-exception p0

    .line 26
    goto :goto_7a

    .line 27
    :catchall_1a
    move-exception v1

    .line 28
    goto :goto_77

    .line 29
    :cond_1c
    :try_start_1c
    iget-object v1, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mUserInstancesLocked:Ljava/util/Map;

    .line 30
    .line 31
    check-cast v1, Landroid/util/ArrayMap;

    .line 32
    .line 33
    invoke-virtual {v1}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    .line 34
    .line 35
    .line 36
    move-result-object v1

    .line 37
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 38
    .line 39
    .line 40
    move-result-object v1

    .line 41
    :goto_28
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 42
    .line 43
    .line 44
    move-result v3

    .line 45
    if-eqz v3, :cond_73

    .line 46
    .line 47
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 48
    .line 49
    .line 50
    move-result-object v3

    .line 51
    check-cast v3, Landroid/os/UserHandle;
    :try_end_34
    .catchall {:try_start_1c .. :try_end_34} :catchall_1a

    .line 52
    .line 53
    :try_start_34
    iget-object v4, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mUserInstancesLocked:Ljava/util/Map;

    .line 54
    .line 55
    check-cast v4, Landroid/util/ArrayMap;

    .line 56
    .line 57
    invoke-virtual {v4, v3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    .line 59
    .line 60
    move-result-object v4

    .line 61
    check-cast v4, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$UserInstance;

    .line 62
    .line 63
    iget-object v5, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mVmIsolatedStorageServiceLocked:Lcom/android/isolated_storage_service/IIsolatedStorageService;

    .line 64
    .line 65
    invoke-virtual {v3}, Landroid/os/UserHandle;->getIdentifier()I

    .line 66
    .line 67
    .line 68
    move-result v6

    .line 69
    check-cast v5, Lcom/android/isolated_storage_service/IIsolatedStorageService$Stub$Proxy;

    .line 70
    .line 71
    invoke-virtual {v5, v6}, Lcom/android/isolated_storage_service/IIsolatedStorageService$Stub$Proxy;->getOrCreateIcingConnection(I)Lcom/android/isolated_storage_service/IIcingSearchEngine;

    .line 72
    .line 73
    .line 74
    move-result-object v5

    .line 75
    iget-object v6, v4, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$UserInstance;->mLock:Ljava/lang/Object;

    .line 76
    .line 77
    monitor-enter v6
    :try_end_4d
    .catch Landroid/os/RemoteException; {:try_start_34 .. :try_end_4d} :catch_57
    .catchall {:try_start_34 .. :try_end_4d} :catchall_1a

    .line 78
    :try_start_4d
    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 79
    .line 80
    .line 81
    iput-object v5, v4, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$UserInstance;->mEngineLocked:Lcom/android/isolated_storage_service/IIcingSearchEngine;

    .line 82
    .line 83
    monitor-exit v6
    :try_end_53
    .catchall {:try_start_4d .. :try_end_53} :catchall_59

    .line 84
    :try_start_53
    invoke-virtual {v4}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$UserInstance;->reinitializeIfNeeded()V
    :try_end_56
    .catch Landroid/os/RemoteException; {:try_start_53 .. :try_end_56} :catch_57
    .catchall {:try_start_53 .. :try_end_56} :catchall_1a

    .line 85
    .line 86
    .line 87
    goto :goto_28

    .line 88
    :catch_57
    move-exception v4

    .line 89
    goto :goto_5c

    .line 90
    :catchall_59
    move-exception v4

    .line 91
    :try_start_5a
    monitor-exit v6
    :try_end_5b
    .catchall {:try_start_5a .. :try_end_5b} :catchall_59

    .line 92
    :try_start_5b
    throw v4
    :try_end_5c
    .catch Landroid/os/RemoteException; {:try_start_5b .. :try_end_5c} :catch_57
    .catchall {:try_start_5b .. :try_end_5c} :catchall_1a

    .line 93
    :goto_5c
    :try_start_5c
    const-string v5, "IsolatedStorageServiceM"

    .line 94
    .line 95
    new-instance v6, Ljava/lang/StringBuilder;

    .line 96
    .line 97
    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 98
    .line 99
    .line 100
    const-string v7, "failed to get vm icing instance for user "

    .line 101
    .line 102
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 103
    .line 104
    .line 105
    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 106
    .line 107
    .line 108
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 109
    .line 110
    .line 111
    move-result-object v3

    .line 112
    invoke-static {v5, v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_72
    .catchall {:try_start_5c .. :try_end_72} :catchall_1a

    .line 113
    .line 114
    .line 115
    goto :goto_28

    .line 116
    :cond_73
    :try_start_73
    iput-boolean v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mIsReconnecting:Z

    .line 117
    .line 118
    monitor-exit v0

    .line 119
    return-void

    .line 120
    :goto_77
    iput-boolean v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mIsReconnecting:Z

    .line 121
    .line 122
    throw v1

    .line 123
    :goto_7a
    monitor-exit v0
    :try_end_7b
    .catchall {:try_start_73 .. :try_end_7b} :catchall_18

    .line 124
    throw p0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 1
    sget-object v0, Landroid/os/UserHandle;->SYSTEM:Landroid/os/UserHandle;

    .line 2
    .line 3
    sput-object v0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->ISOLATED_STORAGE_USER:Landroid/os/UserHandle;

    .line 4
    .line 5
    const-string v0, "ro.debuggable"

    .line 6
    .line 7
    const/4 v1, 0x0

    .line 8
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    const/4 v2, 0x1

    .line 13
    if-ne v0, v2, :cond_f

    .line 14
    .line 15
    move v1, v2

    .line 16
    :cond_f
    sput-boolean v1, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->IS_DEBUG_BUILD:Z

    .line 17
    .line 18
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/server/appsearch/ServiceAppSearchConfig;Ljava/util/concurrent/ScheduledExecutorService;)V
    .registers 14

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceDeathRecipient;

    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    invoke-direct {v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceDeathRecipient;-><init>(I)V

    .line 8
    .line 9
    .line 10
    iput-object p0, v0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceDeathRecipient;->this$0:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 11
    .line 12
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 13
    .line 14
    .line 15
    iput-object v0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mIsolatedStorageServiceDeathRecipient:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceDeathRecipient;

    .line 16
    .line 17
    new-instance v0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceDeathRecipient;

    .line 18
    .line 19
    const/4 v2, 0x1

    .line 20
    invoke-direct {v0, v2}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceDeathRecipient;-><init>(I)V

    .line 21
    .line 22
    .line 23
    iput-object p0, v0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceDeathRecipient;->this$0:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 24
    .line 25
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 26
    .line 27
    .line 28
    iput-object v0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mVmIsolatedStorageServiceDeathRecipient:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceDeathRecipient;

    .line 29
    .line 30
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    .line 31
    .line 32
    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    .line 33
    .line 34
    .line 35
    iput-object v0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 36
    .line 37
    new-instance v0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$VmDataUnlocker;

    .line 38
    .line 39
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 40
    .line 41
    .line 42
    iput-object p0, v0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$VmDataUnlocker;->this$0:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 43
    .line 44
    iput-boolean v1, v0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$VmDataUnlocker;->mIsUserUnlocked:Z

    .line 45
    .line 46
    iput-boolean v1, v0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$VmDataUnlocker;->mIsVmAvailable:Z

    .line 47
    .line 48
    iput v1, v0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$VmDataUnlocker;->mConsecutiveVmDataUnlockDoeErrorsLocked:I

    .line 49
    .line 50
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 51
    .line 52
    .line 53
    iput-object v0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mVmUnlocker:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$VmDataUnlocker;

    .line 54
    .line 55
    iput-boolean v1, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mIsReconnecting:Z

    .line 56
    .line 57
    new-instance v0, Landroid/util/ArrayMap;

    .line 58
    .line 59
    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 60
    .line 61
    .line 62
    iput-object v0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mUserInstancesLocked:Ljava/util/Map;

    .line 63
    .line 64
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    .line 66
    .line 67
    iput-object p1, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mContext:Landroid/content/Context;

    .line 68
    .line 69
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 70
    .line 71
    .line 72
    iput-object p2, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mAppSearchConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 73
    .line 74
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    .line 76
    .line 77
    iput-object p3, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mScheduledExecutorService:Ljava/util/concurrent/ScheduledExecutorService;

    .line 78
    .line 79
    new-instance v0, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;

    .line 80
    .line 81
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 82
    .line 83
    .line 84
    new-instance v2, Ljava/util/concurrent/locks/ReentrantLock;

    .line 85
    .line 86
    invoke-direct {v2}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    .line 87
    .line 88
    .line 89
    iput-object v2, v0, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 90
    .line 91
    iput v1, v0, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;->mNumActivitiesLocked:I

    .line 92
    .line 93
    iput-boolean v1, v0, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;->mEnabledLocked:Z

    .line 94
    .line 95
    const/4 v2, 0x0

    .line 96
    iput-object v2, v0, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;->mIsIdleLocked:Ljava/lang/Boolean;

    .line 97
    .line 98
    const-string v2, "appsearchservice"

    .line 99
    .line 100
    invoke-static {v2}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 101
    .line 102
    .line 103
    new-instance v2, Landroid/os/Handler;

    .line 104
    .line 105
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 106
    .line 107
    .line 108
    move-result-object v3

    .line 109
    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 110
    .line 111
    .line 112
    iput-object v2, v0, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;->mHandler:Landroid/os/Handler;

    .line 113
    .line 114
    new-instance v2, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler$$ExternalSyntheticLambda1;

    .line 115
    .line 116
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 117
    .line 118
    .line 119
    iput-object v0, v2, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;

    .line 120
    .line 121
    iput-object p3, v2, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler$$ExternalSyntheticLambda1;->f$1:Ljava/util/concurrent/Executor;

    .line 122
    .line 123
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 124
    .line 125
    .line 126
    iput-object v2, v0, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;->mVmStateIdleSetter:Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler$$ExternalSyntheticLambda1;

    .line 127
    .line 128
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 129
    .line 130
    .line 131
    iput-object v0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mVmStateSignaler:Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;

    .line 132
    .line 133
    sget-boolean v0, Landroid/app/appsearch/util/LogUtil;->INFO:Z

    .line 134
    .line 135
    if-eqz v0, :cond_a3

    .line 136
    .line 137
    const-string v0, "IsolatedStorageServiceM"

    .line 138
    .line 139
    const-string v2, "Scheduling VM status check"

    .line 140
    .line 141
    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 142
    .line 143
    .line 144
    new-instance v4, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$$ExternalSyntheticLambda0;

    .line 145
    .line 146
    invoke-direct {v4, v1}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$$ExternalSyntheticLambda0;-><init>(I)V

    .line 147
    .line 148
    .line 149
    iput-object p0, v4, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    .line 150
    .line 151
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 152
    .line 153
    .line 154
    const-wide/16 v7, 0x3c

    .line 155
    .line 156
    sget-object v9, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 157
    .line 158
    const-wide/16 v5, 0x78

    .line 159
    .line 160
    move-object v3, p3

    .line 161
    invoke-interface/range {v3 .. v9}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleAtFixedRate(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    .line 162
    .line 163
    .line 164
    :cond_a3
    new-instance p3, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 165
    .line 166
    invoke-direct {p3, p1, p2}, Lcom/android/server/appsearch/stats/PlatformLogger;-><init>(Landroid/content/Context;Lcom/android/server/appsearch/ServiceAppSearchConfig;)V

    .line 167
    .line 168
    .line 169
    iput-object p3, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mLogger:Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 170
    .line 171
    return-void
.end method

.method public static cleanUp(Landroid/content/Context;Ljava/util/function/Consumer;)V
    .registers 6

    .line 1
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->maybeGetPackageName(Landroid/content/Context;)Ljava/lang/String;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    const-string v1, "IsolatedStorageServiceM"

    .line 9
    .line 10
    if-nez v0, :cond_11

    .line 11
    .line 12
    const-string p0, "Unable to get isolated storage service package name"

    .line 13
    .line 14
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 15
    .line 16
    .line 17
    return-void

    .line 18
    :cond_11
    new-instance v2, Landroid/content/Intent;

    .line 19
    .line 20
    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    .line 21
    .line 22
    .line 23
    const-string v3, "com.android.server.appsearch.isolated_storage_service.IsolatedStorageService"

    .line 24
    .line 25
    invoke-virtual {v2, v0, v3}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 26
    .line 27
    .line 28
    invoke-static {}, Lcom/android/server/appsearch/util/ExecutorManager;->createDefaultExecutorService()Ljava/util/concurrent/ExecutorService;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    new-instance v3, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$1;

    .line 33
    .line 34
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 35
    .line 36
    .line 37
    iput-object v0, v3, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$1;->val$executorService:Ljava/util/concurrent/ExecutorService;

    .line 38
    .line 39
    iput-object p1, v3, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$1;->val$onSuccess:Ljava/util/function/Consumer;

    .line 40
    .line 41
    iput-object p0, v3, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$1;->val$context:Landroid/content/Context;

    .line 42
    .line 43
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 44
    .line 45
    .line 46
    :try_start_2d
    sget-object p1, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->ISOLATED_STORAGE_USER:Landroid/os/UserHandle;

    .line 47
    .line 48
    const/16 v0, 0x41

    .line 49
    .line 50
    invoke-virtual {p0, v2, v3, v0, p1}, Landroid/content/Context;->bindServiceAsUser(Landroid/content/Intent;Landroid/content/ServiceConnection;ILandroid/os/UserHandle;)Z
    :try_end_34
    .catch Ljava/lang/Exception; {:try_start_2d .. :try_end_34} :catch_35

    .line 51
    .line 52
    .line 53
    return-void

    .line 54
    :catch_35
    move-exception p0

    .line 55
    const-string p1, "Unable to bind to com.android.appsearch.ISOLATED_STORAGE_SERVICE"

    .line 56
    .line 57
    invoke-static {v1, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 58
    .line 59
    .line 60
    return-void
.end method

.method public static deviceSupportsVmsAndNewApis(Landroid/content/Context;)Z
    .registers 4

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2
    .line 3
    const/16 v1, 0x24

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    if-ge v0, v1, :cond_1b

    .line 7
    .line 8
    new-instance p0, Ljava/lang/StringBuilder;

    .line 9
    .line 10
    const-string v1, "API level too low to support isolated storage service: "

    .line 11
    .line 12
    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    const-string v0, "IsolatedStorageServiceM"

    .line 23
    .line 24
    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 25
    .line 26
    .line 27
    return v2

    .line 28
    :cond_1b
    const-class v0, Landroid/system/virtualmachine/VirtualMachineManager;

    .line 29
    .line 30
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    move-result-object p0

    .line 34
    check-cast p0, Landroid/system/virtualmachine/VirtualMachineManager;

    .line 35
    .line 36
    if-nez p0, :cond_26

    .line 37
    .line 38
    goto :goto_3a

    .line 39
    :cond_26
    const-string v0, "ro.enable.nonprotected_appsearch_vm"

    .line 40
    .line 41
    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    .line 42
    .line 43
    .line 44
    move-result v0

    .line 45
    const/4 v1, 0x1

    .line 46
    if-eqz v0, :cond_31

    .line 47
    .line 48
    const/4 v0, 0x2

    .line 49
    goto :goto_32

    .line 50
    :cond_31
    move v0, v1

    .line 51
    :goto_32
    invoke-virtual {p0}, Landroid/system/virtualmachine/VirtualMachineManager;->getCapabilities()I

    .line 52
    .line 53
    .line 54
    move-result p0

    .line 55
    and-int/2addr p0, v0

    .line 56
    if-eqz p0, :cond_3a

    .line 57
    .line 58
    return v1

    .line 59
    :cond_3a
    :goto_3a
    return v2
.end method

.method public static isValidShutdown()Z
    .registers 2

    .line 1
    const-string v0, "sys.shutdown.requested"

    .line 2
    .line 3
    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    if-eqz v0, :cond_1b

    .line 8
    .line 9
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    .line 10
    .line 11
    .line 12
    move-result v1

    .line 13
    if-nez v1, :cond_1b

    .line 14
    .line 15
    const-string v1, "SHUTDOWN REQUESTED REASON: "

    .line 16
    .line 17
    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    const-string v1, "IsolatedStorageServiceM"

    .line 22
    .line 23
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 24
    .line 25
    .line 26
    const/4 v0, 0x1

    .line 27
    return v0

    .line 28
    :cond_1b
    const/4 v0, 0x0

    .line 29
    return v0
.end method

.method public static maybeGetPackageName(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 1
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    new-instance v0, Landroid/content/Intent;

    .line 9
    .line 10
    const-string v1, "com.android.appsearch.ISOLATED_STORAGE_SERVICE"

    .line 11
    .line 12
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    const v1, 0x1c0004

    .line 16
    .line 17
    .line 18
    invoke-virtual {p0, v0, v1}, Landroid/content/pm/PackageManager;->queryIntentServices(Landroid/content/Intent;I)Ljava/util/List;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    if-eqz v0, :cond_24

    .line 27
    .line 28
    const-string p0, "IsolatedStorageServiceM"

    .line 29
    .line 30
    const-string v0, "Service com.android.appsearch.ISOLATED_STORAGE_SERVICE not found"

    .line 31
    .line 32
    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 33
    .line 34
    .line 35
    const/4 p0, 0x0

    .line 36
    return-object p0

    .line 37
    :cond_24
    const/4 v0, 0x0

    .line 38
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object p0

    .line 42
    check-cast p0, Landroid/content/pm/ResolveInfo;

    .line 43
    .line 44
    iget-object p0, p0, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    .line 45
    .line 46
    iget-object p0, p0, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    .line 47
    .line 48
    return-object p0
.end method


# virtual methods
.method public final bindIsolatedStorageServiceLocked()V
    .registers 9

    .line 1
    const-string v0, "Unable to bind to com.android.appsearch.ISOLATED_STORAGE_SERVICE"

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mIsolatedStorageService:Lcom/android/server/appsearch/isolated_storage_service/IIsolatedStorageService;

    .line 4
    .line 5
    const-string v2, "IsolatedStorageServiceM"

    .line 6
    .line 7
    if-eqz v1, :cond_e

    .line 8
    .line 9
    const-string p0, "Isolated storage service already bound"

    .line 10
    .line 11
    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 12
    .line 13
    .line 14
    return-void

    .line 15
    :cond_e
    const-string v1, "Binding to com.android.appsearch.ISOLATED_STORAGE_SERVICE"

    .line 16
    .line 17
    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 18
    .line 19
    .line 20
    iget-object v1, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mContext:Landroid/content/Context;

    .line 21
    .line 22
    invoke-static {v1}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->maybeGetPackageName(Landroid/content/Context;)Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    if-eqz v1, :cond_60

    .line 27
    .line 28
    new-instance v3, Landroid/content/Intent;

    .line 29
    .line 30
    invoke-direct {v3}, Landroid/content/Intent;-><init>()V

    .line 31
    .line 32
    .line 33
    const-string v4, "com.android.server.appsearch.isolated_storage_service.IsolatedStorageService"

    .line 34
    .line 35
    invoke-virtual {v3, v1, v4}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 36
    .line 37
    .line 38
    new-instance v1, Ljava/util/concurrent/CompletableFuture;

    .line 39
    .line 40
    invoke-direct {v1}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    .line 41
    .line 42
    .line 43
    iget-object v4, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mContext:Landroid/content/Context;

    .line 44
    .line 45
    new-instance v5, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceConnection;

    .line 46
    .line 47
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 48
    .line 49
    .line 50
    iput-object p0, v5, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceConnection;->this$0:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 51
    .line 52
    iput-object v1, v5, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceConnection;->mFuture:Ljava/util/concurrent/CompletableFuture;

    .line 53
    .line 54
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 55
    .line 56
    .line 57
    const/16 v6, 0x41

    .line 58
    .line 59
    sget-object v7, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->ISOLATED_STORAGE_USER:Landroid/os/UserHandle;

    .line 60
    .line 61
    invoke-virtual {v4, v3, v5, v6, v7}, Landroid/content/Context;->bindServiceAsUser(Landroid/content/Intent;Landroid/content/ServiceConnection;ILandroid/os/UserHandle;)Z

    .line 62
    .line 63
    .line 64
    const/16 v3, 0xe

    .line 65
    .line 66
    :try_start_41
    sget-object v4, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 67
    .line 68
    const-wide/16 v5, 0xa

    .line 69
    .line 70
    invoke-virtual {v1, v5, v6, v4}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;
    :try_end_48
    .catch Ljava/lang/Exception; {:try_start_41 .. :try_end_48} :catch_56

    .line 71
    .line 72
    .line 73
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mIsolatedStorageService:Lcom/android/server/appsearch/isolated_storage_service/IIsolatedStorageService;

    .line 74
    .line 75
    if-eqz p0, :cond_4d

    .line 76
    .line 77
    return-void

    .line 78
    :cond_4d
    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 79
    .line 80
    .line 81
    new-instance p0, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 82
    .line 83
    invoke-direct {p0, v3, v0}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;)V

    .line 84
    .line 85
    .line 86
    throw p0

    .line 87
    :catch_56
    move-exception p0

    .line 88
    invoke-static {v2, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 89
    .line 90
    .line 91
    new-instance v1, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 92
    .line 93
    invoke-direct {v1, v3, v0, p0}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;Ljava/lang/Throwable;)V

    .line 94
    .line 95
    .line 96
    throw v1

    .line 97
    :cond_60
    new-instance p0, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 98
    .line 99
    const/4 v0, 0x2

    .line 100
    const-string v1, "Unable to get isolated storage service package name"

    .line 101
    .line 102
    invoke-direct {p0, v0, v1}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;)V

    .line 103
    .line 104
    .line 105
    throw p0
.end method

.method public final connectToVmBinderLocked()Z
    .registers 5

    .line 1
    const/4 v0, 0x0

    .line 2
    :try_start_1
    new-instance v1, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$$ExternalSyntheticLambda1;

    .line 3
    .line 4
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    iput-object p0, v1, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 8
    .line 9
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 10
    .line 11
    .line 12
    invoke-static {v1}, Landroid/system/virtualmachine/VirtualMachine;->binderFromPreconnectedClient(Landroid/system/virtualmachine/VirtualMachine$VsockConnectionProvider;)Landroid/os/IBinder;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    if-eqz v1, :cond_50

    .line 17
    .line 18
    sget v2, Lcom/android/isolated_storage_service/IIsolatedStorageService$Stub;->$r8$clinit:I

    .line 19
    .line 20
    const-string v2, "com.android.isolated_storage_service.IIsolatedStorageService"

    .line 21
    .line 22
    invoke-interface {v1, v2}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    .line 23
    .line 24
    .line 25
    move-result-object v2

    .line 26
    if-eqz v2, :cond_22

    .line 27
    .line 28
    instance-of v3, v2, Lcom/android/isolated_storage_service/IIsolatedStorageService;

    .line 29
    .line 30
    if-eqz v3, :cond_22

    .line 31
    .line 32
    check-cast v2, Lcom/android/isolated_storage_service/IIsolatedStorageService;

    .line 33
    .line 34
    goto :goto_29

    .line 35
    :cond_22
    new-instance v2, Lcom/android/isolated_storage_service/IIsolatedStorageService$Stub$Proxy;

    .line 36
    .line 37
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 38
    .line 39
    .line 40
    iput-object v1, v2, Lcom/android/isolated_storage_service/IIsolatedStorageService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    .line 41
    .line 42
    :goto_29
    iput-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mVmIsolatedStorageServiceLocked:Lcom/android/isolated_storage_service/IIsolatedStorageService;

    .line 43
    .line 44
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mVmIsolatedStorageServiceDeathRecipient:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceDeathRecipient;

    .line 45
    .line 46
    invoke-interface {v1, v2, v0}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    .line 47
    .line 48
    .line 49
    iget-object v1, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mVmUnlocker:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$VmDataUnlocker;

    .line 50
    .line 51
    iget-object v2, v1, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$VmDataUnlocker;->this$0:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 52
    .line 53
    iget-object v2, v2, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 54
    .line 55
    monitor-enter v2
    :try_end_37
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_37} :catch_4e

    .line 56
    const/4 v3, 0x1

    .line 57
    :try_start_38
    iput-boolean v3, v1, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$VmDataUnlocker;->mIsVmAvailable:Z

    .line 58
    .line 59
    invoke-virtual {v1}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$VmDataUnlocker;->tryVmDataUnlock()V

    .line 60
    .line 61
    .line 62
    monitor-exit v2
    :try_end_3e
    .catchall {:try_start_38 .. :try_end_3e} :catchall_4b

    .line 63
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mVmIsolatedStorageServiceLocked:Lcom/android/isolated_storage_service/IIsolatedStorageService;

    .line 64
    .line 65
    if-nez p0, :cond_4a

    .line 66
    .line 67
    const-string p0, "IsolatedStorageServiceM"

    .line 68
    .line 69
    const-string v1, "Failed to connect to vm"

    .line 70
    .line 71
    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 72
    .line 73
    .line 74
    return v0

    .line 75
    :cond_4a
    return v3

    .line 76
    :catchall_4b
    move-exception v1

    .line 77
    :try_start_4c
    monitor-exit v2
    :try_end_4d
    .catchall {:try_start_4c .. :try_end_4d} :catchall_4b

    .line 78
    :try_start_4d
    throw v1

    .line 79
    :catch_4e
    move-exception v1

    .line 80
    goto :goto_58

    .line 81
    :cond_50
    new-instance v1, Ljava/lang/NullPointerException;

    .line 82
    .line 83
    const-string v2, "Null binder when connecting to VM"

    .line 84
    .line 85
    invoke-direct {v1, v2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    .line 86
    .line 87
    .line 88
    throw v1
    :try_end_58
    .catch Ljava/lang/Exception; {:try_start_4d .. :try_end_58} :catch_4e

    .line 89
    :goto_58
    const/4 v2, 0x0

    .line 90
    iput-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mVmIsolatedStorageServiceLocked:Lcom/android/isolated_storage_service/IIsolatedStorageService;

    .line 91
    .line 92
    const-string p0, "IsolatedStorageServiceM"

    .line 93
    .line 94
    const-string v2, "Unable to connect to vm"

    .line 95
    .line 96
    invoke-static {p0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 97
    .line 98
    .line 99
    return v0
.end method

.method public final connectToVmIsolatedStorageServiceLocked(ZIILcom/android/server/appsearch/stats/VmInitializationStats$Builder;)V
    .registers 15

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mVmIsolatedStorageServiceLocked:Lcom/android/isolated_storage_service/IIsolatedStorageService;

    .line 2
    .line 3
    const-string v1, "IsolatedStorageServiceM"

    .line 4
    .line 5
    if-eqz v0, :cond_c

    .line 6
    .line 7
    const-string p0, "VM already connected"

    .line 8
    .line 9
    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 10
    .line 11
    .line 12
    return-void

    .line 13
    :cond_c
    const-string v0, "Connecting to vm"

    .line 14
    .line 15
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 16
    .line 17
    .line 18
    new-instance v0, Lcom/android/server/appsearch/isolated_storage_service/ServiceConfig;

    .line 19
    .line 20
    invoke-direct {v0}, Lcom/android/server/appsearch/isolated_storage_service/ServiceConfig;-><init>()V

    .line 21
    .line 22
    .line 23
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mAppSearchConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 24
    .line 25
    check-cast v2, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 26
    .line 27
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 28
    .line 29
    .line 30
    const-string v3, "isolated_storage_memory_bytes"

    .line 31
    .line 32
    const-wide/32 v4, 0x4f00000

    .line 33
    .line 34
    .line 35
    const-string v6, "appsearch"

    .line 36
    .line 37
    invoke-static {v6, v3, v4, v5}, Landroid/provider/DeviceConfig;->getLong(Ljava/lang/String;Ljava/lang/String;J)J

    .line 38
    .line 39
    .line 40
    move-result-wide v3

    .line 41
    iput-wide v3, v0, Lcom/android/server/appsearch/isolated_storage_service/ServiceConfig;->pVmMemoryBytes:J

    .line 42
    .line 43
    invoke-virtual {v2}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getCachedSamplingIntervalDefault()I

    .line 44
    .line 45
    .line 46
    move-result v3

    .line 47
    iput v3, v0, Lcom/android/server/appsearch/isolated_storage_service/ServiceConfig;->pCachedSamplingInterval:I

    .line 48
    .line 49
    invoke-virtual {v2}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getCachedMinTimeIntervalBetweenSamplesMillis()J

    .line 50
    .line 51
    .line 52
    move-result-wide v2

    .line 53
    iput-wide v2, v0, Lcom/android/server/appsearch/isolated_storage_service/ServiceConfig;->pCachedMinTimeIntervalBetweenSamplesMillis:J

    .line 54
    .line 55
    const/4 v2, 0x0

    .line 56
    move v3, v2

    .line 57
    :goto_38
    const/16 v4, 0xe

    .line 58
    .line 59
    if-ge v3, p2, :cond_fa

    .line 60
    .line 61
    :try_start_3c
    const-string v5, "ro.enable.nonprotected_appsearch_vm"

    .line 62
    .line 63
    invoke-static {v5, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    .line 64
    .line 65
    .line 66
    invoke-static {}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->isValidShutdown()Z

    .line 67
    .line 68
    .line 69
    move-result v5

    .line 70
    if-eqz v5, :cond_50

    .line 71
    .line 72
    const-string p1, "System initiated valid shutdown request. Abort attempting to reconnect."

    .line 73
    .line 74
    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 75
    .line 76
    .line 77
    goto :goto_8b

    .line 78
    :catch_4d
    move-exception p0

    .line 79
    goto/16 :goto_ca

    .line 80
    .line 81
    :cond_50
    const-string v5, "ro.hw_timeout_multiplier"

    .line 82
    .line 83
    const/4 v6, 0x1

    .line 84
    invoke-static {v5, v6}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    .line 85
    .line 86
    .line 87
    move-result v5

    .line 88
    mul-int/lit8 v7, v5, 0x3d

    .line 89
    .line 90
    mul-int/2addr v7, v5

    .line 91
    iget-object v5, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mIsolatedStorageService:Lcom/android/server/appsearch/isolated_storage_service/IIsolatedStorageService;

    .line 92
    .line 93
    int-to-long v7, v7

    .line 94
    check-cast v5, Lcom/android/server/appsearch/isolated_storage_service/IIsolatedStorageService$Stub$Proxy;

    .line 95
    .line 96
    invoke-virtual {v5, v0, v7, v8, p1}, Lcom/android/server/appsearch/isolated_storage_service/IIsolatedStorageService$Stub$Proxy;->startVm(Lcom/android/server/appsearch/isolated_storage_service/ServiceConfig;JZ)Lcom/android/server/appsearch/isolated_storage_service/VmStartResult;

    .line 97
    .line 98
    .line 99
    move-result-object p1

    .line 100
    iget v5, p1, Lcom/android/server/appsearch/isolated_storage_service/VmStartResult;->pStatusCode:I

    .line 101
    .line 102
    iget-wide v7, p1, Lcom/android/server/appsearch/isolated_storage_service/VmStartResult;->pTotalLatencyMillis:J

    .line 103
    .line 104
    new-instance v9, Lcom/android/server/appsearch/stats/VmStartAttemptStats;

    .line 105
    .line 106
    invoke-direct {v9}, Ljava/lang/Object;-><init>()V

    .line 107
    .line 108
    .line 109
    iput v5, v9, Lcom/android/server/appsearch/stats/VmStartAttemptStats;->mStatusCode:I

    .line 110
    .line 111
    iput-wide v7, v9, Lcom/android/server/appsearch/stats/VmStartAttemptStats;->mLatencyMillis:J

    .line 112
    .line 113
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 114
    .line 115
    .line 116
    iget-boolean v5, p4, Lcom/android/server/appsearch/stats/VmInitializationStats$Builder;->mBuilt:Z

    .line 117
    .line 118
    if-eqz v5, :cond_82

    .line 119
    .line 120
    new-instance v5, Ljava/util/ArrayList;

    .line 121
    .line 122
    iget-object v7, p4, Lcom/android/server/appsearch/stats/VmInitializationStats$Builder;->mVmStartAttemptsStats:Ljava/util/List;

    .line 123
    .line 124
    invoke-direct {v5, v7}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 125
    .line 126
    .line 127
    iput-object v5, p4, Lcom/android/server/appsearch/stats/VmInitializationStats$Builder;->mVmStartAttemptsStats:Ljava/util/List;

    .line 128
    .line 129
    iput-boolean v2, p4, Lcom/android/server/appsearch/stats/VmInitializationStats$Builder;->mBuilt:Z

    .line 130
    .line 131
    :cond_82
    iget-object v5, p4, Lcom/android/server/appsearch/stats/VmInitializationStats$Builder;->mVmStartAttemptsStats:Ljava/util/List;

    .line 132
    .line 133
    invoke-interface {v5, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 134
    .line 135
    .line 136
    iget p1, p1, Lcom/android/server/appsearch/isolated_storage_service/VmStartResult;->pStatusCode:I
    :try_end_89
    .catch Ljava/lang/Exception; {:try_start_3c .. :try_end_89} :catch_4d

    .line 137
    .line 138
    if-ne p1, v6, :cond_c0

    .line 139
    .line 140
    :goto_8b
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->connectToVmBinderLocked()Z

    .line 141
    .line 142
    .line 143
    move-result p1

    .line 144
    :goto_8f
    if-nez p1, :cond_9f

    .line 145
    .line 146
    add-int/lit8 p3, p3, -0x1

    .line 147
    .line 148
    if-lez p3, :cond_9f

    .line 149
    .line 150
    const-string p1, "Unable to connect to vm binder, retrying"

    .line 151
    .line 152
    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 153
    .line 154
    .line 155
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->connectToVmBinderLocked()Z

    .line 156
    .line 157
    .line 158
    move-result p1

    .line 159
    goto :goto_8f

    .line 160
    :cond_9f
    if-eqz p1, :cond_a7

    .line 161
    .line 162
    const-string p0, "Successfully connected to vm"

    .line 163
    .line 164
    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 165
    .line 166
    .line 167
    return-void

    .line 168
    :cond_a7
    new-instance p0, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 169
    .line 170
    new-instance p1, Ljava/lang/StringBuilder;

    .line 171
    .line 172
    const-string p2, "Unable to connect to vm binder after "

    .line 173
    .line 174
    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 175
    .line 176
    .line 177
    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 178
    .line 179
    .line 180
    const-string p2, " retries"

    .line 181
    .line 182
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 183
    .line 184
    .line 185
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 186
    .line 187
    .line 188
    move-result-object p1

    .line 189
    invoke-direct {p0, v4, p1}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;)V

    .line 190
    .line 191
    .line 192
    throw p0

    .line 193
    :cond_c0
    :try_start_c0
    const-string p1, "Unable to wait for payload ready, retrying"

    .line 194
    .line 195
    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_c5
    .catch Ljava/lang/Exception; {:try_start_c0 .. :try_end_c5} :catch_4d

    .line 196
    .line 197
    .line 198
    add-int/lit8 v3, v3, 0x1

    .line 199
    .line 200
    move p1, v2

    .line 201
    goto/16 :goto_38

    .line 202
    .line 203
    :goto_ca
    const-string p1, "Unable to wait for pVM to be ready"

    .line 204
    .line 205
    invoke-static {v1, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 206
    .line 207
    .line 208
    new-instance p0, Lcom/android/server/appsearch/stats/VmStartAttemptStats;

    .line 209
    .line 210
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 211
    .line 212
    .line 213
    const/4 p1, 0x3

    .line 214
    iput p1, p0, Lcom/android/server/appsearch/stats/VmStartAttemptStats;->mStatusCode:I

    .line 215
    .line 216
    const-wide/16 p1, 0x0

    .line 217
    .line 218
    iput-wide p1, p0, Lcom/android/server/appsearch/stats/VmStartAttemptStats;->mLatencyMillis:J

    .line 219
    .line 220
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 221
    .line 222
    .line 223
    iget-boolean p1, p4, Lcom/android/server/appsearch/stats/VmInitializationStats$Builder;->mBuilt:Z

    .line 224
    .line 225
    if-eqz p1, :cond_ed

    .line 226
    .line 227
    new-instance p1, Ljava/util/ArrayList;

    .line 228
    .line 229
    iget-object p2, p4, Lcom/android/server/appsearch/stats/VmInitializationStats$Builder;->mVmStartAttemptsStats:Ljava/util/List;

    .line 230
    .line 231
    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 232
    .line 233
    .line 234
    iput-object p1, p4, Lcom/android/server/appsearch/stats/VmInitializationStats$Builder;->mVmStartAttemptsStats:Ljava/util/List;

    .line 235
    .line 236
    iput-boolean v2, p4, Lcom/android/server/appsearch/stats/VmInitializationStats$Builder;->mBuilt:Z

    .line 237
    .line 238
    :cond_ed
    iget-object p1, p4, Lcom/android/server/appsearch/stats/VmInitializationStats$Builder;->mVmStartAttemptsStats:Ljava/util/List;

    .line 239
    .line 240
    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 241
    .line 242
    .line 243
    new-instance p0, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 244
    .line 245
    const-string p1, "Failed to start VM and load payload"

    .line 246
    .line 247
    invoke-direct {p0, v4, p1}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;)V

    .line 248
    .line 249
    .line 250
    throw p0

    .line 251
    :cond_fa
    new-instance p0, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 252
    .line 253
    const-string p1, "Unable to wait for payload ready after retries"

    .line 254
    .line 255
    invoke-direct {p0, v4, p1}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;)V

    .line 256
    .line 257
    .line 258
    throw p0
.end method

.method public final getOrCreateVmIcingInstanceAsync(Landroid/os/UserHandle;)Ljava/util/concurrent/Future;
    .registers 5

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/concurrent/CompletableFuture;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    .line 7
    .line 8
    .line 9
    iget-object v1, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mScheduledExecutorService:Ljava/util/concurrent/ScheduledExecutorService;

    .line 10
    .line 11
    new-instance v2, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$$ExternalSyntheticLambda2;

    .line 12
    .line 13
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object p0, v2, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 17
    .line 18
    iput-object p1, v2, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$$ExternalSyntheticLambda2;->f$1:Landroid/os/UserHandle;

    .line 19
    .line 20
    iput-object v0, v2, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$$ExternalSyntheticLambda2;->f$2:Ljava/util/concurrent/CompletableFuture;

    .line 21
    .line 22
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 23
    .line 24
    .line 25
    invoke-interface {v1, v2}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 26
    .line 27
    .line 28
    return-object v0
.end method

.method public final getOrCreateVmIcingInstanceLocked(Landroid/os/UserHandle;)Lcom/android/isolated_storage_service/IIcingSearchEngine;
    .registers 5

    .line 1
    const/4 v0, 0x3

    .line 2
    const/4 v1, 0x1

    .line 3
    const/4 v2, 0x0

    .line 4
    invoke-virtual {p0, v2, v0, v1, v1}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->initialize(ZIII)V

    .line 5
    .line 6
    .line 7
    iget-object v0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mUserInstancesLocked:Ljava/util/Map;

    .line 8
    .line 9
    check-cast v0, Landroid/util/ArrayMap;

    .line 10
    .line 11
    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    check-cast v0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$UserInstance;

    .line 16
    .line 17
    invoke-virtual {v0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$UserInstance;->getEngine()Lcom/android/isolated_storage_service/IIcingSearchEngine;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    if-nez v1, :cond_2f

    .line 22
    .line 23
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mVmIsolatedStorageServiceLocked:Lcom/android/isolated_storage_service/IIsolatedStorageService;

    .line 24
    .line 25
    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    .line 26
    .line 27
    .line 28
    move-result p1

    .line 29
    check-cast p0, Lcom/android/isolated_storage_service/IIsolatedStorageService$Stub$Proxy;

    .line 30
    .line 31
    invoke-virtual {p0, p1}, Lcom/android/isolated_storage_service/IIsolatedStorageService$Stub$Proxy;->getOrCreateIcingConnection(I)Lcom/android/isolated_storage_service/IIcingSearchEngine;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    iget-object p1, v0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$UserInstance;->mLock:Ljava/lang/Object;

    .line 36
    .line 37
    monitor-enter p1

    .line 38
    :try_start_25
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    iput-object p0, v0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$UserInstance;->mEngineLocked:Lcom/android/isolated_storage_service/IIcingSearchEngine;

    .line 42
    .line 43
    monitor-exit p1

    .line 44
    goto :goto_2f

    .line 45
    :catchall_2c
    move-exception p0

    .line 46
    monitor-exit p1
    :try_end_2e
    .catchall {:try_start_25 .. :try_end_2e} :catchall_2c

    .line 47
    throw p0

    .line 48
    :cond_2f
    :goto_2f
    invoke-virtual {v0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$UserInstance;->reinitializeIfNeeded()V

    .line 49
    .line 50
    .line 51
    invoke-virtual {v0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$UserInstance;->getEngine()Lcom/android/isolated_storage_service/IIcingSearchEngine;

    .line 52
    .line 53
    .line 54
    move-result-object p0

    .line 55
    return-object p0
.end method

.method public final getVmConnectionLocked()Landroid/os/ParcelFileDescriptor;
    .registers 5

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mIsolatedStorageService:Lcom/android/server/appsearch/isolated_storage_service/IIsolatedStorageService;

    .line 2
    .line 3
    check-cast p0, Lcom/android/server/appsearch/isolated_storage_service/IIsolatedStorageService$Stub$Proxy;

    .line 4
    .line 5
    iget-object v0, p0, Lcom/android/server/appsearch/isolated_storage_service/IIsolatedStorageService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    .line 6
    .line 7
    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    :try_start_e
    const-string v2, "com.android.server.appsearch.isolated_storage_service.IIsolatedStorageService"

    .line 16
    .line 17
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IIsolatedStorageService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    .line 21
    .line 22
    const/4 v2, 0x3

    .line 23
    const/4 v3, 0x0

    .line 24
    invoke-interface {p0, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 25
    .line 26
    .line 27
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 28
    .line 29
    .line 30
    sget-object p0, Landroid/os/ParcelFileDescriptor;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 31
    .line 32
    invoke-virtual {v1, p0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-result-object p0

    .line 36
    check-cast p0, Landroid/os/ParcelFileDescriptor;
    :try_end_25
    .catchall {:try_start_e .. :try_end_25} :catchall_54

    .line 37
    .line 38
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 39
    .line 40
    .line 41
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 42
    .line 43
    .line 44
    if-eqz p0, :cond_4c

    .line 45
    .line 46
    invoke-virtual {p0}, Landroid/os/ParcelFileDescriptor;->getFd()I

    .line 47
    .line 48
    .line 49
    move-result v0

    .line 50
    if-ltz v0, :cond_34

    .line 51
    .line 52
    return-object p0

    .line 53
    :cond_34
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 54
    .line 55
    invoke-virtual {p0}, Landroid/os/ParcelFileDescriptor;->getFd()I

    .line 56
    .line 57
    .line 58
    move-result p0

    .line 59
    new-instance v1, Ljava/lang/StringBuilder;

    .line 60
    .line 61
    const-string v2, "PFD VM connection is an invalid FD: "

    .line 62
    .line 63
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 64
    .line 65
    .line 66
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 67
    .line 68
    .line 69
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 70
    .line 71
    .line 72
    move-result-object p0

    .line 73
    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 74
    .line 75
    .line 76
    throw v0

    .line 77
    :cond_4c
    new-instance p0, Ljava/lang/NullPointerException;

    .line 78
    .line 79
    const-string v0, "Null PFD VM connection"

    .line 80
    .line 81
    invoke-direct {p0, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    .line 82
    .line 83
    .line 84
    throw p0

    .line 85
    :catchall_54
    move-exception p0

    .line 86
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 87
    .line 88
    .line 89
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 90
    .line 91
    .line 92
    throw p0
.end method

.method public final getVmIsolatedStorageServiceAsync()Ljava/util/concurrent/Future;
    .registers 5

    .line 1
    new-instance v0, Ljava/util/concurrent/CompletableFuture;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mScheduledExecutorService:Ljava/util/concurrent/ScheduledExecutorService;

    .line 7
    .line 8
    new-instance v2, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$$ExternalSyntheticLambda3;

    .line 9
    .line 10
    const/4 v3, 0x0

    .line 11
    invoke-direct {v2, v3}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$$ExternalSyntheticLambda3;-><init>(I)V

    .line 12
    .line 13
    .line 14
    iput-object p0, v2, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$$ExternalSyntheticLambda3;->f$0:Ljava/lang/Object;

    .line 15
    .line 16
    iput-object v0, v2, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$$ExternalSyntheticLambda3;->f$1:Ljava/lang/Object;

    .line 17
    .line 18
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 19
    .line 20
    .line 21
    invoke-interface {v1, v2}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 22
    .line 23
    .line 24
    return-object v0
.end method

.method public final initialize(ZIII)V
    .registers 8

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    iget-object v1, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mIsolatedStorageService:Lcom/android/server/appsearch/isolated_storage_service/IIsolatedStorageService;

    .line 5
    .line 6
    if-nez v1, :cond_d

    .line 7
    .line 8
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->bindIsolatedStorageServiceLocked()V

    .line 9
    .line 10
    .line 11
    goto :goto_d

    .line 12
    :catchall_b
    move-exception p0

    .line 13
    goto :goto_60

    .line 14
    :cond_d
    :goto_d
    iget-object v1, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mVmIsolatedStorageServiceLocked:Lcom/android/isolated_storage_service/IIsolatedStorageService;

    .line 15
    .line 16
    if-nez v1, :cond_5e

    .line 17
    .line 18
    new-instance v1, Lcom/android/server/appsearch/stats/VmInitializationStats$Builder;

    .line 19
    .line 20
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 21
    .line 22
    .line 23
    new-instance v2, Ljava/util/ArrayList;

    .line 24
    .line 25
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 26
    .line 27
    .line 28
    iput-object v2, v1, Lcom/android/server/appsearch/stats/VmInitializationStats$Builder;->mVmStartAttemptsStats:Ljava/util/List;

    .line 29
    .line 30
    const/4 v2, 0x0

    .line 31
    iput-boolean v2, v1, Lcom/android/server/appsearch/stats/VmInitializationStats$Builder;->mBuilt:Z

    .line 32
    .line 33
    iput p4, v1, Lcom/android/server/appsearch/stats/VmInitializationStats$Builder;->mVmInitType:I

    .line 34
    .line 35
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V
    :try_end_25
    .catchall {:try_start_3 .. :try_end_25} :catchall_b

    .line 36
    .line 37
    .line 38
    const/4 v2, 0x1

    .line 39
    :try_start_26
    invoke-virtual {p0, p1, p2, p3, v1}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->connectToVmIsolatedStorageServiceLocked(ZIILcom/android/server/appsearch/stats/VmInitializationStats$Builder;)V
    :try_end_29
    .catchall {:try_start_26 .. :try_end_29} :catchall_41

    .line 40
    .line 41
    .line 42
    :try_start_29
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mLogger:Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 43
    .line 44
    if-eqz p0, :cond_5e

    .line 45
    .line 46
    iput-boolean v2, v1, Lcom/android/server/appsearch/stats/VmInitializationStats$Builder;->mBuilt:Z

    .line 47
    .line 48
    new-instance p1, Lcom/android/server/appsearch/stats/VmInitializationStats;

    .line 49
    .line 50
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 51
    .line 52
    .line 53
    iput p4, p1, Lcom/android/server/appsearch/stats/VmInitializationStats;->mVmInitType:I

    .line 54
    .line 55
    iget-object p2, v1, Lcom/android/server/appsearch/stats/VmInitializationStats$Builder;->mVmStartAttemptsStats:Ljava/util/List;

    .line 56
    .line 57
    iput-object p2, p1, Lcom/android/server/appsearch/stats/VmInitializationStats;->mVmStartAttemptsStats:Ljava/util/List;

    .line 58
    .line 59
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 60
    .line 61
    .line 62
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/stats/VmInitializationStats;)V

    .line 63
    .line 64
    .line 65
    goto :goto_5e

    .line 66
    :catchall_41
    move-exception p1

    .line 67
    iget-object p2, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mLogger:Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 68
    .line 69
    if-eqz p2, :cond_5d

    .line 70
    .line 71
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mLogger:Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 72
    .line 73
    iput-boolean v2, v1, Lcom/android/server/appsearch/stats/VmInitializationStats$Builder;->mBuilt:Z

    .line 74
    .line 75
    new-instance p2, Lcom/android/server/appsearch/stats/VmInitializationStats;

    .line 76
    .line 77
    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    .line 78
    .line 79
    .line 80
    iget p3, v1, Lcom/android/server/appsearch/stats/VmInitializationStats$Builder;->mVmInitType:I

    .line 81
    .line 82
    iput p3, p2, Lcom/android/server/appsearch/stats/VmInitializationStats;->mVmInitType:I

    .line 83
    .line 84
    iget-object p3, v1, Lcom/android/server/appsearch/stats/VmInitializationStats$Builder;->mVmStartAttemptsStats:Ljava/util/List;

    .line 85
    .line 86
    iput-object p3, p2, Lcom/android/server/appsearch/stats/VmInitializationStats;->mVmStartAttemptsStats:Ljava/util/List;

    .line 87
    .line 88
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 89
    .line 90
    .line 91
    invoke-virtual {p0, p2}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/stats/VmInitializationStats;)V

    .line 92
    .line 93
    .line 94
    :cond_5d
    throw p1

    .line 95
    :cond_5e
    :goto_5e
    monitor-exit v0

    .line 96
    return-void

    .line 97
    :goto_60
    monitor-exit v0
    :try_end_61
    .catchall {:try_start_29 .. :try_end_61} :catchall_b

    .line 98
    throw p0
.end method

.method public final onUserUnlocking(Lcom/android/server/appsearch/ServiceAppSearchConfig;Landroid/os/UserHandle;)V
    .registers 8

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    sget-object p1, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->ISOLATED_STORAGE_USER:Landroid/os/UserHandle;

    .line 8
    .line 9
    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 10
    .line 11
    .line 12
    move-result p1

    .line 13
    if-nez p1, :cond_22

    .line 14
    .line 15
    const-string p0, "IsolatedStorageServiceM"

    .line 16
    .line 17
    new-instance p1, Ljava/lang/StringBuilder;

    .line 18
    .line 19
    const-string v0, "ignoring onUserUnlocking call for disallowed user "

    .line 20
    .line 21
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 22
    .line 23
    .line 24
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 25
    .line 26
    .line 27
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object p1

    .line 31
    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 32
    .line 33
    .line 34
    return-void

    .line 35
    :cond_22
    const-string p1, "IsolatedStorageServiceM"

    .line 36
    .line 37
    const-string p2, "onUserUnlocking"

    .line 38
    .line 39
    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 40
    .line 41
    .line 42
    iget-object p1, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mVmStateSignaler:Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;

    .line 43
    .line 44
    iget-object p2, p1, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 45
    .line 46
    monitor-enter p2

    .line 47
    :try_start_2e
    iget-boolean v0, p1, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;->mEnabledLocked:Z

    .line 48
    .line 49
    const/4 v1, 0x0

    .line 50
    if-eqz v0, :cond_3e

    .line 51
    .line 52
    const-string p1, "VmStateSignaler"

    .line 53
    .line 54
    const-string v0, "already enabled"

    .line 55
    .line 56
    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 57
    .line 58
    .line 59
    monitor-exit p2

    .line 60
    goto :goto_51

    .line 61
    :catchall_3c
    move-exception p0

    .line 62
    goto :goto_93

    .line 63
    :cond_3e
    iget-object v0, p1, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;->mHandler:Landroid/os/Handler;

    .line 64
    .line 65
    new-instance v2, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler$$ExternalSyntheticLambda0;

    .line 66
    .line 67
    invoke-direct {v2, v1}, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler$$ExternalSyntheticLambda0;-><init>(I)V

    .line 68
    .line 69
    .line 70
    iput-object p1, v2, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;

    .line 71
    .line 72
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 73
    .line 74
    .line 75
    const-wide/32 v3, 0xea60

    .line 76
    .line 77
    .line 78
    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 79
    .line 80
    .line 81
    monitor-exit p2
    :try_end_51
    .catchall {:try_start_2e .. :try_end_51} :catchall_3c

    .line 82
    :goto_51
    iget-object p1, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mVmUnlocker:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$VmDataUnlocker;

    .line 83
    .line 84
    iget-object p2, p1, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$VmDataUnlocker;->this$0:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 85
    .line 86
    iget-object v0, p2, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 87
    .line 88
    monitor-enter v0

    .line 89
    const/4 p2, 0x1

    .line 90
    :try_start_59
    iput-boolean p2, p1, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$VmDataUnlocker;->mIsUserUnlocked:Z
    :try_end_5b
    .catchall {:try_start_59 .. :try_end_5b} :catchall_5f

    .line 91
    .line 92
    :try_start_5b
    invoke-virtual {p1}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$VmDataUnlocker;->tryVmDataUnlock()V
    :try_end_5e
    .catch Ljava/lang/Exception; {:try_start_5b .. :try_end_5e} :catch_61
    .catchall {:try_start_5b .. :try_end_5e} :catchall_5f

    .line 93
    .line 94
    .line 95
    goto :goto_69

    .line 96
    :catchall_5f
    move-exception p0

    .line 97
    goto :goto_91

    .line 98
    :catch_61
    move-exception p1

    .line 99
    :try_start_62
    const-string p2, "IsolatedStorageServiceM"

    .line 100
    .line 101
    const-string v2, "tryVmDataUnlock failed"

    .line 102
    .line 103
    invoke-static {p2, v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 104
    .line 105
    .line 106
    :goto_69
    monitor-exit v0
    :try_end_6a
    .catchall {:try_start_62 .. :try_end_6a} :catchall_5f

    .line 107
    iget-object p1, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 108
    .line 109
    monitor-enter p1

    .line 110
    :try_start_6d
    iget-object p2, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mIsolatedStorageService:Lcom/android/server/appsearch/isolated_storage_service/IIsolatedStorageService;

    .line 111
    .line 112
    if-eqz p2, :cond_8d

    .line 113
    .line 114
    const-string p2, "appsearch"

    .line 115
    .line 116
    const-string v0, "isolated_storage_delete_ce_vms"

    .line 117
    .line 118
    invoke-static {p2, v0, v1}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 119
    .line 120
    .line 121
    move-result p2
    :try_end_79
    .catchall {:try_start_6d .. :try_end_79} :catchall_83

    .line 122
    if-eqz p2, :cond_8d

    .line 123
    .line 124
    :try_start_7b
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mIsolatedStorageService:Lcom/android/server/appsearch/isolated_storage_service/IIsolatedStorageService;

    .line 125
    .line 126
    check-cast p0, Lcom/android/server/appsearch/isolated_storage_service/IIsolatedStorageService$Stub$Proxy;

    .line 127
    .line 128
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IIsolatedStorageService$Stub$Proxy;->cleanUpOldVms()V
    :try_end_82
    .catch Landroid/os/RemoteException; {:try_start_7b .. :try_end_82} :catch_85
    .catchall {:try_start_7b .. :try_end_82} :catchall_83

    .line 129
    .line 130
    .line 131
    goto :goto_8d

    .line 132
    :catchall_83
    move-exception p0

    .line 133
    goto :goto_8f

    .line 134
    :catch_85
    move-exception p0

    .line 135
    :try_start_86
    const-string p2, "IsolatedStorageServiceM"

    .line 136
    .line 137
    const-string v0, "Unable to clean up old VMs"

    .line 138
    .line 139
    invoke-static {p2, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 140
    .line 141
    .line 142
    :cond_8d
    :goto_8d
    monitor-exit p1

    .line 143
    return-void

    .line 144
    :goto_8f
    monitor-exit p1
    :try_end_90
    .catchall {:try_start_86 .. :try_end_90} :catchall_83

    .line 145
    throw p0

    .line 146
    :goto_91
    :try_start_91
    monitor-exit v0
    :try_end_92
    .catchall {:try_start_91 .. :try_end_92} :catchall_5f

    .line 147
    throw p0

    .line 148
    :goto_93
    :try_start_93
    monitor-exit p2
    :try_end_94
    .catchall {:try_start_93 .. :try_end_94} :catchall_3c

    .line 149
    throw p0
.end method

.method public final reinitializeWithRetryLocked()Z
    .registers 8

    .line 1
    const-string v0, "IsolatedStorageServiceM"

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    move v2, v1

    .line 5
    :goto_4
    const/16 v3, 0x9

    .line 6
    .line 7
    if-ge v2, v3, :cond_37

    .line 8
    .line 9
    const/4 v3, 0x3

    .line 10
    const/4 v4, 0x1

    .line 11
    const/4 v5, 0x2

    .line 12
    :try_start_b
    invoke-virtual {p0, v1, v4, v3, v5}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->initialize(ZIII)V

    .line 13
    .line 14
    .line 15
    const-string v3, "succeeded to re-initialize without forcing vm restart"

    .line 16
    .line 17
    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_13} :catch_14

    .line 18
    .line 19
    .line 20
    goto :goto_1d

    .line 21
    :catch_14
    move-exception v3

    .line 22
    :try_start_15
    const-string v6, "failed to re-initialize after without forcing vm restart"

    .line 23
    .line 24
    invoke-static {v0, v6, v3}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 25
    .line 26
    .line 27
    invoke-virtual {p0, v4, v4, v4, v5}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->initialize(ZIII)V
    :try_end_1d
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_15 .. :try_end_1d} :catch_1e

    .line 28
    .line 29
    .line 30
    :goto_1d
    return v4

    .line 31
    :catch_1e
    new-instance v3, Ljava/lang/StringBuilder;

    .line 32
    .line 33
    const-string v4, "failed to re-initialize after "

    .line 34
    .line 35
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 36
    .line 37
    .line 38
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 39
    .line 40
    .line 41
    const-string v4, " retries"

    .line 42
    .line 43
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 44
    .line 45
    .line 46
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object v3

    .line 50
    invoke-static {v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 51
    .line 52
    .line 53
    add-int/lit8 v2, v2, 0x1

    .line 54
    .line 55
    goto :goto_4

    .line 56
    :cond_37
    return v1
.end method

.method public final removeUserInstance(Landroid/os/UserHandle;)V
    .registers 6

    .line 1
    const-string v0, "Unable to remove Isolated Icing connection for user: "

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 4
    .line 5
    monitor-enter v1

    .line 6
    :try_start_5
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mUserInstancesLocked:Ljava/util/Map;

    .line 7
    .line 8
    check-cast v2, Landroid/util/ArrayMap;

    .line 9
    .line 10
    invoke-virtual {v2, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object v2

    .line 14
    check-cast v2, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$UserInstance;

    .line 15
    .line 16
    if-eqz v2, :cond_37

    .line 17
    .line 18
    invoke-virtual {v2}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$UserInstance;->getEngine()Lcom/android/isolated_storage_service/IIcingSearchEngine;

    .line 19
    .line 20
    .line 21
    move-result-object v2
    :try_end_15
    .catchall {:try_start_5 .. :try_end_15} :catchall_23

    .line 22
    if-eqz v2, :cond_37

    .line 23
    .line 24
    :try_start_17
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mVmIsolatedStorageServiceLocked:Lcom/android/isolated_storage_service/IIsolatedStorageService;

    .line 25
    .line 26
    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    .line 27
    .line 28
    .line 29
    move-result v2

    .line 30
    check-cast p0, Lcom/android/isolated_storage_service/IIsolatedStorageService$Stub$Proxy;

    .line 31
    .line 32
    invoke-virtual {p0, v2}, Lcom/android/isolated_storage_service/IIsolatedStorageService$Stub$Proxy;->removeIcingConnection(I)V
    :try_end_22
    .catch Landroid/os/RemoteException; {:try_start_17 .. :try_end_22} :catch_25
    .catchall {:try_start_17 .. :try_end_22} :catchall_23

    .line 33
    .line 34
    .line 35
    goto :goto_37

    .line 36
    :catchall_23
    move-exception p0

    .line 37
    goto :goto_39

    .line 38
    :catch_25
    move-exception p0

    .line 39
    :try_start_26
    const-string v2, "IsolatedStorageServiceM"

    .line 40
    .line 41
    new-instance v3, Ljava/lang/StringBuilder;

    .line 42
    .line 43
    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 44
    .line 45
    .line 46
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 47
    .line 48
    .line 49
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object p1

    .line 53
    invoke-static {v2, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 54
    .line 55
    .line 56
    :cond_37
    :goto_37
    monitor-exit v1

    .line 57
    return-void

    .line 58
    :goto_39
    monitor-exit v1
    :try_end_3a
    .catchall {:try_start_26 .. :try_end_3a} :catchall_23

    .line 59
    throw p0
.end method

.method public setIsolatedStorageServiceForTest(Lcom/android/server/appsearch/isolated_storage_service/IIsolatedStorageService;)V
    .registers 2

    .line 1
    iput-object p1, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mIsolatedStorageService:Lcom/android/server/appsearch/isolated_storage_service/IIsolatedStorageService;

    .line 2
    .line 3
    return-void
.end method

.method public setVmIsolatedStorageServiceForTest(Lcom/android/isolated_storage_service/IIsolatedStorageService;)V
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 4
    .line 5
    .line 6
    :try_start_5
    iput-object p1, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mVmIsolatedStorageServiceLocked:Lcom/android/isolated_storage_service/IIsolatedStorageService;
    :try_end_7
    .catchall {:try_start_5 .. :try_end_7} :catchall_d

    .line 7
    .line 8
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 9
    .line 10
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 11
    .line 12
    .line 13
    return-void

    .line 14
    :catchall_d
    move-exception p1

    .line 15
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 16
    .line 17
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 18
    .line 19
    .line 20
    throw p1
.end method

.method public final signalActivityEnds()V
    .registers 5

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mVmStateSignaler:Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;

    .line 2
    .line 3
    const-string v0, "mNumActivitiesLocked ="

    .line 4
    .line 5
    iget-object v1, p0, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 6
    .line 7
    monitor-enter v1

    .line 8
    :try_start_7
    iget v2, p0, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;->mNumActivitiesLocked:I

    .line 9
    .line 10
    add-int/lit8 v2, v2, -0x1

    .line 11
    .line 12
    iput v2, p0, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;->mNumActivitiesLocked:I

    .line 13
    .line 14
    if-gez v2, :cond_25

    .line 15
    .line 16
    const-string v2, "VmStateSignaler"

    .line 17
    .line 18
    new-instance v3, Ljava/lang/StringBuilder;

    .line 19
    .line 20
    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    iget v0, p0, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;->mNumActivitiesLocked:I

    .line 24
    .line 25
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 26
    .line 27
    .line 28
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    invoke-static {v2, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 33
    .line 34
    .line 35
    goto :goto_25

    .line 36
    :catchall_23
    move-exception p0

    .line 37
    goto :goto_38

    .line 38
    :cond_25
    :goto_25
    iget-boolean v0, p0, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;->mEnabledLocked:Z

    .line 39
    .line 40
    if-eqz v0, :cond_36

    .line 41
    .line 42
    iget v0, p0, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;->mNumActivitiesLocked:I

    .line 43
    .line 44
    if-nez v0, :cond_36

    .line 45
    .line 46
    iget-object v0, p0, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;->mHandler:Landroid/os/Handler;

    .line 47
    .line 48
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;->mVmStateIdleSetter:Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler$$ExternalSyntheticLambda1;

    .line 49
    .line 50
    const-wide/16 v2, 0x4e20

    .line 51
    .line 52
    invoke-virtual {v0, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 53
    .line 54
    .line 55
    :cond_36
    monitor-exit v1

    .line 56
    return-void

    .line 57
    :goto_38
    monitor-exit v1
    :try_end_39
    .catchall {:try_start_7 .. :try_end_39} :catchall_23

    .line 58
    throw p0
.end method

.method public final signalActivityStarts()V
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mVmStateSignaler:Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;->signalActivityStarts()V

    .line 4
    .line 5
    .line 6
    return-void
.end method
