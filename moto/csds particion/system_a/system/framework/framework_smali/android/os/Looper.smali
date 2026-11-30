.class public final Landroid/os/Looper;
.super Ljava/lang/Object;
.source "Looper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/os/Looper$Observer;
    }
.end annotation


# static fields
.field private static final greylist-max-o TAG:Ljava/lang/String; = "Looper"

.field private static greylist sMainLooper:Landroid/os/Looper;

.field private static blacklist sObserver:Landroid/os/Looper$Observer;

.field static final greylist sThreadLocal:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Landroid/os/Looper;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private blacklist mInLoop:Z

.field private greylist mLogging:Landroid/util/Printer;

.field final greylist mQueue:Landroid/os/MessageQueue;

.field private blacklist mSlowDeliveryDetected:Z

.field private greylist-max-o mSlowDeliveryThresholdMs:J

.field private greylist-max-o mSlowDispatchThresholdMs:J

.field final greylist-max-o mThread:Ljava/lang/Thread;

.field private greylist-max-o mTraceTag:J


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 77
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Landroid/os/Looper;->sThreadLocal:Ljava/lang/ThreadLocal;

    return-void
.end method

.method private constructor greylist-max-o <init>(Z)V
    .registers 3
    .param p1, "quitAllowed"    # Z

    .line 376
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 377
    new-instance v0, Landroid/os/MessageQueue;

    invoke-direct {v0, p1}, Landroid/os/MessageQueue;-><init>(Z)V

    iput-object v0, p0, Landroid/os/Looper;->mQueue:Landroid/os/MessageQueue;

    .line 378
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    iput-object v0, p0, Landroid/os/Looper;->mThread:Ljava/lang/Thread;

    .line 379
    return-void
.end method

.method public static blacklist clearMainLooperForTest()V
    .registers 2

    .line 170
    const-class v0, Landroid/os/Looper;

    monitor-enter v0

    .line 171
    const/4 v1, 0x0

    :try_start_4
    sput-object v1, Landroid/os/Looper;->sMainLooper:Landroid/os/Looper;

    .line 172
    monitor-exit v0

    .line 173
    return-void

    .line 172
    :catchall_8
    move-exception v1

    monitor-exit v0
    :try_end_a
    .catchall {:try_start_4 .. :try_end_a} :catchall_8

    throw v1
.end method

.method public static whitelist getMainLooper()Landroid/os/Looper;
    .registers 2

    .line 146
    const-class v0, Landroid/os/Looper;

    monitor-enter v0

    .line 147
    :try_start_3
    sget-object v1, Landroid/os/Looper;->sMainLooper:Landroid/os/Looper;

    monitor-exit v0

    return-object v1

    .line 148
    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method private static blacklist getThresholdOverride()I
    .registers 2

    .line 327
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "log.looper."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 328
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 329
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".slow"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 327
    const/4 v1, -0x1

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method private static blacklist getThresholdOverride$ravenwood()I
    .registers 1

    .line 334
    const/4 v0, -0x1

    return v0
.end method

