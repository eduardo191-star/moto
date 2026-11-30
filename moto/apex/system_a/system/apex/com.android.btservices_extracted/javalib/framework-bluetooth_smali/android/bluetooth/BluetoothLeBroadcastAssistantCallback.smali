.class public Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;
.super Landroid/bluetooth/IBluetoothLeBroadcastAssistantCallback$Stub;
.source "BluetoothLeBroadcastAssistantCallback.java"


# static fields
.field private static final blacklist TAG:Ljava/lang/String;


# instance fields
.field blacklist mAdapter:Landroid/bluetooth/IBluetoothLeBroadcastAssistant;

.field private final blacklist mCallbackMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;",
            "Ljava/util/concurrent/Executor;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mIsRegistered:Z


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 31
    const-class v0, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor blacklist <init>(Landroid/bluetooth/IBluetoothLeBroadcastAssistant;)V
    .registers 3
    .param p1, "adapter"    # Landroid/bluetooth/IBluetoothLeBroadcastAssistant;

    .line 37
    invoke-direct {p0}, Landroid/bluetooth/IBluetoothLeBroadcastAssistantCallback$Stub;-><init>()V

    .line 32
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;->mIsRegistered:Z

    .line 33
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;->mCallbackMap:Ljava/util/Map;

    .line 38
    iput-object p1, p0, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;->mAdapter:Landroid/bluetooth/IBluetoothLeBroadcastAssistant;

    .line 39
    return-void
.end method

.method static synthetic blacklist lambda$onReceiveStateChanged$11(Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;Landroid/bluetooth/BluetoothDevice;ILandroid/bluetooth/BluetoothLeBroadcastReceiveState;)V
    .registers 4
    .param p0, "cb"    # Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .param p1, "sink"    # Landroid/bluetooth/BluetoothDevice;
    .param p2, "sourceId"    # I
    .param p3, "state"    # Landroid/bluetooth/BluetoothLeBroadcastReceiveState;

    .line 276
    invoke-interface {p0, p1, p2, p3}, Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;->onReceiveStateChanged(Landroid/bluetooth/BluetoothDevice;ILandroid/bluetooth/BluetoothLeBroadcastReceiveState;)V

    return-void
.end method

.method static synthetic blacklist lambda$onSearchStartFailed$1(Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;I)V
    .registers 2
    .param p0, "cb"    # Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .param p1, "reason"    # I

    .line 124
    invoke-interface {p0, p1}, Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;->onSearchStartFailed(I)V

    return-void
.end method

.method static synthetic blacklist lambda$onSearchStarted$0(Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;I)V
    .registers 2
    .param p0, "cb"    # Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .param p1, "reason"    # I

    .line 109
    invoke-interface {p0, p1}, Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;->onSearchStarted(I)V

    return-void
.end method

.method static synthetic blacklist lambda$onSearchStopFailed$3(Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;I)V
    .registers 2
    .param p0, "cb"    # Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .param p1, "reason"    # I

    .line 154
    invoke-interface {p0, p1}, Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;->onSearchStopFailed(I)V

    return-void
.end method

.method static synthetic blacklist lambda$onSearchStopped$2(Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;I)V
    .registers 2
    .param p0, "cb"    # Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .param p1, "reason"    # I

    .line 139
    invoke-interface {p0, p1}, Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;->onSearchStopped(I)V

    return-void
.end method

.method static synthetic blacklist lambda$onSourceAddFailed$6(Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;Landroid/bluetooth/BluetoothDevice;Landroid/bluetooth/BluetoothLeBroadcastMetadata;I)V
    .registers 4
    .param p0, "cb"    # Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .param p1, "sink"    # Landroid/bluetooth/BluetoothDevice;
    .param p2, "source"    # Landroid/bluetooth/BluetoothLeBroadcastMetadata;
    .param p3, "reason"    # I

    .line 200
    invoke-interface {p0, p1, p2, p3}, Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;->onSourceAddFailed(Landroid/bluetooth/BluetoothDevice;Landroid/bluetooth/BluetoothLeBroadcastMetadata;I)V

    return-void
.end method

.method static synthetic blacklist lambda$onSourceAdded$5(Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;Landroid/bluetooth/BluetoothDevice;II)V
    .registers 4
    .param p0, "cb"    # Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .param p1, "sink"    # Landroid/bluetooth/BluetoothDevice;
    .param p2, "sourceId"    # I
    .param p3, "reason"    # I

    .line 184
    invoke-interface {p0, p1, p2, p3}, Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;->onSourceAdded(Landroid/bluetooth/BluetoothDevice;II)V

    return-void
.end method

.method static synthetic blacklist lambda$onSourceFound$4(Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;Landroid/bluetooth/BluetoothLeBroadcastMetadata;)V
    .registers 2
    .param p0, "cb"    # Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .param p1, "source"    # Landroid/bluetooth/BluetoothLeBroadcastMetadata;

    .line 169
    invoke-interface {p0, p1}, Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;->onSourceFound(Landroid/bluetooth/BluetoothLeBroadcastMetadata;)V

    return-void
.end method

