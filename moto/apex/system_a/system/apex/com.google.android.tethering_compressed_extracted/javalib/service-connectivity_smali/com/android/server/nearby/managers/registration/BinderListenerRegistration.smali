.class public abstract Lcom/android/server/nearby/managers/registration/BinderListenerRegistration;
.super Ljava/lang/Object;
.source "BinderListenerRegistration.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/nearby/managers/registration/BinderListenerRegistration$ListenerOperation;
    }
.end annotation


# instance fields
.field private final mExecutor:Ljava/util/concurrent/Executor;

.field private final mKey:Landroid/os/IBinder;

.field mListener:Ljava/lang/Object;

.field private final mListenerLock:Ljava/lang/Object;

.field private final mRemoved:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method public static synthetic $r8$lambda$a04ri_XvN8rDd9-6lNXI2HBOeN4(Lcom/android/server/nearby/managers/registration/BinderListenerRegistration;Lcom/android/server/nearby/managers/registration/BinderListenerRegistration$ListenerOperation;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/nearby/managers/registration/BinderListenerRegistration;->lambda$executeOperation$0(Lcom/android/server/nearby/managers/registration/BinderListenerRegistration$ListenerOperation;Ljava/util/concurrent/atomic/AtomicBoolean;)V

    return-void
.end method

.method public constructor <init>(Landroid/os/IBinder;Ljava/util/concurrent/Executor;Ljava/lang/Object;)V
    .registers 6

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/android/server/nearby/managers/registration/BinderListenerRegistration;->mRemoved:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 42
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/nearby/managers/registration/BinderListenerRegistration;->mListenerLock:Ljava/lang/Object;

    .line 49
    iput-object p1, p0, Lcom/android/server/nearby/managers/registration/BinderListenerRegistration;->mKey:Landroid/os/IBinder;

    .line 50
    iput-object p2, p0, Lcom/android/server/nearby/managers/registration/BinderListenerRegistration;->mExecutor:Ljava/util/concurrent/Executor;

    .line 51
    iput-object p3, p0, Lcom/android/server/nearby/managers/registration/BinderListenerRegistration;->mListener:Ljava/lang/Object;

    return-void
.end method

.method private synthetic lambda$executeOperation$0(Lcom/android/server/nearby/managers/registration/BinderListenerRegistration$ListenerOperation;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    .registers 6

    .line 140
    iget-object v0, p0, Lcom/android/server/nearby/managers/registration/BinderListenerRegistration;->mListenerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 141
    :try_start_3
    iget-object v1, p0, Lcom/android/server/nearby/managers/registration/BinderListenerRegistration;->mListener:Ljava/lang/Object;

    .line 142
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_28

    if-eqz v1, :cond_15

    .line 147
    :try_start_8
    invoke-interface {p1, v1}, Lcom/android/server/nearby/managers/registration/BinderListenerRegistration$ListenerOperation;->operate(Ljava/lang/Object;)V
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_b} :catch_c

    goto :goto_15

    :catch_c
    move-exception v0

    .line 149
    instance-of v1, v0, Ljava/lang/RuntimeException;

    if-nez v1, :cond_12

    goto :goto_16

    .line 150
    :cond_12
    check-cast v0, Ljava/lang/RuntimeException;

    throw v0

    :cond_15
    :goto_15
    const/4 v0, 0x0

    :goto_16
    const/4 v1, 0x1

    if-nez v0, :cond_1b

    move v2, v1

    goto :goto_1c

    :cond_1b
    const/4 v2, 0x0

    .line 157
    :goto_1c
    invoke-interface {p1, v2}, Lcom/android/server/nearby/managers/registration/BinderListenerRegistration$ListenerOperation;->onComplete(Z)V

    .line 158
    invoke-virtual {p2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    if-eqz v0, :cond_27

    .line 161
    invoke-virtual {p0, v0}, Lcom/android/server/nearby/managers/registration/BinderListenerRegistration;->onOperationFailure(Ljava/lang/Exception;)V

    :cond_27
    return-void

    :catchall_28
    move-exception p0

    .line 142
    :try_start_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_29 .. :try_end_2a} :catchall_28

    throw p0
.end method


# virtual methods
.method public binderDied()V
    .registers 1

    .line 109
    invoke-virtual {p0}, Lcom/android/server/nearby/managers/registration/BinderListenerRegistration;->remove()V

    return-void
.end method

.method public final executeOperation(Lcom/android/server/nearby/managers/registration/BinderListenerRegistration$ListenerOperation;)V
    .registers 6

    if-nez p1, :cond_3

    return-void

    .line 132
    :cond_3
    iget-object v0, p0, Lcom/android/server/nearby/managers/registration/BinderListenerRegistration;->mListenerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 133
    :try_start_6
    iget-object v1, p0, Lcom/android/server/nearby/managers/registration/BinderListenerRegistration;->mListener:Ljava/lang/Object;

    if-nez v1, :cond_e

    .line 134
    monitor-exit v0

    return-void

    :catchall_c
    move-exception p0

    goto :goto_27

    .line 137
    :cond_e
    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    .line 138
    iget-object v2, p0, Lcom/android/server/nearby/managers/registration/BinderListenerRegistration;->mExecutor:Ljava/util/concurrent/Executor;

    new-instance v3, Lcom/android/server/nearby/managers/registration/BinderListenerRegistration$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, p1, v1}, Lcom/android/server/nearby/managers/registration/BinderListenerRegistration$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/nearby/managers/registration/BinderListenerRegistration;Lcom/android/server/nearby/managers/registration/BinderListenerRegistration$ListenerOperation;Ljava/util/concurrent/atomic/AtomicBoolean;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 164
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p0

    invoke-interface {p1, p0}, Lcom/android/server/nearby/managers/registration/BinderListenerRegistration$ListenerOperation;->onScheduled(Z)V

    .line 165
    monitor-exit v0

    return-void

    :goto_27
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_6 .. :try_end_28} :catchall_c

    throw p0
