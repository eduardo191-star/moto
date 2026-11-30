.class final Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;
.super Ljava/lang/Object;
.source "DeviceLockControllerConnectorImpl.java"

# interfaces
.implements Lcom/android/server/devicelock/DeviceLockControllerConnector;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$DeviceLockControllerServiceConnection;
    }
.end annotation


# static fields
.field private static final API_CALL_TIMEOUT_MILLIS:J = 0x2710L

.field private static final INACTIVITY_TIMEOUT_MILLIS:J = 0xea60L

.field private static final TAG:Ljava/lang/String; = "DeviceLockControllerConnectorImpl"


# instance fields
.field private final mComponentName:Landroid/content/ComponentName;

.field private final mContext:Landroid/content/Context;

.field private mDeviceLockControllerService:Lcom/android/devicelockcontroller/IDeviceLockControllerService;

.field private final mExecutorService:Ljava/util/concurrent/ExecutorService;

.field private final mHandler:Landroid/os/Handler;

.field private final mLock:Ljava/lang/Object;

.field private final mPendingCallbacks:Landroid/util/ArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArraySet<",
            "Landroid/os/OutcomeReceiver;",
            ">;"
        }
    .end annotation
.end field

.field private mServiceConnection:Landroid/content/ServiceConnection;

.field private final mUnbindDeviceLockControllerService:Ljava/lang/Runnable;

.field private final mUserHandle:Landroid/os/UserHandle;