.method static synthetic blacklist lambda$onSourceLost$12(Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;I)V
    .registers 2
    .param p0, "cb"    # Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .param p1, "broadcastId"    # I

    .line 291
    invoke-interface {p0, p1}, Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;->onSourceLost(I)V

    return-void
.end method

.method static synthetic blacklist lambda$onSourceModified$7(Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;Landroid/bluetooth/BluetoothDevice;II)V
    .registers 4
    .param p0, "cb"    # Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .param p1, "sink"    # Landroid/bluetooth/BluetoothDevice;
    .param p2, "sourceId"    # I
    .param p3, "reason"    # I

    .line 215
    invoke-interface {p0, p1, p2, p3}, Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;->onSourceModified(Landroid/bluetooth/BluetoothDevice;II)V

    return-void
.end method

.method static synthetic blacklist lambda$onSourceModifyFailed$8(Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;Landroid/bluetooth/BluetoothDevice;II)V
    .registers 4
    .param p0, "cb"    # Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .param p1, "sink"    # Landroid/bluetooth/BluetoothDevice;
    .param p2, "sourceId"    # I
    .param p3, "reason"    # I

    .line 230
    invoke-interface {p0, p1, p2, p3}, Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;->onSourceModifyFailed(Landroid/bluetooth/BluetoothDevice;II)V

    return-void
.end method

.method static synthetic blacklist lambda$onSourceRemoveFailed$10(Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;Landroid/bluetooth/BluetoothDevice;II)V
    .registers 4
    .param p0, "cb"    # Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .param p1, "sink"    # Landroid/bluetooth/BluetoothDevice;
    .param p2, "sourceId"    # I
    .param p3, "reason"    # I

    .line 260
    invoke-interface {p0, p1, p2, p3}, Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;->onSourceRemoveFailed(Landroid/bluetooth/BluetoothDevice;II)V

    return-void
.end method

.method static synthetic blacklist lambda$onSourceRemoved$9(Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;Landroid/bluetooth/BluetoothDevice;II)V
    .registers 4
    .param p0, "cb"    # Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .param p1, "sink"    # Landroid/bluetooth/BluetoothDevice;
    .param p2, "sourceId"    # I
    .param p3, "reason"    # I

    .line 245
    invoke-interface {p0, p1, p2, p3}, Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;->onSourceRemoved(Landroid/bluetooth/BluetoothDevice;II)V

    return-void
.end method


# virtual methods
.method public blacklist isAtLeastOneCallbackRegistered()Z
    .registers 2

    .line 97
    monitor-enter p0

    .line 98
    :try_start_1
    iget-object v0, p0, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    const/4 v0, 0x1

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    monitor-exit p0

    return v0

    .line 99
    :catchall_e
    move-exception v0

    monitor-exit p0
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_e

    throw v0
.end method

.method public blacklist onReceiveStateChanged(Landroid/bluetooth/BluetoothDevice;ILandroid/bluetooth/BluetoothLeBroadcastReceiveState;)V
    .registers 10
    .param p1, "sink"    # Landroid/bluetooth/BluetoothDevice;
    .param p2, "sourceId"    # I
    .param p3, "state"    # Landroid/bluetooth/BluetoothLeBroadcastReceiveState;

    .line 271
    monitor-enter p0

    .line 272
    :try_start_1
    iget-object v0, p0, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_36

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;

    .line 273
    .local v1, "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    iget-object v2, p0, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/concurrent/Executor;

    .line 274
    .local v2, "executor":Ljava/util/concurrent/Executor;
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3
    :try_end_23
    .catchall {:try_start_1 .. :try_end_23} :catchall_38

    .line 276
    .local v3, "identity":J
    :try_start_23
    new-instance v5, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback$$ExternalSyntheticLambda8;

    invoke-direct {v5, v1, p1, p2, p3}, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback$$ExternalSyntheticLambda8;-><init>(Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;Landroid/bluetooth/BluetoothDevice;ILandroid/bluetooth/BluetoothLeBroadcastReceiveState;)V

    invoke-interface {v2, v5}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_2b
    .catchall {:try_start_23 .. :try_end_2b} :catchall_30

    .line 278
    :try_start_2b
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 279
    nop

    .line 280
    .end local v1    # "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .end local v2    # "executor":Ljava/util/concurrent/Executor;
    .end local v3    # "identity":J
    goto :goto_b

    .line 278
    .restart local v1    # "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .restart local v2    # "executor":Ljava/util/concurrent/Executor;
    .restart local v3    # "identity":J
    :catchall_30
    move-exception v0

    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 279
    nop

    .end local p0    # "this":Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;
    .end local p1    # "sink":Landroid/bluetooth/BluetoothDevice;
    .end local p2    # "sourceId":I
    .end local p3    # "state":Landroid/bluetooth/BluetoothLeBroadcastReceiveState;
    throw v0

    .line 281
    .end local v1    # "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .end local v2    # "executor":Ljava/util/concurrent/Executor;
    .end local v3    # "identity":J
    .restart local p0    # "this":Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;
    .restart local p1    # "sink":Landroid/bluetooth/BluetoothDevice;
    .restart local p2    # "sourceId":I
    .restart local p3    # "state":Landroid/bluetooth/BluetoothLeBroadcastReceiveState;
    :cond_36
    monitor-exit p0

    .line 282
    return-void

    .line 281
    :catchall_38
    move-exception v0

    monitor-exit p0
    :try_end_3a
    .catchall {:try_start_2b .. :try_end_3a} :catchall_38

    throw v0