.method public static whitelist loop()V
    .registers 5

    .line 296
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    .line 297
    .local v0, "me":Landroid/os/Looper;
    if-eqz v0, :cond_29

    .line 300
    iget-boolean v1, v0, Landroid/os/Looper;->mInLoop:Z

    if-eqz v1, :cond_11

    .line 301
    const-string v1, "Looper"

    const-string v2, "Loop again would have the queued messages be executed before this one completed."

    invoke-static {v1, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 305
    :cond_11
    const/4 v1, 0x1

    iput-boolean v1, v0, Landroid/os/Looper;->mInLoop:Z

    .line 309
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    .line 310
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 314
    .local v1, "ident":J
    invoke-static {}, Landroid/os/Looper;->getThresholdOverride()I

    move-result v3

    .line 316
    .local v3, "thresholdOverride":I
    const/4 v4, 0x0

    iput-boolean v4, v0, Landroid/os/Looper;->mSlowDeliveryDetected:Z

    .line 319
    :cond_22
    invoke-static {v0, v1, v2, v3}, Landroid/os/Looper;->loopOnce(Landroid/os/Looper;JI)Z

    move-result v4

    if-nez v4, :cond_22

    .line 320
    return-void

    .line 298
    .end local v1    # "ident":J
    .end local v3    # "thresholdOverride":I
    :cond_29
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "No Looper; Looper.prepare() wasn\'t called on this thread."

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private static blacklist loopOnce(Landroid/os/Looper;JI)Z
    .registers 40
    .param p0, "me"    # Landroid/os/Looper;
    .param p1, "ident"    # J
    .param p3, "thresholdOverride"    # I

    .line 191
    move-object/from16 v1, p0

    move/from16 v2, p3

    iget-object v0, v1, Landroid/os/Looper;->mQueue:Landroid/os/MessageQueue;

    invoke-virtual {v0}, Landroid/os/MessageQueue;->next()Landroid/os/Message;

    move-result-object v13

    .line 192
    .local v13, "msg":Landroid/os/Message;
    const/4 v0, 0x0

    if-nez v13, :cond_e

    .line 194
    return v0

    .line 198
    :cond_e
    iget-object v14, v1, Landroid/os/Looper;->mLogging:Landroid/util/Printer;

    .line 199
    .local v14, "logging":Landroid/util/Printer;
    const-string v11, " "

    if-eqz v14, :cond_42

    .line 200
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ">>>>> Dispatching to "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v13, Landroid/os/Message;->target:Landroid/os/Handler;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v13, Landroid/os/Message;->callback:Ljava/lang/Runnable;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ": "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, v13, Landroid/os/Message;->what:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v14, v3}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 204
    :cond_42
    sget-object v12, Landroid/os/Looper;->sObserver:Landroid/os/Looper$Observer;

    .line 206
    .local v12, "observer":Landroid/os/Looper$Observer;
    iget-wide v9, v1, Landroid/os/Looper;->mTraceTag:J

    .line 207
    .local v9, "traceTag":J
    iget-wide v3, v1, Landroid/os/Looper;->mSlowDispatchThresholdMs:J

    .line 208
    .local v3, "slowDispatchThresholdMs":J
    iget-wide v5, v1, Landroid/os/Looper;->mSlowDeliveryThresholdMs:J

    .line 210
    .local v5, "slowDeliveryThresholdMs":J
    const/4 v7, 0x1

    if-ltz v2, :cond_4f

    move v8, v7

    goto :goto_50

    :cond_4f
    move v8, v0

    :goto_50
    move/from16 v19, v8

    .line 211
    .local v19, "hasOverride":Z
    if-eqz v19, :cond_5b

    .line 212
    int-to-long v3, v2

    .line 213
    int-to-long v5, v2

    move-wide/from16 v20, v3

    move-wide/from16 v22, v5

    goto :goto_5f

    .line 211
    :cond_5b
    move-wide/from16 v20, v3

    move-wide/from16 v22, v5

    .line 215
    .end local v3    # "slowDispatchThresholdMs":J
    .end local v5    # "slowDeliveryThresholdMs":J
    .local v20, "slowDispatchThresholdMs":J
    .local v22, "slowDeliveryThresholdMs":J
    :goto_5f
    const-wide/16 v3, 0x0

    cmp-long v5, v22, v3

    if-gtz v5, :cond_67

    if-eqz v19, :cond_6f

    :cond_67
    iget-wide v5, v13, Landroid/os/Message;->when:J

    cmp-long v5, v5, v3

    if-lez v5, :cond_6f

    move v5, v7

    goto :goto_70

    :cond_6f
    move v5, v0

    :goto_70
    move/from16 v24, v5

    .line 217
    .local v24, "logSlowDelivery":Z
    cmp-long v5, v20, v3

    if-gtz v5, :cond_7b

    if-eqz v19, :cond_79

    goto :goto_7b

    :cond_79
    move v5, v0

    goto :goto_7c

    :cond_7b
    :goto_7b
    move v5, v7

    :goto_7c
    move/from16 v25, v5

    .line 219
    .local v25, "logSlowDispatch":Z
    if-nez v24, :cond_85

    if-eqz v25, :cond_83

    goto :goto_85

    :cond_83
    move v5, v0

    goto :goto_86

    :cond_85
    :goto_85
    move v5, v7

    :goto_86
    move/from16 v26, v5

    .line 220
    .local v26, "needStartTime":Z
    move/from16 v27, v25

    .line 222
    .local v27, "needEndTime":Z
    cmp-long v5, v9, v3

    if-eqz v5, :cond_9d

    invoke-static {v9, v10}, Landroid/os/Trace;->isTagEnabled(J)Z

    move-result v5

    if-eqz v5, :cond_9d

    .line 223
    iget-object v5, v13, Landroid/os/Message;->target:Landroid/os/Handler;

    invoke-virtual {v5, v13}, Landroid/os/Handler;->getTraceName(Landroid/os/Message;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v9, v10, v5}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 226
    :cond_9d
    if-eqz v26, :cond_a4

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    goto :goto_a5

    :cond_a4
    move-wide v5, v3

    :goto_a5
    move-wide/from16 v28, v5

    .line 228
    .local v28, "dispatchStart":J
    const/4 v5, 0x0

    .line 229
    .local v5, "token":Ljava/lang/Object;
    if-eqz v12, :cond_b0

    .line 230
    invoke-interface {v12}, Landroid/os/Looper$Observer;->messageDispatchStarting()Ljava/lang/Object;

    move-result-object v5

    move-object v8, v5

    goto :goto_b1

    .line 229
    :cond_b0
    move-object v8, v5

    .line 232
    .end local v5    # "token":Ljava/lang/Object;
    .local v8, "token":Ljava/lang/Object;
    :goto_b1
    iget v5, v13, Landroid/os/Message;->workSourceUid:I

    invoke-static {v5}, Landroid/os/ThreadLocalWorkSource;->setUid(I)J

    move-result-wide v30

    .line 234
    .local v30, "origWorkSource":J
    :try_start_b7
    iget-object v5, v13, Landroid/os/Message;->target:Landroid/os/Handler;

    invoke-virtual {v5, v13}, Landroid/os/Handler;->dispatchMessage(Landroid/os/Message;)V
    :try_end_bc
    .catch Ljava/lang/Exception; {:try_start_b7 .. :try_end_bc} :catch_1dc
    .catchall {:try_start_b7 .. :try_end_bc} :catchall_1d1

    .line 235
    if-eqz v12, :cond_d5

    .line 236
    :try_start_be
    invoke-interface {v12, v8, v13}, Landroid/os/Looper$Observer;->messageDispatched(Ljava/lang/Object;Landroid/os/Message;)V

    goto :goto_d5

    .line 245
    :catchall_c2
    move-exception v0

    move-object v2, v8

    move-wide/from16 v34, v9

    move-object v5, v12

    move-object v6, v13

    move-object v7, v14

    goto/16 :goto_1f1

    .line 239
    :catch_cb
    move-exception v0

    move-object/from16 v32, v8

    move-wide/from16 v34, v9

    move-object v5, v12

    move-object v6, v13

    move-object v7, v14

    goto/16 :goto_1e4

    .line 238
    :cond_d5
    :goto_d5
    if-eqz v27, :cond_dd

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5
    :try_end_db
    .catch Ljava/lang/Exception; {:try_start_be .. :try_end_db} :catch_cb
    .catchall {:try_start_be .. :try_end_db} :catchall_c2

    move-wide v15, v5

    goto :goto_de

    :cond_dd
    move-wide v15, v3

    .line 245
    .local v15, "dispatchEnd":J
    :goto_de
    invoke-static/range {v30 .. v31}, Landroid/os/ThreadLocalWorkSource;->restore(J)V

    .line 246
    cmp-long v3, v9, v3

    if-eqz v3, :cond_e8

    .line 247
    invoke-static {v9, v10}, Landroid/os/Trace;->traceEnd(J)V

    .line 250
    :cond_e8
    const-string v5, "Looper"

    if-eqz v24, :cond_130

    .line 251
    iget-boolean v3, v1, Landroid/os/Looper;->mSlowDeliveryDetected:Z

    if-eqz v3, :cond_111

    .line 252
    iget-wide v3, v13, Landroid/os/Message;->when:J

    sub-long v3, v28, v3

    const-wide/16 v17, 0xa

    cmp-long v3, v3, v17

    if-gtz v3, :cond_109

    .line 253
    const-string v3, "Drained"

    invoke-static {v5, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 254
    iput-boolean v0, v1, Landroid/os/Looper;->mSlowDeliveryDetected:Z

    move-object/from16 v33, v5

    move v2, v7

    move-object/from16 v32, v8

    move-wide/from16 v34, v9

    goto :goto_137

    .line 252
    :cond_109
    move-object/from16 v33, v5

    move v2, v7

    move-object/from16 v32, v8

    move-wide/from16 v34, v9

    goto :goto_137

    .line 257
    :cond_111
    iget-wide v3, v13, Landroid/os/Message;->when:J

    const-string v0, "delivery"

    move-wide/from16 v17, v3

    move-wide/from16 v3, v22

    move-object v2, v5

    move-wide/from16 v5, v17

    move-object/from16 v33, v2

    move v2, v7

    move-object/from16 v32, v8

    .end local v8    # "token":Ljava/lang/Object;
    .local v32, "token":Ljava/lang/Object;
    move-wide/from16 v7, v28

    move-wide/from16 v34, v9

    .end local v9    # "traceTag":J
    .local v34, "traceTag":J
    move-object v9, v0

    move-object v10, v13

    invoke-static/range {v3 .. v10}, Landroid/os/Looper;->showSlowLog(JJJLjava/lang/String;Landroid/os/Message;)Z

    move-result v0

    if-eqz v0, :cond_137

    .line 260
    iput-boolean v2, v1, Landroid/os/Looper;->mSlowDeliveryDetected:Z

    goto :goto_137

    .line 250
    .end local v32    # "token":Ljava/lang/Object;
    .end local v34    # "traceTag":J
    .restart local v8    # "token":Ljava/lang/Object;
    .restart local v9    # "traceTag":J
    :cond_130
    move-object/from16 v33, v5

    move v2, v7

    move-object/from16 v32, v8

    move-wide/from16 v34, v9

    .line 264
    .end local v8    # "token":Ljava/lang/Object;
    .end local v9    # "traceTag":J
    .restart local v32    # "token":Ljava/lang/Object;
    .restart local v34    # "traceTag":J
    :cond_137
    :goto_137
    if-eqz v25, :cond_149

    .line 265
    const-string v17, "dispatch"

    move-object v0, v11

    move-object v5, v12

    .end local v12    # "observer":Landroid/os/Looper$Observer;
    .local v5, "observer":Landroid/os/Looper$Observer;
    move-wide/from16 v11, v20

    move-object v6, v13

    move-object v7, v14

    .end local v13    # "msg":Landroid/os/Message;
    .end local v14    # "logging":Landroid/util/Printer;
    .local v6, "msg":Landroid/os/Message;
    .local v7, "logging":Landroid/util/Printer;
    move-wide/from16 v13, v28

    move-object/from16 v18, v6

    invoke-static/range {v11 .. v18}, Landroid/os/Looper;->showSlowLog(JJJLjava/lang/String;Landroid/os/Message;)Z

    goto :goto_14d

    .line 264
    .end local v5    # "observer":Landroid/os/Looper$Observer;
    .end local v6    # "msg":Landroid/os/Message;
    .end local v7    # "logging":Landroid/util/Printer;
    .restart local v12    # "observer":Landroid/os/Looper$Observer;
    .restart local v13    # "msg":Landroid/os/Message;
    .restart local v14    # "logging":Landroid/util/Printer;
    :cond_149
    move-object v0, v11

    move-object v5, v12

    move-object v6, v13

    move-object v7, v14

    .line 268
    .end local v12    # "observer":Landroid/os/Looper$Observer;
    .end local v13    # "msg":Landroid/os/Message;
    .end local v14    # "logging":Landroid/util/Printer;
    .restart local v5    # "observer":Landroid/os/Looper$Observer;
    .restart local v6    # "msg":Landroid/os/Message;
    .restart local v7    # "logging":Landroid/util/Printer;
    :goto_14d
    if-eqz v7, :cond_171

    .line 269
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "<<<<< Finished to "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v6, Landroid/os/Message;->target:Landroid/os/Handler;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v6, Landroid/os/Message;->callback:Ljava/lang/Runnable;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v7, v3}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 274
    :cond_171
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3

    .line 275
    .local v3, "newIdent":J
    cmp-long v8, p1, v3

    if-eqz v8, :cond_1cd

    .line 276
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Thread identity changed from 0x"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    .line 277
    invoke-static/range {p1 .. p2}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " to 0x"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    .line 278
    invoke-static {v3, v4}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " while dispatching to "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v9, v6, Landroid/os/Message;->target:Landroid/os/Handler;

    .line 279
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v8, v6, Landroid/os/Message;->callback:Ljava/lang/Runnable;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v8, " what="

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v8, v6, Landroid/os/Message;->what:I

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 276
    move-object/from16 v8, v33

    invoke-static {v8, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 283
    :cond_1cd
    invoke-virtual {v6}, Landroid/os/Message;->recycleUnchecked()V

    .line 285
    return v2

    .line 245
    .end local v3    # "newIdent":J
    .end local v5    # "observer":Landroid/os/Looper$Observer;
    .end local v6    # "msg":Landroid/os/Message;
    .end local v7    # "logging":Landroid/util/Printer;
    .end local v15    # "dispatchEnd":J
    .end local v32    # "token":Ljava/lang/Object;
    .end local v34    # "traceTag":J
    .restart local v8    # "token":Ljava/lang/Object;
    .restart local v9    # "traceTag":J
    .restart local v12    # "observer":Landroid/os/Looper$Observer;
    .restart local v13    # "msg":Landroid/os/Message;
    .restart local v14    # "logging":Landroid/util/Printer;
    :catchall_1d1
    move-exception v0

    move-object/from16 v32, v8

    move-wide/from16 v34, v9

    move-object v5, v12

    move-object v6, v13

    move-object v7, v14

    move-object/from16 v2, v32

    .end local v8    # "token":Ljava/lang/Object;
    .end local v9    # "traceTag":J
    .end local v12    # "observer":Landroid/os/Looper$Observer;
    .end local v13    # "msg":Landroid/os/Message;
    .end local v14    # "logging":Landroid/util/Printer;
    .restart local v5    # "observer":Landroid/os/Looper$Observer;
    .restart local v6    # "msg":Landroid/os/Message;
    .restart local v7    # "logging":Landroid/util/Printer;
    .restart local v32    # "token":Ljava/lang/Object;
    .restart local v34    # "traceTag":J
    goto :goto_1f1

    .line 239
    .end local v5    # "observer":Landroid/os/Looper$Observer;
    .end local v6    # "msg":Landroid/os/Message;
    .end local v7    # "logging":Landroid/util/Printer;
    .end local v32    # "token":Ljava/lang/Object;
    .end local v34    # "traceTag":J
    .restart local v8    # "token":Ljava/lang/Object;
    .restart local v9    # "traceTag":J
    .restart local v12    # "observer":Landroid/os/Looper$Observer;
    .restart local v13    # "msg":Landroid/os/Message;
    .restart local v14    # "logging":Landroid/util/Printer;
    :catch_1dc
    move-exception v0

    move-object/from16 v32, v8

    move-wide/from16 v34, v9

    move-object v5, v12

    move-object v6, v13

    move-object v7, v14

    .line 240
    .end local v8    # "token":Ljava/lang/Object;
    .end local v9    # "traceTag":J
    .end local v12    # "observer":Landroid/os/Looper$Observer;
    .end local v13    # "msg":Landroid/os/Message;
    .end local v14    # "logging":Landroid/util/Printer;
    .local v0, "exception":Ljava/lang/Exception;
    .restart local v5    # "observer":Landroid/os/Looper$Observer;
    .restart local v6    # "msg":Landroid/os/Message;
    .restart local v7    # "logging":Landroid/util/Printer;
    .restart local v32    # "token":Ljava/lang/Object;
    .restart local v34    # "traceTag":J
    :goto_1e4
    if-eqz v5, :cond_1ec

    .line 241
    move-object/from16 v2, v32

    .end local v32    # "token":Ljava/lang/Object;
    .local v2, "token":Ljava/lang/Object;
    :try_start_1e8
    invoke-interface {v5, v2, v6, v0}, Landroid/os/Looper$Observer;->dispatchingThrewException(Ljava/lang/Object;Landroid/os/Message;Ljava/lang/Exception;)V

    goto :goto_1ee

    .line 240
    .end local v2    # "token":Ljava/lang/Object;
    .restart local v32    # "token":Ljava/lang/Object;
    :cond_1ec
    move-object/from16 v2, v32

    .line 243
    .end local v32    # "token":Ljava/lang/Object;
    .restart local v2    # "token":Ljava/lang/Object;
    :goto_1ee
    nop

    .end local v2    # "token":Ljava/lang/Object;
    .end local v5    # "observer":Landroid/os/Looper$Observer;
    .end local v6    # "msg":Landroid/os/Message;
    .end local v7    # "logging":Landroid/util/Printer;
    .end local v19    # "hasOverride":Z
    .end local v20    # "slowDispatchThresholdMs":J
    .end local v22    # "slowDeliveryThresholdMs":J
    .end local v24    # "logSlowDelivery":Z
    .end local v25    # "logSlowDispatch":Z
    .end local v26    # "needStartTime":Z
    .end local v27    # "needEndTime":Z
    .end local v28    # "dispatchStart":J
    .end local v30    # "origWorkSource":J
    .end local v34    # "traceTag":J
    .end local p0    # "me":Landroid/os/Looper;
    .end local p1    # "ident":J
    .end local p3    # "thresholdOverride":I
    throw v0
    :try_end_1f0
    .catchall {:try_start_1e8 .. :try_end_1f0} :catchall_1f0

    .line 245
    .end local v0    # "exception":Ljava/lang/Exception;
    .restart local v2    # "token":Ljava/lang/Object;
    .restart local v5    # "observer":Landroid/os/Looper$Observer;
    .restart local v6    # "msg":Landroid/os/Message;
    .restart local v7    # "logging":Landroid/util/Printer;
    .restart local v19    # "hasOverride":Z
    .restart local v20    # "slowDispatchThresholdMs":J
    .restart local v22    # "slowDeliveryThresholdMs":J
    .restart local v24    # "logSlowDelivery":Z
    .restart local v25    # "logSlowDispatch":Z
    .restart local v26    # "needStartTime":Z
    .restart local v27    # "needEndTime":Z
    .restart local v28    # "dispatchStart":J
    .restart local v30    # "origWorkSource":J
    .restart local v34    # "traceTag":J
    .restart local p0    # "me":Landroid/os/Looper;
    .restart local p1    # "ident":J
    .restart local p3    # "thresholdOverride":I
    :catchall_1f0
    move-exception v0

    :goto_1f1
    invoke-static/range {v30 .. v31}, Landroid/os/ThreadLocalWorkSource;->restore(J)V

    .line 246
    cmp-long v3, v34, v3

    if-eqz v3, :cond_1fb

    .line 247
    invoke-static/range {v34 .. v35}, Landroid/os/Trace;->traceEnd(J)V

    .line 249
    :cond_1fb
    throw v0
.end method

.method public static whitelist myLooper()Landroid/os/Looper;
    .registers 1

    .line 364
    sget-object v0, Landroid/os/Looper;->sThreadLocal:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Looper;

    return-object v0
.end method

.method public static whitelist myQueue()Landroid/os/MessageQueue;
    .registers 1

    .line 373
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    iget-object v0, v0, Landroid/os/Looper;->mQueue:Landroid/os/MessageQueue;

    return-object v0
.end method

.method public static whitelist prepare()V
    .registers 1

    .line 114
    const/4 v0, 0x1

    invoke-static {v0}, Landroid/os/Looper;->prepare(Z)V

    .line 115
    return-void
.end method

.method private static greylist-max-o prepare(Z)V
    .registers 3
    .param p0, "quitAllowed"    # Z

    .line 118
    sget-object v0, Landroid/os/Looper;->sThreadLocal:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_13

    .line 121
    sget-object v0, Landroid/os/Looper;->sThreadLocal:Ljava/lang/ThreadLocal;

    new-instance v1, Landroid/os/Looper;

    invoke-direct {v1, p0}, Landroid/os/Looper;-><init>(Z)V

    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 122
    return-void

    .line 119
    :cond_13
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Only one Looper may be created per thread"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static whitelist prepareMainLooper()V
    .registers 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 133
    const/4 v0, 0x0

    invoke-static {v0}, Landroid/os/Looper;->prepare(Z)V

    .line 134
    const-class v0, Landroid/os/Looper;

    monitor-enter v0

    .line 135
    :try_start_7
    sget-object v1, Landroid/os/Looper;->sMainLooper:Landroid/os/Looper;

    if-nez v1, :cond_13

    .line 138
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    sput-object v1, Landroid/os/Looper;->sMainLooper:Landroid/os/Looper;

    .line 139
    monitor-exit v0

    .line 140
    return-void

    .line 136
    :cond_13
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "The main Looper has already been prepared."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 139
    :catchall_1b
    move-exception v1

    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_7 .. :try_end_1d} :catchall_1b

    throw v1
