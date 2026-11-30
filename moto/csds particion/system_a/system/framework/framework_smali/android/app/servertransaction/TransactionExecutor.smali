.class public Landroid/app/servertransaction/TransactionExecutor;
.super Ljava/lang/Object;
.source "TransactionExecutor.java"


# static fields
.field private static final greylist-max-o DEBUG_RESOLVER:Z = false

.field private static final greylist-max-o TAG:Ljava/lang/String; = "TransactionExecutor"


# instance fields
.field private final greylist-max-o mHelper:Landroid/app/servertransaction/TransactionExecutorHelper;

.field private final greylist-max-o mPendingActions:Landroid/app/servertransaction/PendingTransactionActions;

.field private final greylist-max-o mTransactionHandler:Landroid/app/ClientTransactionHandler;


# direct methods
.method public constructor greylist-max-o <init>(Landroid/app/ClientTransactionHandler;)V
    .registers 3
    .param p1, "clientTransactionHandler"    # Landroid/app/ClientTransactionHandler;

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    new-instance v0, Landroid/app/servertransaction/PendingTransactionActions;

    invoke-direct {v0}, Landroid/app/servertransaction/PendingTransactionActions;-><init>()V

    iput-object v0, p0, Landroid/app/servertransaction/TransactionExecutor;->mPendingActions:Landroid/app/servertransaction/PendingTransactionActions;

    .line 58
    new-instance v0, Landroid/app/servertransaction/TransactionExecutorHelper;

    invoke-direct {v0}, Landroid/app/servertransaction/TransactionExecutorHelper;-><init>()V

    iput-object v0, p0, Landroid/app/servertransaction/TransactionExecutor;->mHelper:Landroid/app/servertransaction/TransactionExecutorHelper;

    .line 62
    iput-object p1, p0, Landroid/app/servertransaction/TransactionExecutor;->mTransactionHandler:Landroid/app/ClientTransactionHandler;

    .line 63
    return-void
.end method

.method private blacklist cycleToPath(Landroid/app/ActivityThread$ActivityClientRecord;IZLandroid/app/servertransaction/ClientTransaction;)V
    .registers 7
    .param p1, "r"    # Landroid/app/ActivityThread$ActivityClientRecord;
    .param p2, "finish"    # I
    .param p3, "excludeLastState"    # Z
    .param p4, "transaction"    # Landroid/app/servertransaction/ClientTransaction;

    .line 242
    invoke-virtual {p1}, Landroid/app/ActivityThread$ActivityClientRecord;->getLifecycleState()I

    move-result v0

    .line 249
    .local v0, "start":I
    iget-object v1, p0, Landroid/app/servertransaction/TransactionExecutor;->mHelper:Landroid/app/servertransaction/TransactionExecutorHelper;

    invoke-virtual {v1, v0, p2, p3}, Landroid/app/servertransaction/TransactionExecutorHelper;->getLifecyclePath(IIZ)Landroid/util/IntArray;

    move-result-object v1

    .line 250
    .local v1, "path":Landroid/util/IntArray;
    invoke-direct {p0, p1, v1, p4}, Landroid/app/servertransaction/TransactionExecutor;->performLifecycleSequence(Landroid/app/ActivityThread$ActivityClientRecord;Landroid/util/IntArray;Landroid/app/servertransaction/ClientTransaction;)V

    .line 251
    return-void
.end method

