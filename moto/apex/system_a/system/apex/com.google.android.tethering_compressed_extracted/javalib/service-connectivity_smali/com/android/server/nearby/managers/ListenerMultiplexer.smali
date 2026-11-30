.class public abstract Lcom/android/server/nearby/managers/ListenerMultiplexer;
.super Ljava/lang/Object;
.source "ListenerMultiplexer.java"


# instance fields
.field public mMerged:Ljava/lang/Object;

.field public final mMultiplexerLock:Ljava/lang/Object;

.field final mRegistrations:Landroid/util/ArrayMap;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/nearby/managers/ListenerMultiplexer;->mMultiplexerLock:Ljava/lang/Object;

    .line 56
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/nearby/managers/ListenerMultiplexer;->mRegistrations:Landroid/util/ArrayMap;

    return-void
.end method

.method private removeRegistration(I)V
    .registers 3

    .line 131
    iget-object v0, p0, Lcom/android/server/nearby/managers/ListenerMultiplexer;->mRegistrations:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/nearby/managers/registration/BinderListenerRegistration;

    .line 133
    invoke-virtual {v0}, Lcom/android/server/nearby/managers/registration/BinderListenerRegistration;->onUnregister()V

    .line 134
    iget-object v0, p0, Lcom/android/server/nearby/managers/ListenerMultiplexer;->mRegistrations:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->removeAt(I)Ljava/lang/Object;

    .line 136
    invoke-virtual {p0}, Lcom/android/server/nearby/managers/ListenerMultiplexer;->onRegistrationsUpdated()V

    .line 138
    iget-object p1, p0, Lcom/android/server/nearby/managers/ListenerMultiplexer;->mRegistrations:Landroid/util/ArrayMap;

    invoke-virtual {p1}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1e

    .line 139
    invoke-virtual {p0}, Lcom/android/server/nearby/managers/ListenerMultiplexer;->onUnregister()V

    :cond_1e
    return-void
.end method


# virtual methods
.method protected final deliverToListeners(Ljava/util/function/Function;)V
    .registers 7

    .line 177
    iget-object v0, p0, Lcom/android/server/nearby/managers/ListenerMultiplexer;->mMultiplexerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 178
    :try_start_3
    iget-object v1, p0, Lcom/android/server/nearby/managers/ListenerMultiplexer;->mRegistrations:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_a
    if-ge v2, v1, :cond_25

    .line 180
    iget-object v3, p0, Lcom/android/server/nearby/managers/ListenerMultiplexer;->mRegistrations:Landroid/util/ArrayMap;

    invoke-virtual {v3, v2}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/nearby/managers/registration/BinderListenerRegistration;

    .line 181
    invoke-interface {p1, v3}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/nearby/managers/registration/BinderListenerRegistration$ListenerOperation;

    if-eqz v4, :cond_22

    .line 184
    invoke-virtual {v3, v4}, Lcom/android/server/nearby/managers/registration/BinderListenerRegistration;->executeOperation(Lcom/android/server/nearby/managers/registration/BinderListenerRegistration$ListenerOperation;)V

    goto :goto_22

    :catchall_20
    move-exception p0

    goto :goto_27

    :cond_22
    :goto_22
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 187
    :cond_25
    monitor-exit v0

    return-void

    :goto_27
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_3 .. :try_end_28} :catchall_20

    throw p0
.end method

.method public abstract mergeRegistrations(Ljava/util/Collection;)Ljava/lang/Object;
.end method

.method public abstract onMergedRegistrationsUpdated()V
.end method

.method public abstract onRegister()V
.end method