.end method

.method public static blacklist setMainLooperForTest(Landroid/os/Looper;)V
    .registers 3
    .param p0, "looper"    # Landroid/os/Looper;

    .line 158
    const-class v0, Landroid/os/Looper;

    monitor-enter v0

    .line 159
    :try_start_3
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Looper;

    sput-object v1, Landroid/os/Looper;->sMainLooper:Landroid/os/Looper;

    .line 160
    monitor-exit v0

    .line 161
    return-void

    .line 160
    :catchall_d
    move-exception v1

    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_d

    throw v1
.end method

.method public static blacklist setObserver(Landroid/os/Looper$Observer;)V
    .registers 1
    .param p0, "observer"    # Landroid/os/Looper$Observer;

    .line 181
    sput-object p0, Landroid/os/Looper;->sObserver:Landroid/os/Looper$Observer;

    .line 182
    return-void
.end method

.method private static greylist-max-o showSlowLog(JJJLjava/lang/String;Landroid/os/Message;)Z
    .registers 16
    .param p0, "threshold"    # J
    .param p2, "measureStart"    # J
    .param p4, "measureEnd"    # J
    .param p6, "what"    # Ljava/lang/String;
    .param p7, "msg"    # Landroid/os/Message;

    .line 339
    sub-long v0, p4, p2

    .line 340
    .local v0, "actualTime":J
    cmp-long v2, v0, p0

    if-gez v2, :cond_8

    .line 341
    const/4 v2, 0x0

    return v2

    .line 346
    :cond_8
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Slow "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " took "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string/jumbo v4, "ms "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 347
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " h="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, p7, Landroid/os/Message;->target:Landroid/os/Handler;

    .line 348
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " c="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, p7, Landroid/os/Message;->callback:Ljava/lang/Runnable;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " m="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v4, p7, Landroid/os/Message;->what:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 349
    .local v2, "reason":Ljava/lang/String;
    const-string v4, "Looper"

    invoke-static {v4, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 350
    const-wide/16 v4, 0x7d0

    cmp-long v6, v0, v4

    if-gez v6, :cond_8a

    const-wide/16 v6, 0xc8

    cmp-long v6, v0, v6

    if-lez v6, :cond_8a

    .line 351
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, v0, v1}, Lcom/journey/system/SystemLagEvent;->dataSmartEvent(Ljava/lang/String;Ljava/lang/String;J)V

    goto :goto_a2

    .line 352
    :cond_8a
    cmp-long v4, v0, v4

    if-ltz v4, :cond_a2

    .line 353
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, v0, v1}, Lcom/journey/system/SystemLagEvent;->reportSystemPerformance(Ljava/lang/String;Ljava/lang/String;J)V

    .line 356
    :cond_a2
    :goto_a2
    const/4 v3, 0x1

    return v3