.method private blacklist executeLifecycleItem(Landroid/app/servertransaction/ClientTransaction;Landroid/app/servertransaction/ActivityLifecycleItem;)V
    .registers 7
    .param p1, "transaction"    # Landroid/app/servertransaction/ClientTransaction;
    .param p2, "lifecycleItem"    # Landroid/app/servertransaction/ActivityLifecycleItem;

    .line 204
    invoke-virtual {p2}, Landroid/app/servertransaction/ActivityLifecycleItem;->getActivityToken()Landroid/os/IBinder;

    move-result-object v0

    .line 205
    .local v0, "token":Landroid/os/IBinder;
    iget-object v1, p0, Landroid/app/servertransaction/TransactionExecutor;->mTransactionHandler:Landroid/app/ClientTransactionHandler;

    invoke-virtual {v1, v0}, Landroid/app/ClientTransactionHandler;->getActivityClient(Landroid/os/IBinder;)Landroid/app/ActivityThread$ActivityClientRecord;

    move-result-object v1

    .line 212
    .local v1, "r":Landroid/app/ActivityThread$ActivityClientRecord;
    if-nez v1, :cond_20

    .line 213
    iget-object v2, p0, Landroid/app/servertransaction/TransactionExecutor;->mTransactionHandler:Landroid/app/ClientTransactionHandler;

    invoke-virtual {v2}, Landroid/app/ClientTransactionHandler;->getActivitiesToBeDestroyed()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, p2, :cond_1f

    .line 215
    iget-object v2, p0, Landroid/app/servertransaction/TransactionExecutor;->mTransactionHandler:Landroid/app/ClientTransactionHandler;

    iget-object v3, p0, Landroid/app/servertransaction/TransactionExecutor;->mPendingActions:Landroid/app/servertransaction/PendingTransactionActions;

    invoke-virtual {p2, v2, v3}, Landroid/app/servertransaction/ActivityLifecycleItem;->postExecute(Landroid/app/ClientTransactionHandler;Landroid/app/servertransaction/PendingTransactionActions;)V

    .line 218
    :cond_1f
    return-void

    .line 222
    :cond_20
    invoke-virtual {p2}, Landroid/app/servertransaction/ActivityLifecycleItem;->getTargetState()I

    move-result v2

    const/4 v3, 0x1

    invoke-direct {p0, v1, v2, v3, p1}, Landroid/app/servertransaction/TransactionExecutor;->cycleToPath(Landroid/app/ActivityThread$ActivityClientRecord;IZLandroid/app/servertransaction/ClientTransaction;)V

    .line 225
    iget-object v2, p0, Landroid/app/servertransaction/TransactionExecutor;->mTransactionHandler:Landroid/app/ClientTransactionHandler;

    iget-object v3, p0, Landroid/app/servertransaction/TransactionExecutor;->mPendingActions:Landroid/app/servertransaction/PendingTransactionActions;

    invoke-virtual {p2, v2, v3}, Landroid/app/servertransaction/ActivityLifecycleItem;->execute(Landroid/app/ClientTransactionHandler;Landroid/app/servertransaction/PendingTransactionActions;)V

    .line 226
    iget-object v2, p0, Landroid/app/servertransaction/TransactionExecutor;->mTransactionHandler:Landroid/app/ClientTransactionHandler;

    iget-object v3, p0, Landroid/app/servertransaction/TransactionExecutor;->mPendingActions:Landroid/app/servertransaction/PendingTransactionActions;

    invoke-virtual {p2, v2, v3}, Landroid/app/servertransaction/ActivityLifecycleItem;->postExecute(Landroid/app/ClientTransactionHandler;Landroid/app/servertransaction/PendingTransactionActions;)V

    .line 227
    return-void
.end method

.method private greylist-max-o executeLifecycleState(Landroid/app/servertransaction/ClientTransaction;)V
    .registers 3
    .param p1, "transaction"    # Landroid/app/servertransaction/ClientTransaction;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 193
    invoke-virtual {p1}, Landroid/app/servertransaction/ClientTransaction;->getLifecycleStateRequest()Landroid/app/servertransaction/ActivityLifecycleItem;

    move-result-object v0

    .line 194
    .local v0, "lifecycleItem":Landroid/app/servertransaction/ActivityLifecycleItem;
    if-nez v0, :cond_7

    .line 196
    return-void

    .line 199
    :cond_7
    invoke-direct {p0, p1, v0}, Landroid/app/servertransaction/TransactionExecutor;->executeLifecycleItem(Landroid/app/servertransaction/ClientTransaction;Landroid/app/servertransaction/ActivityLifecycleItem;)V

    .line 200
    return-void
.end method

