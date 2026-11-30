.class public Lcom/android/server/biometrics/sensors/BiometricStateCallback;
.super Ljava/lang/Object;
.source "BiometricStateCallback.java"

# interfaces
.implements Lcom/android/server/biometrics/sensors/ClientMonitorCallback;
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Lcom/android/server/biometrics/sensors/BiometricServiceProvider<",
        "TP;>;P:",
        "Landroid/hardware/biometrics/SensorPropertiesInternal;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/android/server/biometrics/sensors/ClientMonitorCallback;",
        "Landroid/os/IBinder$DeathRecipient;"
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "BiometricStateCallback"


# instance fields
.field private mBiometricState:I

.field private final mBiometricStateListeners:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Landroid/hardware/biometrics/IBiometricStateListener;",
            ">;"
        }
    .end annotation
.end field

.field private final mListeners:Landroid/util/ArrayMap;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mListeners"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Landroid/os/IBinder;",
            "Landroid/hardware/biometrics/IBiometricStateListener;",
            ">;"
        }
    .end annotation
.end field

.field private mProviders:Ljava/util/List;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation
.end field

.field private final mUserManager:Landroid/os/UserManager;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$gra2Sznc6rayrA1p1NXhswU9tqo(Landroid/os/IBinder;Landroid/hardware/biometrics/IBiometricStateListener;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/biometrics/sensors/BiometricStateCallback;->lambda$binderDied$0(Landroid/os/IBinder;Landroid/hardware/biometrics/IBiometricStateListener;)Z

    move-result p0

    return p0
.end method

.method public constructor <init>(Landroid/os/UserManager;)V
    .registers 3
    .param p1, "userManager"    # Landroid/os/UserManager;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 71
    .local p0, "this":Lcom/android/server/biometrics/sensors/BiometricStateCallback;, "Lcom/android/server/biometrics/sensors/BiometricStateCallback<TT;TP;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/biometrics/sensors/BiometricStateCallback;->mBiometricStateListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 63
    nop

    .line 64
    invoke-static {}, Ljava/util/List;->of()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/biometrics/sensors/BiometricStateCallback;->mProviders:Ljava/util/List;

    .line 266
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/biometrics/sensors/BiometricStateCallback;->mListeners:Landroid/util/ArrayMap;

    .line 72
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/server/biometrics/sensors/BiometricStateCallback;->mBiometricState:I

    .line 73
    iput-object p1, p0, Lcom/android/server/biometrics/sensors/BiometricStateCallback;->mUserManager:Landroid/os/UserManager;

    .line 74
    return-void
.end method

.method private declared-synchronized broadcastCurrentEnrollmentState(Landroid/hardware/biometrics/IBiometricStateListener;)V
    .registers 11
    .param p1, "listener"    # Landroid/hardware/biometrics/IBiometricStateListener;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .local p0, "this":Lcom/android/server/biometrics/sensors/BiometricStateCallback;, "Lcom/android/server/biometrics/sensors/BiometricStateCallback<TT;TP;>;"
    monitor-enter p0

    .line 177
    :try_start_1
    iget-object v0, p0, Lcom/android/server/biometrics/sensors/BiometricStateCallback;->mProviders:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/biometrics/sensors/BiometricServiceProvider;

    .line 178
    .local v1, "provider":Lcom/android/server/biometrics/sensors/BiometricServiceProvider;, "TT;"
    invoke-interface {v1}, Lcom/android/server/biometrics/sensors/BiometricServiceProvider;->getSensorProperties()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/hardware/biometrics/SensorPropertiesInternal;

    .line 179
    .local v3, "prop":Landroid/hardware/biometrics/SensorPropertiesInternal;
    iget-object v4, p0, Lcom/android/server/biometrics/sensors/BiometricStateCallback;->mUserManager:Landroid/os/UserManager;

    invoke-virtual {v4}, Landroid/os/UserManager;->getAliveUsers()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_31
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_59

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/pm/UserInfo;

    .line 180
    .local v5, "userInfo":Landroid/content/pm/UserInfo;
    iget v6, v3, Landroid/hardware/biometrics/SensorPropertiesInternal;->sensorId:I

    iget v7, v5, Landroid/content/pm/UserInfo;->id:I

    invoke-interface {v1, v6, v7}, Lcom/android/server/biometrics/sensors/BiometricServiceProvider;->hasEnrollments(II)Z

    move-result v6

    .line 181
    .local v6, "enrolled":Z
    if-eqz p1, :cond_51

    .line 182
    iget v7, v5, Landroid/content/pm/UserInfo;->id:I

    iget v8, v3, Landroid/hardware/biometrics/SensorPropertiesInternal;->sensorId:I

    invoke-direct {p0, p1, v7, v8, v6}, Lcom/android/server/biometrics/sensors/BiometricStateCallback;->notifyEnrollmentStateChanged(Landroid/hardware/biometrics/IBiometricStateListener;IIZ)V

    goto :goto_58

    .line 176
    .end local v1    # "provider":Lcom/android/server/biometrics/sensors/BiometricServiceProvider;, "TT;"
    .end local v3    # "prop":Landroid/hardware/biometrics/SensorPropertiesInternal;
    .end local v5    # "userInfo":Landroid/content/pm/UserInfo;
    .end local v6    # "enrolled":Z
    .end local p0    # "this":Lcom/android/server/biometrics/sensors/BiometricStateCallback;, "Lcom/android/server/biometrics/sensors/BiometricStateCallback<TT;TP;>;"
    .end local p1    # "listener":Landroid/hardware/biometrics/IBiometricStateListener;
    :catchall_4f
    move-exception p1

    goto :goto_5f

    .line 185
    .restart local v1    # "provider":Lcom/android/server/biometrics/sensors/BiometricServiceProvider;, "TT;"
    .restart local v3    # "prop":Landroid/hardware/biometrics/SensorPropertiesInternal;
    .restart local v5    # "userInfo":Landroid/content/pm/UserInfo;
    .restart local v6    # "enrolled":Z
    .restart local p1    # "listener":Landroid/hardware/biometrics/IBiometricStateListener;
    :cond_51
    iget v7, v5, Landroid/content/pm/UserInfo;->id:I

    iget v8, v3, Landroid/hardware/biometrics/SensorPropertiesInternal;->sensorId:I

    invoke-direct {p0, v7, v8, v6}, Lcom/android/server/biometrics/sensors/BiometricStateCallback;->notifyAllEnrollmentStateChanged(IIZ)V
    :try_end_58
    .catchall {:try_start_1 .. :try_end_58} :catchall_4f

    .line 188
    .end local v5    # "userInfo":Landroid/content/pm/UserInfo;
    .end local v6    # "enrolled":Z
    :goto_58
    goto :goto_31

    .line 179
    :cond_59
    nop

    .line 189
    .end local v3    # "prop":Landroid/hardware/biometrics/SensorPropertiesInternal;
    goto :goto_1b

    .line 178
    :cond_5b
    nop

    .line 190
    .end local v1    # "provider":Lcom/android/server/biometrics/sensors/BiometricServiceProvider;, "TT;"
    goto :goto_7

    .line 191
    :cond_5d
    monitor-exit p0

    return-void

    .line 176
    .end local p1    # "listener":Landroid/hardware/biometrics/IBiometricStateListener;
    :goto_5f
    monitor-exit p0

    throw p1
.end method

.method private static synthetic lambda$binderDied$0(Landroid/os/IBinder;Landroid/hardware/biometrics/IBiometricStateListener;)Z
    .registers 3
    .param p0, "who"    # Landroid/os/IBinder;
    .param p1, "listener"    # Landroid/hardware/biometrics/IBiometricStateListener;

    .line 217
    invoke-interface {p1}, Landroid/hardware/biometrics/IBiometricStateListener;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-interface {v0, p0}, Landroid/os/IBinder;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private notifyAllEnrollmentStateChanged(IIZ)V
    .registers 6
    .param p1, "userId"    # I
    .param p2, "sensorId"    # I
    .param p3, "hasEnrollments"    # Z

    .line 195
    .local p0, "this":Lcom/android/server/biometrics/sensors/BiometricStateCallback;, "Lcom/android/server/biometrics/sensors/BiometricStateCallback<TT;TP;>;"
    iget-object v0, p0, Lcom/android/server/biometrics/sensors/BiometricStateCallback;->mBiometricStateListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/biometrics/IBiometricStateListener;

    .line 196
    .local v1, "listener":Landroid/hardware/biometrics/IBiometricStateListener;
    invoke-direct {p0, v1, p1, p2, p3}, Lcom/android/server/biometrics/sensors/BiometricStateCallback;->notifyEnrollmentStateChanged(Landroid/hardware/biometrics/IBiometricStateListener;IIZ)V

    .line 197
    .end local v1    # "listener":Landroid/hardware/biometrics/IBiometricStateListener;
    goto :goto_6

    .line 198
    :cond_16
    return-void
.end method

.method private notifyAuthenticationStateListeners(I)V
    .registers 7
    .param p1, "newState"    # I
        .annotation build Lcom/android/server/biometrics/sensors/AuthenticationClient$State;
        .end annotation
    .end param

    .line 237
    .local p0, "this":Lcom/android/server/biometrics/sensors/BiometricStateCallback;, "Lcom/android/server/biometrics/sensors/BiometricStateCallback<TT;TP;>;"
    iget-object v0, p0, Lcom/android/server/biometrics/sensors/BiometricStateCallback;->mBiometricStateListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/biometrics/IBiometricStateListener;

    .line 239
    .local v1, "listener":Landroid/hardware/biometrics/IBiometricStateListener;
    :try_start_12
    invoke-interface {v1, p1}, Landroid/hardware/biometrics/IBiometricStateListener;->onAuthenticationStateChanged(I)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_12 .. :try_end_15} :catch_16

    .line 242
    goto :goto_1e

    .line 240
    :catch_16
    move-exception v2

    .line 241
    .local v2, "e":Landroid/os/RemoteException;
    const-string v3, "BiometricStateCallback"

    const-string v4, "Remote exception in fingerprint auth state change"

    invoke-static {v3, v4, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 243
    .end local v1    # "listener":Landroid/hardware/biometrics/IBiometricStateListener;
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_1e
    goto :goto_6

    .line 244
    :cond_1f
    return-void
.end method

.method private notifyBiometricStateListeners(I)V
    .registers 7
    .param p1, "newState"    # I

    .line 138
    .local p0, "this":Lcom/android/server/biometrics/sensors/BiometricStateCallback;, "Lcom/android/server/biometrics/sensors/BiometricStateCallback<TT;TP;>;"
    iget-object v0, p0, Lcom/android/server/biometrics/sensors/BiometricStateCallback;->mBiometricStateListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/biometrics/IBiometricStateListener;

    .line 140
    .local v1, "listener":Landroid/hardware/biometrics/IBiometricStateListener;
    :try_start_12
    invoke-interface {v1, p1}, Landroid/hardware/biometrics/IBiometricStateListener;->onStateChanged(I)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_12 .. :try_end_15} :catch_16

    .line 143
    goto :goto_1e

    .line 141
    :catch_16
    move-exception v2

    .line 142
    .local v2, "e":Landroid/os/RemoteException;
    const-string v3, "BiometricStateCallback"

    const-string v4, "Remote exception in biometric state change"

    invoke-static {v3, v4, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 144
    .end local v1    # "listener":Landroid/hardware/biometrics/IBiometricStateListener;
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_1e
    goto :goto_6

    .line 145
    :cond_1f
    return-void
.end method

.method private notifyEnrollmentStateChanged(Landroid/hardware/biometrics/IBiometricStateListener;IIZ)V
    .registers 8
    .param p1, "listener"    # Landroid/hardware/biometrics/IBiometricStateListener;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "userId"    # I
    .param p3, "sensorId"    # I
    .param p4, "hasEnrollments"    # Z

    .line 203
    .local p0, "this":Lcom/android/server/biometrics/sensors/BiometricStateCallback;, "Lcom/android/server/biometrics/sensors/BiometricStateCallback<TT;TP;>;"
    :try_start_0
    invoke-interface {p1, p2, p3, p4}, Landroid/hardware/biometrics/IBiometricStateListener;->onEnrollmentsChanged(IIZ)V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_3} :catch_4

    .line 206
    goto :goto_c

    .line 204
    :catch_4
    move-exception v0

    .line 205
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "BiometricStateCallback"

    const-string v2, "Remote exception"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 207
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_c
    return-void
