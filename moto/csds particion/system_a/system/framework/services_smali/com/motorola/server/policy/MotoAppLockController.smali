.class public Lcom/motorola/server/policy/MotoAppLockController;
.super Ljava/lang/Object;
.source "MotoAppLockController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/motorola/server/policy/MotoAppLockController$RunOnHandlerThread;
    }
.end annotation


# static fields
.field private static final APPLOCK_APPBLOCKER_ACTIIVTY:Ljava/lang/String; = ".applocker.activity.AppBlockerActivity"

.field private static final APPLOCK_APPPROTECT_ACTIIVTY:Ljava/lang/String; = ".applocker.activity.AppProtectActivity"

.field public static final DEBUG:Z

.field private static final EVENT_LOCKED_APPS_CHANGE:Ljava/lang/String; = "event_locked_apps_change"

.field private static final EVENT_UNLOCK_STATE_CHANGE:Ljava/lang/String; = "event_unlock_state_change"

.field private static final KEY_INTENT_TO_APPKEYGUARD:Ljava/lang/String; = "applock.original_intent"

.field private static final KEY_MOTO_APP_LOCK_MANAGER:Ljava/lang/String; = "moto_app_lock_manager"

.field private static final KEY_TASK_AFFINITY_TO_APPKEYGUARD:Ljava/lang/String; = "applock.original_task_affinity"

.field public static final TAG:Ljava/lang/String; = "MotoAppLockController"

.field private static sInstance:Lcom/motorola/server/policy/MotoAppLockController;

.field private static final sLock:Ljava/lang/Object;


# instance fields
.field private mAppLockBlockerActivity:Ljava/lang/String;

.field private final mAppLockObservers:Landroid/os/RemoteCallbackList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/RemoteCallbackList<",
            "Landroid/os/IRemoteCallback;",
            ">;"
        }
    .end annotation
.end field

.field private mAppLockPackage:Ljava/lang/String;

.field private mAppLockProtectActivity:Ljava/lang/String;

.field private mAppSettingsInternal:Lcom/motorola/server/pm/AppSettingsInternal;

.field private mContext:Landroid/content/Context;

.field private mHandler:Landroid/os/Handler;

.field private mKeyguardShowing:Z

.field private mLockPatternUtils:Lcom/android/internal/widget/LockPatternUtils;

.field private mLockedApps:Landroid/util/ArrayMap;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "sLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private mMonitorUserList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private mService:Lcom/android/server/wm/ActivityTaskManagerService;

.field private volatile mSupportAppLock:Z

.field private mUnlockUsers:Landroid/util/ArrayMap;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "sLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/Integer;",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;>;"
        }
    .end annotation
.end field

.field private mUserManagerInternal:Lcom/android/server/pm/UserManagerInternal;