.method public final onRegistrationsUpdated()V
    .registers 3

    .line 149
    iget-object v0, p0, Lcom/android/server/nearby/managers/ListenerMultiplexer;->mRegistrations:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/server/nearby/managers/ListenerMultiplexer;->mergeRegistrations(Ljava/util/Collection;)Ljava/lang/Object;

    move-result-object v0

    .line 150
    iget-object v1, p0, Lcom/android/server/nearby/managers/ListenerMultiplexer;->mMerged:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    return-void

    .line 153
    :cond_13
    iput-object v0, p0, Lcom/android/server/nearby/managers/ListenerMultiplexer;->mMerged:Ljava/lang/Object;

    .line 154
    invoke-virtual {p0}, Lcom/android/server/nearby/managers/ListenerMultiplexer;->onMergedRegistrationsUpdated()V

    return-void
.end method

.method public abstract onUnregister()V
.end method

.method public final putRegistration(Landroid/os/IBinder;Lcom/android/server/nearby/managers/registration/BinderListenerRegistration;)V
    .registers 7

    .line 92
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 93
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 94
    iget-object v0, p0, Lcom/android/server/nearby/managers/ListenerMultiplexer;->mMultiplexerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 95
    :try_start_9
    iget-object v1, p0, Lcom/android/server/nearby/managers/ListenerMultiplexer;->mRegistrations:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result v1

    .line 97
    iget-object v2, p0, Lcom/android/server/nearby/managers/ListenerMultiplexer;->mRegistrations:Landroid/util/ArrayMap;

    invoke-virtual {v2, p1}, Landroid/util/ArrayMap;->indexOfKey(Ljava/lang/Object;)I

    move-result v2
    :try_end_15
    .catchall {:try_start_9 .. :try_end_15} :catchall_28

    .line 104
    iget-object v3, p0, Lcom/android/server/nearby/managers/ListenerMultiplexer;->mRegistrations:Landroid/util/ArrayMap;

    if-lez v2, :cond_2a

    .line 99
    :try_start_19
    invoke-virtual {v3, v2}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/nearby/managers/registration/BinderListenerRegistration;

    .line 101
    invoke-virtual {p1}, Lcom/android/server/nearby/managers/registration/BinderListenerRegistration;->onUnregister()V

    .line 102
    iget-object p1, p0, Lcom/android/server/nearby/managers/ListenerMultiplexer;->mRegistrations:Landroid/util/ArrayMap;

    invoke-virtual {p1, v2, p2}, Landroid/util/ArrayMap;->setValueAt(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_2d

    :catchall_28
    move-exception p0

    goto :goto_3a

    .line 104
    :cond_2a
    invoke-virtual {v3, p1, p2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 107
    :goto_2d
    invoke-virtual {p2}, Lcom/android/server/nearby/managers/registration/BinderListenerRegistration;->onRegister()V

    .line 108
    invoke-virtual {p0}, Lcom/android/server/nearby/managers/ListenerMultiplexer;->onRegistrationsUpdated()V

    if-eqz v1, :cond_38

    .line 110
    invoke-virtual {p0}, Lcom/android/server/nearby/managers/ListenerMultiplexer;->onRegister()V

    .line 112
    :cond_38
    monitor-exit v0

    return-void

    :goto_3a
    monitor-exit v0
    :try_end_3b
    .catchall {:try_start_19 .. :try_end_3b} :catchall_28

    throw p0
.end method

.method public final removeRegistration(Landroid/os/IBinder;)V
    .registers 4

    .line 119
    iget-object v0, p0, Lcom/android/server/nearby/managers/ListenerMultiplexer;->mMultiplexerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 120
    :try_start_3
    iget-object v1, p0, Lcom/android/server/nearby/managers/ListenerMultiplexer;->mRegistrations:Landroid/util/ArrayMap;

    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->indexOfKey(Ljava/lang/Object;)I

    move-result p1

    if-gez p1, :cond_f

    .line 122
    monitor-exit v0

    return-void

    :catchall_d
    move-exception p0

    goto :goto_14

    .line 125
    :cond_f
    invoke-direct {p0, p1}, Lcom/android/server/nearby/managers/ListenerMultiplexer;->removeRegistration(I)V

    .line 126
    monitor-exit v0

    return-void

    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_d

    throw p0
.end method