# direct methods
.method public static synthetic $r8$lambda$1pyCfmw04yH3GM2tFTW2frry-nk(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;Landroid/os/OutcomeReceiver;Landroid/os/RemoteCallback$OnResultListener;Landroid/os/Bundle;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->lambda$checkTimeout$5(Landroid/os/OutcomeReceiver;Landroid/os/RemoteCallback$OnResultListener;Landroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic $r8$lambda$2hmWLM5FkhYmrKpGw7gvdt1SOZc(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;Landroid/os/OutcomeReceiver;Landroid/os/Bundle;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->lambda$onUserSetupCompleted$23(Landroid/os/OutcomeReceiver;Landroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Ax9wajGq739CRD62IzJM9T5nZGA(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->lambda$new$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$GqihcbILQPF0I3gjkajQ1p0W5mc(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;Landroid/os/OutcomeReceiver;Landroid/os/Bundle;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->lambda$onAppCrashed$25(Landroid/os/OutcomeReceiver;Landroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic $r8$lambda$IMAKmz5k_jvSgxnRG27GIRbTbrE(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;Landroid/os/OutcomeReceiver;Landroid/os/Bundle;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->lambda$getDeviceId$15(Landroid/os/OutcomeReceiver;Landroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic $r8$lambda$OxZYkQ907DNxLXWebIa5Si9amoQ(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;Landroid/os/OutcomeReceiver;Ljava/util/concurrent/Callable;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->lambda$callControllerApi$4(Landroid/os/OutcomeReceiver;Ljava/util/concurrent/Callable;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ZFnSf3g427Jk4W59_T3m8bqJboo(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;Landroid/os/OutcomeReceiver;Landroid/os/Bundle;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->lambda$onUserSwitching$19(Landroid/os/OutcomeReceiver;Landroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic $r8$lambda$gGoFFO-Qce9m5B04sMlgL7O9LJo(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;Landroid/os/OutcomeReceiver;Landroid/os/Bundle;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->lambda$unlockDevice$10(Landroid/os/OutcomeReceiver;Landroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic $r8$lambda$iszN0nU5c1DMQNoXLa_VWvpXUro(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;Landroid/os/OutcomeReceiver;Landroid/os/Bundle;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->lambda$isDeviceLocked$12(Landroid/os/OutcomeReceiver;Landroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic $r8$lambda$mJTE3XSdGoqpxooTJZjugjyLbU4(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;Landroid/os/OutcomeReceiver;Landroid/os/Bundle;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->lambda$onUserUnlocked$21(Landroid/os/OutcomeReceiver;Landroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic $r8$lambda$phbUginTI4qHoinRw4KzPdPHhoQ(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;Landroid/os/OutcomeReceiver;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->lambda$callControllerApi$2(Landroid/os/OutcomeReceiver;)V

    return-void
.end method

.method public static synthetic $r8$lambda$vUygZbKGU5vmJtwhFsY5BsCntVw(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;Landroid/os/OutcomeReceiver;Landroid/os/Bundle;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->lambda$clearDeviceRestrictions$17(Landroid/os/OutcomeReceiver;Landroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic $r8$lambda$xh8pSkuTpR8LTugmTYzElNDO9G8(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;Landroid/os/OutcomeReceiver;Landroid/os/Bundle;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->lambda$lockDevice$8(Landroid/os/OutcomeReceiver;Landroid/os/Bundle;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmComponentName(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;)Landroid/content/ComponentName;
    .registers 1

    iget-object p0, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mComponentName:Landroid/content/ComponentName;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDeviceLockControllerService(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;)Lcom/android/devicelockcontroller/IDeviceLockControllerService;
    .registers 1

    iget-object p0, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mDeviceLockControllerService:Lcom/android/devicelockcontroller/IDeviceLockControllerService;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLock(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;)Ljava/lang/Object;
    .registers 1

    iget-object p0, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmServiceConnection(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;)Landroid/content/ServiceConnection;
    .registers 1

    iget-object p0, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mServiceConnection:Landroid/content/ServiceConnection;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmDeviceLockControllerService(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;Lcom/android/devicelockcontroller/IDeviceLockControllerService;)V
    .registers 2

    iput-object p1, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mDeviceLockControllerService:Lcom/android/devicelockcontroller/IDeviceLockControllerService;

    return-void
.end method

.method static bridge synthetic -$$Nest$munbindLocked(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->unbindLocked()V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Landroid/content/ComponentName;Landroid/os/UserHandle;)V
    .registers 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "componentName"    # Landroid/content/ComponentName;
    .param p3, "userHandle"    # Landroid/os/UserHandle;

    .line 216
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mLock:Ljava/lang/Object;

    .line 64
    invoke-static {}, Ljava/util/concurrent/Executors;->newCachedThreadPool()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    .line 75
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mPendingCallbacks:Landroid/util/ArraySet;

    .line 78
    new-instance v0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;)V

    iput-object v0, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mUnbindDeviceLockControllerService:Ljava/lang/Runnable;

    .line 217
    iput-object p1, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mContext:Landroid/content/Context;

    .line 218
    iput-object p2, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mComponentName:Landroid/content/ComponentName;

    .line 219
    iput-object p3, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mUserHandle:Landroid/os/UserHandle;

    .line 221
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "DeviceLockControllerConnectorHandlerThread"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 223
    .local v0, "handlerThread":Landroid/os/HandlerThread;
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 224
    new-instance v1, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mHandler:Landroid/os/Handler;

    .line 225
    return-void
.end method

.method private bindLocked()Z
    .registers 8

    .line 229
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mServiceConnection:Landroid/content/ServiceConnection;

    const/4 v1, 0x1

    if-eqz v0, :cond_6

    .line 231
    return v1

    .line 234
    :cond_6
    new-instance v0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$DeviceLockControllerServiceConnection;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$DeviceLockControllerServiceConnection;-><init>(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$DeviceLockControllerServiceConnection-IA;)V

    iput-object v0, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mServiceConnection:Landroid/content/ServiceConnection;

    .line 236
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    iget-object v3, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mComponentName:Landroid/content/ComponentName;

    invoke-virtual {v0, v3}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v0

    .line 237
    .local v0, "service":Landroid/content/Intent;
    iget-object v3, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mServiceConnection:Landroid/content/ServiceConnection;

    iget-object v5, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mUserHandle:Landroid/os/UserHandle;

    invoke-virtual {v3, v0, v4, v1, v5}, Landroid/content/Context;->bindServiceAsUser(Landroid/content/Intent;Landroid/content/ServiceConnection;ILandroid/os/UserHandle;)Z

    move-result v1

    .line 240
    .local v1, "bound":Z
    const-string v3, "Binding "

    const-string v4, "DeviceLockControllerConnectorImpl"

    if-eqz v1, :cond_44

    .line 241
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mComponentName:Landroid/content/ComponentName;

    invoke-virtual {v3}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_6d

    .line 245
    :cond_44
    iget-object v5, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mContext:Landroid/content/Context;

    iget-object v6, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mServiceConnection:Landroid/content/ServiceConnection;

    invoke-virtual {v5, v6}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    .line 246
    iput-object v2, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mServiceConnection:Landroid/content/ServiceConnection;

    .line 247
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mComponentName:Landroid/content/ComponentName;

    invoke-virtual {v3}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " failed."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 250
    :goto_6d
    return v1
.end method

.method private callControllerApi(Ljava/util/concurrent/Callable;Landroid/os/OutcomeReceiver;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<Result:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/concurrent/Callable<",
            "Ljava/lang/Void;",
            ">;",
            "Landroid/os/OutcomeReceiver<",
            "TResult;",
            "Ljava/lang/Exception;",
            ">;)V"
        }
    .end annotation

    .line 85
    .local p1, "body":Ljava/util/concurrent/Callable;, "Ljava/util/concurrent/Callable<Ljava/lang/Void;>;"
    .local p2, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<TResult;Ljava/lang/Exception;>;"
    new-instance v0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda11;

    invoke-direct {v0, p0, p2, p1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda11;-><init>(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;Landroid/os/OutcomeReceiver;Ljava/util/concurrent/Callable;)V

    .line 136
    .local v0, "r":Ljava/lang/Runnable;
    iget-object v1, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 137
    return-void
.end method

.method private checkTimeout(Landroid/os/OutcomeReceiver;Landroid/os/RemoteCallback$OnResultListener;)Landroid/os/RemoteCallback$OnResultListener;
    .registers 4
    .param p1, "callback"    # Landroid/os/OutcomeReceiver;
    .param p2, "listener"    # Landroid/os/RemoteCallback$OnResultListener;

    .line 152
    new-instance v0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda19;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda19;-><init>(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;Landroid/os/OutcomeReceiver;Landroid/os/RemoteCallback$OnResultListener;)V

    return-object v0
.end method

.method private hasApiCallTimedOut(Landroid/os/OutcomeReceiver;)Z
    .registers 4
    .param p1, "callback"    # Landroid/os/OutcomeReceiver;

    .line 141
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mPendingCallbacks:Landroid/util/ArraySet;

    monitor-enter v0

    .line 142
    :try_start_3
    iget-object v1, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mPendingCallbacks:Landroid/util/ArraySet;

    invoke-virtual {v1, p1}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    move-result v1

    .line 143
    .local v1, "removed":Z
    monitor-exit v0

    .line 147
    if-nez v1, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0

    .line 143
    .end local v1    # "removed":Z
    :catchall_10
    move-exception v1

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_10

    throw v1
.end method

.method static synthetic lambda$callControllerApi$1(Landroid/os/OutcomeReceiver;)V
    .registers 2
    .param p0, "callback"    # Landroid/os/OutcomeReceiver;

    .line 115
    new-instance v0, Ljava/util/concurrent/TimeoutException;

    invoke-direct {v0}, Ljava/util/concurrent/TimeoutException;-><init>()V

    invoke-interface {p0, v0}, Landroid/os/OutcomeReceiver;->onError(Ljava/lang/Throwable;)V

    return-void
.end method

.method private synthetic lambda$callControllerApi$2(Landroid/os/OutcomeReceiver;)V
    .registers 5
    .param p1, "callback"    # Landroid/os/OutcomeReceiver;

    .line 110
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mPendingCallbacks:Landroid/util/ArraySet;

    monitor-enter v0

    .line 111
    :try_start_3
    iget-object v1, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mPendingCallbacks:Landroid/util/ArraySet;

    invoke-virtual {v1, p1}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    move-result v1

    .line 112
    .local v1, "removed":Z
    monitor-exit v0
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_17

    .line 113
    if-eqz v1, :cond_16

    .line 115
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mHandler:Landroid/os/Handler;

    new-instance v2, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda17;

    invoke-direct {v2, p1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda17;-><init>(Landroid/os/OutcomeReceiver;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 117
    :cond_16
    return-void

    .line 112
    .end local v1    # "removed":Z
    :catchall_17
    move-exception v1

    :try_start_18
    monitor-exit v0
    :try_end_19
    .catchall {:try_start_18 .. :try_end_19} :catchall_17

    throw v1
.end method

.method static synthetic lambda$callControllerApi$3(Landroid/os/OutcomeReceiver;Ljava/lang/Exception;)V
    .registers 2
    .param p0, "callback"    # Landroid/os/OutcomeReceiver;
    .param p1, "finalException"    # Ljava/lang/Exception;

    .line 131
    invoke-interface {p0, p1}, Landroid/os/OutcomeReceiver;->onError(Ljava/lang/Throwable;)V

    return-void
.end method

.method private synthetic lambda$callControllerApi$4(Landroid/os/OutcomeReceiver;Ljava/util/concurrent/Callable;)V
    .registers 9
    .param p1, "callback"    # Landroid/os/OutcomeReceiver;
    .param p2, "body"    # Ljava/util/concurrent/Callable;

    .line 86
    const/4 v0, 0x0

    .line 88
    .local v0, "exception":Ljava/lang/Exception;
    iget-object v1, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mUnbindDeviceLockControllerService:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 89
    iget-object v1, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mUnbindDeviceLockControllerService:Ljava/lang/Runnable;

    const-wide/32 v3, 0xea60

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 91
    iget-object v1, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 93
    :try_start_15
    invoke-direct {p0}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->bindLocked()Z

    move-result v2

    if-eqz v2, :cond_52

    .line 94
    :goto_1b
    iget-object v2, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mDeviceLockControllerService:Lcom/android/devicelockcontroller/IDeviceLockControllerService;
    :try_end_1d
    .catchall {:try_start_15 .. :try_end_1d} :catchall_6a

    if-nez v2, :cond_27

    .line 96
    :try_start_1f
    iget-object v2, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mLock:Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Object;->wait()V
    :try_end_24
    .catch Ljava/lang/InterruptedException; {:try_start_1f .. :try_end_24} :catch_25
    .catchall {:try_start_1f .. :try_end_24} :catchall_6a

    goto :goto_26

    .line 97
    :catch_25
    move-exception v2

    .line 99
    :goto_26
    goto :goto_1b

    .line 103
    :cond_27
    :try_start_27
    iget-object v2, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mPendingCallbacks:Landroid/util/ArraySet;

    monitor-enter v2
    :try_end_2a
    .catch Ljava/lang/Exception; {:try_start_27 .. :try_end_2a} :catch_43
    .catchall {:try_start_27 .. :try_end_2a} :catchall_6a

    .line 104
    :try_start_2a
    iget-object v3, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mPendingCallbacks:Landroid/util/ArraySet;

    invoke-virtual {v3, p1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 105
    monitor-exit v2
    :try_end_30
    .catchall {:try_start_2a .. :try_end_30} :catchall_40

    .line 106
    :try_start_30
    invoke-interface {p2}, Ljava/util/concurrent/Callable;->call()Ljava/lang/Object;

    .line 108
    iget-object v2, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mHandler:Landroid/os/Handler;

    new-instance v3, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda7;

    invoke-direct {v3, p0, p1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda7;-><init>(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;Landroid/os/OutcomeReceiver;)V

    const-wide/16 v4, 0x2710

    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_3f
    .catch Ljava/lang/Exception; {:try_start_30 .. :try_end_3f} :catch_43
    .catchall {:try_start_30 .. :try_end_3f} :catchall_6a

    goto :goto_4e

    .line 105
    :catchall_40
    move-exception v3

    :try_start_41
    monitor-exit v2
    :try_end_42
    .catchall {:try_start_41 .. :try_end_42} :catchall_40

    .end local v0    # "exception":Ljava/lang/Exception;
    .end local p0    # "this":Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;
    .end local p1    # "callback":Landroid/os/OutcomeReceiver;
    .end local p2    # "body":Ljava/util/concurrent/Callable;
    :try_start_42
    throw v3
    :try_end_43
    .catch Ljava/lang/Exception; {:try_start_42 .. :try_end_43} :catch_43
    .catchall {:try_start_42 .. :try_end_43} :catchall_6a

    .line 118
    .restart local v0    # "exception":Ljava/lang/Exception;
    .restart local p0    # "this":Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;
    .restart local p1    # "callback":Landroid/os/OutcomeReceiver;
    .restart local p2    # "body":Ljava/util/concurrent/Callable;
    :catch_43
    move-exception v2

    .line 119
    .local v2, "e":Ljava/lang/Exception;
    :try_start_44
    iget-object v3, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mPendingCallbacks:Landroid/util/ArraySet;

    monitor-enter v3
    :try_end_47
    .catchall {:try_start_44 .. :try_end_47} :catchall_6a

    .line 120
    :try_start_47
    iget-object v4, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mPendingCallbacks:Landroid/util/ArraySet;

    invoke-virtual {v4, p1}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    .line 121
    monitor-exit v3

    .line 122
    move-object v0, v2

    .line 123
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_4e
    goto :goto_5a

    .line 121
    .restart local v2    # "e":Ljava/lang/Exception;
    :catchall_4f
    move-exception v4

    monitor-exit v3
    :try_end_51
    .catchall {:try_start_47 .. :try_end_51} :catchall_4f

    .end local v0    # "exception":Ljava/lang/Exception;
    .end local p0    # "this":Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;
    .end local p1    # "callback":Landroid/os/OutcomeReceiver;
    .end local p2    # "body":Ljava/util/concurrent/Callable;
    :try_start_51
    throw v4

    .line 125
    .end local v2    # "e":Ljava/lang/Exception;
    .restart local v0    # "exception":Ljava/lang/Exception;
    .restart local p0    # "this":Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;
    .restart local p1    # "callback":Landroid/os/OutcomeReceiver;
    .restart local p2    # "body":Ljava/util/concurrent/Callable;
    :cond_52
    new-instance v2, Ljava/lang/Exception;

    const-string v3, "Failed to bind to service"

    invoke-direct {v2, v3}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    move-object v0, v2

    .line 127
    :goto_5a
    monitor-exit v1
    :try_end_5b
    .catchall {:try_start_51 .. :try_end_5b} :catchall_6a

    .line 129
    if-eqz v0, :cond_69

    .line 130
    move-object v1, v0

    .line 131
    .local v1, "finalException":Ljava/lang/Exception;
    iget-object v2, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mHandler:Landroid/os/Handler;

    new-instance v3, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda8;

    invoke-direct {v3, p1, v1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda8;-><init>(Landroid/os/OutcomeReceiver;Ljava/lang/Exception;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 132
    return-void

    .line 134
    .end local v1    # "finalException":Ljava/lang/Exception;
    :cond_69
    return-void

    .line 127
    :catchall_6a
    move-exception v2

    :try_start_6b
    monitor-exit v1
    :try_end_6c
    .catchall {:try_start_6b .. :try_end_6c} :catchall_6a

    throw v2
.end method

.method private synthetic lambda$checkTimeout$5(Landroid/os/OutcomeReceiver;Landroid/os/RemoteCallback$OnResultListener;Landroid/os/Bundle;)V
    .registers 5
    .param p1, "callback"    # Landroid/os/OutcomeReceiver;
    .param p2, "listener"    # Landroid/os/RemoteCallback$OnResultListener;
    .param p3, "bundle"    # Landroid/os/Bundle;

    .line 153
    invoke-direct {p0, p1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->hasApiCallTimedOut(Landroid/os/OutcomeReceiver;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 154
    return-void

    .line 156
    :cond_7
    invoke-interface {p2, p3}, Landroid/os/RemoteCallback$OnResultListener;->onResult(Landroid/os/Bundle;)V

    .line 157
    return-void
.end method

.method static synthetic lambda$clearDeviceRestrictions$16(Landroid/os/OutcomeReceiver;)V
    .registers 2
    .param p0, "callback"    # Landroid/os/OutcomeReceiver;

    .line 392
    const/4 v0, 0x0

    invoke-interface {p0, v0}, Landroid/os/OutcomeReceiver;->onResult(Ljava/lang/Object;)V

    return-void
.end method

.method private synthetic lambda$clearDeviceRestrictions$17(Landroid/os/OutcomeReceiver;Landroid/os/Bundle;)V
    .registers 5
    .param p1, "callback"    # Landroid/os/OutcomeReceiver;
    .param p2, "result"    # Landroid/os/Bundle;

    .line 388
    invoke-direct {p0, p1, p2}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->maybeReportException(Landroid/os/OutcomeReceiver;Landroid/os/Bundle;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 389
    return-void

    .line 392
    :cond_7
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda21;

    invoke-direct {v1, p1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda21;-><init>(Landroid/os/OutcomeReceiver;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 393
    return-void
.end method

.method static synthetic lambda$getDeviceId$13(Landroid/os/OutcomeReceiver;)V
    .registers 3
    .param p0, "callback"    # Landroid/os/OutcomeReceiver;

    .line 368
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "No registered Device ID found"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-interface {p0, v0}, Landroid/os/OutcomeReceiver;->onError(Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic lambda$getDeviceId$14(Landroid/os/OutcomeReceiver;Ljava/lang/String;)V
    .registers 2
    .param p0, "callback"    # Landroid/os/OutcomeReceiver;
    .param p1, "deviceId"    # Ljava/lang/String;

    .line 371
    invoke-interface {p0, p1}, Landroid/os/OutcomeReceiver;->onResult(Ljava/lang/Object;)V

    return-void
.end method

.method private synthetic lambda$getDeviceId$15(Landroid/os/OutcomeReceiver;Landroid/os/Bundle;)V
    .registers 6
    .param p1, "callback"    # Landroid/os/OutcomeReceiver;
    .param p2, "result"    # Landroid/os/Bundle;

    .line 361
    invoke-direct {p0, p1, p2}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->maybeReportException(Landroid/os/OutcomeReceiver;Landroid/os/Bundle;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 362
    return-void

    .line 365
    :cond_7
    nop

    .line 366
    const-string v0, "KEY_RESULT"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 367
    .local v0, "deviceId":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1f

    .line 368
    iget-object v1, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mHandler:Landroid/os/Handler;

    new-instance v2, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda9;

    invoke-direct {v2, p1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda9;-><init>(Landroid/os/OutcomeReceiver;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_29

    .line 371
    :cond_1f
    iget-object v1, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mHandler:Landroid/os/Handler;

    new-instance v2, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda10;

    invoke-direct {v2, p1, v0}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda10;-><init>(Landroid/os/OutcomeReceiver;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 373
    :goto_29
    return-void
.end method

.method static synthetic lambda$isDeviceLocked$11(Landroid/os/OutcomeReceiver;Z)V
    .registers 3
    .param p0, "callback"    # Landroid/os/OutcomeReceiver;
    .param p1, "isLocked"    # Z

    .line 345
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p0, v0}, Landroid/os/OutcomeReceiver;->onResult(Ljava/lang/Object;)V

    return-void
.end method

.method private synthetic lambda$isDeviceLocked$12(Landroid/os/OutcomeReceiver;Landroid/os/Bundle;)V
    .registers 6
    .param p1, "callback"    # Landroid/os/OutcomeReceiver;
    .param p2, "result"    # Landroid/os/Bundle;

    .line 339
    invoke-direct {p0, p1, p2}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->maybeReportException(Landroid/os/OutcomeReceiver;Landroid/os/Bundle;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 340
    return-void

    .line 343
    :cond_7
    nop

    .line 344
    const-string v0, "KEY_RESULT"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    .line 345
    .local v0, "isLocked":Z
    iget-object v1, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mHandler:Landroid/os/Handler;

    new-instance v2, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda24;

    invoke-direct {v2, p1, v0}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda24;-><init>(Landroid/os/OutcomeReceiver;Z)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 346
    return-void
.end method

.method static synthetic lambda$lockDevice$7(Landroid/os/OutcomeReceiver;)V
    .registers 2
    .param p0, "callback"    # Landroid/os/OutcomeReceiver;

    .line 303
    const/4 v0, 0x0

    invoke-interface {p0, v0}, Landroid/os/OutcomeReceiver;->onResult(Ljava/lang/Object;)V

    return-void
.end method

.method private synthetic lambda$lockDevice$8(Landroid/os/OutcomeReceiver;Landroid/os/Bundle;)V
    .registers 5
    .param p1, "callback"    # Landroid/os/OutcomeReceiver;
    .param p2, "result"    # Landroid/os/Bundle;

    .line 299
    invoke-direct {p0, p1, p2}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->maybeReportException(Landroid/os/OutcomeReceiver;Landroid/os/Bundle;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 300
    return-void

    .line 303
    :cond_7
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda6;

    invoke-direct {v1, p1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda6;-><init>(Landroid/os/OutcomeReceiver;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 304
    return-void
.end method

.method static synthetic lambda$maybeReportException$6(Landroid/os/OutcomeReceiver;Landroid/devicelock/ParcelableException;)V
    .registers 2
    .param p0, "callback"    # Landroid/os/OutcomeReceiver;
    .param p1, "parcelableException"    # Landroid/devicelock/ParcelableException;

    .line 289
    invoke-interface {p0, p1}, Landroid/os/OutcomeReceiver;->onError(Ljava/lang/Throwable;)V

    return-void
.end method

.method private synthetic lambda$new$0()V
    .registers 3

    .line 79
    const-string v0, "DeviceLockControllerConnectorImpl"

    const-string v1, "Unbinding DeviceLockControllerService"

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    invoke-virtual {p0}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->unbind()V

    .line 81
    return-void
.end method

.method static synthetic lambda$onAppCrashed$24(Landroid/os/OutcomeReceiver;)V
    .registers 2
    .param p0, "callback"    # Landroid/os/OutcomeReceiver;

    .line 472
    const/4 v0, 0x0

    invoke-interface {p0, v0}, Landroid/os/OutcomeReceiver;->onResult(Ljava/lang/Object;)V

    return-void
.end method

.method private synthetic lambda$onAppCrashed$25(Landroid/os/OutcomeReceiver;Landroid/os/Bundle;)V
    .registers 5
    .param p1, "callback"    # Landroid/os/OutcomeReceiver;
    .param p2, "result"    # Landroid/os/Bundle;

    .line 468
    invoke-direct {p0, p1, p2}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->maybeReportException(Landroid/os/OutcomeReceiver;Landroid/os/Bundle;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 469
    return-void

    .line 472
    :cond_7
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda2;

    invoke-direct {v1, p1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda2;-><init>(Landroid/os/OutcomeReceiver;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 473
    return-void
.end method

.method static synthetic lambda$onUserSetupCompleted$22(Landroid/os/OutcomeReceiver;)V
    .registers 2
    .param p0, "callback"    # Landroid/os/OutcomeReceiver;

    .line 452
    const/4 v0, 0x0

    invoke-interface {p0, v0}, Landroid/os/OutcomeReceiver;->onResult(Ljava/lang/Object;)V

    return-void
.end method

.method private synthetic lambda$onUserSetupCompleted$23(Landroid/os/OutcomeReceiver;Landroid/os/Bundle;)V
    .registers 5
    .param p1, "callback"    # Landroid/os/OutcomeReceiver;
    .param p2, "result"    # Landroid/os/Bundle;

    .line 448
    invoke-direct {p0, p1, p2}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->maybeReportException(Landroid/os/OutcomeReceiver;Landroid/os/Bundle;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 449
    return-void

    .line 452
    :cond_7
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda16;

    invoke-direct {v1, p1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda16;-><init>(Landroid/os/OutcomeReceiver;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 453
    return-void
.end method

.method static synthetic lambda$onUserSwitching$18(Landroid/os/OutcomeReceiver;)V
    .registers 2
    .param p0, "callback"    # Landroid/os/OutcomeReceiver;

    .line 412
    const/4 v0, 0x0

    invoke-interface {p0, v0}, Landroid/os/OutcomeReceiver;->onResult(Ljava/lang/Object;)V

    return-void
.end method

.method private synthetic lambda$onUserSwitching$19(Landroid/os/OutcomeReceiver;Landroid/os/Bundle;)V
    .registers 5
    .param p1, "callback"    # Landroid/os/OutcomeReceiver;
    .param p2, "result"    # Landroid/os/Bundle;

    .line 408
    invoke-direct {p0, p1, p2}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->maybeReportException(Landroid/os/OutcomeReceiver;Landroid/os/Bundle;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 409
    return-void

    .line 412
    :cond_7
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda3;

    invoke-direct {v1, p1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda3;-><init>(Landroid/os/OutcomeReceiver;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 413
    return-void
.end method

.method static synthetic lambda$onUserUnlocked$20(Landroid/os/OutcomeReceiver;)V
    .registers 2
    .param p0, "callback"    # Landroid/os/OutcomeReceiver;

    .line 432
    const/4 v0, 0x0

    invoke-interface {p0, v0}, Landroid/os/OutcomeReceiver;->onResult(Ljava/lang/Object;)V

    return-void
.end method

.method private synthetic lambda$onUserUnlocked$21(Landroid/os/OutcomeReceiver;Landroid/os/Bundle;)V
    .registers 5
    .param p1, "callback"    # Landroid/os/OutcomeReceiver;
    .param p2, "result"    # Landroid/os/Bundle;

    .line 428
    invoke-direct {p0, p1, p2}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->maybeReportException(Landroid/os/OutcomeReceiver;Landroid/os/Bundle;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 429
    return-void

    .line 432
    :cond_7
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda18;

    invoke-direct {v1, p1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda18;-><init>(Landroid/os/OutcomeReceiver;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 433
    return-void
.end method

.method private synthetic lambda$unlockDevice$10(Landroid/os/OutcomeReceiver;Landroid/os/Bundle;)V
    .registers 5
    .param p1, "callback"    # Landroid/os/OutcomeReceiver;
    .param p2, "result"    # Landroid/os/Bundle;

    .line 319
    invoke-direct {p0, p1, p2}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->maybeReportException(Landroid/os/OutcomeReceiver;Landroid/os/Bundle;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 320
    return-void

    .line 323
    :cond_7
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda22;

    invoke-direct {v1, p1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda22;-><init>(Landroid/os/OutcomeReceiver;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 324
    return-void
.end method

.method static synthetic lambda$unlockDevice$9(Landroid/os/OutcomeReceiver;)V
    .registers 2
    .param p0, "callback"    # Landroid/os/OutcomeReceiver;

    .line 323
    const/4 v0, 0x0

    invoke-interface {p0, v0}, Landroid/os/OutcomeReceiver;->onResult(Ljava/lang/Object;)V

    return-void
.end method

.method private maybeReportException(Landroid/os/OutcomeReceiver;Landroid/os/Bundle;)Z
    .registers 6
    .param p2, "bundle"    # Landroid/os/Bundle;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/OutcomeReceiver<",
            "*",
            "Ljava/lang/Exception;",
            ">;",
            "Landroid/os/Bundle;",
            ")Z"
        }
    .end annotation

    .line 284
    .local p1, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<*Ljava/lang/Exception;>;"
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    .line 285
    const-class v0, Landroid/devicelock/ParcelableException;

    .line 286
    const-string v1, "KEY_PARCELABLE_EXCEPTION"

    invoke-virtual {p2, v1, v0}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;Ljava/lang/Class;)Ljava/io/Serializable;

    move-result-object v0

    check-cast v0, Landroid/devicelock/ParcelableException;

    .line 288
    .local v0, "parcelableException":Landroid/devicelock/ParcelableException;
    if-eqz v0, :cond_23

    .line 289
    iget-object v1, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mHandler:Landroid/os/Handler;

    new-instance v2, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda12;

    invoke-direct {v2, p1, v0}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda12;-><init>(Landroid/os/OutcomeReceiver;Landroid/devicelock/ParcelableException;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 290
    const/4 v1, 0x1

    return v1

    .line 293
    :cond_23
    const/4 v1, 0x0

    return v1
.end method

.method private unbindLocked()V
    .registers 3

    .line 255
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mServiceConnection:Landroid/content/ServiceConnection;

    if-nez v0, :cond_5

    .line 256
    return-void

    .line 259
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unbinding "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mComponentName:Landroid/content/ComponentName;

    invoke-virtual {v1}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DeviceLockControllerConnectorImpl"

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 261
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mServiceConnection:Landroid/content/ServiceConnection;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    .line 263
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mDeviceLockControllerService:Lcom/android/devicelockcontroller/IDeviceLockControllerService;

    .line 264
    iput-object v0, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mServiceConnection:Landroid/content/ServiceConnection;

    .line 265
    return-void
.end method


# virtual methods
.method public clearDeviceRestrictions(Landroid/os/OutcomeReceiver;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Void;",
            "Ljava/lang/Exception;",
            ">;)V"
        }
    .end annotation

    .line 387
    .local p1, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/Void;Ljava/lang/Exception;>;"
    new-instance v0, Landroid/os/RemoteCallback;

    new-instance v1, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda20;

    invoke-direct {v1, p0, p1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda20;-><init>(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;Landroid/os/OutcomeReceiver;)V

    invoke-direct {p0, p1, v1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->checkTimeout(Landroid/os/OutcomeReceiver;Landroid/os/RemoteCallback$OnResultListener;)Landroid/os/RemoteCallback$OnResultListener;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/RemoteCallback;-><init>(Landroid/os/RemoteCallback$OnResultListener;)V

    .line 395
    .local v0, "remoteCallback":Landroid/os/RemoteCallback;
    new-instance v1, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$5;

    invoke-direct {v1, p0, v0}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$5;-><init>(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;Landroid/os/RemoteCallback;)V

    invoke-direct {p0, v1, p1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->callControllerApi(Ljava/util/concurrent/Callable;Landroid/os/OutcomeReceiver;)V

    .line 403
    return-void
.end method

.method public getDeviceId(Landroid/os/OutcomeReceiver;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/String;",
            "Ljava/lang/Exception;",
            ">;)V"
        }
    .end annotation

    .line 360
    .local p1, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/String;Ljava/lang/Exception;>;"
    new-instance v0, Landroid/os/RemoteCallback;

    new-instance v1, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda25;

    invoke-direct {v1, p0, p1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda25;-><init>(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;Landroid/os/OutcomeReceiver;)V

    invoke-direct {p0, p1, v1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->checkTimeout(Landroid/os/OutcomeReceiver;Landroid/os/RemoteCallback$OnResultListener;)Landroid/os/RemoteCallback$OnResultListener;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/RemoteCallback;-><init>(Landroid/os/RemoteCallback$OnResultListener;)V

    .line 375
    .local v0, "remoteCallback":Landroid/os/RemoteCallback;
    new-instance v1, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$4;

    invoke-direct {v1, p0, v0}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$4;-><init>(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;Landroid/os/RemoteCallback;)V

    invoke-direct {p0, v1, p1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->callControllerApi(Ljava/util/concurrent/Callable;Landroid/os/OutcomeReceiver;)V

    .line 383
    return-void
.end method

.method public isDeviceLocked(Landroid/os/OutcomeReceiver;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Boolean;",
            "Ljava/lang/Exception;",
            ">;)V"
        }
    .end annotation

    .line 338
    .local p1, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/Boolean;Ljava/lang/Exception;>;"
    new-instance v0, Landroid/os/RemoteCallback;

    new-instance v1, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda15;

    invoke-direct {v1, p0, p1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda15;-><init>(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;Landroid/os/OutcomeReceiver;)V

    invoke-direct {p0, p1, v1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->checkTimeout(Landroid/os/OutcomeReceiver;Landroid/os/RemoteCallback$OnResultListener;)Landroid/os/RemoteCallback$OnResultListener;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/RemoteCallback;-><init>(Landroid/os/RemoteCallback$OnResultListener;)V

    .line 348
    .local v0, "remoteCallback":Landroid/os/RemoteCallback;
    new-instance v1, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$3;

    invoke-direct {v1, p0, v0}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$3;-><init>(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;Landroid/os/RemoteCallback;)V

    invoke-direct {p0, v1, p1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->callControllerApi(Ljava/util/concurrent/Callable;Landroid/os/OutcomeReceiver;)V

    .line 356
    return-void
.end method

.method public lockDevice(Landroid/os/OutcomeReceiver;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Void;",
            "Ljava/lang/Exception;",
            ">;)V"
        }
    .end annotation

    .line 298
    .local p1, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/Void;Ljava/lang/Exception;>;"
    new-instance v0, Landroid/os/RemoteCallback;

    new-instance v1, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda14;

    invoke-direct {v1, p0, p1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda14;-><init>(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;Landroid/os/OutcomeReceiver;)V

    invoke-direct {p0, p1, v1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->checkTimeout(Landroid/os/OutcomeReceiver;Landroid/os/RemoteCallback$OnResultListener;)Landroid/os/RemoteCallback$OnResultListener;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/RemoteCallback;-><init>(Landroid/os/RemoteCallback$OnResultListener;)V

    .line 306
    .local v0, "remoteCallback":Landroid/os/RemoteCallback;
    new-instance v1, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$1;

    invoke-direct {v1, p0, v0}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$1;-><init>(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;Landroid/os/RemoteCallback;)V

    invoke-direct {p0, v1, p1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->callControllerApi(Ljava/util/concurrent/Callable;Landroid/os/OutcomeReceiver;)V

    .line 314
    return-void
.end method

.method public onAppCrashed(ZLandroid/os/OutcomeReceiver;)V
    .registers 5
    .param p1, "isKiosk"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Void;",
            "Ljava/lang/Exception;",
            ">;)V"
        }
    .end annotation

    .line 467
    .local p2, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/Void;Ljava/lang/Exception;>;"
    new-instance v0, Landroid/os/RemoteCallback;

    new-instance v1, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p2}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;Landroid/os/OutcomeReceiver;)V

    invoke-direct {p0, p2, v1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->checkTimeout(Landroid/os/OutcomeReceiver;Landroid/os/RemoteCallback$OnResultListener;)Landroid/os/RemoteCallback$OnResultListener;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/RemoteCallback;-><init>(Landroid/os/RemoteCallback$OnResultListener;)V

    .line 475
    .local v0, "remoteCallback":Landroid/os/RemoteCallback;
    new-instance v1, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$9;

    invoke-direct {v1, p0, p1, v0}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$9;-><init>(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;ZLandroid/os/RemoteCallback;)V

    invoke-direct {p0, v1, p2}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->callControllerApi(Ljava/util/concurrent/Callable;Landroid/os/OutcomeReceiver;)V

    .line 483
    return-void
.end method

.method public onUserSetupCompleted(Landroid/os/OutcomeReceiver;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Void;",
            "Ljava/lang/Exception;",
            ">;)V"
        }
    .end annotation

    .line 447
    .local p1, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/Void;Ljava/lang/Exception;>;"
    new-instance v0, Landroid/os/RemoteCallback;

    new-instance v1, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda23;

    invoke-direct {v1, p0, p1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda23;-><init>(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;Landroid/os/OutcomeReceiver;)V

    invoke-direct {p0, p1, v1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->checkTimeout(Landroid/os/OutcomeReceiver;Landroid/os/RemoteCallback$OnResultListener;)Landroid/os/RemoteCallback$OnResultListener;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/RemoteCallback;-><init>(Landroid/os/RemoteCallback$OnResultListener;)V

    .line 455
    .local v0, "remoteCallback":Landroid/os/RemoteCallback;
    new-instance v1, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$8;

    invoke-direct {v1, p0, v0}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$8;-><init>(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;Landroid/os/RemoteCallback;)V

    invoke-direct {p0, v1, p1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->callControllerApi(Ljava/util/concurrent/Callable;Landroid/os/OutcomeReceiver;)V

    .line 463
    return-void
.end method

.method public onUserSwitching(Landroid/os/OutcomeReceiver;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Void;",
            "Ljava/lang/Exception;",
            ">;)V"
        }
    .end annotation

    .line 407
    .local p1, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/Void;Ljava/lang/Exception;>;"
    new-instance v0, Landroid/os/RemoteCallback;

    new-instance v1, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;Landroid/os/OutcomeReceiver;)V

    invoke-direct {p0, p1, v1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->checkTimeout(Landroid/os/OutcomeReceiver;Landroid/os/RemoteCallback$OnResultListener;)Landroid/os/RemoteCallback$OnResultListener;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/RemoteCallback;-><init>(Landroid/os/RemoteCallback$OnResultListener;)V

    .line 415
    .local v0, "remoteCallback":Landroid/os/RemoteCallback;
    new-instance v1, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$6;

    invoke-direct {v1, p0, v0}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$6;-><init>(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;Landroid/os/RemoteCallback;)V

    invoke-direct {p0, v1, p1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->callControllerApi(Ljava/util/concurrent/Callable;Landroid/os/OutcomeReceiver;)V

    .line 423
    return-void
.end method

.method public onUserUnlocked(Landroid/os/OutcomeReceiver;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Void;",
            "Ljava/lang/Exception;",
            ">;)V"
        }
    .end annotation

    .line 427
    .local p1, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/Void;Ljava/lang/Exception;>;"
    new-instance v0, Landroid/os/RemoteCallback;

    new-instance v1, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;Landroid/os/OutcomeReceiver;)V

    invoke-direct {p0, p1, v1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->checkTimeout(Landroid/os/OutcomeReceiver;Landroid/os/RemoteCallback$OnResultListener;)Landroid/os/RemoteCallback$OnResultListener;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/RemoteCallback;-><init>(Landroid/os/RemoteCallback$OnResultListener;)V

    .line 435
    .local v0, "remoteCallback":Landroid/os/RemoteCallback;
    new-instance v1, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$7;

    invoke-direct {v1, p0, v0}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$7;-><init>(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;Landroid/os/RemoteCallback;)V

    invoke-direct {p0, v1, p1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->callControllerApi(Ljava/util/concurrent/Callable;Landroid/os/OutcomeReceiver;)V

    .line 443
    return-void
.end method

.method public unbind()V
    .registers 3

    .line 269
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 270
    :try_start_3
    invoke-direct {p0}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->unbindLocked()V

    .line 271
    monitor-exit v0

    .line 272
    return-void

    .line 271
    :catchall_8
    move-exception v1

    monitor-exit v0
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_8

    throw v1
.end method

.method public unlockDevice(Landroid/os/OutcomeReceiver;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Void;",
            "Ljava/lang/Exception;",
            ">;)V"
        }
    .end annotation

    .line 318
    .local p1, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/Void;Ljava/lang/Exception;>;"
    new-instance v0, Landroid/os/RemoteCallback;

    new-instance v1, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda13;

    invoke-direct {v1, p0, p1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$$ExternalSyntheticLambda13;-><init>(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;Landroid/os/OutcomeReceiver;)V

    invoke-direct {p0, p1, v1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->checkTimeout(Landroid/os/OutcomeReceiver;Landroid/os/RemoteCallback$OnResultListener;)Landroid/os/RemoteCallback$OnResultListener;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/RemoteCallback;-><init>(Landroid/os/RemoteCallback$OnResultListener;)V

    .line 326
    .local v0, "remoteCallback":Landroid/os/RemoteCallback;
    new-instance v1, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$2;

    invoke-direct {v1, p0, v0}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$2;-><init>(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;Landroid/os/RemoteCallback;)V

    invoke-direct {p0, v1, p1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->callControllerApi(Ljava/util/concurrent/Callable;Landroid/os/OutcomeReceiver;)V

    .line 334
    return-void
.end method