.end method

.method public blacklist onSearchStartFailed(I)V
    .registers 8
    .param p1, "reason"    # I

    .line 119
    monitor-enter p0

    .line 120
    :try_start_1
    iget-object v0, p0, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_36

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;

    .line 121
    .local v1, "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    iget-object v2, p0, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/concurrent/Executor;

    .line 122
    .local v2, "executor":Ljava/util/concurrent/Executor;
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3
    :try_end_23
    .catchall {:try_start_1 .. :try_end_23} :catchall_38

    .line 124
    .local v3, "identity":J
    :try_start_23
    new-instance v5, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback$$ExternalSyntheticLambda9;

    invoke-direct {v5, v1, p1}, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback$$ExternalSyntheticLambda9;-><init>(Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;I)V

    invoke-interface {v2, v5}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_2b
    .catchall {:try_start_23 .. :try_end_2b} :catchall_30

    .line 126
    :try_start_2b
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 127
    nop

    .line 128
    .end local v1    # "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .end local v2    # "executor":Ljava/util/concurrent/Executor;
    .end local v3    # "identity":J
    goto :goto_b

    .line 126
    .restart local v1    # "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .restart local v2    # "executor":Ljava/util/concurrent/Executor;
    .restart local v3    # "identity":J
    :catchall_30
    move-exception v0

    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 127
    nop

    .end local p0    # "this":Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;
    .end local p1    # "reason":I
    throw v0

    .line 129
    .end local v1    # "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .end local v2    # "executor":Ljava/util/concurrent/Executor;
    .end local v3    # "identity":J
    .restart local p0    # "this":Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;
    .restart local p1    # "reason":I
    :cond_36
    monitor-exit p0

    .line 130
    return-void

    .line 129
    :catchall_38
    move-exception v0

    monitor-exit p0
    :try_end_3a
    .catchall {:try_start_2b .. :try_end_3a} :catchall_38

    throw v0
.end method

.method public blacklist onSearchStarted(I)V
    .registers 8
    .param p1, "reason"    # I

    .line 104
    monitor-enter p0

    .line 105
    :try_start_1
    iget-object v0, p0, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_36

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;

    .line 106
    .local v1, "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    iget-object v2, p0, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/concurrent/Executor;

    .line 107
    .local v2, "executor":Ljava/util/concurrent/Executor;
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3
    :try_end_23
    .catchall {:try_start_1 .. :try_end_23} :catchall_38

    .line 109
    .local v3, "identity":J
    :try_start_23
    new-instance v5, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback$$ExternalSyntheticLambda12;

    invoke-direct {v5, v1, p1}, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback$$ExternalSyntheticLambda12;-><init>(Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;I)V

    invoke-interface {v2, v5}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_2b
    .catchall {:try_start_23 .. :try_end_2b} :catchall_30

    .line 111
    :try_start_2b
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 112
    nop

    .line 113
    .end local v1    # "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .end local v2    # "executor":Ljava/util/concurrent/Executor;
    .end local v3    # "identity":J
    goto :goto_b

    .line 111
    .restart local v1    # "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .restart local v2    # "executor":Ljava/util/concurrent/Executor;
    .restart local v3    # "identity":J
    :catchall_30
    move-exception v0

    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 112
    nop

    .end local p0    # "this":Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;
    .end local p1    # "reason":I
    throw v0

    .line 114
    .end local v1    # "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .end local v2    # "executor":Ljava/util/concurrent/Executor;
    .end local v3    # "identity":J
    .restart local p0    # "this":Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;
    .restart local p1    # "reason":I
    :cond_36
    monitor-exit p0

    .line 115
    return-void

    .line 114
    :catchall_38
    move-exception v0

    monitor-exit p0
    :try_end_3a
    .catchall {:try_start_2b .. :try_end_3a} :catchall_38

    throw v0
.end method

.method public blacklist onSearchStopFailed(I)V
    .registers 8
    .param p1, "reason"    # I

    .line 149
    monitor-enter p0

    .line 150
    :try_start_1
    iget-object v0, p0, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_36

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;

    .line 151
    .local v1, "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    iget-object v2, p0, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/concurrent/Executor;

    .line 152
    .local v2, "executor":Ljava/util/concurrent/Executor;
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3
    :try_end_23
    .catchall {:try_start_1 .. :try_end_23} :catchall_38

    .line 154
    .local v3, "identity":J
    :try_start_23
    new-instance v5, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback$$ExternalSyntheticLambda4;

    invoke-direct {v5, v1, p1}, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback$$ExternalSyntheticLambda4;-><init>(Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;I)V

    invoke-interface {v2, v5}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_2b
    .catchall {:try_start_23 .. :try_end_2b} :catchall_30

    .line 156
    :try_start_2b
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 157
    nop

    .line 158
    .end local v1    # "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .end local v2    # "executor":Ljava/util/concurrent/Executor;
    .end local v3    # "identity":J
    goto :goto_b

    .line 156
    .restart local v1    # "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .restart local v2    # "executor":Ljava/util/concurrent/Executor;
    .restart local v3    # "identity":J
    :catchall_30
    move-exception v0

    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 157
    nop

    .end local p0    # "this":Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;
    .end local p1    # "reason":I
    throw v0

    .line 159
    .end local v1    # "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .end local v2    # "executor":Ljava/util/concurrent/Executor;
    .end local v3    # "identity":J
    .restart local p0    # "this":Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;
    .restart local p1    # "reason":I
    :cond_36
    monitor-exit p0

    .line 160
    return-void

    .line 159
    :catchall_38
    move-exception v0

    monitor-exit p0
    :try_end_3a
    .catchall {:try_start_2b .. :try_end_3a} :catchall_38

    throw v0
