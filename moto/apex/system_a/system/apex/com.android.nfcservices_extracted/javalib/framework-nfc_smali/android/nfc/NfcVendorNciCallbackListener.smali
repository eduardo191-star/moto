.class public final Landroid/nfc/NfcVendorNciCallbackListener;
.super Landroid/nfc/INfcVendorNciCallback$Stub;
.source "NfcVendorNciCallbackListener.java"


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "Nfc.NfcVendorNciCallbacks"


# instance fields
.field private final blacklist mAdapter:Landroid/nfc/INfcAdapter;

.field private final blacklist mCallbackMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/nfc/NfcAdapter$NfcVendorNciCallback;",
            "Ljava/util/concurrent/Executor;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mIsRegistered:Z


# direct methods
.method public constructor blacklist <init>(Landroid/nfc/INfcAdapter;)V
    .registers 3
    .param p1, "adapter"    # Landroid/nfc/INfcAdapter;

    .line 37
    invoke-direct {p0}, Landroid/nfc/INfcVendorNciCallback$Stub;-><init>()V

    .line 34
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/nfc/NfcVendorNciCallbackListener;->mIsRegistered:Z

    .line 35
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroid/nfc/NfcVendorNciCallbackListener;->mCallbackMap:Ljava/util/Map;

    .line 38
    iput-object p1, p0, Landroid/nfc/NfcVendorNciCallbackListener;->mAdapter:Landroid/nfc/INfcAdapter;

    .line 39
    return-void
.end method