.end method


# virtual methods
.method public binderDied()V
    .registers 1

    .line 212
    .local p0, "this":Lcom/android/server/biometrics/sensors/BiometricStateCallback;, "Lcom/android/server/biometrics/sensors/BiometricStateCallback<TT;TP;>;"
    return-void
.end method

.method public binderDied(Landroid/os/IBinder;)V
    .registers 5
    .param p1, "who"    # Landroid/os/IBinder;

    .line 216
    .local p0, "this":Lcom/android/server/biometrics/sensors/BiometricStateCallback;, "Lcom/android/server/biometrics/sensors/BiometricStateCallback<TT;TP;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Callback binder died: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BiometricStateCallback"

    invoke-static {v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 217
    iget-object v0, p0, Lcom/android/server/biometrics/sensors/BiometricStateCallback;->mBiometricStateListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v2, Lcom/android/server/biometrics/sensors/BiometricStateCallback$$ExternalSyntheticLambda0;

    invoke-direct {v2, p1}, Lcom/android/server/biometrics/sensors/BiometricStateCallback$$ExternalSyntheticLambda0;-><init>(Landroid/os/IBinder;)V

    invoke-virtual {v0, v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->removeIf(Ljava/util/function/Predicate;)Z

    move-result v0

    if-eqz v0, :cond_38

    .line 218
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Removed dead listener for "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3d

    .line 220
    :cond_38
    const-string v0, "No dead listeners found"

    invoke-static {v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 222
    :goto_3d
    return-void
.end method

.method public getBiometricState()I
    .registers 2

    .line 89
    .local p0, "this":Lcom/android/server/biometrics/sensors/BiometricStateCallback;, "Lcom/android/server/biometrics/sensors/BiometricStateCallback<TT;TP;>;"
    iget v0, p0, Lcom/android/server/biometrics/sensors/BiometricStateCallback;->mBiometricState:I

    return v0
.end method

.method public getBiometricStateListeners()Ljava/util/concurrent/CopyOnWriteArrayList;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Landroid/hardware/biometrics/IBiometricStateListener;",
            ">;"
        }
    .end annotation

    .line 272
    .local p0, "this":Lcom/android/server/biometrics/sensors/BiometricStateCallback;, "Lcom/android/server/biometrics/sensors/BiometricStateCallback<TT;TP;>;"
    iget-object v0, p0, Lcom/android/server/biometrics/sensors/BiometricStateCallback;->mBiometricStateListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object v0
.end method

.method public getBiometricStateListenersMap()Landroid/util/ArrayMap;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/ArrayMap<",
            "Landroid/os/IBinder;",
            "Landroid/hardware/biometrics/IBiometricStateListener;",
            ">;"
        }
    .end annotation

    .line 276
    .local p0, "this":Lcom/android/server/biometrics/sensors/BiometricStateCallback;, "Lcom/android/server/biometrics/sensors/BiometricStateCallback<TT;TP;>;"
    iget-object v0, p0, Lcom/android/server/biometrics/sensors/BiometricStateCallback;->mListeners:Landroid/util/ArrayMap;

    return-object v0
.end method

.method public onBiometricAction(I)V
    .registers 7
    .param p1, "action"    # I

    .line 149
    .local p0, "this":Lcom/android/server/biometrics/sensors/BiometricStateCallback;, "Lcom/android/server/biometrics/sensors/BiometricStateCallback<TT;TP;>;"
    iget-object v0, p0, Lcom/android/server/biometrics/sensors/BiometricStateCallback;->mBiometricStateListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/biometrics/IBiometricStateListener;

    .line 151
    .local v1, "listener":Landroid/hardware/biometrics/IBiometricStateListener;
    :try_start_12
    invoke-interface {v1, p1}, Landroid/hardware/biometrics/IBiometricStateListener;->onBiometricAction(I)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_12 .. :try_end_15} :catch_16

    .line 154
    goto :goto_1e

    .line 152
    :catch_16
    move-exception v2

    .line 153
    .local v2, "e":Landroid/os/RemoteException;
    const-string v3, "BiometricStateCallback"

    const-string v4, "Remote exception in onBiometricAction"

    invoke-static {v3, v4, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 155
    .end local v1    # "listener":Landroid/hardware/biometrics/IBiometricStateListener;
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_1e
    goto :goto_6

    .line 156
    :cond_1f
    return-void
.end method

.method public onClientFinished(Lcom/android/server/biometrics/sensors/BaseClientMonitor;Z)V
    .registers 8
    .param p1, "client"    # Lcom/android/server/biometrics/sensors/BaseClientMonitor;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "success"    # Z

    .line 119
    .local p0, "this":Lcom/android/server/biometrics/sensors/BiometricStateCallback;, "Lcom/android/server/biometrics/sensors/BiometricStateCallback<TT;TP;>;"
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/server/biometrics/sensors/BiometricStateCallback;->mBiometricState:I

    .line 120
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Client finished, state updated to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/biometrics/sensors/BiometricStateCallback;->mBiometricState:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", client "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BiometricStateCallback"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 123
    instance-of v0, p1, Lcom/android/server/biometrics/sensors/EnrollmentModifier;

    if-eqz v0, :cond_53

    .line 124
    move-object v0, p1

    check-cast v0, Lcom/android/server/biometrics/sensors/EnrollmentModifier;

    .line 125
    .local v0, "enrollmentModifier":Lcom/android/server/biometrics/sensors/EnrollmentModifier;
    invoke-interface {v0}, Lcom/android/server/biometrics/sensors/EnrollmentModifier;->hasEnrollmentStateChanged()Z

    move-result v2

    .line 126
    .local v2, "enrollmentStateChanged":Z
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Enrollment state changed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 127
    if-eqz v2, :cond_53

    .line 128
    invoke-virtual {p1}, Lcom/android/server/biometrics/sensors/BaseClientMonitor;->getTargetUserId()I

    move-result v1

    .line 129
    invoke-virtual {p1}, Lcom/android/server/biometrics/sensors/BaseClientMonitor;->getSensorId()I

    move-result v3

    .line 130
    invoke-interface {v0}, Lcom/android/server/biometrics/sensors/EnrollmentModifier;->hasEnrollments()Z

    move-result v4

    .line 128
    invoke-direct {p0, v1, v3, v4}, Lcom/android/server/biometrics/sensors/BiometricStateCallback;->notifyAllEnrollmentStateChanged(IIZ)V

    .line 134
    .end local v0    # "enrollmentModifier":Lcom/android/server/biometrics/sensors/EnrollmentModifier;
    .end local v2    # "enrollmentStateChanged":Z
    :cond_53
    iget v0, p0, Lcom/android/server/biometrics/sensors/BiometricStateCallback;->mBiometricState:I

    invoke-direct {p0, v0}, Lcom/android/server/biometrics/sensors/BiometricStateCallback;->notifyBiometricStateListeners(I)V

    .line 135
    return-void
.end method

.method public onClientStarted(Lcom/android/server/biometrics/sensors/BaseClientMonitor;)V
    .registers 6
    .param p1, "client"    # Lcom/android/server/biometrics/sensors/BaseClientMonitor;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 94
    .local p0, "this":Lcom/android/server/biometrics/sensors/BiometricStateCallback;, "Lcom/android/server/biometrics/sensors/BiometricStateCallback<TT;TP;>;"
    iget v0, p0, Lcom/android/server/biometrics/sensors/BiometricStateCallback;->mBiometricState:I

    .line 96
    .local v0, "previousBiometricState":I
    instance-of v1, p1, Lcom/android/server/biometrics/sensors/AuthenticationClient;

    const-string v2, "BiometricStateCallback"

    if-eqz v1, :cond_23

    .line 97
    move-object v1, p1

    check-cast v1, Lcom/android/server/biometrics/sensors/AuthenticationClient;

    .line 98
    .local v1, "authClient":Lcom/android/server/biometrics/sensors/AuthenticationClient;, "Lcom/android/server/biometrics/sensors/AuthenticationClient<**>;"
    invoke-virtual {v1}, Lcom/android/server/biometrics/sensors/AuthenticationClient;->isKeyguard()Z

    move-result v3

    if-eqz v3, :cond_15

    .line 99
    const/4 v3, 0x2

    iput v3, p0, Lcom/android/server/biometrics/sensors/BiometricStateCallback;->mBiometricState:I

    goto :goto_22

    .line 100
    :cond_15
    invoke-virtual {v1}, Lcom/android/server/biometrics/sensors/HalClientMonitor;->isBiometricPrompt()Z

    move-result v3

    if-eqz v3, :cond_1f

    .line 101
    const/4 v3, 0x3

    iput v3, p0, Lcom/android/server/biometrics/sensors/BiometricStateCallback;->mBiometricState:I

    goto :goto_22

    .line 103
    :cond_1f
    const/4 v3, 0x4

    iput v3, p0, Lcom/android/server/biometrics/sensors/BiometricStateCallback;->mBiometricState:I

    .line 105
    .end local v1    # "authClient":Lcom/android/server/biometrics/sensors/AuthenticationClient;, "Lcom/android/server/biometrics/sensors/AuthenticationClient<**>;"
    :goto_22
    goto :goto_46

    :cond_23
    instance-of v1, p1, Lcom/android/server/biometrics/sensors/EnrollClient;

    if-eqz v1, :cond_2b

    .line 106
    const/4 v1, 0x1

    iput v1, p0, Lcom/android/server/biometrics/sensors/BiometricStateCallback;->mBiometricState:I

    goto :goto_46

    .line 108
    :cond_2b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Other authentication client: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/android/server/biometrics/Utils;->getClientName(Lcom/android/server/biometrics/sensors/BaseClientMonitor;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 109
    const/4 v1, 0x0

    iput v1, p0, Lcom/android/server/biometrics/sensors/BiometricStateCallback;->mBiometricState:I

    .line 112
    :goto_46
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "State updated from "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " to "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/android/server/biometrics/sensors/BiometricStateCallback;->mBiometricState:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", client "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 114
    iget v1, p0, Lcom/android/server/biometrics/sensors/BiometricStateCallback;->mBiometricState:I

    invoke-direct {p0, v1}, Lcom/android/server/biometrics/sensors/BiometricStateCallback;->notifyBiometricStateListeners(I)V

    .line 115
    return-void
.end method

.method public onClientStateChanged(Lcom/android/server/biometrics/sensors/BaseClientMonitor;)V
    .registers 6
    .param p1, "client"    # Lcom/android/server/biometrics/sensors/BaseClientMonitor;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 226
    .local p0, "this":Lcom/android/server/biometrics/sensors/BiometricStateCallback;, "Lcom/android/server/biometrics/sensors/BiometricStateCallback<TT;TP;>;"
    instance-of v0, p1, Lcom/android/server/biometrics/sensors/AuthenticationClient;

    if-eqz v0, :cond_2d

    .line 227
    move-object v0, p1

    check-cast v0, Lcom/android/server/biometrics/sensors/AuthenticationClient;

    .line 229
    .local v0, "authClient":Lcom/android/server/biometrics/sensors/AuthenticationClient;, "Lcom/android/server/biometrics/sensors/AuthenticationClient<**>;"
    invoke-virtual {v0}, Lcom/android/server/biometrics/sensors/AuthenticationClient;->getState()I

    move-result v1

    .line 230
    .local v1, "newState":I
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "onClientStateChanged client="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " newState="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "BiometricStateCallback"

    invoke-static {v3, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 232
    invoke-direct {p0, v1}, Lcom/android/server/biometrics/sensors/BiometricStateCallback;->notifyAuthenticationStateListeners(I)V

    .line 234
    .end local v0    # "authClient":Lcom/android/server/biometrics/sensors/AuthenticationClient;, "Lcom/android/server/biometrics/sensors/AuthenticationClient<**>;"
    .end local v1    # "newState":I
    :cond_2d
    return-void
.end method

.method public declared-synchronized registerBiometricStateListener(Landroid/hardware/biometrics/IBiometricStateListener;)V
    .registers 5
    .param p1, "listener"    # Landroid/hardware/biometrics/IBiometricStateListener;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .local p0, "this":Lcom/android/server/biometrics/sensors/BiometricStateCallback;, "Lcom/android/server/biometrics/sensors/BiometricStateCallback<TT;TP;>;"
    monitor-enter p0

    .line 166
    :try_start_1
    iget-object v0, p0, Lcom/android/server/biometrics/sensors/BiometricStateCallback;->mBiometricStateListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 167
    invoke-direct {p0, p1}, Lcom/android/server/biometrics/sensors/BiometricStateCallback;->broadcastCurrentEnrollmentState(Landroid/hardware/biometrics/IBiometricStateListener;)V
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_12

    .line 169
    :try_start_9
    invoke-interface {p1}, Landroid/hardware/biometrics/IBiometricStateListener;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, p0, v1}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_11
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_11} :catch_14
    .catchall {:try_start_9 .. :try_end_11} :catchall_12

    .line 172
    goto :goto_1d

    .line 165
    .end local p0    # "this":Lcom/android/server/biometrics/sensors/BiometricStateCallback;, "Lcom/android/server/biometrics/sensors/BiometricStateCallback<TT;TP;>;"
    .end local p1    # "listener":Landroid/hardware/biometrics/IBiometricStateListener;
    :catchall_12
    move-exception p1

    goto :goto_1f

    .line 170
    .restart local p1    # "listener":Landroid/hardware/biometrics/IBiometricStateListener;
    :catch_14
    move-exception v0

    nop

    .line 171
    .local v0, "e":Landroid/os/RemoteException;
    :try_start_16
    const-string v1, "BiometricStateCallback"

    const-string v2, "Failed to link to death"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1d
    .catchall {:try_start_16 .. :try_end_1d} :catchall_12

    .line 173
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_1d
    monitor-exit p0

    return-void

    .line 165
    .end local p1    # "listener":Landroid/hardware/biometrics/IBiometricStateListener;
    :goto_1f
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized start(Ljava/util/List;)V
    .registers 3
    .param p1    # Ljava/util/List;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "TT;>;)V"
        }
    .end annotation

    .local p0, "this":Lcom/android/server/biometrics/sensors/BiometricStateCallback;, "Lcom/android/server/biometrics/sensors/BiometricStateCallback<TT;TP;>;"
    .local p1, "allProviders":Ljava/util/List;, "Ljava/util/List<TT;>;"
    monitor-enter p0

    .line 82
    :try_start_1
    invoke-static {p1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/biometrics/sensors/BiometricStateCallback;->mProviders:Ljava/util/List;

    .line 83
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/server/biometrics/sensors/BiometricStateCallback;->broadcastCurrentEnrollmentState(Landroid/hardware/biometrics/IBiometricStateListener;)V
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_d

    .line 84
    monitor-exit p0

    return-void

    .line 81
    .end local p0    # "this":Lcom/android/server/biometrics/sensors/BiometricStateCallback;, "Lcom/android/server/biometrics/sensors/BiometricStateCallback<TT;TP;>;"
    .end local p1    # "allProviders":Ljava/util/List;, "Ljava/util/List<TT;>;"
    :catchall_d
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public unregisterBiometricStateListener(Landroid/hardware/biometrics/IBiometricStateListener;)V
    .registers 9
    .param p1, "listener"    # Landroid/hardware/biometrics/IBiometricStateListener;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 247
    .local p0, "this":Lcom/android/server/biometrics/sensors/BiometricStateCallback;, "Lcom/android/server/biometrics/sensors/BiometricStateCallback<TT;TP;>;"
    iget-object v0, p0, Lcom/android/server/biometrics/sensors/BiometricStateCallback;->mListeners:Landroid/util/ArrayMap;

    monitor-enter v0

    .line 248
    :try_start_3
    invoke-interface {p1}, Landroid/hardware/biometrics/IBiometricStateListener;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    .line 249
    .local v1, "listenerBinder":Landroid/os/IBinder;
    iget-object v2, p0, Lcom/android/server/biometrics/sensors/BiometricStateCallback;->mListeners:Landroid/util/ArrayMap;

    invoke-virtual {v2, v1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/hardware/biometrics/IBiometricStateListener;

    .line 250
    .local v2, "l":Landroid/hardware/biometrics/IBiometricStateListener;
    const/4 v3, 0x0

    .line 251
    .local v3, "removedListener":Z
    if-eqz v2, :cond_1f

    .line 252
    iget-object v4, p0, Lcom/android/server/biometrics/sensors/BiometricStateCallback;->mBiometricStateListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v4, v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 254
    const/4 v4, 0x0

    invoke-interface {v1, p0, v4}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    .line 255
    const/4 v3, 0x1

    goto :goto_1f

    .line 263
    .end local v1    # "listenerBinder":Landroid/os/IBinder;
    .end local v2    # "l":Landroid/hardware/biometrics/IBiometricStateListener;
    .end local v3    # "removedListener":Z
    :catchall_1d
    move-exception v1

    goto :goto_43

    .line 257
    .restart local v1    # "listenerBinder":Landroid/os/IBinder;
    .restart local v2    # "l":Landroid/hardware/biometrics/IBiometricStateListener;
    .restart local v3    # "removedListener":Z
    :cond_1f
    :goto_1f
    if-nez v3, :cond_41

    .line 258
    const-string v4, "BiometricStateCallback"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Client asked to remove listener="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, ", but no listeners were removed. mListeners="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/android/server/biometrics/sensors/BiometricStateCallback;->mListeners:Landroid/util/ArrayMap;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 263
    .end local v1    # "listenerBinder":Landroid/os/IBinder;
    .end local v2    # "l":Landroid/hardware/biometrics/IBiometricStateListener;
    .end local v3    # "removedListener":Z
    :cond_41
    monitor-exit v0

    .line 264
    return-void

    .line 263
    :goto_43
    monitor-exit v0
    :try_end_44
    .catchall {:try_start_3 .. :try_end_44} :catchall_1d

    throw v1
.end method