.end method

.method public blacklist onSearchStopped(I)V
    .registers 8
    .param p1, "reason"    # I

    .line 134
    monitor-enter p0

    .line 135
    :try_start_1
    iget-object v0, p0, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_36

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;

    .line 136
    .local v1, "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    iget-object v2, p0, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/concurrent/Executor;

    .line 137
    .local v2, "executor":Ljava/util/concurrent/Executor;
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3
    :try_end_23
    .catchall {:try_start_1 .. :try_end_23} :catchall_38

    .line 139
    .local v3, "identity":J
    :try_start_23
    new-instance v5, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback$$ExternalSyntheticLambda2;

    invoke-direct {v5, v1, p1}, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback$$ExternalSyntheticLambda2;-><init>(Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;I)V

    invoke-interface {v2, v5}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_2b
    .catchall {:try_start_23 .. :try_end_2b} :catchall_30

    .line 141
    :try_start_2b
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 142
    nop

    .line 143
    .end local v1    # "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .end local v2    # "executor":Ljava/util/concurrent/Executor;
    .end local v3    # "identity":J
    goto :goto_b

    .line 141
    .restart local v1    # "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .restart local v2    # "executor":Ljava/util/concurrent/Executor;
    .restart local v3    # "identity":J
    :catchall_30
    move-exception v0

    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 142
    nop

    .end local p0    # "this":Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;
    .end local p1    # "reason":I
    throw v0

    .line 144
    .end local v1    # "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .end local v2    # "executor":Ljava/util/concurrent/Executor;
    .end local v3    # "identity":J
    .restart local p0    # "this":Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;
    .restart local p1    # "reason":I
    :cond_36
    monitor-exit p0

    .line 145
    return-void

    .line 144
    :catchall_38
    move-exception v0

    monitor-exit p0
    :try_end_3a
    .catchall {:try_start_2b .. :try_end_3a} :catchall_38

    throw v0
.end method

.method public blacklist onSourceAddFailed(Landroid/bluetooth/BluetoothDevice;Landroid/bluetooth/BluetoothLeBroadcastMetadata;I)V
    .registers 10
    .param p1, "sink"    # Landroid/bluetooth/BluetoothDevice;
    .param p2, "source"    # Landroid/bluetooth/BluetoothLeBroadcastMetadata;
    .param p3, "reason"    # I

    .line 195
    monitor-enter p0

    .line 196
    :try_start_1
    iget-object v0, p0, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_36

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;

    .line 197
    .local v1, "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    iget-object v2, p0, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/concurrent/Executor;

    .line 198
    .local v2, "executor":Ljava/util/concurrent/Executor;
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3
    :try_end_23
    .catchall {:try_start_1 .. :try_end_23} :catchall_38

    .line 200
    .local v3, "identity":J
    :try_start_23
    new-instance v5, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback$$ExternalSyntheticLambda0;

    invoke-direct {v5, v1, p1, p2, p3}, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback$$ExternalSyntheticLambda0;-><init>(Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;Landroid/bluetooth/BluetoothDevice;Landroid/bluetooth/BluetoothLeBroadcastMetadata;I)V

    invoke-interface {v2, v5}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_2b
    .catchall {:try_start_23 .. :try_end_2b} :catchall_30

    .line 202
    :try_start_2b
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 203
    nop

    .line 204
    .end local v1    # "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .end local v2    # "executor":Ljava/util/concurrent/Executor;
    .end local v3    # "identity":J
    goto :goto_b

    .line 202
    .restart local v1    # "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .restart local v2    # "executor":Ljava/util/concurrent/Executor;
    .restart local v3    # "identity":J
    :catchall_30
    move-exception v0

    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 203
    nop

    .end local p0    # "this":Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;
    .end local p1    # "sink":Landroid/bluetooth/BluetoothDevice;
    .end local p2    # "source":Landroid/bluetooth/BluetoothLeBroadcastMetadata;
    .end local p3    # "reason":I
    throw v0

    .line 205
    .end local v1    # "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .end local v2    # "executor":Ljava/util/concurrent/Executor;
    .end local v3    # "identity":J
    .restart local p0    # "this":Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;
    .restart local p1    # "sink":Landroid/bluetooth/BluetoothDevice;
    .restart local p2    # "source":Landroid/bluetooth/BluetoothLeBroadcastMetadata;
    .restart local p3    # "reason":I
    :cond_36
    monitor-exit p0

    .line 206
    return-void

    .line 205
    :catchall_38
    move-exception v0

    monitor-exit p0
    :try_end_3a
    .catchall {:try_start_2b .. :try_end_3a} :catchall_38

    throw v0
