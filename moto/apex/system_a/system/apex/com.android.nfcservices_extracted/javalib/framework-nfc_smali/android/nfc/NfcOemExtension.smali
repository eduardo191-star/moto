.class public final Landroid/nfc/NfcOemExtension;
.super Ljava/lang/Object;
.source "NfcOemExtension.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/nfc/NfcOemExtension$Callback;,
        Landroid/nfc/NfcOemExtension$NfcOemExtensionCallback;
    }
.end annotation


# static fields
.field private static final blacklist OEM_EXTENSION_RESPONSE_THRESHOLD_MS:I = 0x7d0

.field private static final blacklist TAG:Ljava/lang/String; = "NfcOemExtension"


# instance fields
.field private final blacklist mAdapter:Landroid/nfc/NfcAdapter;

.field private blacklist mCallback:Landroid/nfc/NfcOemExtension$Callback;

.field private final blacklist mContext:Landroid/content/Context;

.field private blacklist mExecutor:Ljava/util/concurrent/Executor;

.field private final blacklist mLock:Ljava/lang/Object;

.field private final blacklist mOemNfcExtensionCallback:Landroid/nfc/NfcOemExtension$NfcOemExtensionCallback;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmCallback(Landroid/nfc/NfcOemExtension;)Landroid/nfc/NfcOemExtension$Callback;
    .registers 1

    iget-object p0, p0, Landroid/nfc/NfcOemExtension;->mCallback:Landroid/nfc/NfcOemExtension$Callback;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmExecutor(Landroid/nfc/NfcOemExtension;)Ljava/util/concurrent/Executor;
    .registers 1

    iget-object p0, p0, Landroid/nfc/NfcOemExtension;->mExecutor:Ljava/util/concurrent/Executor;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmLock(Landroid/nfc/NfcOemExtension;)Ljava/lang/Object;
    .registers 1

    iget-object p0, p0, Landroid/nfc/NfcOemExtension;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method public constructor blacklist <init>(Landroid/content/Context;Landroid/nfc/NfcAdapter;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "adapter"    # Landroid/nfc/NfcAdapter;

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/nfc/NfcOemExtension;->mExecutor:Ljava/util/concurrent/Executor;

    .line 47
    iput-object v0, p0, Landroid/nfc/NfcOemExtension;->mCallback:Landroid/nfc/NfcOemExtension$Callback;

    .line 48
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Landroid/nfc/NfcOemExtension;->mLock:Ljava/lang/Object;

    .line 70
    iput-object p1, p0, Landroid/nfc/NfcOemExtension;->mContext:Landroid/content/Context;

    .line 71
    iput-object p2, p0, Landroid/nfc/NfcOemExtension;->mAdapter:Landroid/nfc/NfcAdapter;

    .line 72
    new-instance v1, Landroid/nfc/NfcOemExtension$NfcOemExtensionCallback;

    invoke-direct {v1, p0, v0}, Landroid/nfc/NfcOemExtension$NfcOemExtensionCallback;-><init>(Landroid/nfc/NfcOemExtension;Landroid/nfc/NfcOemExtension$NfcOemExtensionCallback-IA;)V

    iput-object v1, p0, Landroid/nfc/NfcOemExtension;->mOemNfcExtensionCallback:Landroid/nfc/NfcOemExtension$NfcOemExtensionCallback;

    .line 73
    return-void
.end method


# virtual methods
.method public blacklist clearPreference()V
    .registers 3

    .line 138
    :try_start_0
    sget-object v0, Landroid/nfc/NfcAdapter;->sService:Landroid/nfc/INfcAdapter;

    invoke-interface {v0}, Landroid/nfc/INfcAdapter;->clearPreference()V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_6

    .line 141
    goto :goto_c

    .line 139
    :catch_6
    move-exception v0

    .line 140
    .local v0, "e":Landroid/os/RemoteException;
    iget-object v1, p0, Landroid/nfc/NfcOemExtension;->mAdapter:Landroid/nfc/NfcAdapter;

    invoke-virtual {v1, v0}, Landroid/nfc/NfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 142
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_c
    return-void
.end method

.method public blacklist maybeTriggerFirmwareUpdate()V
    .registers 3

    .line 166
    :try_start_0
    sget-object v0, Landroid/nfc/NfcAdapter;->sService:Landroid/nfc/INfcAdapter;

    invoke-interface {v0}, Landroid/nfc/INfcAdapter;->checkFirmware()V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_6

    .line 169
    goto :goto_c

    .line 167
    :catch_6
    move-exception v0

    .line 168
    .local v0, "e":Landroid/os/RemoteException;
    iget-object v1, p0, Landroid/nfc/NfcOemExtension;->mAdapter:Landroid/nfc/NfcAdapter;

    invoke-virtual {v1, v0}, Landroid/nfc/NfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 170
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_c
    return-void
.end method

.method public blacklist registerCallback(Ljava/util/concurrent/Executor;Landroid/nfc/NfcOemExtension$Callback;)V
    .registers 6
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "callback"    # Landroid/nfc/NfcOemExtension$Callback;

    .line 86
    iget-object v0, p0, Landroid/nfc/NfcOemExtension;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 87
    :try_start_3
    iget-object v1, p0, Landroid/nfc/NfcOemExtension;->mCallback:Landroid/nfc/NfcOemExtension$Callback;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_28

    if-nez v1, :cond_1b

    .line 93
    :try_start_7
    sget-object v1, Landroid/nfc/NfcAdapter;->sService:Landroid/nfc/INfcAdapter;

    iget-object v2, p0, Landroid/nfc/NfcOemExtension;->mOemNfcExtensionCallback:Landroid/nfc/NfcOemExtension$NfcOemExtensionCallback;

    invoke-interface {v1, v2}, Landroid/nfc/INfcAdapter;->registerOemExtensionCallback(Landroid/nfc/INfcOemExtensionCallback;)V

    .line 94
    iput-object p2, p0, Landroid/nfc/NfcOemExtension;->mCallback:Landroid/nfc/NfcOemExtension$Callback;

    .line 95
    iput-object p1, p0, Landroid/nfc/NfcOemExtension;->mExecutor:Ljava/util/concurrent/Executor;
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_12} :catch_13
    .catchall {:try_start_7 .. :try_end_12} :catchall_28

    .line 98
    goto :goto_19

    .line 96
    :catch_13
    move-exception v1

    .line 97
    .local v1, "e":Landroid/os/RemoteException;
    :try_start_14
    iget-object v2, p0, Landroid/nfc/NfcOemExtension;->mAdapter:Landroid/nfc/NfcAdapter;

    invoke-virtual {v2, v1}, Landroid/nfc/NfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 99
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_19
    monitor-exit v0

    .line 100
    return-void

    .line 88
    :cond_1b
    const-string v1, "NfcOemExtension"

    const-string v2, "Callback already registered. Unregister existing callback beforeregistering"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-direct {v1}, Ljava/lang/IllegalArgumentException;-><init>()V

    .end local p0    # "this":Landroid/nfc/NfcOemExtension;
    .end local p1    # "executor":Ljava/util/concurrent/Executor;
    .end local p2    # "callback":Landroid/nfc/NfcOemExtension$Callback;
    throw v1

    .line 99
    .restart local p0    # "this":Landroid/nfc/NfcOemExtension;
    .restart local p1    # "executor":Ljava/util/concurrent/Executor;
    .restart local p2    # "callback":Landroid/nfc/NfcOemExtension$Callback;
    :catchall_28
    move-exception v1

    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_14 .. :try_end_2a} :catchall_28

    throw v1