# direct methods
.method public static synthetic $r8$lambda$2sOGbMmsw5i_YcGi5dylqVn118Q(Lcom/motorola/server/policy/MotoAppLockController;ILjava/util/List;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/policy/MotoAppLockController;->lambda$onUserSwitch$0(ILjava/util/List;)V

    return-void
.end method

.method public static synthetic $r8$lambda$G5_t897n-nljZuamZUdVMaxKdaw(Lcom/motorola/server/policy/MotoAppLockController;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/policy/MotoAppLockController;->lambda$lockAppLock$6(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$GnXIdVfAvRQa7qUF5_TlIvXlp9I(Lcom/motorola/server/policy/MotoAppLockController;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/policy/MotoAppLockController;->lambda$onFinishedGoingToSleep$1()V

    return-void
.end method

.method public static synthetic $r8$lambda$L9gFcrPYmjxtbCsmi2yEnssLCLk(Lcom/motorola/server/policy/MotoAppLockController;Landroid/os/IRemoteCallback;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/policy/MotoAppLockController;->lambda$unregisterAppLockStateChange$4(Landroid/os/IRemoteCallback;)V

    return-void
.end method

.method public static synthetic $r8$lambda$QW4xMNbOgNmq_P_qMXibYklCPT4(Lcom/motorola/server/policy/MotoAppLockController;Landroid/os/IRemoteCallback;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/policy/MotoAppLockController;->lambda$registerAppLockStateChange$3(Landroid/os/IRemoteCallback;)V

    return-void
.end method

.method public static synthetic $r8$lambda$TQIsl5F8ePtdl-oxLvHIy_4entE(Lcom/motorola/server/policy/MotoAppLockController;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/policy/MotoAppLockController;->lambda$unlockAppLock$5(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$WGNw2ujXERIblkR9_OOlzBkvP94(Lcom/motorola/server/policy/MotoAppLockController;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/policy/MotoAppLockController;->lambda$removeLockedApps$9(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$_JQVLYZ8veQgL88XnH2y3E43Mh8(Lcom/motorola/server/policy/MotoAppLockController;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/policy/MotoAppLockController;->lambda$addLockedApps$8(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$rU-TMPAfxX9pjKHemcpXY1bfRps(Lcom/motorola/server/policy/MotoAppLockController;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/policy/MotoAppLockController;->lambda$onKeyguardShowingChanged$2(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$ybfyta-IBhuOv9yN2hmTRZqiz1A(Lcom/motorola/server/policy/MotoAppLockController;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/policy/MotoAppLockController;->lambda$lockAppLock$7(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$zJmlsmCzlFmU5j2urxDk4fV8_sE(ILjava/lang/String;II)V
    .registers 4

    .line 0
    invoke-static {p0, p1, p2, p3}, Lcom/motorola/server/policy/MotoAppLockController;->lambda$startAppLockProtectIfNeeded$10(ILjava/lang/String;II)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmMonitorUserList(Lcom/motorola/server/policy/MotoAppLockController;)Ljava/util/List;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/policy/MotoAppLockController;->mMonitorUserList:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mstartAppLockProtect(Lcom/motorola/server/policy/MotoAppLockController;IIILjava/lang/String;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/motorola/server/policy/MotoAppLockController;->startAppLockProtect(IIILjava/lang/String;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 49
    sget-boolean v0, Landroid/os/Build;->IS_DEBUGGABLE:Z

    sput-boolean v0, Lcom/motorola/server/policy/MotoAppLockController;->DEBUG:Z

    .line 65
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/motorola/server/policy/MotoAppLockController;->sLock:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;Lcom/android/server/wm/ActivityTaskManagerService;)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "service"    # Lcom/android/server/wm/ActivityTaskManagerService;

    .line 106
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 73
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/motorola/server/policy/MotoAppLockController;->mContext:Landroid/content/Context;

    .line 78
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/policy/MotoAppLockController;->mUnlockUsers:Landroid/util/ArrayMap;

    .line 80
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/policy/MotoAppLockController;->mLockedApps:Landroid/util/ArrayMap;

    .line 86
    new-instance v0, Landroid/os/RemoteCallbackList;

    invoke-direct {v0}, Landroid/os/RemoteCallbackList;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/policy/MotoAppLockController;->mAppLockObservers:Landroid/os/RemoteCallbackList;

    .line 93
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/policy/MotoAppLockController;->mMonitorUserList:Ljava/util/List;

    .line 107
    iput-object p1, p0, Lcom/motorola/server/policy/MotoAppLockController;->mContext:Landroid/content/Context;

    .line 108
    iput-object p2, p0, Lcom/motorola/server/policy/MotoAppLockController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    .line 111
    iget-object v0, p0, Lcom/motorola/server/policy/MotoAppLockController;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x10401f0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/motorola/server/policy/MotoAppLockController;->mAppLockPackage:Ljava/lang/String;

    .line 112
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/motorola/server/policy/MotoAppLockController;->mAppLockPackage:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".applocker.activity.AppBlockerActivity"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/motorola/server/policy/MotoAppLockController;->mAppLockBlockerActivity:Ljava/lang/String;

    .line 113
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/motorola/server/policy/MotoAppLockController;->mAppLockPackage:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".applocker.activity.AppProtectActivity"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/motorola/server/policy/MotoAppLockController;->mAppLockProtectActivity:Ljava/lang/String;

    .line 116
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "AppLockManager"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 117
    .local v0, "thread":Landroid/os/HandlerThread;
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 118
    new-instance v1, Lcom/motorola/server/policy/MotoAppLockController$1;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Lcom/motorola/server/policy/MotoAppLockController$1;-><init>(Lcom/motorola/server/policy/MotoAppLockController;Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/motorola/server/policy/MotoAppLockController;->mHandler:Landroid/os/Handler;

    .line 133
    new-instance v1, Lcom/android/internal/widget/LockPatternUtils;

    iget-object v2, p0, Lcom/motorola/server/policy/MotoAppLockController;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/android/internal/widget/LockPatternUtils;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/motorola/server/policy/MotoAppLockController;->mLockPatternUtils:Lcom/android/internal/widget/LockPatternUtils;

    .line 135
    iget-object v1, p0, Lcom/motorola/server/policy/MotoAppLockController;->mAppSettingsInternal:Lcom/motorola/server/pm/AppSettingsInternal;

    if-nez v1, :cond_8b

    .line 136
    const-class v1, Lcom/motorola/server/pm/AppSettingsInternal;

    invoke-static {v1}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/motorola/server/pm/AppSettingsInternal;

    iput-object v1, p0, Lcom/motorola/server/policy/MotoAppLockController;->mAppSettingsInternal:Lcom/motorola/server/pm/AppSettingsInternal;

    .line 139
    :cond_8b
    iget-object v1, p0, Lcom/motorola/server/policy/MotoAppLockController;->mUserManagerInternal:Lcom/android/server/pm/UserManagerInternal;

    if-nez v1, :cond_99

    .line 140
    const-class v1, Lcom/android/server/pm/UserManagerInternal;

    invoke-static {v1}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/pm/UserManagerInternal;

    iput-object v1, p0, Lcom/motorola/server/policy/MotoAppLockController;->mUserManagerInternal:Lcom/android/server/pm/UserManagerInternal;

    .line 142
    :cond_99
    iget-object v1, p0, Lcom/motorola/server/policy/MotoAppLockController;->mUserManagerInternal:Lcom/android/server/pm/UserManagerInternal;

    new-instance v2, Lcom/motorola/server/policy/MotoAppLockController$2;

    invoke-direct {v2, p0}, Lcom/motorola/server/policy/MotoAppLockController$2;-><init>(Lcom/motorola/server/policy/MotoAppLockController;)V

    invoke-virtual {v1, v2}, Lcom/android/server/pm/UserManagerInternal;->addUserLifecycleListener(Lcom/android/server/pm/UserManagerInternal$UserLifecycleListener;)V

    .line 165
    iget-object v1, p0, Lcom/motorola/server/policy/MotoAppLockController;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x1110037

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v1

    nop

    if-nez v1, :cond_c3

    sget-boolean v1, Landroid/os/Build;->IS_DEBUGGABLE:Z

    const/4 v2, 0x0

    nop

    if-eqz v1, :cond_c2

    .line 166
    const-string v1, "persist.debug.app_lock"

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_c2

    goto :goto_c3

    :cond_c2
    goto :goto_c4

    :cond_c3
    :goto_c3
    const/4 v2, 0x1

    :goto_c4
    iput-boolean v2, p0, Lcom/motorola/server/policy/MotoAppLockController;->mSupportAppLock:Z

    .line 168
    sget-boolean v1, Lcom/motorola/server/policy/MotoAppLockController;->DEBUG:Z

    if-eqz v1, :cond_e2

    .line 169
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "applock-control mSupportAppLock="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/motorola/server/policy/MotoAppLockController;->mSupportAppLock:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MotoAppLockController"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 171
    :cond_e2
    return-void
.end method

.method private addAppLockProtectLocked(Z)V
    .registers 5
    .param p1, "fromSleep"    # Z
    .annotation build Lcom/motorola/server/policy/MotoAppLockController$RunOnHandlerThread;
    .end annotation

    .line 249
    sget-object v0, Lcom/motorola/server/policy/MotoAppLockController;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 250
    :try_start_3
    iget-object v1, p0, Lcom/motorola/server/policy/MotoAppLockController;->mMonitorUserList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 251
    .local v2, "userId":I
    invoke-direct {p0, v2}, Lcom/motorola/server/policy/MotoAppLockController;->lockAppLockInternalForUser(I)V

    .line 252
    .end local v2    # "userId":I
    goto :goto_9

    .line 253
    :catchall_1d
    move-exception v1

    goto :goto_42

    :cond_1f
    monitor-exit v0
    :try_end_20
    .catchall {:try_start_3 .. :try_end_20} :catchall_1d

    .line 254
    iget-object v0, p0, Lcom/motorola/server/policy/MotoAppLockController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityTaskManagerService;->notifyAddAppLockProtect()V

    .line 255
    iget-object v0, p0, Lcom/motorola/server/policy/MotoAppLockController;->mMonitorUserList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_41

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 256
    .local v1, "userId":I
    const-string v2, "event_unlock_state_change"

    invoke-direct {p0, v2, v1}, Lcom/motorola/server/policy/MotoAppLockController;->dispatchBroadcast(Ljava/lang/String;I)V

    .line 257
    .end local v1    # "userId":I
    goto :goto_2b

    .line 258
    :cond_41
    return-void

    .line 253
    :goto_42
    :try_start_42
    monitor-exit v0
    :try_end_43
    .catchall {:try_start_42 .. :try_end_43} :catchall_1d

    throw v1
.end method

.method private changeUnlockStateInternal(ILjava/lang/String;Z)V
    .registers 7
    .param p1, "userId"    # I
    .param p2, "pkgName"    # Ljava/lang/String;
    .param p3, "unlock"    # Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "sLock"
        }
    .end annotation

    .line 391
    iget-object v0, p0, Lcom/motorola/server/policy/MotoAppLockController;->mUnlockUsers:Landroid/util/ArrayMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    .line 392
    iget-object v0, p0, Lcom/motorola/server/policy/MotoAppLockController;->mUnlockUsers:Landroid/util/ArrayMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/ArrayMap;

    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, p2, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_35

    .line 394
    :cond_20
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 395
    .local v0, "map":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Ljava/lang/Boolean;>;"
    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, p2, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 396
    iget-object v1, p0, Lcom/motorola/server/policy/MotoAppLockController;->mUnlockUsers:Landroid/util/ArrayMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 398
    .end local v0    # "map":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Ljava/lang/Boolean;>;"
    :goto_35
    return-void
.end method

.method private checkCallOnHandleThread(Ljava/lang/String;)V
    .registers 5
    .param p1, "method"    # Ljava/lang/String;

    .line 607
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    iget-object v1, p0, Lcom/motorola/server/policy/MotoAppLockController;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_d

    .line 610
    return-void

    .line 608
    :cond_d
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " must be called on handle thread"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private dispatchBroadcast(Ljava/lang/String;I)V
    .registers 7
    .param p1, "event"    # Ljava/lang/String;
    .param p2, "userId"    # I
    .annotation build Lcom/motorola/server/policy/MotoAppLockController$RunOnHandlerThread;
    .end annotation

    .line 285
    iget-object v0, p0, Lcom/motorola/server/policy/MotoAppLockController;->mAppLockObservers:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 286
    .local v0, "observerCount":I
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 287
    .local v1, "bundle":Landroid/os/Bundle;
    invoke-virtual {v1, p1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 288
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_f
    if-ge v2, v0, :cond_21

    .line 290
    :try_start_11
    iget-object v3, p0, Lcom/motorola/server/policy/MotoAppLockController;->mAppLockObservers:Landroid/os/RemoteCallbackList;

    invoke-virtual {v3, v2}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v3

    check-cast v3, Landroid/os/IRemoteCallback;

    .line 291
    .local v3, "observer":Landroid/os/IRemoteCallback;
    invoke-interface {v3, v1}, Landroid/os/IRemoteCallback;->sendResult(Landroid/os/Bundle;)V
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_11 .. :try_end_1c} :catch_1d

    .line 294
    .end local v3    # "observer":Landroid/os/IRemoteCallback;
    goto :goto_1e

    .line 292
    :catch_1d
    move-exception v3

    .line 288
    :goto_1e
    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    :cond_21
    nop

    .line 296
    .end local v2    # "i":I
    iget-object v2, p0, Lcom/motorola/server/policy/MotoAppLockController;->mAppLockObservers:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 297
    return-void
.end method

.method private dispatchBroadcast(Ljava/util/List;I)V
    .registers 7
    .param p2, "userId"    # I
    .annotation build Lcom/motorola/server/policy/MotoAppLockController$RunOnHandlerThread;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I)V"
        }
    .end annotation

    .line 301
    .local p1, "events":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/motorola/server/policy/MotoAppLockController;->mAppLockObservers:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 302
    .local v0, "observerCount":I
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 303
    .local v1, "bundle":Landroid/os/Bundle;
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 304
    .local v3, "event":Ljava/lang/String;
    invoke-virtual {v1, v3, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 305
    .end local v3    # "event":Ljava/lang/String;
    goto :goto_f

    .line 306
    :cond_1f
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_20
    if-ge v2, v0, :cond_32

    .line 308
    :try_start_22
    iget-object v3, p0, Lcom/motorola/server/policy/MotoAppLockController;->mAppLockObservers:Landroid/os/RemoteCallbackList;

    invoke-virtual {v3, v2}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v3

    check-cast v3, Landroid/os/IRemoteCallback;

    .line 309
    .local v3, "observer":Landroid/os/IRemoteCallback;
    invoke-interface {v3, v1}, Landroid/os/IRemoteCallback;->sendResult(Landroid/os/Bundle;)V
    :try_end_2d
    .catch Landroid/os/RemoteException; {:try_start_22 .. :try_end_2d} :catch_2e

    .line 312
    .end local v3    # "observer":Landroid/os/IRemoteCallback;
    goto :goto_2f

    .line 310
    :catch_2e
    move-exception v3

    .line 306
    :goto_2f
    add-int/lit8 v2, v2, 0x1

    goto :goto_20

    :cond_32
    nop

    .line 314
    .end local v2    # "i":I
    iget-object v2, p0, Lcom/motorola/server/policy/MotoAppLockController;->mAppLockObservers:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 315
    return-void
.end method

.method private entities2PkgList(Ljava/util/List;)Ljava/util/List;
    .registers 6
    .param p1    # Ljava/util/List;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/motorola/server/pm/AppSettingsInternal$Entity;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 485
    .local p1, "entities":Ljava/util/List;, "Ljava/util/List<Lcom/motorola/server/pm/AppSettingsInternal$Entity;>;"
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    .line 486
    .local v0, "size":I
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 487
    .local v1, "pkgList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_a
    if-ge v2, v0, :cond_1a

    .line 488
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/motorola/server/pm/AppSettingsInternal$Entity;

    iget-object v3, v3, Lcom/motorola/server/pm/AppSettingsInternal$Entity;->pkgName:Ljava/lang/String;

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 487
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_1a
    nop

    .line 490
    .end local v2    # "i":I
    return-object v1
.end method

.method public static getInstance()Lcom/motorola/server/policy/MotoAppLockController;
    .registers 1

    .line 99
    sget-object v0, Lcom/motorola/server/policy/MotoAppLockController;->sInstance:Lcom/motorola/server/policy/MotoAppLockController;

    return-object v0
.end method

.method private isLockedAppInternal(ILjava/lang/String;)Z
    .registers 5
    .param p1, "userId"    # I
    .param p2, "pkgName"    # Ljava/lang/String;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "sLock"
        }
    .end annotation

    .line 340
    iget-object v0, p0, Lcom/motorola/server/policy/MotoAppLockController;->mLockedApps:Landroid/util/ArrayMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e

    .line 341
    const/4 v0, 0x0

    return v0

    .line 344
    :cond_e
    iget-object v0, p0, Lcom/motorola/server/policy/MotoAppLockController;->mLockedApps:Landroid/util/ArrayMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private isUnlockInternal(ILjava/lang/String;)Z
    .registers 6
    .param p1, "userId"    # I
    .param p2, "pkgName"    # Ljava/lang/String;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "sLock"
        }
    .end annotation

    .line 379
    iget-object v0, p0, Lcom/motorola/server/policy/MotoAppLockController;->mUnlockUsers:Landroid/util/ArrayMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_e

    .line 380
    return v1

    .line 383
    :cond_e
    iget-object v0, p0, Lcom/motorola/server/policy/MotoAppLockController;->mUnlockUsers:Landroid/util/ArrayMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/ArrayMap;

    invoke-virtual {v0, p2}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_21

    .line 384
    return v1

    .line 386
    :cond_21
    iget-object v0, p0, Lcom/motorola/server/policy/MotoAppLockController;->mUnlockUsers:Landroid/util/ArrayMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/ArrayMap;

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, p2, v1}, Landroid/util/ArrayMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method private synthetic lambda$addLockedApps$8(I)V
    .registers 3
    .param p1, "userId"    # I

    .line 463
    const-string v0, "event_locked_apps_change"

    invoke-direct {p0, v0, p1}, Lcom/motorola/server/policy/MotoAppLockController;->dispatchBroadcast(Ljava/lang/String;I)V

    return-void
.end method

.method private synthetic lambda$lockAppLock$6(I)V
    .registers 3
    .param p1, "userId"    # I

    .line 417
    const-string v0, "event_unlock_state_change"

    invoke-direct {p0, v0, p1}, Lcom/motorola/server/policy/MotoAppLockController;->dispatchBroadcast(Ljava/lang/String;I)V

    return-void
.end method

.method private synthetic lambda$lockAppLock$7(I)V
    .registers 3
    .param p1, "userId"    # I

    .line 427
    const-string v0, "event_unlock_state_change"

    invoke-direct {p0, v0, p1}, Lcom/motorola/server/policy/MotoAppLockController;->dispatchBroadcast(Ljava/lang/String;I)V

    return-void
.end method

.method private synthetic lambda$onFinishedGoingToSleep$1()V
    .registers 3

    .line 223
    sget-boolean v0, Lcom/motorola/server/policy/MotoAppLockController;->DEBUG:Z

    if-eqz v0, :cond_b

    .line 224
    const-string v0, "MotoAppLockController"

    const-string v1, "onFinishedGoingToSleep"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 226
    :cond_b
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/motorola/server/policy/MotoAppLockController;->addAppLockProtectLocked(Z)V

    .line 227
    return-void
.end method

.method private synthetic lambda$onKeyguardShowingChanged$2(Z)V
    .registers 4
    .param p1, "isKeyguardShowing"    # Z

    .line 235
    iget-boolean v0, p0, Lcom/motorola/server/policy/MotoAppLockController;->mKeyguardShowing:Z

    if-eq v0, p1, :cond_19

    .line 236
    iput-boolean p1, p0, Lcom/motorola/server/policy/MotoAppLockController;->mKeyguardShowing:Z

    .line 237
    iget-boolean v0, p0, Lcom/motorola/server/policy/MotoAppLockController;->mKeyguardShowing:Z

    if-eqz v0, :cond_19

    .line 238
    sget-boolean v0, Lcom/motorola/server/policy/MotoAppLockController;->DEBUG:Z

    if-eqz v0, :cond_15

    .line 239
    const-string v0, "MotoAppLockController"

    const-string v1, "keyguard is showing"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 241
    :cond_15
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/motorola/server/policy/MotoAppLockController;->addAppLockProtectLocked(Z)V

    .line 244
    :cond_19
    return-void
.end method

.method private synthetic lambda$onUserSwitch$0(ILjava/util/List;)V
    .registers 7
    .param p1, "newUser"    # I
    .param p2, "profiles"    # Ljava/util/List;

    .line 195
    iget-object v0, p0, Lcom/motorola/server/policy/MotoAppLockController;->mMonitorUserList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 196
    iget-object v0, p0, Lcom/motorola/server/policy/MotoAppLockController;->mMonitorUserList:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 197
    if-eqz p2, :cond_31

    .line 198
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_14
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    nop

    if-eqz v1, :cond_31

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/UserInfo;

    .line 199
    .local v1, "profile":Landroid/content/pm/UserInfo;
    iget v2, v1, Landroid/content/pm/UserInfo;->id:I

    if-eq v2, p1, :cond_30

    .line 200
    iget-object v2, p0, Lcom/motorola/server/policy/MotoAppLockController;->mMonitorUserList:Ljava/util/List;

    iget v3, v1, Landroid/content/pm/UserInfo;->id:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 202
    .end local v1    # "profile":Landroid/content/pm/UserInfo;
    :cond_30
    goto :goto_14

    .line 204
    :cond_31
    sget-boolean v0, Lcom/motorola/server/policy/MotoAppLockController;->DEBUG:Z

    if-eqz v0, :cond_52

    .line 205
    const-string v0, "MotoAppLockController"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "get "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/server/policy/MotoAppLockController;->mMonitorUserList:Ljava/util/List;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " as monitor user list"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 207
    :cond_52
    iget-object v0, p0, Lcom/motorola/server/policy/MotoAppLockController;->mMonitorUserList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_58
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 208
    .local v1, "userId":I
    invoke-virtual {p0, v1}, Lcom/motorola/server/policy/MotoAppLockController;->getLockedApps(I)Ljava/util/List;

    move-result-object v2

    .line 209
    .local v2, "lockedApps":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    sget-object v3, Lcom/motorola/server/policy/MotoAppLockController;->sLock:Ljava/lang/Object;

    monitor-enter v3

    .line 210
    :try_start_6f
    invoke-direct {p0, v1}, Lcom/motorola/server/policy/MotoAppLockController;->lockAppLockInternalForUser(I)V

    .line 211
    invoke-direct {p0, v1, v2}, Lcom/motorola/server/policy/MotoAppLockController;->updateLocalLockedApps(ILjava/util/List;)V

    .line 212
    monitor-exit v3
    :try_end_76
    .catchall {:try_start_6f .. :try_end_76} :catchall_7c

    .line 213
    const-string v3, "event_unlock_state_change"

    invoke-direct {p0, v3, v1}, Lcom/motorola/server/policy/MotoAppLockController;->dispatchBroadcast(Ljava/lang/String;I)V

    .line 214
    .end local v1    # "userId":I
    .end local v2    # "lockedApps":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    goto :goto_58

    .line 212
    .restart local v1    # "userId":I
    .restart local v2    # "lockedApps":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :catchall_7c
    move-exception v0

    :try_start_7d
    monitor-exit v3
    :try_end_7e
    .catchall {:try_start_7d .. :try_end_7e} :catchall_7c

    throw v0

    .line 215
    .end local v1    # "userId":I
    .end local v2    # "lockedApps":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_7f
    return-void
.end method

.method private synthetic lambda$registerAppLockStateChange$3(Landroid/os/IRemoteCallback;)V
    .registers 3
    .param p1, "observer"    # Landroid/os/IRemoteCallback;

    .line 272
    iget-object v0, p0, Lcom/motorola/server/policy/MotoAppLockController;->mAppLockObservers:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    return-void
.end method

.method private synthetic lambda$removeLockedApps$9(I)V
    .registers 3
    .param p1, "userId"    # I

    .line 481
    invoke-virtual {p0}, Lcom/motorola/server/policy/MotoAppLockController;->getAppLockStateSupportedKeys()Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/motorola/server/policy/MotoAppLockController;->dispatchBroadcast(Ljava/util/List;I)V

    return-void
.end method

.method private static synthetic lambda$startAppLockProtectIfNeeded$10(ILjava/lang/String;II)V
    .registers 5
    .param p0, "userId"    # I
    .param p1, "pkgName"    # Ljava/lang/String;
    .param p2, "uid"    # I
    .param p3, "taskId"    # I

    .line 535
    invoke-static {}, Lcom/motorola/server/policy/MotoAppLockController;->getInstance()Lcom/motorola/server/policy/MotoAppLockController;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/motorola/server/policy/MotoAppLockController;->interceptApp(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 536
    invoke-static {}, Lcom/motorola/server/policy/MotoAppLockController;->getInstance()Lcom/motorola/server/policy/MotoAppLockController;

    move-result-object v0

    .line 537
    invoke-direct {v0, p0, p2, p3, p1}, Lcom/motorola/server/policy/MotoAppLockController;->startAppLockProtect(IIILjava/lang/String;)V

    .line 539
    :cond_11
    return-void
.end method

.method private synthetic lambda$unlockAppLock$5(I)V
    .registers 3
    .param p1, "userId"    # I

    .line 374
    const-string v0, "event_unlock_state_change"

    invoke-direct {p0, v0, p1}, Lcom/motorola/server/policy/MotoAppLockController;->dispatchBroadcast(Ljava/lang/String;I)V

    return-void
.end method

.method private synthetic lambda$unregisterAppLockStateChange$4(Landroid/os/IRemoteCallback;)V
    .registers 3
    .param p1, "observer"    # Landroid/os/IRemoteCallback;

    .line 280
    iget-object v0, p0, Lcom/motorola/server/policy/MotoAppLockController;->mAppLockObservers:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    return-void
.end method

.method private lockAppLockInternalForUser(I)V
    .registers 4
    .param p1, "userId"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "sLock"
        }
    .end annotation

    .line 432
    iget-object v0, p0, Lcom/motorola/server/policy/MotoAppLockController;->mUnlockUsers:Landroid/util/ArrayMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 433
    return-void
.end method

.method public static onSystemReady(Landroid/content/Context;Lcom/android/server/wm/ActivityTaskManagerService;)V
    .registers 3
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "service"    # Lcom/android/server/wm/ActivityTaskManagerService;

    .line 103
    new-instance v0, Lcom/motorola/server/policy/MotoAppLockController;

    invoke-direct {v0, p0, p1}, Lcom/motorola/server/policy/MotoAppLockController;-><init>(Landroid/content/Context;Lcom/android/server/wm/ActivityTaskManagerService;)V

    sput-object v0, Lcom/motorola/server/policy/MotoAppLockController;->sInstance:Lcom/motorola/server/policy/MotoAppLockController;

    .line 104
    return-void
.end method

.method private pkgList2Entities(Ljava/util/List;)Ljava/util/List;
    .registers 8
    .param p1    # Ljava/util/List;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/motorola/server/pm/AppSettingsInternal$Entity;",
            ">;"
        }
    .end annotation

    .line 494
    .local p1, "pkgList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    .line 495
    .local v0, "size":I
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 496
    .local v1, "entities":Ljava/util/List;, "Ljava/util/List<Lcom/motorola/server/pm/AppSettingsInternal$Entity;>;"
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_a
    if-ge v2, v0, :cond_1f

    .line 497
    new-instance v3, Lcom/motorola/server/pm/AppSettingsInternal$Entity;

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    const-string v5, "N"

    invoke-direct {v3, v4, v5}, Lcom/motorola/server/pm/AppSettingsInternal$Entity;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 496
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_1f
    nop

    .line 499
    .end local v2    # "i":I
    return-object v1
.end method

.method private removeUnlockStateInternal(ILjava/util/List;)V
    .registers 6
    .param p1, "userId"    # I
    .param p2    # Ljava/util/List;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "sLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 402
    .local p2, "pkgList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/motorola/server/policy/MotoAppLockController;->mUnlockUsers:Landroid/util/ArrayMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 403
    iget-object v0, p0, Lcom/motorola/server/policy/MotoAppLockController;->mUnlockUsers:Landroid/util/ArrayMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/ArrayMap;

    .line 404
    .local v0, "unlockMap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Ljava/lang/Boolean;>;"
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    nop

    if-eqz v2, :cond_2d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 405
    .local v2, "pkgName":Ljava/lang/String;
    invoke-virtual {v0, v2}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 406
    .end local v2    # "pkgName":Ljava/lang/String;
    goto :goto_1c

    .line 408
    .end local v0    # "unlockMap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Ljava/lang/Boolean;>;"
    :cond_2d
    return-void
.end method

.method private startActivityAsUser(Landroid/content/Intent;Landroid/os/Bundle;I)I
    .registers 20
    .param p1, "intent"    # Landroid/content/Intent;
    .param p2, "options"    # Landroid/os/Bundle;
    .param p3, "userId"    # I

    .line 585
    move-object/from16 v1, p0

    move-object/from16 v15, p1

    :try_start_4
    iget-object v2, v1, Lcom/motorola/server/policy/MotoAppLockController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v0, v1, Lcom/motorola/server/policy/MotoAppLockController;->mContext:Landroid/content/Context;

    .line 586
    invoke-virtual {v0}, Landroid/content/Context;->getIApplicationThread()Landroid/app/IApplicationThread;

    move-result-object v3

    iget-object v0, v1, Lcom/motorola/server/policy/MotoAppLockController;->mContext:Landroid/content/Context;

    .line 587
    invoke-virtual {v0}, Landroid/content/Context;->getBasePackageName()Ljava/lang/String;

    move-result-object v4

    iget-object v0, v1, Lcom/motorola/server/policy/MotoAppLockController;->mContext:Landroid/content/Context;

    .line 588
    invoke-virtual {v0}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v5

    iget-object v0, v1, Lcom/motorola/server/policy/MotoAppLockController;->mContext:Landroid/content/Context;

    .line 590
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v15, v0}, Landroid/content/Intent;->resolveTypeIfNeeded(Landroid/content/ContentResolver;)Ljava/lang/String;

    move-result-object v7

    .line 585
    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/high16 v11, 0x10000000

    const/4 v12, 0x0

    move-object/from16 v6, p1

    move-object/from16 v13, p2

    move/from16 v14, p3

    invoke-virtual/range {v2 .. v14}, Lcom/android/server/wm/ActivityTaskManagerService;->startActivityAsUser(Landroid/app/IApplicationThread;Ljava/lang/String;Ljava/lang/String;Landroid/content/Intent;Ljava/lang/String;Landroid/os/IBinder;Ljava/lang/String;IILandroid/app/ProfilerInfo;Landroid/os/Bundle;I)I

    move-result v0
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_32} :catch_33

    return v0

    .line 598
    :catch_33
    move-exception v0

    .line 599
    .local v0, "e":Ljava/lang/Exception;
    sget-boolean v2, Lcom/motorola/server/policy/MotoAppLockController;->DEBUG:Z

    if-eqz v2, :cond_59

    .line 600
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "startActivityAsUser "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " userId="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v3, p3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "MotoAppLockController"

    invoke-static {v4, v2, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_5b

    .line 599
    :cond_59
    move/from16 v3, p3

    .line 602
    :goto_5b
    const/16 v2, -0x60

    return v2
.end method

.method private startAppLockProtect(IIILjava/lang/String;)V
    .registers 11
    .param p1, "userId"    # I
    .param p2, "uid"    # I
    .param p3, "taskId"    # I
    .param p4, "pkgName"    # Ljava/lang/String;

    .line 554
    sget-boolean v0, Lcom/motorola/server/policy/MotoAppLockController;->DEBUG:Z

    const-string v1, "MotoAppLockController"

    if-eqz v0, :cond_32

    .line 555
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "startAppLockProtect for task"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " of user"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " and uid"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " and "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 558
    :cond_32
    new-instance v0, Landroid/content/Intent;

    const-string v2, "com.motorola.applock.protect"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/motorola/server/policy/MotoAppLockController;->mAppLockPackage:Ljava/lang/String;

    .line 559
    invoke-virtual {v0, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 560
    const-string v2, "android.intent.extra.USER_ID"

    invoke-virtual {v0, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v0

    .line 561
    const-string v2, "android.intent.extra.UID"

    invoke-virtual {v0, v2, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v0

    .line 562
    const-string v2, "android.intent.extra.PACKAGE_NAME"

    invoke-virtual {v0, v2, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 563
    const/high16 v2, 0x4020000

    invoke-virtual {v0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    .line 566
    .local v0, "intent":Landroid/content/Intent;
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v2

    .line 567
    .local v2, "options":Landroid/app/ActivityOptions;
    invoke-virtual {v2, p3}, Landroid/app/ActivityOptions;->setLaunchTaskId(I)V

    .line 568
    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/app/ActivityOptions;->setTaskOverlay(ZZ)V

    .line 570
    invoke-virtual {v2}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v3

    const/4 v4, -0x2

    invoke-direct {p0, v0, v3, v4}, Lcom/motorola/server/policy/MotoAppLockController;->startActivityAsUser(Landroid/content/Intent;Landroid/os/Bundle;I)I

    move-result v3

    .line 571
    .local v3, "result":I
    invoke-static {v3}, Landroid/app/ActivityManager;->isStartResultSuccessful(I)Z

    move-result v4

    if-eqz v4, :cond_73

    goto :goto_90

    .line 576
    :cond_73
    sget-boolean v4, Lcom/motorola/server/policy/MotoAppLockController;->DEBUG:Z

    if-eqz v4, :cond_8b

    .line 577
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "failed to startAppLockProtect, so remove task"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 579
    :cond_8b
    iget-object v1, p0, Lcom/motorola/server/policy/MotoAppLockController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v1, p3}, Lcom/android/server/wm/ActivityTaskManagerService;->removeTask(I)Z

    .line 581
    :goto_90
    return-void
.end method

.method private updateLocalLockedApps(ILjava/util/List;)V
    .registers 5
    .param p1, "userId"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "sLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 319
    .local p2, "lockedApps":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-nez p2, :cond_c

    .line 320
    iget-object v0, p0, Lcom/motorola/server/policy/MotoAppLockController;->mLockedApps:Landroid/util/ArrayMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_15

    .line 322
    :cond_c
    iget-object v0, p0, Lcom/motorola/server/policy/MotoAppLockController;->mLockedApps:Landroid/util/ArrayMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 324
    :goto_15
    sget-boolean v0, Lcom/motorola/server/policy/MotoAppLockController;->DEBUG:Z

    if-eqz v0, :cond_39

    .line 325
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateLocalLockedApps "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/motorola/server/policy/MotoAppLockController;->mLockedApps:Landroid/util/ArrayMap;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " for user"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MotoAppLockController"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 327
    :cond_39
    return-void
.end method


# virtual methods
.method public addLockedApps(Ljava/util/List;I)V
    .registers 7
    .param p2, "userId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I)V"
        }
    .end annotation

    .line 450
    .local p1, "apps":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-virtual {p0}, Lcom/motorola/server/policy/MotoAppLockController;->isEnable()Z

    move-result v0

    if-nez v0, :cond_7

    .line 451
    return-void

    .line 454
    :cond_7
    if-nez p1, :cond_a

    .line 455
    return-void

    .line 457
    :cond_a
    invoke-direct {p0, p1}, Lcom/motorola/server/policy/MotoAppLockController;->pkgList2Entities(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 458
    .local v0, "out":Ljava/util/List;, "Ljava/util/List<Lcom/motorola/server/pm/AppSettingsInternal$Entity;>;"
    iget-object v1, p0, Lcom/motorola/server/policy/MotoAppLockController;->mAppSettingsInternal:Lcom/motorola/server/pm/AppSettingsInternal;

    const-string v2, "moto_app_lock_manager"

    invoke-virtual {v1, v2, v0, p2}, Lcom/motorola/server/pm/AppSettingsInternal;->setForUser(Ljava/lang/String;Ljava/util/List;I)V

    .line 459
    invoke-virtual {p0, p2}, Lcom/motorola/server/policy/MotoAppLockController;->getLockedApps(I)Ljava/util/List;

    move-result-object v1

    .line 460
    .local v1, "lockedApps":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    sget-object v2, Lcom/motorola/server/policy/MotoAppLockController;->sLock:Ljava/lang/Object;

    monitor-enter v2

    .line 461
    :try_start_1c
    invoke-direct {p0, p2, v1}, Lcom/motorola/server/policy/MotoAppLockController;->updateLocalLockedApps(ILjava/util/List;)V

    .line 462
    monitor-exit v2
    :try_end_20
    .catchall {:try_start_1c .. :try_end_20} :catchall_2b

    .line 463
    iget-object v2, p0, Lcom/motorola/server/policy/MotoAppLockController;->mHandler:Landroid/os/Handler;

    new-instance v3, Lcom/motorola/server/policy/MotoAppLockController$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, p2}, Lcom/motorola/server/policy/MotoAppLockController$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/server/policy/MotoAppLockController;I)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 464
    return-void

    .line 462
    :catchall_2b
    move-exception v3

    :try_start_2c
    monitor-exit v2
    :try_end_2d
    .catchall {:try_start_2c .. :try_end_2d} :catchall_2b

    throw v3
.end method

.method public delayStartAppLockProtectIfNeeded(IIILjava/lang/String;)V
    .registers 9
    .param p1, "userId"    # I
    .param p2, "uid"    # I
    .param p3, "taskId"    # I
    .param p4, "pkgName"    # Ljava/lang/String;

    .line 544
    iget-object v0, p0, Lcom/motorola/server/policy/MotoAppLockController;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, p3}, Landroid/os/Handler;->removeMessages(I)V

    .line 545
    iget-object v0, p0, Lcom/motorola/server/policy/MotoAppLockController;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, p3}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 546
    .local v0, "msg":Landroid/os/Message;
    iput p1, v0, Landroid/os/Message;->arg1:I

    .line 547
    iput p2, v0, Landroid/os/Message;->arg2:I

    .line 548
    iput-object p4, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 549
    iget-object v1, p0, Lcom/motorola/server/policy/MotoAppLockController;->mHandler:Landroid/os/Handler;

    const-wide/16 v2, 0xc8

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 550
    return-void
.end method

.method public dump(Ljava/io/PrintWriter;Ljava/lang/String;)V
    .registers 5
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .param p2, "prefix"    # Ljava/lang/String;

    .line 503
    sget-object v0, Lcom/motorola/server/policy/MotoAppLockController;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 504
    :try_start_3
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v1, "mLockedApps="

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/motorola/server/policy/MotoAppLockController;->mLockedApps:Landroid/util/ArrayMap;

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/Object;)V

    .line 505
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v1, "mUnlockUsers="

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/motorola/server/policy/MotoAppLockController;->mUnlockUsers:Landroid/util/ArrayMap;

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/Object;)V

    .line 506
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_2c

    .line 507
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v0, "mKeyguardShowing="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/motorola/server/policy/MotoAppLockController;->mKeyguardShowing:Z

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Z)V

    .line 508
    return-void

    .line 506
    :catchall_2c
    move-exception v1

    :try_start_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_2d .. :try_end_2e} :catchall_2c

    throw v1
.end method

.method public getAppLockKeyguardIntent(ILandroid/content/pm/ActivityInfo;Landroid/content/Intent;Landroid/content/IntentSender;)Landroid/content/Intent;
    .registers 8
    .param p1, "targetUserId"    # I
    .param p2, "aInfo"    # Landroid/content/pm/ActivityInfo;
    .param p3, "originalIntent"    # Landroid/content/Intent;
    .param p4, "targetSender"    # Landroid/content/IntentSender;

    .line 516
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.motorola.applock.keyguard"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 517
    .local v0, "newIntent":Landroid/content/Intent;
    iget-object v1, p0, Lcom/motorola/server/policy/MotoAppLockController;->mAppLockPackage:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 519
    const/high16 v1, 0x18880000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 522
    const-string v1, "android.intent.extra.USER_ID"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 523
    iget-object v1, p2, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v1, v1, Landroid/content/pm/ApplicationInfo;->uid:I

    const-string v2, "android.intent.extra.UID"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 524
    const-string v1, "android.intent.extra.PACKAGE_NAME"

    iget-object v2, p2, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 525
    iget-object v1, p2, Landroid/content/pm/ActivityInfo;->taskAffinity:Ljava/lang/String;

    if-eqz v1, :cond_31

    .line 526
    const-string v1, "applock.original_task_affinity"

    iget-object v2, p2, Landroid/content/pm/ActivityInfo;->taskAffinity:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 528
    :cond_31
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, p3}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    const-string v2, "applock.original_intent"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 529
    const-string v1, "android.intent.extra.INTENT"

    invoke-virtual {v0, v1, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 530
    return-object v0
.end method

.method public getAppLockStateSupportedKeys()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 261
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 262
    .local v0, "out":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const-string v1, "event_locked_apps_change"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 263
    const-string v1, "event_unlock_state_change"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 264
    return-object v0
.end method

.method public getHandler()Landroid/os/Handler;
    .registers 2

    .line 511
    iget-object v0, p0, Lcom/motorola/server/policy/MotoAppLockController;->mHandler:Landroid/os/Handler;

    return-object v0
.end method

.method public getLockedApps(I)Ljava/util/List;
    .registers 5
    .param p1, "userId"    # I
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 436
    invoke-virtual {p0}, Lcom/motorola/server/policy/MotoAppLockController;->isEnable()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 437
    return-object v1

    .line 440
    :cond_8
    iget-object v0, p0, Lcom/motorola/server/policy/MotoAppLockController;->mAppSettingsInternal:Lcom/motorola/server/pm/AppSettingsInternal;

    .line 441
    const-string v2, "moto_app_lock_manager"

    invoke-virtual {v0, v2, p1}, Lcom/motorola/server/pm/AppSettingsInternal;->getEntitiesForUser(Ljava/lang/String;I)Ljava/util/List;

    move-result-object v0

    .line 442
    .local v0, "entities":Ljava/util/List;, "Ljava/util/List<Lcom/motorola/server/pm/AppSettingsInternal$Entity;>;"
    if-eqz v0, :cond_18

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_19

    :cond_18
    goto :goto_1e

    .line 446
    :cond_19
    invoke-direct {p0, v0}, Lcom/motorola/server/policy/MotoAppLockController;->entities2PkgList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 443
    :goto_1e
    return-object v1
.end method

.method public interceptApp(ILjava/lang/String;)Z
    .registers 6
    .param p1, "userId"    # I
    .param p2, "pkgName"    # Ljava/lang/String;

    .line 358
    invoke-virtual {p0}, Lcom/motorola/server/policy/MotoAppLockController;->isEnable()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 359
    return v1

    .line 361
    :cond_8
    sget-object v0, Lcom/motorola/server/policy/MotoAppLockController;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 362
    :try_start_b
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/policy/MotoAppLockController;->isLockedAppInternal(ILjava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1b

    invoke-direct {p0, p1, p2}, Lcom/motorola/server/policy/MotoAppLockController;->isUnlockInternal(ILjava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1b

    const/4 v1, 0x1

    goto :goto_1b

    .line 363
    :catchall_19
    move-exception v1

    goto :goto_1d

    .line 362
    :cond_1b
    :goto_1b
    monitor-exit v0

    return v1

    .line 363
    :goto_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_b .. :try_end_1e} :catchall_19

    throw v1
.end method

.method public isAppLockKeyguard(Landroid/content/pm/ActivityInfo;)Z
    .registers 4
    .param p1, "activityInfo"    # Landroid/content/pm/ActivityInfo;

    .line 614
    iget-object v0, p1, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    nop

    if-eqz v0, :cond_1c

    iget-object v0, p1, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    iget-object v1, p0, Lcom/motorola/server/policy/MotoAppLockController;->mAppLockBlockerActivity:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    nop

    if-nez v0, :cond_1a

    iget-object v0, p1, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    iget-object v1, p0, Lcom/motorola/server/policy/MotoAppLockController;->mAppLockProtectActivity:Ljava/lang/String;

    .line 615
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    :cond_1a
    const/4 v0, 0x1

    goto :goto_1d

    :cond_1c
    const/4 v0, 0x0

    .line 614
    :goto_1d
    return v0
.end method

.method public isEnable()Z
    .registers 2

    .line 174
    iget-boolean v0, p0, Lcom/motorola/server/policy/MotoAppLockController;->mSupportAppLock:Z

    return v0
.end method

.method public isLockedApp(ILjava/lang/String;)Z
    .registers 5
    .param p1, "userId"    # I
    .param p2, "pkgName"    # Ljava/lang/String;

    .line 330
    invoke-virtual {p0}, Lcom/motorola/server/policy/MotoAppLockController;->isEnable()Z

    move-result v0

    if-nez v0, :cond_8

    .line 331
    const/4 v0, 0x0

    return v0

    .line 333
    :cond_8
    sget-object v0, Lcom/motorola/server/policy/MotoAppLockController;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 334
    :try_start_b
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/policy/MotoAppLockController;->isLockedAppInternal(ILjava/lang/String;)Z

    move-result v1

    monitor-exit v0

    return v1

    .line 335
    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_b .. :try_end_13} :catchall_11

    throw v1
.end method

.method public isUnlockAppLock(ILjava/lang/String;)Z
    .registers 5
    .param p1, "userId"    # I
    .param p2, "pkgName"    # Ljava/lang/String;

    .line 348
    invoke-virtual {p0}, Lcom/motorola/server/policy/MotoAppLockController;->isEnable()Z

    move-result v0

    if-nez v0, :cond_8

    .line 349
    const/4 v0, 0x1

    return v0

    .line 352
    :cond_8
    sget-object v0, Lcom/motorola/server/policy/MotoAppLockController;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 353
    :try_start_b
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/policy/MotoAppLockController;->isUnlockInternal(ILjava/lang/String;)Z

    move-result v1

    monitor-exit v0

    return v1

    .line 354
    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_b .. :try_end_13} :catchall_11

    throw v1
.end method

.method public lockAppLock(I)V
    .registers 4
    .param p1, "userId"    # I

    .line 421
    invoke-virtual {p0}, Lcom/motorola/server/policy/MotoAppLockController;->isEnable()Z

    move-result v0

    if-nez v0, :cond_7

    .line 422
    return-void

    .line 424
    :cond_7
    sget-object v0, Lcom/motorola/server/policy/MotoAppLockController;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 425
    :try_start_a
    invoke-direct {p0, p1}, Lcom/motorola/server/policy/MotoAppLockController;->lockAppLockInternalForUser(I)V

    .line 426
    monitor-exit v0
    :try_end_e
    .catchall {:try_start_a .. :try_end_e} :catchall_19

    .line 427
    iget-object v0, p0, Lcom/motorola/server/policy/MotoAppLockController;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/motorola/server/policy/MotoAppLockController$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/motorola/server/policy/MotoAppLockController$$ExternalSyntheticLambda1;-><init>(Lcom/motorola/server/policy/MotoAppLockController;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 428
    return-void

    .line 426
    :catchall_19
    move-exception v1

    :try_start_1a
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_1a .. :try_end_1b} :catchall_19

    throw v1
.end method

.method public lockAppLock(ILjava/lang/String;)V
    .registers 5
    .param p1, "userId"    # I
    .param p2, "pkgName"    # Ljava/lang/String;

    .line 411
    invoke-virtual {p0}, Lcom/motorola/server/policy/MotoAppLockController;->isEnable()Z

    move-result v0

    if-nez v0, :cond_7

    .line 412
    return-void

    .line 414
    :cond_7
    sget-object v0, Lcom/motorola/server/policy/MotoAppLockController;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 415
    const/4 v1, 0x0

    :try_start_b
    invoke-direct {p0, p1, p2, v1}, Lcom/motorola/server/policy/MotoAppLockController;->changeUnlockStateInternal(ILjava/lang/String;Z)V

    .line 416
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_b .. :try_end_f} :catchall_1a

    .line 417
    iget-object v0, p0, Lcom/motorola/server/policy/MotoAppLockController;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/motorola/server/policy/MotoAppLockController$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0, p1}, Lcom/motorola/server/policy/MotoAppLockController$$ExternalSyntheticLambda9;-><init>(Lcom/motorola/server/policy/MotoAppLockController;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 418
    return-void

    .line 416
    :catchall_1a
    move-exception v1

    :try_start_1b
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_1b .. :try_end_1c} :catchall_1a

    throw v1
.end method

.method public onFinishedGoingToSleep()V
    .registers 3

    .line 219
    invoke-virtual {p0}, Lcom/motorola/server/policy/MotoAppLockController;->isEnable()Z

    move-result v0

    if-nez v0, :cond_7

    .line 220
    return-void

    .line 222
    :cond_7
    iget-object v0, p0, Lcom/motorola/server/policy/MotoAppLockController;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/motorola/server/policy/MotoAppLockController$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/motorola/server/policy/MotoAppLockController$$ExternalSyntheticLambda6;-><init>(Lcom/motorola/server/policy/MotoAppLockController;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 228
    return-void
.end method

.method public onKeyguardShowingChanged(Z)V
    .registers 4
    .param p1, "isKeyguardShowing"    # Z

    .line 231
    invoke-virtual {p0}, Lcom/motorola/server/policy/MotoAppLockController;->isEnable()Z

    move-result v0

    if-nez v0, :cond_7

    .line 232
    return-void

    .line 234
    :cond_7
    iget-object v0, p0, Lcom/motorola/server/policy/MotoAppLockController;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/motorola/server/policy/MotoAppLockController$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1}, Lcom/motorola/server/policy/MotoAppLockController$$ExternalSyntheticLambda3;-><init>(Lcom/motorola/server/policy/MotoAppLockController;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 245
    return-void
.end method

.method public onUserSwitch(IILjava/util/List;)V
    .registers 7
    .param p1, "oldUser"    # I
    .param p2, "newUser"    # I
    .param p3    # Ljava/util/List;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/List<",
            "Landroid/content/pm/UserInfo;",
            ">;)V"
        }
    .end annotation

    .line 178
    .local p3, "profiles":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/UserInfo;>;"
    invoke-virtual {p0}, Lcom/motorola/server/policy/MotoAppLockController;->isEnable()Z

    move-result v0

    if-nez v0, :cond_7

    .line 179
    return-void

    .line 182
    :cond_7
    iget-object v0, p0, Lcom/motorola/server/policy/MotoAppLockController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v0, p2}, Lcom/android/server/wm/ActivityTaskManagerService;->isProfileUser(I)Z

    move-result v0

    const-string v1, "MotoAppLockController"

    if-eqz v0, :cond_2f

    .line 183
    sget-boolean v0, Lcom/motorola/server/policy/MotoAppLockController;->DEBUG:Z

    if-eqz v0, :cond_2e

    .line 184
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ignore profile user="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " when onUserSwitch"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 186
    :cond_2e
    return-void

    .line 189
    :cond_2f
    sget-boolean v0, Lcom/motorola/server/policy/MotoAppLockController;->DEBUG:Z

    if-eqz v0, :cond_57

    .line 190
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "switch user from "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " to "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " and "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 194
    :cond_57
    iget-object v0, p0, Lcom/motorola/server/policy/MotoAppLockController;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/motorola/server/policy/MotoAppLockController$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p2, p3}, Lcom/motorola/server/policy/MotoAppLockController$$ExternalSyntheticLambda5;-><init>(Lcom/motorola/server/policy/MotoAppLockController;ILjava/util/List;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 216
    return-void
.end method

.method public registerAppLockStateChange(Landroid/os/IRemoteCallback;)V
    .registers 4
    .param p1, "observer"    # Landroid/os/IRemoteCallback;

    .line 268
    invoke-virtual {p0}, Lcom/motorola/server/policy/MotoAppLockController;->isEnable()Z

    move-result v0

    if-nez v0, :cond_7

    .line 269
    return-void

    .line 272
    :cond_7
    iget-object v0, p0, Lcom/motorola/server/policy/MotoAppLockController;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/motorola/server/policy/MotoAppLockController$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0, p1}, Lcom/motorola/server/policy/MotoAppLockController$$ExternalSyntheticLambda10;-><init>(Lcom/motorola/server/policy/MotoAppLockController;Landroid/os/IRemoteCallback;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 273
    return-void
.end method

.method public removeLockedApps(Ljava/util/List;I)V
    .registers 7
    .param p2, "userId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I)V"
        }
    .end annotation

    .line 467
    .local p1, "apps":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-virtual {p0}, Lcom/motorola/server/policy/MotoAppLockController;->isEnable()Z

    move-result v0

    if-nez v0, :cond_7

    .line 468
    return-void

    .line 471
    :cond_7
    if-nez p1, :cond_a

    .line 472
    return-void

    .line 474
    :cond_a
    invoke-direct {p0, p1}, Lcom/motorola/server/policy/MotoAppLockController;->pkgList2Entities(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 475
    .local v0, "out":Ljava/util/List;, "Ljava/util/List<Lcom/motorola/server/pm/AppSettingsInternal$Entity;>;"
    iget-object v1, p0, Lcom/motorola/server/policy/MotoAppLockController;->mAppSettingsInternal:Lcom/motorola/server/pm/AppSettingsInternal;

    const-string v2, "moto_app_lock_manager"

    invoke-virtual {v1, v2, v0, p2}, Lcom/motorola/server/pm/AppSettingsInternal;->deleteForUser(Ljava/lang/String;Ljava/util/List;I)V

    .line 476
    invoke-virtual {p0, p2}, Lcom/motorola/server/policy/MotoAppLockController;->getLockedApps(I)Ljava/util/List;

    move-result-object v1

    .line 477
    .local v1, "lockedApps":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    sget-object v2, Lcom/motorola/server/policy/MotoAppLockController;->sLock:Ljava/lang/Object;

    monitor-enter v2

    .line 478
    :try_start_1c
    invoke-direct {p0, p2, p1}, Lcom/motorola/server/policy/MotoAppLockController;->removeUnlockStateInternal(ILjava/util/List;)V

    .line 479
    invoke-direct {p0, p2, v1}, Lcom/motorola/server/policy/MotoAppLockController;->updateLocalLockedApps(ILjava/util/List;)V

    .line 480
    monitor-exit v2
    :try_end_23
    .catchall {:try_start_1c .. :try_end_23} :catchall_2e

    .line 481
    iget-object v2, p0, Lcom/motorola/server/policy/MotoAppLockController;->mHandler:Landroid/os/Handler;

    new-instance v3, Lcom/motorola/server/policy/MotoAppLockController$$ExternalSyntheticLambda4;

    invoke-direct {v3, p0, p2}, Lcom/motorola/server/policy/MotoAppLockController$$ExternalSyntheticLambda4;-><init>(Lcom/motorola/server/policy/MotoAppLockController;I)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 482
    return-void

    .line 480
    :catchall_2e
    move-exception v3

    :try_start_2f
    monitor-exit v2
    :try_end_30
    .catchall {:try_start_2f .. :try_end_30} :catchall_2e

    throw v3
.end method

.method public startAppLockProtectIfNeeded(IIILjava/lang/String;)V
    .registers 7
    .param p1, "userId"    # I
    .param p2, "uid"    # I
    .param p3, "taskId"    # I
    .param p4, "pkgName"    # Ljava/lang/String;

    .line 534
    iget-object v0, p0, Lcom/motorola/server/policy/MotoAppLockController;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/motorola/server/policy/MotoAppLockController$$ExternalSyntheticLambda8;

    invoke-direct {v1, p1, p4, p2, p3}, Lcom/motorola/server/policy/MotoAppLockController$$ExternalSyntheticLambda8;-><init>(ILjava/lang/String;II)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 540
    return-void
.end method

.method public unlockAppLock(ILjava/lang/String;)V
    .registers 5
    .param p1, "userId"    # I
    .param p2, "pkgName"    # Ljava/lang/String;

    .line 367
    invoke-virtual {p0}, Lcom/motorola/server/policy/MotoAppLockController;->isEnable()Z

    move-result v0

    if-nez v0, :cond_7

    .line 368
    return-void

    .line 371
    :cond_7
    sget-object v0, Lcom/motorola/server/policy/MotoAppLockController;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 372
    const/4 v1, 0x1

    :try_start_b
    invoke-direct {p0, p1, p2, v1}, Lcom/motorola/server/policy/MotoAppLockController;->changeUnlockStateInternal(ILjava/lang/String;Z)V

    .line 373
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_b .. :try_end_f} :catchall_1a

    .line 374
    iget-object v0, p0, Lcom/motorola/server/policy/MotoAppLockController;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/motorola/server/policy/MotoAppLockController$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Lcom/motorola/server/policy/MotoAppLockController$$ExternalSyntheticLambda2;-><init>(Lcom/motorola/server/policy/MotoAppLockController;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 375
    return-void

    .line 373
    :catchall_1a
    move-exception v1

    :try_start_1b
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_1b .. :try_end_1c} :catchall_1a

    throw v1
.end method

.method public unregisterAppLockStateChange(Landroid/os/IRemoteCallback;)V
    .registers 4
    .param p1, "observer"    # Landroid/os/IRemoteCallback;

    .line 276
    invoke-virtual {p0}, Lcom/motorola/server/policy/MotoAppLockController;->isEnable()Z

    move-result v0

    if-nez v0, :cond_7

    .line 277
    return-void

    .line 280
    :cond_7
    iget-object v0, p0, Lcom/motorola/server/policy/MotoAppLockController;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/motorola/server/policy/MotoAppLockController$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, p1}, Lcom/motorola/server/policy/MotoAppLockController$$ExternalSyntheticLambda7;-><init>(Lcom/motorola/server/policy/MotoAppLockController;Landroid/os/IRemoteCallback;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 281
    return-void
.end method