.end method

.method public blacklist onSourceAdded(Landroid/bluetooth/BluetoothDevice;II)V
    .registers 10
    .param p1, "sink"    # Landroid/bluetooth/BluetoothDevice;
    .param p2, "sourceId"    # I
    .param p3, "reason"    # I

    .line 179
    monitor-enter p0

    .line 180
    :try_start_1
    iget-object v0, p0, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_36

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;

    .line 181
    .local v1, "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    iget-object v2, p0, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/concurrent/Executor;

    .line 182
    .local v2, "executor":Ljava/util/concurrent/Executor;
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3
    :try_end_23
    .catchall {:try_start_1 .. :try_end_23} :catchall_38

    .line 184
    .local v3, "identity":J
    :try_start_23
    new-instance v5, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback$$ExternalSyntheticLambda5;

    invoke-direct {v5, v1, p1, p2, p3}, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback$$ExternalSyntheticLambda5;-><init>(Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;Landroid/bluetooth/BluetoothDevice;II)V

    invoke-interface {v2, v5}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_2b
    .catchall {:try_start_23 .. :try_end_2b} :catchall_30

    .line 186
    :try_start_2b
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 187
    nop

    .line 188
    .end local v1    # "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .end local v2    # "executor":Ljava/util/concurrent/Executor;
    .end local v3    # "identity":J
    goto :goto_b

    .line 186
    .restart local v1    # "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .restart local v2    # "executor":Ljava/util/concurrent/Executor;
    .restart local v3    # "identity":J
    :catchall_30
    move-exception v0

    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 187
    nop

    .end local p0    # "this":Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;
    .end local p1    # "sink":Landroid/bluetooth/BluetoothDevice;
    .end local p2    # "sourceId":I
    .end local p3    # "reason":I
    throw v0

    .line 189
    .end local v1    # "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .end local v2    # "executor":Ljava/util/concurrent/Executor;
    .end local v3    # "identity":J
    .restart local p0    # "this":Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;
    .restart local p1    # "sink":Landroid/bluetooth/BluetoothDevice;
    .restart local p2    # "sourceId":I
    .restart local p3    # "reason":I
    :cond_36
    monitor-exit p0

    .line 190
    return-void

    .line 189
    :catchall_38
    move-exception v0

    monitor-exit p0
    :try_end_3a
    .catchall {:try_start_2b .. :try_end_3a} :catchall_38

    throw v0
.end method

.method public blacklist onSourceFound(Landroid/bluetooth/BluetoothLeBroadcastMetadata;)V
    .registers 8
    .param p1, "source"    # Landroid/bluetooth/BluetoothLeBroadcastMetadata;

    .line 164
    monitor-enter p0

    .line 165
    :try_start_1
    iget-object v0, p0, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_36

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;

    .line 166
    .local v1, "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    iget-object v2, p0, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/concurrent/Executor;

    .line 167
    .local v2, "executor":Ljava/util/concurrent/Executor;
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3
    :try_end_23
    .catchall {:try_start_1 .. :try_end_23} :catchall_38

    .line 169
    .local v3, "identity":J
    :try_start_23
    new-instance v5, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback$$ExternalSyntheticLambda6;

    invoke-direct {v5, v1, p1}, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback$$ExternalSyntheticLambda6;-><init>(Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;Landroid/bluetooth/BluetoothLeBroadcastMetadata;)V

    invoke-interface {v2, v5}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_2b
    .catchall {:try_start_23 .. :try_end_2b} :catchall_30

    .line 171
    :try_start_2b
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 172
    nop

    .line 173
    .end local v1    # "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .end local v2    # "executor":Ljava/util/concurrent/Executor;
    .end local v3    # "identity":J
    goto :goto_b

    .line 171
    .restart local v1    # "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .restart local v2    # "executor":Ljava/util/concurrent/Executor;
    .restart local v3    # "identity":J
    :catchall_30
    move-exception v0

    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 172
    nop

    .end local p0    # "this":Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;
    .end local p1    # "source":Landroid/bluetooth/BluetoothLeBroadcastMetadata;
    throw v0

    .line 174
    .end local v1    # "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .end local v2    # "executor":Ljava/util/concurrent/Executor;
    .end local v3    # "identity":J
    .restart local p0    # "this":Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;
    .restart local p1    # "source":Landroid/bluetooth/BluetoothLeBroadcastMetadata;
    :cond_36
    monitor-exit p0

    .line 175
    return-void

    .line 174
    :catchall_38
    move-exception v0

    monitor-exit p0
    :try_end_3a
    .catchall {:try_start_2b .. :try_end_3a} :catchall_38

    throw v0
.end method