.end method

.method public blacklist synchronizeScreenState()V
    .registers 3

    .line 151
    :try_start_0
    sget-object v0, Landroid/nfc/NfcAdapter;->sService:Landroid/nfc/INfcAdapter;

    invoke-interface {v0}, Landroid/nfc/INfcAdapter;->setScreenState()V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_6

    .line 154
    goto :goto_c

    .line 152
    :catch_6
    move-exception v0

    .line 153
    .local v0, "e":Landroid/os/RemoteException;
    iget-object v1, p0, Landroid/nfc/NfcOemExtension;->mAdapter:Landroid/nfc/NfcAdapter;

    invoke-virtual {v1, v0}, Landroid/nfc/NfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 155
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_c
    return-void
.end method

.method public blacklist unregisterCallback(Landroid/nfc/NfcOemExtension$Callback;)V
    .registers 5
    .param p1, "callback"    # Landroid/nfc/NfcOemExtension$Callback;

    .line 115
    iget-object v0, p0, Landroid/nfc/NfcOemExtension;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 116
    :try_start_3
    iget-object v1, p0, Landroid/nfc/NfcOemExtension;->mCallback:Landroid/nfc/NfcOemExtension$Callback;

    if-eqz v1, :cond_20

    iget-object v1, p0, Landroid/nfc/NfcOemExtension;->mCallback:Landroid/nfc/NfcOemExtension$Callback;
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_2d

    if-ne v1, p1, :cond_20

    .line 121
    :try_start_b
    sget-object v1, Landroid/nfc/NfcAdapter;->sService:Landroid/nfc/INfcAdapter;

    iget-object v2, p0, Landroid/nfc/NfcOemExtension;->mOemNfcExtensionCallback:Landroid/nfc/NfcOemExtension$NfcOemExtensionCallback;

    invoke-interface {v1, v2}, Landroid/nfc/INfcAdapter;->unregisterOemExtensionCallback(Landroid/nfc/INfcOemExtensionCallback;)V

    .line 122
    const/4 v1, 0x0

    iput-object v1, p0, Landroid/nfc/NfcOemExtension;->mCallback:Landroid/nfc/NfcOemExtension$Callback;

    .line 123
    iput-object v1, p0, Landroid/nfc/NfcOemExtension;->mExecutor:Ljava/util/concurrent/Executor;
    :try_end_17
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_17} :catch_18
    .catchall {:try_start_b .. :try_end_17} :catchall_2d

    .line 126
    goto :goto_1e

    .line 124
    :catch_18
    move-exception v1

    .line 125
    .local v1, "e":Landroid/os/RemoteException;
    :try_start_19
    iget-object v2, p0, Landroid/nfc/NfcOemExtension;->mAdapter:Landroid/nfc/NfcAdapter;

    invoke-virtual {v2, v1}, Landroid/nfc/NfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 127
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_1e
    monitor-exit v0

    .line 128
    return-void

    .line 117
    :cond_20
    const-string v1, "NfcOemExtension"

    const-string v2, "Callback not registered"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 118
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-direct {v1}, Ljava/lang/IllegalArgumentException;-><init>()V

    .end local p0    # "this":Landroid/nfc/NfcOemExtension;
    .end local p1    # "callback":Landroid/nfc/NfcOemExtension$Callback;
    throw v1

    .line 127
    .restart local p0    # "this":Landroid/nfc/NfcOemExtension;
    .restart local p1    # "callback":Landroid/nfc/NfcOemExtension$Callback;
    :catchall_2d
    move-exception v1

    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_19 .. :try_end_2f} :catchall_2d

    throw v1
.end method