.method static synthetic blacklist lambda$onVendorNotificationReceived$1(Landroid/nfc/NfcAdapter$NfcVendorNciCallback;II[B)V
    .registers 4
    .param p0, "callback"    # Landroid/nfc/NfcAdapter$NfcVendorNciCallback;
    .param p1, "gid"    # I
    .param p2, "oid"    # I
    .param p3, "payload"    # [B

    .line 106
    invoke-interface {p0, p1, p2, p3}, Landroid/nfc/NfcAdapter$NfcVendorNciCallback;->onVendorNciNotification(II[B)V

    return-void
.end method

.method static synthetic blacklist lambda$onVendorResponseReceived$0(Landroid/nfc/NfcAdapter$NfcVendorNciCallback;II[B)V
    .registers 4
    .param p0, "callback"    # Landroid/nfc/NfcAdapter$NfcVendorNciCallback;
    .param p1, "gid"    # I
    .param p2, "oid"    # I
    .param p3, "payload"    # [B

    .line 88
    invoke-interface {p0, p1, p2, p3}, Landroid/nfc/NfcAdapter$NfcVendorNciCallback;->onVendorNciResponse(II[B)V

    return-void
.end method


# virtual methods
.method public blacklist onVendorNotificationReceived(II[B)V
    .registers 10
    .param p1, "gid"    # I
    .param p2, "oid"    # I
    .param p3, "payload"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 101
    monitor-enter p0

    .line 102
    :try_start_1
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_3c

    .line 104
    .local v0, "identity":J
    :try_start_5
    iget-object v2, p0, Landroid/nfc/NfcVendorNciCallbackListener;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/nfc/NfcAdapter$NfcVendorNciCallback;

    .line 105
    .local v3, "callback":Landroid/nfc/NfcAdapter$NfcVendorNciCallback;
    iget-object v4, p0, Landroid/nfc/NfcVendorNciCallbackListener;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/concurrent/Executor;

    .line 106
    .local v4, "executor":Ljava/util/concurrent/Executor;
    new-instance v5, Landroid/nfc/NfcVendorNciCallbackListener$$ExternalSyntheticLambda1;

    invoke-direct {v5, v3, p1, p2, p3}, Landroid/nfc/NfcVendorNciCallbackListener$$ExternalSyntheticLambda1;-><init>(Landroid/nfc/NfcAdapter$NfcVendorNciCallback;II[B)V

    invoke-interface {v4, v5}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_2b
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_2b} :catch_34
    .catchall {:try_start_5 .. :try_end_2b} :catchall_32

    .line 107
    .end local v3    # "callback":Landroid/nfc/NfcAdapter$NfcVendorNciCallback;
    .end local v4    # "executor":Ljava/util/concurrent/Executor;
    goto :goto_f

    .line 111
    :cond_2c
    :try_start_2c
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 112
    nop

    .line 113
    .end local v0    # "identity":J
    monitor-exit p0
    :try_end_31
    .catchall {:try_start_2c .. :try_end_31} :catchall_3c

    .line 114
    return-void

    .line 111
    .restart local v0    # "identity":J
    :catchall_32
    move-exception v2

    goto :goto_37

    .line 108
    :catch_34
    move-exception v2

    .line 109
    .local v2, "ex":Ljava/lang/RuntimeException;
    nop

    .end local v0    # "identity":J
    .end local p0    # "this":Landroid/nfc/NfcVendorNciCallbackListener;
    .end local p1    # "gid":I
    .end local p2    # "oid":I
    .end local p3    # "payload":[B
    :try_start_36
    throw v2
    :try_end_37
    .catchall {:try_start_36 .. :try_end_37} :catchall_32

    .line 111
    .end local v2    # "ex":Ljava/lang/RuntimeException;
    .restart local v0    # "identity":J
    .restart local p0    # "this":Landroid/nfc/NfcVendorNciCallbackListener;
    .restart local p1    # "gid":I
    .restart local p2    # "oid":I
    .restart local p3    # "payload":[B
    :goto_37
    :try_start_37
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 112
    nop

    .end local p0    # "this":Landroid/nfc/NfcVendorNciCallbackListener;
    .end local p1    # "gid":I
    .end local p2    # "oid":I
    .end local p3    # "payload":[B
    throw v2

    .line 113
    .end local v0    # "identity":J
    .restart local p0    # "this":Landroid/nfc/NfcVendorNciCallbackListener;
    .restart local p1    # "gid":I
    .restart local p2    # "oid":I
    .restart local p3    # "payload":[B
    :catchall_3c
    move-exception v0

    monitor-exit p0
    :try_end_3e
    .catchall {:try_start_37 .. :try_end_3e} :catchall_3c

    throw v0
.end method

.method public blacklist onVendorResponseReceived(II[B)V
    .registers 10
    .param p1, "gid"    # I
    .param p2, "oid"    # I
    .param p3, "payload"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 83
    monitor-enter p0

    .line 84
    :try_start_1
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_3c

    .line 86
    .local v0, "identity":J
    :try_start_5
    iget-object v2, p0, Landroid/nfc/NfcVendorNciCallbackListener;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/nfc/NfcAdapter$NfcVendorNciCallback;

    .line 87
    .local v3, "callback":Landroid/nfc/NfcAdapter$NfcVendorNciCallback;
    iget-object v4, p0, Landroid/nfc/NfcVendorNciCallbackListener;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/concurrent/Executor;

    .line 88
    .local v4, "executor":Ljava/util/concurrent/Executor;
    new-instance v5, Landroid/nfc/NfcVendorNciCallbackListener$$ExternalSyntheticLambda0;

    invoke-direct {v5, v3, p1, p2, p3}, Landroid/nfc/NfcVendorNciCallbackListener$$ExternalSyntheticLambda0;-><init>(Landroid/nfc/NfcAdapter$NfcVendorNciCallback;II[B)V

    invoke-interface {v4, v5}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_2b
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_2b} :catch_34
    .catchall {:try_start_5 .. :try_end_2b} :catchall_32

    .line 89
    .end local v3    # "callback":Landroid/nfc/NfcAdapter$NfcVendorNciCallback;
    .end local v4    # "executor":Ljava/util/concurrent/Executor;
    goto :goto_f

    .line 93
    :cond_2c
    :try_start_2c
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 94
    nop

    .line 95
    .end local v0    # "identity":J
    monitor-exit p0
    :try_end_31
    .catchall {:try_start_2c .. :try_end_31} :catchall_3c

    .line 96
    return-void

    .line 93
    .restart local v0    # "identity":J
    :catchall_32
    move-exception v2

    goto :goto_37

    .line 90
    :catch_34
    move-exception v2

    .line 91
    .local v2, "ex":Ljava/lang/RuntimeException;
    nop

    .end local v0    # "identity":J
    .end local p0    # "this":Landroid/nfc/NfcVendorNciCallbackListener;
    .end local p1    # "gid":I
    .end local p2    # "oid":I
    .end local p3    # "payload":[B
    :try_start_36
    throw v2
    :try_end_37
    .catchall {:try_start_36 .. :try_end_37} :catchall_32

    .line 93
    .end local v2    # "ex":Ljava/lang/RuntimeException;
    .restart local v0    # "identity":J
    .restart local p0    # "this":Landroid/nfc/NfcVendorNciCallbackListener;
    .restart local p1    # "gid":I
    .restart local p2    # "oid":I
    .restart local p3    # "payload":[B
    :goto_37
    :try_start_37
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 94
    nop

    .end local p0    # "this":Landroid/nfc/NfcVendorNciCallbackListener;
    .end local p1    # "gid":I
    .end local p2    # "oid":I
    .end local p3    # "payload":[B
    throw v2

    .line 95
    .end local v0    # "identity":J
    .restart local p0    # "this":Landroid/nfc/NfcVendorNciCallbackListener;
    .restart local p1    # "gid":I
    .restart local p2    # "oid":I
    .restart local p3    # "payload":[B
    :catchall_3c
    move-exception v0

    monitor-exit p0
    :try_end_3e
    .catchall {:try_start_37 .. :try_end_3e} :catchall_3c

    throw v0
.end method

.method public blacklist register(Ljava/util/concurrent/Executor;Landroid/nfc/NfcAdapter$NfcVendorNciCallback;)V
    .registers 6
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "callback"    # Landroid/nfc/NfcAdapter$NfcVendorNciCallback;

    .line 42
    monitor-enter p0

    .line 43
    :try_start_1
    iget-object v0, p0, Landroid/nfc/NfcVendorNciCallbackListener;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 44
    monitor-exit p0

    return-void

    .line 46
    :cond_b
    iget-object v0, p0, Landroid/nfc/NfcVendorNciCallbackListener;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    iget-boolean v0, p0, Landroid/nfc/NfcVendorNciCallbackListener;->mIsRegistered:Z
    :try_end_12
    .catchall {:try_start_1 .. :try_end_12} :catchall_31

    if-nez v0, :cond_2f

    .line 49
    :try_start_14
    iget-object v0, p0, Landroid/nfc/NfcVendorNciCallbackListener;->mAdapter:Landroid/nfc/INfcAdapter;

    invoke-interface {v0, p0}, Landroid/nfc/INfcAdapter;->registerVendorExtensionCallback(Landroid/nfc/INfcVendorNciCallback;)V

    .line 50
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/nfc/NfcVendorNciCallbackListener;->mIsRegistered:Z
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_14 .. :try_end_1c} :catch_1d
    .catchall {:try_start_14 .. :try_end_1c} :catchall_31

    .line 55
    goto :goto_2f

    .line 51
    :catch_1d
    move-exception v0

    .line 52
    .local v0, "e":Landroid/os/RemoteException;
    :try_start_1e
    const-string v1, "Nfc.NfcVendorNciCallbacks"

    const-string v2, "Failed to register adapter state callback"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 53
    iget-object v1, p0, Landroid/nfc/NfcVendorNciCallbackListener;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v1, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 54
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    .end local p0    # "this":Landroid/nfc/NfcVendorNciCallbackListener;
    .end local p1    # "executor":Ljava/util/concurrent/Executor;
    .end local p2    # "callback":Landroid/nfc/NfcAdapter$NfcVendorNciCallback;
    throw v1

    .line 57
    .end local v0    # "e":Landroid/os/RemoteException;
    .restart local p0    # "this":Landroid/nfc/NfcVendorNciCallbackListener;
    .restart local p1    # "executor":Ljava/util/concurrent/Executor;
    .restart local p2    # "callback":Landroid/nfc/NfcAdapter$NfcVendorNciCallback;
    :cond_2f
    :goto_2f
    monitor-exit p0

    .line 58
    return-void

    .line 57
    :catchall_31
    move-exception v0

    monitor-exit p0
    :try_end_33
    .catchall {:try_start_1e .. :try_end_33} :catchall_31

    throw v0
.end method

.method public blacklist unregister(Landroid/nfc/NfcAdapter$NfcVendorNciCallback;)V
    .registers 5
    .param p1, "callback"    # Landroid/nfc/NfcAdapter$NfcVendorNciCallback;

    .line 61
    monitor-enter p0

    .line 62
    :try_start_1
    iget-object v0, p0, Landroid/nfc/NfcVendorNciCallbackListener;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_39

    iget-boolean v0, p0, Landroid/nfc/NfcVendorNciCallbackListener;->mIsRegistered:Z

    if-nez v0, :cond_e

    goto :goto_39

    .line 65
    :cond_e
    iget-object v0, p0, Landroid/nfc/NfcVendorNciCallbackListener;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0
    :try_end_14
    .catchall {:try_start_1 .. :try_end_14} :catchall_3b

    const/4 v1, 0x1

    if-ne v0, v1, :cond_32

    .line 67
    :try_start_17
    iget-object v0, p0, Landroid/nfc/NfcVendorNciCallbackListener;->mAdapter:Landroid/nfc/INfcAdapter;

    invoke-interface {v0, p0}, Landroid/nfc/INfcAdapter;->unregisterVendorExtensionCallback(Landroid/nfc/INfcVendorNciCallback;)V

    .line 68
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/nfc/NfcVendorNciCallbackListener;->mIsRegistered:Z

    .line 69
    iget-object v0, p0, Landroid/nfc/NfcVendorNciCallbackListener;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_24
    .catch Landroid/os/RemoteException; {:try_start_17 .. :try_end_24} :catch_25
    .catchall {:try_start_17 .. :try_end_24} :catchall_3b

    .line 73
    goto :goto_37

    .line 70
    :catch_25
    move-exception v0

    .line 71
    .local v0, "e":Landroid/os/RemoteException;
    :try_start_26
    const-string v1, "Nfc.NfcVendorNciCallbacks"

    const-string v2, "Failed to unregister AdapterStateCallback with service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 72
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    .end local p0    # "this":Landroid/nfc/NfcVendorNciCallbackListener;
    .end local p1    # "callback":Landroid/nfc/NfcAdapter$NfcVendorNciCallback;
    throw v1

    .line 75
    .end local v0    # "e":Landroid/os/RemoteException;
    .restart local p0    # "this":Landroid/nfc/NfcVendorNciCallbackListener;
    .restart local p1    # "callback":Landroid/nfc/NfcAdapter$NfcVendorNciCallback;
    :cond_32
    iget-object v0, p0, Landroid/nfc/NfcVendorNciCallbackListener;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 77
    :goto_37
    monitor-exit p0

    .line 78
    return-void

    .line 63
    :cond_39
    :goto_39
    monitor-exit p0

    return-void

    .line 77
    :catchall_3b
    move-exception v0

    monitor-exit p0
    :try_end_3d
    .catchall {:try_start_26 .. :try_end_3d} :catchall_3b

    throw v0
.end method