.method public blacklist onSourceLost(I)V
    .registers 8
    .param p1, "broadcastId"    # I

    .line 286
    monitor-enter p0

    .line 287
    :try_start_1
    iget-object v0, p0, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_36

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;

    .line 288
    .local v1, "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    iget-object v2, p0, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/concurrent/Executor;

    .line 289
    .local v2, "executor":Ljava/util/concurrent/Executor;
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3
    :try_end_23
    .catchall {:try_start_1 .. :try_end_23} :catchall_38

    .line 291
    .local v3, "identity":J
    :try_start_23
    new-instance v5, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback$$ExternalSyntheticLambda10;

    invoke-direct {v5, v1, p1}, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback$$ExternalSyntheticLambda10;-><init>(Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;I)V

    invoke-interface {v2, v5}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_2b
    .catchall {:try_start_23 .. :try_end_2b} :catchall_30

    .line 293
    :try_start_2b
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 294
    nop

    .line 295
    .end local v1    # "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .end local v2    # "executor":Ljava/util/concurrent/Executor;
    .end local v3    # "identity":J
    goto :goto_b

    .line 293
    .restart local v1    # "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .restart local v2    # "executor":Ljava/util/concurrent/Executor;
    .restart local v3    # "identity":J
    :catchall_30
    move-exception v0

    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 294
    nop

    .end local p0    # "this":Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;
    .end local p1    # "broadcastId":I
    throw v0

    .line 296
    .end local v1    # "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .end local v2    # "executor":Ljava/util/concurrent/Executor;
    .end local v3    # "identity":J
    .restart local p0    # "this":Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;
    .restart local p1    # "broadcastId":I
    :cond_36
    monitor-exit p0

    .line 297
    return-void

    .line 296
    :catchall_38
    move-exception v0

    monitor-exit p0
    :try_end_3a
    .catchall {:try_start_2b .. :try_end_3a} :catchall_38

    throw v0
.end method

.method public blacklist onSourceModified(Landroid/bluetooth/BluetoothDevice;II)V
    .registers 10
    .param p1, "sink"    # Landroid/bluetooth/BluetoothDevice;
    .param p2, "sourceId"    # I
    .param p3, "reason"    # I

    .line 210
    monitor-enter p0

    .line 211
    :try_start_1
    iget-object v0, p0, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_36

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;

    .line 212
    .local v1, "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    iget-object v2, p0, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/concurrent/Executor;

    .line 213
    .local v2, "executor":Ljava/util/concurrent/Executor;
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3
    :try_end_23
    .catchall {:try_start_1 .. :try_end_23} :catchall_38

    .line 215
    .local v3, "identity":J
    :try_start_23
    new-instance v5, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback$$ExternalSyntheticLambda3;

    invoke-direct {v5, v1, p1, p2, p3}, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback$$ExternalSyntheticLambda3;-><init>(Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;Landroid/bluetooth/BluetoothDevice;II)V

    invoke-interface {v2, v5}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_2b
    .catchall {:try_start_23 .. :try_end_2b} :catchall_30

    .line 217
    :try_start_2b
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 218
    nop

    .line 219
    .end local v1    # "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .end local v2    # "executor":Ljava/util/concurrent/Executor;
    .end local v3    # "identity":J
    goto :goto_b

    .line 217
    .restart local v1    # "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .restart local v2    # "executor":Ljava/util/concurrent/Executor;
    .restart local v3    # "identity":J
    :catchall_30
    move-exception v0

    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 218
    nop

    .end local p0    # "this":Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;
    .end local p1    # "sink":Landroid/bluetooth/BluetoothDevice;
    .end local p2    # "sourceId":I
    .end local p3    # "reason":I
    throw v0

    .line 220
    .end local v1    # "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .end local v2    # "executor":Ljava/util/concurrent/Executor;
    .end local v3    # "identity":J
    .restart local p0    # "this":Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;
    .restart local p1    # "sink":Landroid/bluetooth/BluetoothDevice;
    .restart local p2    # "sourceId":I
    .restart local p3    # "reason":I
    :cond_36
    monitor-exit p0

    .line 221
    return-void

    .line 220
    :catchall_38
    move-exception v0

    monitor-exit p0
    :try_end_3a
    .catchall {:try_start_2b .. :try_end_3a} :catchall_38

    throw v0
.end method