.end method

.method public final getBinder()Landroid/os/IBinder;
    .registers 1

    .line 65
    iget-object p0, p0, Lcom/android/server/nearby/managers/registration/BinderListenerRegistration;->mKey:Landroid/os/IBinder;

    return-object p0
.end method

.method public abstract getOwner()Lcom/android/server/nearby/managers/ListenerMultiplexer;
.end method

.method protected onOperationFailure(Ljava/lang/Exception;)V
    .registers 2

    .line 118
    new-instance p0, Ljava/lang/AssertionError;

    invoke-direct {p0, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p0
.end method

.method public onRegister()V
    .registers 3

    .line 77
    :try_start_0
    invoke-virtual {p0}, Lcom/android/server/nearby/managers/registration/BinderListenerRegistration;->getBinder()Landroid/os/IBinder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, p0, v1}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_8} :catch_9

    return-void

    .line 79
    :catch_9
    invoke-virtual {p0}, Lcom/android/server/nearby/managers/registration/BinderListenerRegistration;->remove()V

    return-void
.end method

.method public onUnregister()V
    .registers 3

    const/4 v0, 0x0

    .line 87
    iput-object v0, p0, Lcom/android/server/nearby/managers/registration/BinderListenerRegistration;->mListener:Ljava/lang/Object;

    .line 89
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/nearby/managers/registration/BinderListenerRegistration;->getBinder()Landroid/os/IBinder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, p0, v1}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z
    :try_end_b
    .catch Ljava/util/NoSuchElementException; {:try_start_3 .. :try_end_b} :catch_c

    return-void

    :catch_c
    move-exception p0

    .line 91
    const-string v0, "NearbyService"

    const-string v1, "failed to unregister binder death listener"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public final remove()V
    .registers 4

    .line 101
    iget-object v0, p0, Lcom/android/server/nearby/managers/registration/BinderListenerRegistration;->mKey:Landroid/os/IBinder;

    if-eqz v0, :cond_14

    .line 102
    iget-object v1, p0, Lcom/android/server/nearby/managers/registration/BinderListenerRegistration;->mRemoved:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result v1

    if-nez v1, :cond_14

    .line 103
    invoke-virtual {p0}, Lcom/android/server/nearby/managers/registration/BinderListenerRegistration;->getOwner()Lcom/android/server/nearby/managers/ListenerMultiplexer;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/android/server/nearby/managers/ListenerMultiplexer;->removeRegistration(Landroid/os/IBinder;)V

    :cond_14
    return-void
.end method