.method private blacklist executeNonLifecycleItem(Landroid/app/servertransaction/ClientTransaction;Landroid/app/servertransaction/ClientTransactionItem;Z)V
    .registers 10
    .param p1, "transaction"    # Landroid/app/servertransaction/ClientTransaction;
    .param p2, "item"    # Landroid/app/servertransaction/ClientTransactionItem;
    .param p3, "shouldExcludeLastLifecycleState"    # Z

    .line 152
    invoke-virtual {p2}, Landroid/app/servertransaction/ClientTransactionItem;->getActivityToken()Landroid/os/IBinder;

    move-result-object v0

    .line 153
    .local v0, "token":Landroid/os/IBinder;
    iget-object v1, p0, Landroid/app/servertransaction/TransactionExecutor;->mTransactionHandler:Landroid/app/ClientTransactionHandler;

    invoke-virtual {v1, v0}, Landroid/app/ClientTransactionHandler;->getActivityClient(Landroid/os/IBinder;)Landroid/app/ActivityThread$ActivityClientRecord;

    move-result-object v1

    .line 155
    .local v1, "r":Landroid/app/ActivityThread$ActivityClientRecord;
    if-eqz v0, :cond_33

    if-nez v1, :cond_33

    iget-object v2, p0, Landroid/app/servertransaction/TransactionExecutor;->mTransactionHandler:Landroid/app/ClientTransactionHandler;

    .line 156
    invoke-virtual {v2}, Landroid/app/ClientTransactionHandler;->getActivitiesToBeDestroyed()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_33

    .line 159
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Skip pre-destroyed transaction item:\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "TransactionExecutor"

    invoke-static {v3, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 160
    return-void

    .line 164
    :cond_33
    invoke-virtual {p2}, Landroid/app/servertransaction/ClientTransactionItem;->getPostExecutionState()I

    move-result v2

    .line 166
    .local v2, "postExecutionState":I
    invoke-virtual {p2}, Landroid/app/servertransaction/ClientTransactionItem;->shouldHaveDefinedPreExecutionState()Z

    move-result v3

    const/4 v4, -0x1

    if-eqz v3, :cond_49

    .line 167
    iget-object v3, p0, Landroid/app/servertransaction/TransactionExecutor;->mHelper:Landroid/app/servertransaction/TransactionExecutorHelper;

    invoke-virtual {v3, v1, v2}, Landroid/app/servertransaction/TransactionExecutorHelper;->getClosestPreExecutionState(Landroid/app/ActivityThread$ActivityClientRecord;I)I

    move-result v3

    .line 169
    .local v3, "closestPreExecutionState":I
    if-eq v3, v4, :cond_49

    .line 170
    invoke-virtual {p0, v1, v3, p1}, Landroid/app/servertransaction/TransactionExecutor;->cycleToPath(Landroid/app/ActivityThread$ActivityClientRecord;ILandroid/app/servertransaction/ClientTransaction;)V

    .line 174
    .end local v3    # "closestPreExecutionState":I
    :cond_49
    iget-object v3, p0, Landroid/app/servertransaction/TransactionExecutor;->mTransactionHandler:Landroid/app/ClientTransactionHandler;

    iget-object v5, p0, Landroid/app/servertransaction/TransactionExecutor;->mPendingActions:Landroid/app/servertransaction/PendingTransactionActions;

    invoke-virtual {p2, v3, v5}, Landroid/app/servertransaction/ClientTransactionItem;->execute(Landroid/app/ClientTransactionHandler;Landroid/app/servertransaction/PendingTransactionActions;)V

    .line 176
    iget-object v3, p0, Landroid/app/servertransaction/TransactionExecutor;->mTransactionHandler:Landroid/app/ClientTransactionHandler;

    iget-object v5, p0, Landroid/app/servertransaction/TransactionExecutor;->mPendingActions:Landroid/app/servertransaction/PendingTransactionActions;

    invoke-virtual {p2, v3, v5}, Landroid/app/servertransaction/ClientTransactionItem;->postExecute(Landroid/app/ClientTransactionHandler;Landroid/app/servertransaction/PendingTransactionActions;)V

    .line 177
    if-nez v1, :cond_5f

    .line 179
    iget-object v3, p0, Landroid/app/servertransaction/TransactionExecutor;->mTransactionHandler:Landroid/app/ClientTransactionHandler;

    invoke-virtual {v3, v0}, Landroid/app/ClientTransactionHandler;->getActivityClient(Landroid/os/IBinder;)Landroid/app/ActivityThread$ActivityClientRecord;

    move-result-object v1

    .line 182
    :cond_5f
    if-eq v2, v4, :cond_66

    if-eqz v1, :cond_66

    .line 183
    invoke-direct {p0, v1, v2, p3, p1}, Landroid/app/servertransaction/TransactionExecutor;->cycleToPath(Landroid/app/ActivityThread$ActivityClientRecord;IZLandroid/app/servertransaction/ClientTransaction;)V

    .line 185
    :cond_66
    return-void
.end method

.method private blacklist performLifecycleSequence(Landroid/app/ActivityThread$ActivityClientRecord;Landroid/util/IntArray;Landroid/app/servertransaction/ClientTransaction;)V
    .registers 17
    .param p1, "r"    # Landroid/app/ActivityThread$ActivityClientRecord;
    .param p2, "path"    # Landroid/util/IntArray;
    .param p3, "transaction"    # Landroid/app/servertransaction/ClientTransaction;

    .line 256
    move-object v0, p0

    move-object v8, p1

    move-object v9, p2

    invoke-virtual {p2}, Landroid/util/IntArray;->size()I

    move-result v10

    .line 257
    .local v10, "size":I
    const/4 v1, 0x0

    move v11, v1

    .local v11, "i":I
    :goto_9
    if-ge v11, v10, :cond_8d

    .line 258
    invoke-virtual {p2, v11}, Landroid/util/IntArray;->get(I)I

    move-result v12

    .line 264
    .local v12, "state":I
    const/4 v1, 0x0

    const/4 v2, 0x0

    packed-switch v12, :pswitch_data_8e

    .line 298
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unexpected lifecycle state: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 295
    :pswitch_2d
    iget-object v1, v0, Landroid/app/servertransaction/TransactionExecutor;->mTransactionHandler:Landroid/app/ClientTransactionHandler;

    invoke-virtual {v1, p1, v2}, Landroid/app/ClientTransactionHandler;->performRestartActivity(Landroid/app/ActivityThread$ActivityClientRecord;Z)V

    .line 296
    goto :goto_89

    .line 290
    :pswitch_33
    iget-object v1, v0, Landroid/app/servertransaction/TransactionExecutor;->mTransactionHandler:Landroid/app/ClientTransactionHandler;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "performLifecycleSequence. cycling to:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    add-int/lit8 v4, v10, -0x1

    .line 292
    invoke-virtual {p2, v4}, Landroid/util/IntArray;->get(I)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 290
    invoke-virtual {v1, p1, v2, v2, v3}, Landroid/app/ClientTransactionHandler;->handleDestroyActivity(Landroid/app/ActivityThread$ActivityClientRecord;ZZLjava/lang/String;)V

    .line 293
    goto :goto_89

    .line 285
    :pswitch_53
    iget-object v1, v0, Landroid/app/servertransaction/TransactionExecutor;->mTransactionHandler:Landroid/app/ClientTransactionHandler;

    iget-object v3, v0, Landroid/app/servertransaction/TransactionExecutor;->mPendingActions:Landroid/app/servertransaction/PendingTransactionActions;

    const-string v4, "LIFECYCLER_STOP_ACTIVITY"

    invoke-virtual {v1, p1, v3, v2, v4}, Landroid/app/ClientTransactionHandler;->handleStopActivity(Landroid/app/ActivityThread$ActivityClientRecord;Landroid/app/servertransaction/PendingTransactionActions;ZLjava/lang/String;)V

    .line 288
    goto :goto_89

    .line 279
    :pswitch_5d
    iget-object v1, v0, Landroid/app/servertransaction/TransactionExecutor;->mTransactionHandler:Landroid/app/ClientTransactionHandler;

    iget-object v6, v0, Landroid/app/servertransaction/TransactionExecutor;->mPendingActions:Landroid/app/servertransaction/PendingTransactionActions;

    const-string v7, "LIFECYCLER_PAUSE_ACTIVITY"

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v2, p1

    invoke-virtual/range {v1 .. v7}, Landroid/app/ClientTransactionHandler;->handlePauseActivity(Landroid/app/ActivityThread$ActivityClientRecord;ZZZLandroid/app/servertransaction/PendingTransactionActions;Ljava/lang/String;)V

    .line 283
    goto :goto_89

    .line 274
    :pswitch_6b
    iget-object v1, v0, Landroid/app/servertransaction/TransactionExecutor;->mTransactionHandler:Landroid/app/ClientTransactionHandler;

    iget-boolean v4, v8, Landroid/app/ActivityThread$ActivityClientRecord;->isForward:Z

    const/4 v5, 0x0

    const-string v6, "LIFECYCLER_RESUME_ACTIVITY"

    const/4 v3, 0x0

    move-object v2, p1

    invoke-virtual/range {v1 .. v6}, Landroid/app/ClientTransactionHandler;->handleResumeActivity(Landroid/app/ActivityThread$ActivityClientRecord;ZZZLjava/lang/String;)V

    .line 277
    goto :goto_89

    .line 270
    :pswitch_78
    iget-object v2, v0, Landroid/app/servertransaction/TransactionExecutor;->mTransactionHandler:Landroid/app/ClientTransactionHandler;

    iget-object v3, v0, Landroid/app/servertransaction/TransactionExecutor;->mPendingActions:Landroid/app/servertransaction/PendingTransactionActions;

    invoke-virtual {v2, p1, v3, v1}, Landroid/app/ClientTransactionHandler;->handleStartActivity(Landroid/app/ActivityThread$ActivityClientRecord;Landroid/app/servertransaction/PendingTransactionActions;Landroid/app/ActivityOptions$SceneTransitionInfo;)V

    .line 272
    goto :goto_89

    .line 266
    :pswitch_80
    iget-object v2, v0, Landroid/app/servertransaction/TransactionExecutor;->mTransactionHandler:Landroid/app/ClientTransactionHandler;

    iget-object v3, v0, Landroid/app/servertransaction/TransactionExecutor;->mPendingActions:Landroid/app/servertransaction/PendingTransactionActions;

    const/4 v4, -0x1

    invoke-virtual {v2, p1, v3, v4, v1}, Landroid/app/ClientTransactionHandler;->handleLaunchActivity(Landroid/app/ActivityThread$ActivityClientRecord;Landroid/app/servertransaction/PendingTransactionActions;ILandroid/content/Intent;)Landroid/app/Activity;

    .line 268
    nop

    .line 257
    :goto_89
    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_9

    .line 301
    .end local v11    # "i":I
    .end local v12    # "state":I
    :cond_8d
    return-void

    :pswitch_data_8e
    .packed-switch 0x1
        :pswitch_80
        :pswitch_78
        :pswitch_6b
        :pswitch_5d
        :pswitch_53
        :pswitch_33
        :pswitch_2d
    .end packed-switch
.end method


# virtual methods
.method public blacklist cycleToPath(Landroid/app/ActivityThread$ActivityClientRecord;ILandroid/app/servertransaction/ClientTransaction;)V
    .registers 5
    .param p1, "r"    # Landroid/app/ActivityThread$ActivityClientRecord;
    .param p2, "finish"    # I
    .param p3, "transaction"    # Landroid/app/servertransaction/ClientTransaction;

    .line 232
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0, p3}, Landroid/app/servertransaction/TransactionExecutor;->cycleToPath(Landroid/app/ActivityThread$ActivityClientRecord;IZLandroid/app/servertransaction/ClientTransaction;)V

    .line 233
    return-void