.method public blacklist onSourceModifyFailed(Landroid/bluetooth/BluetoothDevice;II)V
    .registers 10
    .param p1, "sink"    # Landroid/bluetooth/BluetoothDevice;
    .param p2, "sourceId"    # I
    .param p3, "reason"    # I

    .line 225
    monitor-enter p0

    .line 226
    :try_start_1
    iget-object v0, p0, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_36

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;

    .line 227
    .local v1, "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    iget-object v2, p0, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/concurrent/Executor;

    .line 228
    .local v2, "executor":Ljava/util/concurrent/Executor;
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3
    :try_end_23
    .catchall {:try_start_1 .. :try_end_23} :catchall_38

    .line 230
    .local v3, "identity":J
    :try_start_23
    new-instance v5, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback$$ExternalSyntheticLambda11;

    invoke-direct {v5, v1, p1, p2, p3}, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback$$ExternalSyntheticLambda11;-><init>(Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;Landroid/bluetooth/BluetoothDevice;II)V

    invoke-interface {v2, v5}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_2b
    .catchall {:try_start_23 .. :try_end_2b} :catchall_30

    .line 232
    :try_start_2b
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 233
    nop

    .line 234
    .end local v1    # "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .end local v2    # "executor":Ljava/util/concurrent/Executor;
    .end local v3    # "identity":J
    goto :goto_b

    .line 232
    .restart local v1    # "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .restart local v2    # "executor":Ljava/util/concurrent/Executor;
    .restart local v3    # "identity":J
    :catchall_30
    move-exception v0

    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 233
    nop

    .end local p0    # "this":Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;
    .end local p1    # "sink":Landroid/bluetooth/BluetoothDevice;
    .end local p2    # "sourceId":I
    .end local p3    # "reason":I
    throw v0

    .line 235
    .end local v1    # "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .end local v2    # "executor":Ljava/util/concurrent/Executor;
    .end local v3    # "identity":J
    .restart local p0    # "this":Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;
    .restart local p1    # "sink":Landroid/bluetooth/BluetoothDevice;
    .restart local p2    # "sourceId":I
    .restart local p3    # "reason":I
    :cond_36
    monitor-exit p0

    .line 236
    return-void

    .line 235
    :catchall_38
    move-exception v0

    monitor-exit p0
    :try_end_3a
    .catchall {:try_start_2b .. :try_end_3a} :catchall_38

    throw v0
.end method

.method public blacklist onSourceRemoveFailed(Landroid/bluetooth/BluetoothDevice;II)V
    .registers 10
    .param p1, "sink"    # Landroid/bluetooth/BluetoothDevice;
    .param p2, "sourceId"    # I
    .param p3, "reason"    # I

    .line 255
    monitor-enter p0

    .line 256
    :try_start_1
    iget-object v0, p0, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_36

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;

    .line 257
    .local v1, "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    iget-object v2, p0, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/concurrent/Executor;

    .line 258
    .local v2, "executor":Ljava/util/concurrent/Executor;
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3
    :try_end_23
    .catchall {:try_start_1 .. :try_end_23} :catchall_38

    .line 260
    .local v3, "identity":J
    :try_start_23
    new-instance v5, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback$$ExternalSyntheticLambda1;

    invoke-direct {v5, v1, p1, p2, p3}, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback$$ExternalSyntheticLambda1;-><init>(Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;Landroid/bluetooth/BluetoothDevice;II)V

    invoke-interface {v2, v5}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_2b
    .catchall {:try_start_23 .. :try_end_2b} :catchall_30

    .line 262
    :try_start_2b
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 263
    nop

    .line 264
    .end local v1    # "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .end local v2    # "executor":Ljava/util/concurrent/Executor;
    .end local v3    # "identity":J
    goto :goto_b

    .line 262
    .restart local v1    # "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .restart local v2    # "executor":Ljava/util/concurrent/Executor;
    .restart local v3    # "identity":J
    :catchall_30
    move-exception v0

    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 263
    nop

    .end local p0    # "this":Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;
    .end local p1    # "sink":Landroid/bluetooth/BluetoothDevice;
    .end local p2    # "sourceId":I
    .end local p3    # "reason":I
    throw v0

    .line 265
    .end local v1    # "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .end local v2    # "executor":Ljava/util/concurrent/Executor;
    .end local v3    # "identity":J
    .restart local p0    # "this":Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;
    .restart local p1    # "sink":Landroid/bluetooth/BluetoothDevice;
    .restart local p2    # "sourceId":I
    .restart local p3    # "reason":I
    :cond_36
    monitor-exit p0

    .line 266
    return-void

    .line 265
    :catchall_38
    move-exception v0

    monitor-exit p0
    :try_end_3a
    .catchall {:try_start_2b .. :try_end_3a} :catchall_38

    throw v0
.end method

.method public blacklist onSourceRemoved(Landroid/bluetooth/BluetoothDevice;II)V
    .registers 10
    .param p1, "sink"    # Landroid/bluetooth/BluetoothDevice;
    .param p2, "sourceId"    # I
    .param p3, "reason"    # I

    .line 240
    monitor-enter p0

    .line 241
    :try_start_1
    iget-object v0, p0, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_36

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;

    .line 242
    .local v1, "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    iget-object v2, p0, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/concurrent/Executor;

    .line 243
    .local v2, "executor":Ljava/util/concurrent/Executor;
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3
    :try_end_23
    .catchall {:try_start_1 .. :try_end_23} :catchall_38

    .line 245
    .local v3, "identity":J
    :try_start_23
    new-instance v5, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback$$ExternalSyntheticLambda7;

    invoke-direct {v5, v1, p1, p2, p3}, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback$$ExternalSyntheticLambda7;-><init>(Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;Landroid/bluetooth/BluetoothDevice;II)V

    invoke-interface {v2, v5}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_2b
    .catchall {:try_start_23 .. :try_end_2b} :catchall_30

    .line 247
    :try_start_2b
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 248
    nop

    .line 249
    .end local v1    # "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .end local v2    # "executor":Ljava/util/concurrent/Executor;
    .end local v3    # "identity":J
    goto :goto_b

    .line 247
    .restart local v1    # "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .restart local v2    # "executor":Ljava/util/concurrent/Executor;
    .restart local v3    # "identity":J
    :catchall_30
    move-exception v0

    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 248
    nop

    .end local p0    # "this":Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;
    .end local p1    # "sink":Landroid/bluetooth/BluetoothDevice;
    .end local p2    # "sourceId":I
    .end local p3    # "reason":I
    throw v0

    .line 250
    .end local v1    # "cb":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    .end local v2    # "executor":Ljava/util/concurrent/Executor;
    .end local v3    # "identity":J
    .restart local p0    # "this":Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;
    .restart local p1    # "sink":Landroid/bluetooth/BluetoothDevice;
    .restart local p2    # "sourceId":I
    .restart local p3    # "reason":I
    :cond_36
    monitor-exit p0

    .line 251
    return-void

    .line 250
    :catchall_38
    move-exception v0

    monitor-exit p0
    :try_end_3a
    .catchall {:try_start_2b .. :try_end_3a} :catchall_38

    throw v0