.end method


# virtual methods
.method public whitelist dump(Landroid/util/Printer;Ljava/lang/String;)V
    .registers 6
    .param p1, "pw"    # Landroid/util/Printer;
    .param p2, "prefix"    # Ljava/lang/String;

    .line 477
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Landroid/os/Looper;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 478
    iget-object v0, p0, Landroid/os/Looper;->mQueue:Landroid/os/MessageQueue;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, v2}, Landroid/os/MessageQueue;->dump(Landroid/util/Printer;Ljava/lang/String;Landroid/os/Handler;)V

    .line 479
    return-void
.end method

.method public greylist-max-o dump(Landroid/util/Printer;Ljava/lang/String;Landroid/os/Handler;)V
    .registers 7
    .param p1, "pw"    # Landroid/util/Printer;
    .param p2, "prefix"    # Ljava/lang/String;
    .param p3, "handler"    # Landroid/os/Handler;

    .line 490
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Landroid/os/Looper;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 491
    iget-object v0, p0, Landroid/os/Looper;->mQueue:Landroid/os/MessageQueue;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1, p3}, Landroid/os/MessageQueue;->dump(Landroid/util/Printer;Ljava/lang/String;Landroid/os/Handler;)V

    .line 492
    return-void
.end method

.method public blacklist dumpDebug(Landroid/util/proto/ProtoOutputStream;J)V
    .registers 10
    .param p1, "proto"    # Landroid/util/proto/ProtoOutputStream;
    .param p2, "fieldId"    # J

    .line 496
    invoke-virtual {p1, p2, p3}, Landroid/util/proto/ProtoOutputStream;->start(J)J

    move-result-wide v0

    .line 497
    .local v0, "looperToken":J
    iget-object v2, p0, Landroid/os/Looper;->mThread:Ljava/lang/Thread;

    invoke-virtual {v2}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x10900000001L

    invoke-virtual {p1, v3, v4, v2}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V

    .line 498
    iget-object v2, p0, Landroid/os/Looper;->mThread:Ljava/lang/Thread;

    invoke-virtual {v2}, Ljava/lang/Thread;->getId()J

    move-result-wide v2

    const-wide v4, 0x10300000002L

    invoke-virtual {p1, v4, v5, v2, v3}, Landroid/util/proto/ProtoOutputStream;->write(JJ)V

    .line 499
    iget-object v2, p0, Landroid/os/Looper;->mQueue:Landroid/os/MessageQueue;

    if-eqz v2, :cond_2e

    .line 500
    iget-object v2, p0, Landroid/os/Looper;->mQueue:Landroid/os/MessageQueue;

    const-wide v3, 0x10b00000003L

    invoke-virtual {v2, p1, v3, v4}, Landroid/os/MessageQueue;->dumpDebug(Landroid/util/proto/ProtoOutputStream;J)V

    .line 502
    :cond_2e
    invoke-virtual {p1, v0, v1}, Landroid/util/proto/ProtoOutputStream;->end(J)V

    .line 503
    return-void
