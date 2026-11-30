.class Lcom/android/server/wm/ClientLifecycleManager;
.super Ljava/lang/Object;
.source "ClientLifecycleManager.java"


# static fields
.field private static final ENABLE_BUNDLE_LAUNCH_ACTIVITY_ITEM:J = 0x1352f516L

.field private static final TAG:Ljava/lang/String; = "ClientLifecycleManager"


# instance fields
.field final mPendingTransactions:Landroid/util/ArrayMap;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Landroid/os/IBinder;",
            "Landroid/app/servertransaction/ClientTransaction;",
            ">;"
        }
    .end annotation
.end field

.field private mWms:Lcom/android/server/wm/WindowManagerService;


# direct methods
.method constructor <init>()V
    .registers 2

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wm/ClientLifecycleManager;->mPendingTransactions:Landroid/util/ArrayMap;

    return-void
.end method

.method private getOrCreatePendingTransaction(Landroid/app/IApplicationThread;)Landroid/app/servertransaction/ClientTransaction;
    .registers 6
    .param p1, "client"    # Landroid/app/IApplicationThread;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 229
    invoke-interface {p1}, Landroid/app/IApplicationThread;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    .line 230
    .local v0, "clientBinder":Landroid/os/IBinder;
    iget-object v1, p0, Lcom/android/server/wm/ClientLifecycleManager;->mPendingTransactions:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/servertransaction/ClientTransaction;

    .line 231
    .local v1, "pendingTransaction":Landroid/app/servertransaction/ClientTransaction;
    if-eqz v1, :cond_f

    .line 232
    return-object v1

    .line 236
    :cond_f
    invoke-static {p1}, Landroid/app/servertransaction/ClientTransaction;->obtain(Landroid/app/IApplicationThread;)Landroid/app/servertransaction/ClientTransaction;

    move-result-object v2

    .line 237
    .local v2, "transaction":Landroid/app/servertransaction/ClientTransaction;
    iget-object v3, p0, Lcom/android/server/wm/ClientLifecycleManager;->mPendingTransactions:Landroid/util/ArrayMap;

    invoke-virtual {v3, v0, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 238
    return-object v2
.end method

.method private onClientTransactionItemScheduled(Landroid/app/servertransaction/ClientTransaction;Z)V
    .registers 5
    .param p1, "clientTransaction"    # Landroid/app/servertransaction/ClientTransaction;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "shouldDispatchImmediately"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 245
    if-nez p2, :cond_8

    invoke-direct {p0}, Lcom/android/server/wm/ClientLifecycleManager;->shouldDispatchPendingTransactionsImmediately()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 247
    :cond_8
    iget-object v0, p0, Lcom/android/server/wm/ClientLifecycleManager;->mPendingTransactions:Landroid/util/ArrayMap;

    invoke-virtual {p1}, Landroid/app/servertransaction/ClientTransaction;->getClient()Landroid/app/IApplicationThread;

    move-result-object v1

    invoke-interface {v1}, Landroid/app/IApplicationThread;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 248
    invoke-virtual {p0, p1}, Lcom/android/server/wm/ClientLifecycleManager;->scheduleTransaction(Landroid/app/servertransaction/ClientTransaction;)V

    .line 250
    :cond_18
    return-void
.end method

.method static shouldDispatchLaunchActivityItemIndependently(Ljava/lang/String;I)Z
    .registers 5
    .param p0, "appPackageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "appUid"    # I

    .line 271
    nop

    .line 273
    invoke-static {p1}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v0

    .line 271
    const-wide/32 v1, 0x1352f516

    invoke-static {v1, v2, p0, v0}, Landroid/app/compat/CompatChanges;->isChangeEnabled(JLjava/lang/String;Landroid/os/UserHandle;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method private shouldDispatchPendingTransactionsImmediately()Z
    .registers 3

    .line 254
    iget-object v0, p0, Lcom/android/server/wm/ClientLifecycleManager;->mWms:Lcom/android/server/wm/WindowManagerService;

    const/4 v1, 0x1

    if-nez v0, :cond_6

    .line 255
    return v1

    .line 263
    :cond_6
    iget-object v0, p0, Lcom/android/server/wm/ClientLifecycleManager;->mWms:Lcom/android/server/wm/WindowManagerService;

    iget-object v0, v0, Lcom/android/server/wm/WindowManagerService;->mWindowPlacerLocked:Lcom/android/server/wm/WindowSurfacePlacer;

    invoke-virtual {v0}, Lcom/android/server/wm/WindowSurfacePlacer;->isLayoutDeferred()Z

    move-result v0

    nop

    if-nez v0, :cond_27

    iget-object v0, p0, Lcom/android/server/wm/ClientLifecycleManager;->mWms:Lcom/android/server/wm/WindowManagerService;

    iget-object v0, v0, Lcom/android/server/wm/WindowManagerService;->mWindowPlacerLocked:Lcom/android/server/wm/WindowSurfacePlacer;

    .line 264
    invoke-virtual {v0}, Lcom/android/server/wm/WindowSurfacePlacer;->isTraversalScheduled()Z

    move-result v0

    nop

    if-nez v0, :cond_27

    iget-object v0, p0, Lcom/android/server/wm/ClientLifecycleManager;->mWms:Lcom/android/server/wm/WindowManagerService;

    iget-object v0, v0, Lcom/android/server/wm/WindowManagerService;->mWindowPlacerLocked:Lcom/android/server/wm/WindowSurfacePlacer;

    .line 265
    invoke-virtual {v0}, Lcom/android/server/wm/WindowSurfacePlacer;->isInLayout()Z

    move-result v0

    if-nez v0, :cond_27

    goto :goto_28

    :cond_27
    const/4 v1, 0x0

    .line 263
    :goto_28
    return v1
.end method


# virtual methods
.method dispatchPendingTransaction(Landroid/app/IApplicationThread;)V
    .registers 6
    .param p1, "client"    # Landroid/app/IApplicationThread;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 199
    invoke-static {}, Lcom/android/window/flags/Flags;->bundleClientTransactionFlag()Z

    move-result v0

    if-nez v0, :cond_7

    .line 200
    return-void

    .line 202
    :cond_7
    iget-object v0, p0, Lcom/android/server/wm/ClientLifecycleManager;->mPendingTransactions:Landroid/util/ArrayMap;

    invoke-interface {p1}, Landroid/app/IApplicationThread;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/servertransaction/ClientTransaction;

    .line 203
    .local v0, "pendingTransaction":Landroid/app/servertransaction/ClientTransaction;
    if-eqz v0, :cond_21

    .line 205
    :try_start_15
    invoke-virtual {p0, v0}, Lcom/android/server/wm/ClientLifecycleManager;->scheduleTransaction(Landroid/app/servertransaction/ClientTransaction;)V
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_15 .. :try_end_18} :catch_19

    .line 209
    goto :goto_21

    .line 206
    :catch_19
    move-exception v1

    .line 207
    .local v1, "e":Landroid/os/RemoteException;
    const-string v2, "ClientLifecycleManager"

    const-string v3, "Failed to deliver pending transaction"

    invoke-static {v2, v3, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 211
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_21
    :goto_21
    return-void
.end method

.method dispatchPendingTransactions()V
    .registers 9

    .line 179
    invoke-static {}, Lcom/android/window/flags/Flags;->bundleClientTransactionFlag()Z

    move-result v0

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/android/server/wm/ClientLifecycleManager;->mPendingTransactions:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_f

    :cond_e
    goto :goto_40

    .line 182
    :cond_f
    const-string v0, "clientTransactionsDispatched"

    const-wide/16 v1, 0x20

    invoke-static {v1, v2, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 183
    iget-object v0, p0, Lcom/android/server/wm/ClientLifecycleManager;->mPendingTransactions:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->size()I

    move-result v0

    .line 184
    .local v0, "size":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1d
    if-ge v3, v0, :cond_36

    .line 185
    iget-object v4, p0, Lcom/android/server/wm/ClientLifecycleManager;->mPendingTransactions:Landroid/util/ArrayMap;

    invoke-virtual {v4, v3}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/servertransaction/ClientTransaction;

    .line 187
    .local v4, "transaction":Landroid/app/servertransaction/ClientTransaction;
    :try_start_27
    invoke-virtual {p0, v4}, Lcom/android/server/wm/ClientLifecycleManager;->scheduleTransaction(Landroid/app/servertransaction/ClientTransaction;)V
    :try_end_2a
    .catch Landroid/os/RemoteException; {:try_start_27 .. :try_end_2a} :catch_2b

    .line 191
    goto :goto_33

    .line 188
    :catch_2b
    move-exception v5

    .line 189
    .local v5, "e":Landroid/os/RemoteException;
    const-string v6, "ClientLifecycleManager"

    const-string v7, "Failed to deliver pending transaction"

    invoke-static {v6, v7, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 184
    .end local v4    # "transaction":Landroid/app/servertransaction/ClientTransaction;
    .end local v5    # "e":Landroid/os/RemoteException;
    :goto_33
    add-int/lit8 v3, v3, 0x1

    goto :goto_1d

    :cond_36
    nop

    .line 193
    .end local v3    # "i":I
    iget-object v3, p0, Lcom/android/server/wm/ClientLifecycleManager;->mPendingTransactions:Landroid/util/ArrayMap;

    invoke-virtual {v3}, Landroid/util/ArrayMap;->clear()V

    .line 194
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 195
    return-void

    .line 180
    .end local v0    # "size":I
    :goto_40
    return-void
.end method

.method onLayoutContinued()V
    .registers 2

    .line 220
    invoke-direct {p0}, Lcom/android/server/wm/ClientLifecycleManager;->shouldDispatchPendingTransactionsImmediately()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 222
    invoke-virtual {p0}, Lcom/android/server/wm/ClientLifecycleManager;->dispatchPendingTransactions()V

    .line 224
    :cond_9
    return-void
.end method

.method scheduleTransaction(Landroid/app/servertransaction/ClientTransaction;)V
    .registers 7
    .param p1, "transaction"    # Landroid/app/servertransaction/ClientTransaction;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 79
    invoke-virtual {p1}, Landroid/app/servertransaction/ClientTransaction;->getClient()Landroid/app/IApplicationThread;

    move-result-object v0

    .line 81
    .local v0, "client":Landroid/app/IApplicationThread;
    :try_start_4
    invoke-virtual {p1}, Landroid/app/servertransaction/ClientTransaction;->schedule()V
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_7} :catch_11
    .catchall {:try_start_4 .. :try_end_7} :catchall_f

    .line 87
    instance-of v1, v0, Landroid/os/Binder;

    if-nez v1, :cond_e

    .line 91
    invoke-virtual {p1}, Landroid/app/servertransaction/ClientTransaction;->recycle()V

    .line 94
    :cond_e
    return-void

    .line 87
    :catchall_f
    move-exception v1

    goto :goto_32

    .line 82
    :catch_11
    move-exception v1

    .line 83
    .local v1, "e":Landroid/os/RemoteException;
    :try_start_12
    const-string v2, "ClientLifecycleManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Failed to deliver transaction for "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, "\ntransaction="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    nop

    .end local v0    # "client":Landroid/app/IApplicationThread;
    .end local p0    # "this":Lcom/android/server/wm/ClientLifecycleManager;
    .end local p1    # "transaction":Landroid/app/servertransaction/ClientTransaction;
    throw v1
    :try_end_32
    .catchall {:try_start_12 .. :try_end_32} :catchall_f

    .line 87
    .end local v1    # "e":Landroid/os/RemoteException;
    .restart local v0    # "client":Landroid/app/IApplicationThread;
    .restart local p0    # "this":Lcom/android/server/wm/ClientLifecycleManager;
    .restart local p1    # "transaction":Landroid/app/servertransaction/ClientTransaction;
    :goto_32
    instance-of v2, v0, Landroid/os/Binder;

    if-nez v2, :cond_39

    .line 91
    invoke-virtual {p1}, Landroid/app/servertransaction/ClientTransaction;->recycle()V

    .line 93
    :cond_39
    throw v1
.end method

.method scheduleTransactionAndLifecycleItems(Landroid/app/IApplicationThread;Landroid/app/servertransaction/ClientTransactionItem;Landroid/app/servertransaction/ActivityLifecycleItem;)V
    .registers 5
    .param p1, "client"    # Landroid/app/IApplicationThread;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "transactionItem"    # Landroid/app/servertransaction/ClientTransactionItem;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "lifecycleItem"    # Landroid/app/servertransaction/ActivityLifecycleItem;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 138
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/android/server/wm/ClientLifecycleManager;->scheduleTransactionAndLifecycleItems(Landroid/app/IApplicationThread;Landroid/app/servertransaction/ClientTransactionItem;Landroid/app/servertransaction/ActivityLifecycleItem;Z)V

    .line 140
    return-void
.end method

.method scheduleTransactionAndLifecycleItems(Landroid/app/IApplicationThread;Landroid/app/servertransaction/ClientTransactionItem;Landroid/app/servertransaction/ActivityLifecycleItem;Z)V
    .registers 6
    .param p1, "client"    # Landroid/app/IApplicationThread;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "transactionItem"    # Landroid/app/servertransaction/ClientTransactionItem;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "lifecycleItem"    # Landroid/app/servertransaction/ActivityLifecycleItem;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "shouldDispatchImmediately"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 162
    invoke-static {}, Lcom/android/window/flags/Flags;->bundleClientTransactionFlag()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 163
    invoke-direct {p0, p1}, Lcom/android/server/wm/ClientLifecycleManager;->getOrCreatePendingTransaction(Landroid/app/IApplicationThread;)Landroid/app/servertransaction/ClientTransaction;

    move-result-object v0

    .line 164
    .local v0, "clientTransaction":Landroid/app/servertransaction/ClientTransaction;
    invoke-virtual {v0, p2}, Landroid/app/servertransaction/ClientTransaction;->addTransactionItem(Landroid/app/servertransaction/ClientTransactionItem;)V

    .line 165
    invoke-virtual {v0, p3}, Landroid/app/servertransaction/ClientTransaction;->addTransactionItem(Landroid/app/servertransaction/ClientTransactionItem;)V

    .line 167
    invoke-direct {p0, v0, p4}, Lcom/android/server/wm/ClientLifecycleManager;->onClientTransactionItemScheduled(Landroid/app/servertransaction/ClientTransaction;Z)V

    .line 168
    .end local v0    # "clientTransaction":Landroid/app/servertransaction/ClientTransaction;
    goto :goto_21

    .line 170
    :cond_14
    invoke-static {p1}, Landroid/app/servertransaction/ClientTransaction;->obtain(Landroid/app/IApplicationThread;)Landroid/app/servertransaction/ClientTransaction;

    move-result-object v0

    .line 171
    .restart local v0    # "clientTransaction":Landroid/app/servertransaction/ClientTransaction;
    invoke-virtual {v0, p2}, Landroid/app/servertransaction/ClientTransaction;->addTransactionItem(Landroid/app/servertransaction/ClientTransactionItem;)V

    .line 172
    invoke-virtual {v0, p3}, Landroid/app/servertransaction/ClientTransaction;->addTransactionItem(Landroid/app/servertransaction/ClientTransactionItem;)V

    .line 173
    invoke-virtual {p0, v0}, Lcom/android/server/wm/ClientLifecycleManager;->scheduleTransaction(Landroid/app/servertransaction/ClientTransaction;)V

    .line 175
    .end local v0    # "clientTransaction":Landroid/app/servertransaction/ClientTransaction;
    :goto_21
    return-void
.end method

.method scheduleTransactionItem(Landroid/app/IApplicationThread;Landroid/app/servertransaction/ClientTransactionItem;)V
    .registers 5
    .param p1, "client"    # Landroid/app/IApplicationThread;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "transactionItem"    # Landroid/app/servertransaction/ClientTransactionItem;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 120
    invoke-static {}, Lcom/android/window/flags/Flags;->bundleClientTransactionFlag()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 121
    invoke-direct {p0, p1}, Lcom/android/server/wm/ClientLifecycleManager;->getOrCreatePendingTransaction(Landroid/app/IApplicationThread;)Landroid/app/servertransaction/ClientTransaction;

    move-result-object v0

    .line 122
    .local v0, "clientTransaction":Landroid/app/servertransaction/ClientTransaction;
    invoke-virtual {v0, p2}, Landroid/app/servertransaction/ClientTransaction;->addTransactionItem(Landroid/app/servertransaction/ClientTransactionItem;)V

    .line 124
    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/android/server/wm/ClientLifecycleManager;->onClientTransactionItemScheduled(Landroid/app/servertransaction/ClientTransaction;Z)V

    .line 126
    .end local v0    # "clientTransaction":Landroid/app/servertransaction/ClientTransaction;
    goto :goto_1c

    .line 128
    :cond_12
    invoke-static {p1}, Landroid/app/servertransaction/ClientTransaction;->obtain(Landroid/app/IApplicationThread;)Landroid/app/servertransaction/ClientTransaction;

    move-result-object v0

    .line 129
    .restart local v0    # "clientTransaction":Landroid/app/servertransaction/ClientTransaction;
    invoke-virtual {v0, p2}, Landroid/app/servertransaction/ClientTransaction;->addTransactionItem(Landroid/app/servertransaction/ClientTransactionItem;)V

    .line 131
    invoke-virtual {p0, v0}, Lcom/android/server/wm/ClientLifecycleManager;->scheduleTransaction(Landroid/app/servertransaction/ClientTransaction;)V

    .line 133
    .end local v0    # "clientTransaction":Landroid/app/servertransaction/ClientTransaction;
    :goto_1c
    return-void
.end method

.method scheduleTransactionItemNow(Landroid/app/IApplicationThread;Landroid/app/servertransaction/ClientTransactionItem;)V
    .registers 4
    .param p1, "client"    # Landroid/app/IApplicationThread;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "transactionItem"    # Landroid/app/servertransaction/ClientTransactionItem;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 104
    invoke-static {p1}, Landroid/app/servertransaction/ClientTransaction;->obtain(Landroid/app/IApplicationThread;)Landroid/app/servertransaction/ClientTransaction;

    move-result-object v0

    .line 105
    .local v0, "clientTransaction":Landroid/app/servertransaction/ClientTransaction;
    invoke-virtual {v0, p2}, Landroid/app/servertransaction/ClientTransaction;->addTransactionItem(Landroid/app/servertransaction/ClientTransactionItem;)V

    .line 106
    invoke-virtual {p0, v0}, Lcom/android/server/wm/ClientLifecycleManager;->scheduleTransaction(Landroid/app/servertransaction/ClientTransaction;)V

    .line 107
    return-void
.end method

.method setWindowManager(Lcom/android/server/wm/WindowManagerService;)V
    .registers 2
    .param p1, "wms"    # Lcom/android/server/wm/WindowManagerService;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 66
    iput-object p1, p0, Lcom/android/server/wm/ClientLifecycleManager;->mWms:Lcom/android/server/wm/WindowManagerService;

    .line 67
    return-void
.end method