.end method

.method public greylist-max-o execute(Landroid/app/servertransaction/ClientTransaction;)V
    .registers 8
    .param p1, "transaction"    # Landroid/app/servertransaction/ClientTransaction;

    .line 78
    const-string v0, "clientTransactionExecuted"

    const-wide/16 v1, 0x20

    invoke-static {v1, v2, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 80
    :try_start_7
    invoke-virtual {p1}, Landroid/app/servertransaction/ClientTransaction;->getTransactionItems()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 81
    invoke-virtual {p0, p1}, Landroid/app/servertransaction/TransactionExecutor;->executeTransactionItems(Landroid/app/servertransaction/ClientTransaction;)V

    goto :goto_17

    .line 84
    :cond_11
    invoke-virtual {p0, p1}, Landroid/app/servertransaction/TransactionExecutor;->executeCallbacks(Landroid/app/servertransaction/ClientTransaction;)V

    .line 85
    invoke-direct {p0, p1}, Landroid/app/servertransaction/TransactionExecutor;->executeLifecycleState(Landroid/app/servertransaction/ClientTransaction;)V
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_17} :catch_23
    .catchall {:try_start_7 .. :try_end_17} :catchall_21

    .line 92
    :goto_17
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 93
    nop

    .line 95
    iget-object v0, p0, Landroid/app/servertransaction/TransactionExecutor;->mPendingActions:Landroid/app/servertransaction/PendingTransactionActions;

    invoke-virtual {v0}, Landroid/app/servertransaction/PendingTransactionActions;->clear()V

    .line 97
    return-void

    .line 92
    :catchall_21
    move-exception v0

    goto :goto_44

    .line 87
    :catch_23
    move-exception v0

    .line 88
    .local v0, "e":Ljava/lang/Exception;
    :try_start_24
    const-string v3, "TransactionExecutor"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Failed to execute the transaction: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Landroid/app/servertransaction/TransactionExecutor;->mTransactionHandler:Landroid/app/ClientTransactionHandler;

    .line 89
    invoke-static {p1, v5}, Landroid/app/servertransaction/TransactionExecutorHelper;->transactionToString(Landroid/app/servertransaction/ClientTransaction;Landroid/app/ClientTransactionHandler;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 88
    invoke-static {v3, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    nop

    .end local p0    # "this":Landroid/app/servertransaction/TransactionExecutor;
    .end local p1    # "transaction":Landroid/app/servertransaction/ClientTransaction;
    throw v0
    :try_end_44
    .catchall {:try_start_24 .. :try_end_44} :catchall_21

    .line 92
    .end local v0    # "e":Ljava/lang/Exception;
    .restart local p0    # "this":Landroid/app/servertransaction/TransactionExecutor;
    .restart local p1    # "transaction":Landroid/app/servertransaction/ClientTransaction;
    :goto_44
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 93
    throw v0
.end method

.method public greylist-max-o executeCallbacks(Landroid/app/servertransaction/ClientTransaction;)V
    .registers 12
    .param p1, "transaction"    # Landroid/app/servertransaction/ClientTransaction;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 122
    invoke-virtual {p1}, Landroid/app/servertransaction/ClientTransaction;->getCallbacks()Ljava/util/List;

    move-result-object v0

    .line 123
    .local v0, "callbacks":Ljava/util/List;, "Ljava/util/List<Landroid/app/servertransaction/ClientTransactionItem;>;"
    if-eqz v0, :cond_40

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_d

    goto :goto_40

    .line 132
    :cond_d
    invoke-virtual {p1}, Landroid/app/servertransaction/ClientTransaction;->getLifecycleStateRequest()Landroid/app/servertransaction/ActivityLifecycleItem;

    move-result-object v1

    .line 133
    .local v1, "finalStateRequest":Landroid/app/servertransaction/ActivityLifecycleItem;
    const/4 v2, -0x1

    if-eqz v1, :cond_19

    invoke-virtual {v1}, Landroid/app/servertransaction/ActivityLifecycleItem;->getTargetState()I

    move-result v3

    goto :goto_1a

    .line 134
    :cond_19
    move v3, v2

    :goto_1a
    nop

    .line 136
    .local v3, "finalState":I
    invoke-static {p1}, Landroid/app/servertransaction/TransactionExecutorHelper;->lastCallbackRequestingState(Landroid/app/servertransaction/ClientTransaction;)I

    move-result v4

    .line 138
    .local v4, "lastCallbackRequestingState":I
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    .line 139
    .local v5, "size":I
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_24
    if-ge v6, v5, :cond_3f

    .line 140
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/app/servertransaction/ClientTransactionItem;

    .line 143
    .local v7, "item":Landroid/app/servertransaction/ClientTransactionItem;
    invoke-virtual {v7}, Landroid/app/servertransaction/ClientTransactionItem;->getPostExecutionState()I

    move-result v8

    .line 144
    .local v8, "postExecutionState":I
    if-eq v8, v2, :cond_38

    if-ne v6, v4, :cond_38

    if-ne v3, v8, :cond_38

    const/4 v9, 0x1

    goto :goto_39

    :cond_38
    const/4 v9, 0x0

    .line 146
    .local v9, "shouldExcludeLastLifecycleState":Z
    :goto_39
    invoke-direct {p0, p1, v7, v9}, Landroid/app/servertransaction/TransactionExecutor;->executeNonLifecycleItem(Landroid/app/servertransaction/ClientTransaction;Landroid/app/servertransaction/ClientTransactionItem;Z)V

    .line 139
    .end local v7    # "item":Landroid/app/servertransaction/ClientTransactionItem;
    .end local v8    # "postExecutionState":I
    .end local v9    # "shouldExcludeLastLifecycleState":Z
    add-int/lit8 v6, v6, 0x1

    goto :goto_24

    .line 148
    .end local v6    # "i":I
    :cond_3f
    return-void

    .line 125
    .end local v1    # "finalStateRequest":Landroid/app/servertransaction/ActivityLifecycleItem;
    .end local v3    # "finalState":I
    .end local v4    # "lastCallbackRequestingState":I
    .end local v5    # "size":I
    :cond_40
    :goto_40
    return-void
.end method

.method public blacklist executeTransactionItems(Landroid/app/servertransaction/ClientTransaction;)V
    .registers 7
    .param p1, "transaction"    # Landroid/app/servertransaction/ClientTransaction;

    .line 102
    invoke-virtual {p1}, Landroid/app/servertransaction/ClientTransaction;->getTransactionItems()Ljava/util/List;

    move-result-object v0

    .line 103
    .local v0, "items":Ljava/util/List;, "Ljava/util/List<Landroid/app/servertransaction/ClientTransactionItem;>;"
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    .line 104
    .local v1, "size":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_9
    if-ge v2, v1, :cond_29

    .line 105
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/servertransaction/ClientTransactionItem;

    .line 106
    .local v3, "item":Landroid/app/servertransaction/ClientTransactionItem;
    invoke-virtual {v3}, Landroid/app/servertransaction/ClientTransactionItem;->isActivityLifecycleItem()Z

    move-result v4

    if-eqz v4, :cond_1e

    .line 107
    move-object v4, v3

    check-cast v4, Landroid/app/servertransaction/ActivityLifecycleItem;

    invoke-direct {p0, p1, v4}, Landroid/app/servertransaction/TransactionExecutor;->executeLifecycleItem(Landroid/app/servertransaction/ClientTransaction;Landroid/app/servertransaction/ActivityLifecycleItem;)V

    goto :goto_26

    .line 109
    :cond_1e
    nop

    .line 110
    invoke-static {v0, v2}, Landroid/app/servertransaction/TransactionExecutorHelper;->shouldExcludeLastLifecycleState(Ljava/util/List;I)Z

    move-result v4

    .line 109
    invoke-direct {p0, p1, v3, v4}, Landroid/app/servertransaction/TransactionExecutor;->executeNonLifecycleItem(Landroid/app/servertransaction/ClientTransaction;Landroid/app/servertransaction/ClientTransactionItem;Z)V

    .line 104
    .end local v3    # "item":Landroid/app/servertransaction/ClientTransactionItem;
    :goto_26
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    .line 113
    .end local v2    # "i":I
    :cond_29
    return-void
.end method