.end method

.method public whitelist getQueue()Landroid/os/MessageQueue;
    .registers 2

    .line 467
    iget-object v0, p0, Landroid/os/Looper;->mQueue:Landroid/os/MessageQueue;

    return-object v0
.end method

.method public whitelist getThread()Ljava/lang/Thread;
    .registers 2

    .line 458
    iget-object v0, p0, Landroid/os/Looper;->mThread:Ljava/lang/Thread;

    return-object v0
.end method

.method public whitelist isCurrentThread()Z
    .registers 3

    .line 385
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    iget-object v1, p0, Landroid/os/Looper;->mThread:Ljava/lang/Thread;

    if-ne v0, v1, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method public whitelist quit()V
    .registers 3

    .line 433
    iget-object v0, p0, Landroid/os/Looper;->mQueue:Landroid/os/MessageQueue;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/MessageQueue;->quit(Z)V

    .line 434
    return-void
.end method

.method public whitelist quitSafely()V
    .registers 3

    .line 449
    iget-object v0, p0, Landroid/os/Looper;->mQueue:Landroid/os/MessageQueue;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/MessageQueue;->quit(Z)V

    .line 450
    return-void
.end method

.method public whitelist setMessageLogging(Landroid/util/Printer;)V
    .registers 2
    .param p1, "printer"    # Landroid/util/Printer;

    .line 398
    iput-object p1, p0, Landroid/os/Looper;->mLogging:Landroid/util/Printer;

    .line 399
    return-void
.end method

.method public greylist-max-o setSlowLogThresholdMs(JJ)V
    .registers 5
    .param p1, "slowDispatchThresholdMs"    # J
    .param p3, "slowDeliveryThresholdMs"    # J

    .line 412
    iput-wide p1, p0, Landroid/os/Looper;->mSlowDispatchThresholdMs:J

    .line 413
    iput-wide p3, p0, Landroid/os/Looper;->mSlowDeliveryThresholdMs:J

    .line 414
    return-void
.end method

.method public greylist setTraceTag(J)V
    .registers 3
    .param p1, "traceTag"    # J

    .line 404
    iput-wide p1, p0, Landroid/os/Looper;->mTraceTag:J

    .line 405
    return-void
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 4

    .line 507
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Looper ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/os/Looper;->mThread:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", tid "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/os/Looper;->mThread:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->getId()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ") {"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 508
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 507
    return-object v0
.end method