.end method

.method public blacklist register(Ljava/util/concurrent/Executor;Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;)V
    .registers 6
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "callback"    # Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;

    .line 49
    monitor-enter p0

    .line 50
    :try_start_1
    iget-object v0, p0, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    .line 53
    iget-object v0, p0, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 55
    iget-boolean v0, p0, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;->mIsRegistered:Z
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_3b

    if-nez v0, :cond_31

    .line 57
    :try_start_12
    iget-object v0, p0, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;->mAdapter:Landroid/bluetooth/IBluetoothLeBroadcastAssistant;

    invoke-interface {v0, p0}, Landroid/bluetooth/IBluetoothLeBroadcastAssistant;->registerCallback(Landroid/bluetooth/IBluetoothLeBroadcastAssistantCallback;)V

    .line 58
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;->mIsRegistered:Z
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_12 .. :try_end_1a} :catch_1b
    .catchall {:try_start_12 .. :try_end_1a} :catchall_3b

    .line 62
    goto :goto_31

    .line 59
    :catch_1b
    move-exception v0

    .line 60
    .local v0, "e":Landroid/os/RemoteException;
    :try_start_1c
    sget-object v1, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;->TAG:Ljava/lang/String;

    const-string v2, "Failed to register broadcast assistant callback"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 61
    sget-object v1, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/Throwable;

    invoke-direct {v2}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v2}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 64
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_31
    :goto_31
    monitor-exit p0

    .line 65
    return-void

    .line 51
    :cond_33
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "callback is already registered"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;
    .end local p1    # "executor":Ljava/util/concurrent/Executor;
    .end local p2    # "callback":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    throw v0

    .line 64
    .restart local p0    # "this":Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;
    .restart local p1    # "executor":Ljava/util/concurrent/Executor;
    .restart local p2    # "callback":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    :catchall_3b
    move-exception v0

    monitor-exit p0
    :try_end_3d
    .catchall {:try_start_1c .. :try_end_3d} :catchall_3b

    throw v0
.end method

.method public blacklist unregister(Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;)V
    .registers 5
    .param p1, "callback"    # Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;

    .line 73
    monitor-enter p0

    .line 74
    :try_start_1
    iget-object v0, p0, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3b

    .line 77
    iget-object v0, p0, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 78
    iget-object v0, p0, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_39

    iget-boolean v0, p0, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;->mIsRegistered:Z
    :try_end_18
    .catchall {:try_start_1 .. :try_end_18} :catchall_43

    if-eqz v0, :cond_39

    .line 80
    :try_start_1a
    iget-object v0, p0, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;->mAdapter:Landroid/bluetooth/IBluetoothLeBroadcastAssistant;

    invoke-interface {v0, p0}, Landroid/bluetooth/IBluetoothLeBroadcastAssistant;->unregisterCallback(Landroid/bluetooth/IBluetoothLeBroadcastAssistantCallback;)V

    .line 81
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;->mIsRegistered:Z
    :try_end_22
    .catch Landroid/os/RemoteException; {:try_start_1a .. :try_end_22} :catch_23
    .catchall {:try_start_1a .. :try_end_22} :catchall_43

    .line 85
    goto :goto_39

    .line 82
    :catch_23
    move-exception v0

    .line 83
    .local v0, "e":Landroid/os/RemoteException;
    :try_start_24
    sget-object v1, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;->TAG:Ljava/lang/String;

    const-string v2, "Failed to unregister callback with service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    sget-object v1, Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/Throwable;

    invoke-direct {v2}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v2}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 87
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_39
    :goto_39
    monitor-exit p0

    .line 88
    return-void

    .line 75
    :cond_3b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "callback was not registered before"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;
    .end local p1    # "callback":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    throw v0

    .line 87
    .restart local p0    # "this":Landroid/bluetooth/BluetoothLeBroadcastAssistantCallback;
    .restart local p1    # "callback":Landroid/bluetooth/BluetoothLeBroadcastAssistant$Callback;
    :catchall_43
    move-exception v0

    monitor-exit p0
    :try_end_45
    .catchall {:try_start_24 .. :try_end_45} :catchall_43

    throw v0
.end method
