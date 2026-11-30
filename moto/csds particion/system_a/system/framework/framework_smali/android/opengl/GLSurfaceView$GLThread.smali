.class Landroid/opengl/GLSurfaceView$GLThread;
.super Ljava/lang/Thread;
.source "GLSurfaceView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/opengl/GLSurfaceView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "GLThread"
.end annotation


# instance fields
.field private greylist mEglHelper:Landroid/opengl/GLSurfaceView$EglHelper;

.field private greylist-max-o mEventQueue:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private greylist-max-o mExited:Z

.field private greylist-max-o mFinishDrawingRunnable:Ljava/lang/Runnable;

.field private greylist-max-o mFinishedCreatingEglSurface:Z

.field private greylist-max-o mGLSurfaceViewWeakRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/opengl/GLSurfaceView;",
            ">;"
        }
    .end annotation
.end field

.field private greylist-max-o mHasSurface:Z

.field private greylist-max-o mHaveEglContext:Z

.field private greylist-max-o mHaveEglSurface:Z

.field private greylist-max-o mHeight:I

.field private greylist-max-o mPaused:Z

.field private greylist-max-o mRenderComplete:Z

.field private greylist-max-o mRenderMode:I

.field private greylist-max-o mRequestPaused:Z

.field private greylist-max-o mRequestRender:Z

.field private greylist-max-o mShouldExit:Z

.field private greylist-max-o mShouldReleaseEglContext:Z

.field private greylist-max-o mSizeChanged:Z

.field private greylist-max-o mSurfaceIsBad:Z

.field private greylist-max-o mWaitingForSurface:Z

.field private greylist-max-o mWantRenderNotification:Z

.field private greylist-max-o mWidth:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$fputmExited(Landroid/opengl/GLSurfaceView$GLThread;Z)V
    .registers 2

    iput-boolean p1, p0, Landroid/opengl/GLSurfaceView$GLThread;->mExited:Z

    return-void
.end method

.method constructor greylist-max-o <init>(Ljava/lang/ref/WeakReference;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/opengl/GLSurfaceView;",
            ">;)V"
        }
    .end annotation

    .line 1263
    .local p1, "glSurfaceViewWeakRef":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<Landroid/opengl/GLSurfaceView;>;"
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 1859
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/opengl/GLSurfaceView$GLThread;->mEventQueue:Ljava/util/ArrayList;

    .line 1860
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/opengl/GLSurfaceView$GLThread;->mSizeChanged:Z

    .line 1861
    const/4 v1, 0x0

    iput-object v1, p0, Landroid/opengl/GLSurfaceView$GLThread;->mFinishDrawingRunnable:Ljava/lang/Runnable;

    .line 1264
    const/4 v1, 0x0

    iput v1, p0, Landroid/opengl/GLSurfaceView$GLThread;->mWidth:I

    .line 1265
    iput v1, p0, Landroid/opengl/GLSurfaceView$GLThread;->mHeight:I

    .line 1266
    iput-boolean v0, p0, Landroid/opengl/GLSurfaceView$GLThread;->mRequestRender:Z

    .line 1267
    iput v0, p0, Landroid/opengl/GLSurfaceView$GLThread;->mRenderMode:I

    .line 1268
    iput-boolean v1, p0, Landroid/opengl/GLSurfaceView$GLThread;->mWantRenderNotification:Z

    .line 1269
    iput-object p1, p0, Landroid/opengl/GLSurfaceView$GLThread;->mGLSurfaceViewWeakRef:Ljava/lang/ref/WeakReference;

    .line 1270
    return-void
.end method

.method private greylist-max-o guardedRun()V
    .registers 25
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 1311
    move-object/from16 v1, p0

    new-instance v0, Landroid/opengl/GLSurfaceView$EglHelper;

    iget-object v2, v1, Landroid/opengl/GLSurfaceView$GLThread;->mGLSurfaceViewWeakRef:Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v2}, Landroid/opengl/GLSurfaceView$EglHelper;-><init>(Ljava/lang/ref/WeakReference;)V

    iput-object v0, v1, Landroid/opengl/GLSurfaceView$GLThread;->mEglHelper:Landroid/opengl/GLSurfaceView$EglHelper;

    .line 1312
    const/4 v0, 0x0

    iput-boolean v0, v1, Landroid/opengl/GLSurfaceView$GLThread;->mHaveEglContext:Z

    .line 1313
    iput-boolean v0, v1, Landroid/opengl/GLSurfaceView$GLThread;->mHaveEglSurface:Z

    .line 1314
    iput-boolean v0, v1, Landroid/opengl/GLSurfaceView$GLThread;->mWantRenderNotification:Z

    .line 1317
    const/4 v2, 0x0

    .line 1318
    .local v2, "gl":Ljavax/microedition/khronos/opengles/GL10;
    const/4 v3, 0x0

    .line 1319
    .local v3, "createEglContext":Z
    const/4 v4, 0x0

    .line 1320
    .local v4, "createEglSurface":Z
    const/4 v5, 0x0

    .line 1321
    .local v5, "createGlInterface":Z
    const/4 v6, 0x0

    .line 1322
    .local v6, "lostEglContext":Z
    const/4 v7, 0x0

    .line 1323
    .local v7, "sizeChanged":Z
    const/4 v8, 0x0

    .line 1324
    .local v8, "wantRenderNotification":Z
    const/4 v9, 0x0

    .line 1325
    .local v9, "doRenderNotification":Z
    const/4 v10, 0x0

    .line 1326
    .local v10, "askedToReleaseEglContext":Z
    const/4 v11, 0x0

    .line 1327
    .local v11, "w":I
    const/4 v12, 0x0

    .line 1328
    .local v12, "h":I
    const/4 v13, 0x0

    .line 1329
    .local v13, "event":Ljava/lang/Runnable;
    const/4 v14, 0x0

    .line 1332
    .local v14, "finishDrawingRunnable":Ljava/lang/Runnable;
    :goto_1f
    :try_start_1f
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Landroid/opengl/GLSurfaceView$GLThreadManager;

    move-result-object v15

    monitor-enter v15
    :try_end_24
    .catchall {:try_start_1f .. :try_end_24} :catchall_5b6

    .line 1334
    :goto_24
    :try_start_24
    iget-boolean v0, v1, Landroid/opengl/GLSurfaceView$GLThread;->mShouldExit:Z
    :try_end_26
    .catchall {:try_start_24 .. :try_end_26} :catchall_5a9

    if-eqz v0, :cond_3e

    .line 1335
    :try_start_28
    monitor-exit v15
    :try_end_29
    .catchall {:try_start_28 .. :try_end_29} :catchall_39

    .line 1625
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Landroid/opengl/GLSurfaceView$GLThreadManager;

    move-result-object v16

    monitor-enter v16

    .line 1626
    :try_start_2e
    invoke-direct/range {p0 .. p0}, Landroid/opengl/GLSurfaceView$GLThread;->stopEglSurfaceLocked()V

    .line 1627
    invoke-direct/range {p0 .. p0}, Landroid/opengl/GLSurfaceView$GLThread;->stopEglContextLocked()V

    .line 1628
    monitor-exit v16

    .line 1335
    return-void

    .line 1628
    :catchall_36
    move-exception v0

    monitor-exit v16
    :try_end_38
    .catchall {:try_start_2e .. :try_end_38} :catchall_36

    throw v0

    .line 1507
    :catchall_39
    move-exception v0

    move-object/from16 v17, v2

    goto/16 :goto_5b2

    .line 1338
    :cond_3e
    :try_start_3e
    iget-object v0, v1, Landroid/opengl/GLSurfaceView$GLThread;->mEventQueue:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0
    :try_end_44
    .catchall {:try_start_3e .. :try_end_44} :catchall_5a9

    move-object/from16 v17, v2

    .end local v2    # "gl":Ljavax/microedition/khronos/opengles/GL10;
    .local v17, "gl":Ljavax/microedition/khronos/opengles/GL10;
    if-nez v0, :cond_55

    .line 1339
    :try_start_48
    iget-object v0, v1, Landroid/opengl/GLSurfaceView$GLThread;->mEventQueue:Ljava/util/ArrayList;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Runnable;
    :try_end_51
    .catchall {:try_start_48 .. :try_end_51} :catchall_5b4

    .line 1340
    .end local v13    # "event":Ljava/lang/Runnable;
    .local v0, "event":Ljava/lang/Runnable;
    move-object v13, v0

    const/4 v0, 0x0

    goto/16 :goto_2ce

    .line 1344
    .end local v0    # "event":Ljava/lang/Runnable;
    .restart local v13    # "event":Ljava/lang/Runnable;
    :cond_55
    const/4 v0, 0x0

    .line 1345
    .local v0, "pausing":Z
    :try_start_56
    iget-boolean v2, v1, Landroid/opengl/GLSurfaceView$GLThread;->mPaused:Z

    move/from16 v19, v0

    .end local v0    # "pausing":Z
    .local v19, "pausing":Z
    iget-boolean v0, v1, Landroid/opengl/GLSurfaceView$GLThread;->mRequestPaused:Z
    :try_end_5c
    .catchall {:try_start_56 .. :try_end_5c} :catchall_5a1

    if-eq v2, v0, :cond_b6

    .line 1346
    :try_start_5e
    iget-boolean v0, v1, Landroid/opengl/GLSurfaceView$GLThread;->mRequestPaused:Z

    .line 1347
    .end local v19    # "pausing":Z
    .restart local v0    # "pausing":Z
    iget-boolean v2, v1, Landroid/opengl/GLSurfaceView$GLThread;->mRequestPaused:Z

    iput-boolean v2, v1, Landroid/opengl/GLSurfaceView$GLThread;->mPaused:Z

    .line 1348
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Landroid/opengl/GLSurfaceView$GLThreadManager;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->notifyAll()V

    .line 1349
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetLOG_PAUSE_RESUME()Z

    move-result v2

    if-eqz v2, :cond_a8

    .line 1350
    const-string v2, "GLThread"

    move/from16 v19, v0

    .end local v0    # "pausing":Z
    .restart local v19    # "pausing":Z
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_7a
    .catchall {:try_start_5e .. :try_end_7a} :catchall_af

    move/from16 v20, v3

    .end local v3    # "createEglContext":Z
    .local v20, "createEglContext":Z
    :try_start_7c
    const-string/jumbo v3, "mPaused is now "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v3, v1, Landroid/opengl/GLSurfaceView$GLThread;->mPaused:Z

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " tid="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0
    :try_end_8f
    .catchall {:try_start_7c .. :try_end_8f} :catchall_a1

    move/from16 v21, v4

    .end local v4    # "createEglSurface":Z
    .local v21, "createEglSurface":Z
    :try_start_91
    invoke-virtual/range {p0 .. p0}, Landroid/opengl/GLSurfaceView$GLThread;->getId()J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_a0
    .catchall {:try_start_91 .. :try_end_a0} :catchall_ec

    goto :goto_ba

    .line 1507
    .end local v19    # "pausing":Z
    .end local v21    # "createEglSurface":Z
    .restart local v4    # "createEglSurface":Z
    :catchall_a1
    move-exception v0

    move/from16 v21, v4

    move/from16 v3, v20

    .end local v4    # "createEglSurface":Z
    .restart local v21    # "createEglSurface":Z
    goto/16 :goto_5b2

    .line 1349
    .end local v20    # "createEglContext":Z
    .end local v21    # "createEglSurface":Z
    .restart local v0    # "pausing":Z
    .restart local v3    # "createEglContext":Z
    .restart local v4    # "createEglSurface":Z
    :cond_a8
    move/from16 v19, v0

    move/from16 v20, v3

    move/from16 v21, v4

    .end local v0    # "pausing":Z
    .end local v3    # "createEglContext":Z
    .end local v4    # "createEglSurface":Z
    .restart local v19    # "pausing":Z
    .restart local v20    # "createEglContext":Z
    .restart local v21    # "createEglSurface":Z
    goto :goto_ba

    .line 1507
    .end local v19    # "pausing":Z
    .end local v20    # "createEglContext":Z
    .end local v21    # "createEglSurface":Z
    .restart local v3    # "createEglContext":Z
    .restart local v4    # "createEglSurface":Z
    :catchall_af
    move-exception v0

    move/from16 v20, v3

    move/from16 v21, v4

    .end local v3    # "createEglContext":Z
    .end local v4    # "createEglSurface":Z
    .restart local v20    # "createEglContext":Z
    .restart local v21    # "createEglSurface":Z
    goto/16 :goto_5b2

    .line 1345
    .end local v20    # "createEglContext":Z
    .end local v21    # "createEglSurface":Z
    .restart local v3    # "createEglContext":Z
    .restart local v4    # "createEglSurface":Z
    .restart local v19    # "pausing":Z
    :cond_b6
    move/from16 v20, v3

    move/from16 v21, v4

    .line 1355
    .end local v3    # "createEglContext":Z
    .end local v4    # "createEglSurface":Z
    .restart local v20    # "createEglContext":Z
    .restart local v21    # "createEglSurface":Z
    :goto_ba
    :try_start_ba
    iget-boolean v0, v1, Landroid/opengl/GLSurfaceView$GLThread;->mShouldReleaseEglContext:Z
    :try_end_bc
    .catchall {:try_start_ba .. :try_end_bc} :catchall_599

    if-eqz v0, :cond_f3

    .line 1356
    :try_start_be
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetLOG_SURFACE()Z

    move-result v0

    if-eqz v0, :cond_e1

    .line 1357
    const-string v0, "GLThread"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "releasing EGL context because asked to tid="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, Landroid/opengl/GLSurfaceView$GLThread;->getId()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1359
    :cond_e1
    invoke-direct/range {p0 .. p0}, Landroid/opengl/GLSurfaceView$GLThread;->stopEglSurfaceLocked()V

    .line 1360
    invoke-direct/range {p0 .. p0}, Landroid/opengl/GLSurfaceView$GLThread;->stopEglContextLocked()V

    .line 1361
    const/4 v0, 0x0

    iput-boolean v0, v1, Landroid/opengl/GLSurfaceView$GLThread;->mShouldReleaseEglContext:Z

    .line 1362
    const/4 v10, 0x1

    goto :goto_f3

    .line 1507
    .end local v19    # "pausing":Z
    :catchall_ec
    move-exception v0

    move/from16 v3, v20

    move/from16 v4, v21

    goto/16 :goto_5b2

    .line 1366
    .restart local v19    # "pausing":Z
    :cond_f3
    :goto_f3
    if-eqz v6, :cond_fd

    .line 1367
    invoke-direct/range {p0 .. p0}, Landroid/opengl/GLSurfaceView$GLThread;->stopEglSurfaceLocked()V

    .line 1368
    invoke-direct/range {p0 .. p0}, Landroid/opengl/GLSurfaceView$GLThread;->stopEglContextLocked()V

    .line 1369
    const/4 v0, 0x0

    move v6, v0

    .line 1373
    :cond_fd
    if-eqz v19, :cond_129

    iget-boolean v0, v1, Landroid/opengl/GLSurfaceView$GLThread;->mHaveEglSurface:Z

    if-eqz v0, :cond_129

    .line 1374
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetLOG_SURFACE()Z

    move-result v0

    if-eqz v0, :cond_126

    .line 1375
    const-string v0, "GLThread"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "releasing EGL surface because paused tid="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, Landroid/opengl/GLSurfaceView$GLThread;->getId()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1377
    :cond_126
    invoke-direct/range {p0 .. p0}, Landroid/opengl/GLSurfaceView$GLThread;->stopEglSurfaceLocked()V
    :try_end_129
    .catchall {:try_start_be .. :try_end_129} :catchall_ec

    .line 1381
    :cond_129
    if-eqz v19, :cond_176

    :try_start_12b
    iget-boolean v0, v1, Landroid/opengl/GLSurfaceView$GLThread;->mHaveEglContext:Z

    if-eqz v0, :cond_176

    .line 1382
    iget-object v0, v1, Landroid/opengl/GLSurfaceView$GLThread;->mGLSurfaceViewWeakRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/opengl/GLSurfaceView;

    .line 1383
    .local v0, "view":Landroid/opengl/GLSurfaceView;
    if-nez v0, :cond_13b

    .line 1384
    const/4 v2, 0x0

    goto :goto_13f

    :cond_13b
    invoke-static {v0}, Landroid/opengl/GLSurfaceView;->-$$Nest$fgetmPreserveEGLContextOnPause(Landroid/opengl/GLSurfaceView;)Z

    move-result v2

    .line 1385
    .local v2, "preserveEglContextOnPause":Z
    :goto_13f
    if-nez v2, :cond_171

    .line 1386
    invoke-direct/range {p0 .. p0}, Landroid/opengl/GLSurfaceView$GLThread;->stopEglContextLocked()V

    .line 1387
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetLOG_SURFACE()Z

    move-result v3

    if-eqz v3, :cond_16c

    .line 1388
    const-string v3, "GLThread"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v22, v0

    .end local v0    # "view":Landroid/opengl/GLSurfaceView;
    .local v22, "view":Landroid/opengl/GLSurfaceView;
    const-string/jumbo v0, "releasing EGL context because paused tid="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0
    :try_end_15a
    .catchall {:try_start_12b .. :try_end_15a} :catchall_599

    move/from16 v23, v5

    .end local v5    # "createGlInterface":Z
    .local v23, "createGlInterface":Z
    :try_start_15c
    invoke-virtual/range {p0 .. p0}, Landroid/opengl/GLSurfaceView$GLThread;->getId()J

    move-result-wide v4

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_178

    .line 1387
    .end local v22    # "view":Landroid/opengl/GLSurfaceView;
    .end local v23    # "createGlInterface":Z
    .restart local v0    # "view":Landroid/opengl/GLSurfaceView;
    .restart local v5    # "createGlInterface":Z
    :cond_16c
    move-object/from16 v22, v0

    move/from16 v23, v5

    .end local v0    # "view":Landroid/opengl/GLSurfaceView;
    .end local v5    # "createGlInterface":Z
    .restart local v22    # "view":Landroid/opengl/GLSurfaceView;
    .restart local v23    # "createGlInterface":Z
    goto :goto_178

    .line 1385
    .end local v22    # "view":Landroid/opengl/GLSurfaceView;
    .end local v23    # "createGlInterface":Z
    .restart local v0    # "view":Landroid/opengl/GLSurfaceView;
    .restart local v5    # "createGlInterface":Z
    :cond_171
    move-object/from16 v22, v0

    move/from16 v23, v5

    .end local v0    # "view":Landroid/opengl/GLSurfaceView;
    .end local v5    # "createGlInterface":Z
    .restart local v22    # "view":Landroid/opengl/GLSurfaceView;
    .restart local v23    # "createGlInterface":Z
    goto :goto_178

    .line 1381
    .end local v2    # "preserveEglContextOnPause":Z
    .end local v22    # "view":Landroid/opengl/GLSurfaceView;
    .end local v23    # "createGlInterface":Z
    .restart local v5    # "createGlInterface":Z
    :cond_176
    move/from16 v23, v5

    .line 1394
    .end local v5    # "createGlInterface":Z
    .restart local v23    # "createGlInterface":Z
    :goto_178
    iget-boolean v0, v1, Landroid/opengl/GLSurfaceView$GLThread;->mHasSurface:Z

    if-nez v0, :cond_1b7

    iget-boolean v0, v1, Landroid/opengl/GLSurfaceView$GLThread;->mWaitingForSurface:Z

    if-nez v0, :cond_1b7

    .line 1395
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetLOG_SURFACE()Z

    move-result v0

    if-eqz v0, :cond_1a3

    .line 1396
    const-string v0, "GLThread"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "noticed surfaceView surface lost tid="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, Landroid/opengl/GLSurfaceView$GLThread;->getId()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1398
    :cond_1a3
    iget-boolean v0, v1, Landroid/opengl/GLSurfaceView$GLThread;->mHaveEglSurface:Z

    if-eqz v0, :cond_1aa

    .line 1399
    invoke-direct/range {p0 .. p0}, Landroid/opengl/GLSurfaceView$GLThread;->stopEglSurfaceLocked()V

    .line 1401
    :cond_1aa
    const/4 v0, 0x1

    iput-boolean v0, v1, Landroid/opengl/GLSurfaceView$GLThread;->mWaitingForSurface:Z

    .line 1402
    const/4 v0, 0x0

    iput-boolean v0, v1, Landroid/opengl/GLSurfaceView$GLThread;->mSurfaceIsBad:Z

    .line 1403
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Landroid/opengl/GLSurfaceView$GLThreadManager;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 1407
    :cond_1b7
    iget-boolean v0, v1, Landroid/opengl/GLSurfaceView$GLThread;->mHasSurface:Z

    if-eqz v0, :cond_1ec

    iget-boolean v0, v1, Landroid/opengl/GLSurfaceView$GLThread;->mWaitingForSurface:Z

    if-eqz v0, :cond_1ec

    .line 1408
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetLOG_SURFACE()Z

    move-result v0

    if-eqz v0, :cond_1e2

    .line 1409
    const-string v0, "GLThread"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "noticed surfaceView surface acquired tid="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, Landroid/opengl/GLSurfaceView$GLThread;->getId()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1411
    :cond_1e2
    const/4 v0, 0x0

    iput-boolean v0, v1, Landroid/opengl/GLSurfaceView$GLThread;->mWaitingForSurface:Z

    .line 1412
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Landroid/opengl/GLSurfaceView$GLThreadManager;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 1415
    :cond_1ec
    if-eqz v9, :cond_21f

    .line 1416
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetLOG_SURFACE()Z

    move-result v0

    if-eqz v0, :cond_211

    .line 1417
    const-string v0, "GLThread"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "sending render notification tid="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, Landroid/opengl/GLSurfaceView$GLThread;->getId()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1419
    :cond_211
    const/4 v0, 0x0

    iput-boolean v0, v1, Landroid/opengl/GLSurfaceView$GLThread;->mWantRenderNotification:Z

    .line 1420
    const/4 v9, 0x0

    .line 1421
    const/4 v0, 0x1

    iput-boolean v0, v1, Landroid/opengl/GLSurfaceView$GLThread;->mRenderComplete:Z

    .line 1422
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Landroid/opengl/GLSurfaceView$GLThreadManager;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 1425
    :cond_21f
    iget-object v0, v1, Landroid/opengl/GLSurfaceView$GLThread;->mFinishDrawingRunnable:Ljava/lang/Runnable;

    if-eqz v0, :cond_229

    .line 1426
    iget-object v0, v1, Landroid/opengl/GLSurfaceView$GLThread;->mFinishDrawingRunnable:Ljava/lang/Runnable;

    move-object v14, v0

    .line 1427
    const/4 v0, 0x0

    iput-object v0, v1, Landroid/opengl/GLSurfaceView$GLThread;->mFinishDrawingRunnable:Ljava/lang/Runnable;

    .line 1431
    :cond_229
    invoke-direct/range {p0 .. p0}, Landroid/opengl/GLSurfaceView$GLThread;->readyToDraw()Z

    move-result v0

    if-eqz v0, :cond_4a4

    .line 1434
    iget-boolean v0, v1, Landroid/opengl/GLSurfaceView$GLThread;->mHaveEglContext:Z
    :try_end_231
    .catchall {:try_start_15c .. :try_end_231} :catchall_591

    if-nez v0, :cond_256

    .line 1435
    if-eqz v10, :cond_23a

    .line 1436
    const/4 v0, 0x0

    move v10, v0

    move/from16 v3, v20

    .end local v10    # "askedToReleaseEglContext":Z
    .local v0, "askedToReleaseEglContext":Z
    goto :goto_258

    .line 1439
    .end local v0    # "askedToReleaseEglContext":Z
    .restart local v10    # "askedToReleaseEglContext":Z
    :cond_23a
    :try_start_23a
    iget-object v0, v1, Landroid/opengl/GLSurfaceView$GLThread;->mEglHelper:Landroid/opengl/GLSurfaceView$EglHelper;

    invoke-virtual {v0}, Landroid/opengl/GLSurfaceView$EglHelper;->start()V
    :try_end_23f
    .catch Ljava/lang/RuntimeException; {:try_start_23a .. :try_end_23f} :catch_24c
    .catchall {:try_start_23a .. :try_end_23f} :catchall_591

    .line 1443
    nop

    .line 1444
    const/4 v0, 0x1

    :try_start_241
    iput-boolean v0, v1, Landroid/opengl/GLSurfaceView$GLThread;->mHaveEglContext:Z
    :try_end_243
    .catchall {:try_start_241 .. :try_end_243} :catchall_591

    .line 1445
    const/4 v3, 0x1

    .line 1447
    .end local v20    # "createEglContext":Z
    .restart local v3    # "createEglContext":Z
    :try_start_244
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Landroid/opengl/GLSurfaceView$GLThreadManager;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V
    :try_end_24b
    .catchall {:try_start_244 .. :try_end_24b} :catchall_267

    goto :goto_258

    .line 1440
    .end local v3    # "createEglContext":Z
    .restart local v20    # "createEglContext":Z
    :catch_24c
    move-exception v0

    .line 1441
    .local v0, "t":Ljava/lang/RuntimeException;
    :try_start_24d
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Landroid/opengl/GLSurfaceView$GLThreadManager;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/opengl/GLSurfaceView$GLThreadManager;->releaseEglContextLocked(Landroid/opengl/GLSurfaceView$GLThread;)V

    .line 1442
    nop

    .end local v6    # "lostEglContext":Z
    .end local v7    # "sizeChanged":Z
    .end local v8    # "wantRenderNotification":Z
    .end local v9    # "doRenderNotification":Z
    .end local v10    # "askedToReleaseEglContext":Z
    .end local v11    # "w":I
    .end local v12    # "h":I
    .end local v13    # "event":Ljava/lang/Runnable;
    .end local v14    # "finishDrawingRunnable":Ljava/lang/Runnable;
    .end local v17    # "gl":Ljavax/microedition/khronos/opengles/GL10;
    .end local v20    # "createEglContext":Z
    .end local v21    # "createEglSurface":Z
    .end local v23    # "createGlInterface":Z
    .end local p0    # "this":Landroid/opengl/GLSurfaceView$GLThread;
    throw v0
    :try_end_256
    .catchall {:try_start_24d .. :try_end_256} :catchall_591

    .line 1434
    .end local v0    # "t":Ljava/lang/RuntimeException;
    .restart local v6    # "lostEglContext":Z
    .restart local v7    # "sizeChanged":Z
    .restart local v8    # "wantRenderNotification":Z
    .restart local v9    # "doRenderNotification":Z
    .restart local v10    # "askedToReleaseEglContext":Z
    .restart local v11    # "w":I
    .restart local v12    # "h":I
    .restart local v13    # "event":Ljava/lang/Runnable;
    .restart local v14    # "finishDrawingRunnable":Ljava/lang/Runnable;
    .restart local v17    # "gl":Ljavax/microedition/khronos/opengles/GL10;
    .restart local v20    # "createEglContext":Z
    .restart local v21    # "createEglSurface":Z
    .restart local v23    # "createGlInterface":Z
    .restart local p0    # "this":Landroid/opengl/GLSurfaceView$GLThread;
    :cond_256
    move/from16 v3, v20

    .line 1451
    .end local v20    # "createEglContext":Z
    .restart local v3    # "createEglContext":Z
    :goto_258
    :try_start_258
    iget-boolean v0, v1, Landroid/opengl/GLSurfaceView$GLThread;->mHaveEglContext:Z
    :try_end_25a
    .catchall {:try_start_258 .. :try_end_25a} :catchall_49b

    if-eqz v0, :cond_26e

    :try_start_25c
    iget-boolean v0, v1, Landroid/opengl/GLSurfaceView$GLThread;->mHaveEglSurface:Z

    if-nez v0, :cond_26e

    .line 1452
    const/4 v0, 0x1

    iput-boolean v0, v1, Landroid/opengl/GLSurfaceView$GLThread;->mHaveEglSurface:Z
    :try_end_263
    .catchall {:try_start_25c .. :try_end_263} :catchall_267

    .line 1453
    const/4 v4, 0x1

    .line 1454
    .end local v21    # "createEglSurface":Z
    .restart local v4    # "createEglSurface":Z
    const/4 v5, 0x1

    .line 1455
    .end local v23    # "createGlInterface":Z
    .restart local v5    # "createGlInterface":Z
    const/4 v7, 0x1

    goto :goto_272

    .line 1507
    .end local v4    # "createEglSurface":Z
    .end local v5    # "createGlInterface":Z
    .end local v19    # "pausing":Z
    .restart local v21    # "createEglSurface":Z
    .restart local v23    # "createGlInterface":Z
    :catchall_267
    move-exception v0

    move/from16 v4, v21

    move/from16 v5, v23

    goto/16 :goto_5b2

    .line 1458
    .restart local v19    # "pausing":Z
    :cond_26e
    move/from16 v4, v21

    move/from16 v5, v23

    .end local v21    # "createEglSurface":Z
    .end local v23    # "createGlInterface":Z
    .restart local v4    # "createEglSurface":Z
    .restart local v5    # "createGlInterface":Z
    :goto_272
    :try_start_272
    iget-boolean v0, v1, Landroid/opengl/GLSurfaceView$GLThread;->mHaveEglSurface:Z

    if-eqz v0, :cond_496

    .line 1459
    iget-boolean v0, v1, Landroid/opengl/GLSurfaceView$GLThread;->mSizeChanged:Z

    if-eqz v0, :cond_2b5

    .line 1460
    const/4 v7, 0x1

    .line 1461
    iget v0, v1, Landroid/opengl/GLSurfaceView$GLThread;->mWidth:I

    move v11, v0

    .line 1462
    iget v0, v1, Landroid/opengl/GLSurfaceView$GLThread;->mHeight:I

    move v12, v0

    .line 1463
    const/4 v0, 0x1

    iput-boolean v0, v1, Landroid/opengl/GLSurfaceView$GLThread;->mWantRenderNotification:Z

    .line 1464
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetLOG_SURFACE()Z

    move-result v0

    if-eqz v0, :cond_2ac

    .line 1465
    const-string v0, "GLThread"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_291
    .catchall {:try_start_272 .. :try_end_291} :catchall_af

    move/from16 v20, v3

    .end local v3    # "createEglContext":Z
    .restart local v20    # "createEglContext":Z
    :try_start_293
    const-string/jumbo v3, "noticing that we want render notification tid="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2
    :try_end_29a
    .catchall {:try_start_293 .. :try_end_29a} :catchall_a1

    .line 1467
    move/from16 v21, v4

    .end local v4    # "createEglSurface":Z
    .restart local v21    # "createEglSurface":Z
    :try_start_29c
    invoke-virtual/range {p0 .. p0}, Landroid/opengl/GLSurfaceView$GLThread;->getId()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1465
    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2ab
    .catchall {:try_start_29c .. :try_end_2ab} :catchall_ec

    goto :goto_2b0

    .line 1464
    .end local v20    # "createEglContext":Z
    .end local v21    # "createEglSurface":Z
    .restart local v3    # "createEglContext":Z
    .restart local v4    # "createEglSurface":Z
    :cond_2ac
    move/from16 v20, v3

    move/from16 v21, v4

    .line 1471
    .end local v3    # "createEglContext":Z
    .end local v4    # "createEglSurface":Z
    .restart local v20    # "createEglContext":Z
    .restart local v21    # "createEglSurface":Z
    :goto_2b0
    const/4 v4, 0x1

    .line 1473
    .end local v21    # "createEglSurface":Z
    .restart local v4    # "createEglSurface":Z
    const/4 v0, 0x0

    :try_start_2b2
    iput-boolean v0, v1, Landroid/opengl/GLSurfaceView$GLThread;->mSizeChanged:Z

    goto :goto_2b9

    .line 1459
    .end local v20    # "createEglContext":Z
    .restart local v3    # "createEglContext":Z
    :cond_2b5
    move/from16 v20, v3

    move/from16 v21, v4

    .line 1475
    .end local v3    # "createEglContext":Z
    .restart local v20    # "createEglContext":Z
    :goto_2b9
    const/4 v0, 0x0

    iput-boolean v0, v1, Landroid/opengl/GLSurfaceView$GLThread;->mRequestRender:Z

    .line 1476
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Landroid/opengl/GLSurfaceView$GLThreadManager;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->notifyAll()V

    .line 1477
    iget-boolean v2, v1, Landroid/opengl/GLSurfaceView$GLThread;->mWantRenderNotification:Z
    :try_end_2c5
    .catchall {:try_start_2b2 .. :try_end_2c5} :catchall_491

    if-eqz v2, :cond_2cc

    .line 1478
    const/4 v2, 0x1

    move v8, v2

    move/from16 v3, v20

    .end local v8    # "wantRenderNotification":Z
    .local v2, "wantRenderNotification":Z
    goto :goto_2ce

    .line 1477
    .end local v2    # "wantRenderNotification":Z
    .restart local v8    # "wantRenderNotification":Z
    :cond_2cc
    move/from16 v3, v20

    .line 1507
    .end local v19    # "pausing":Z
    .end local v20    # "createEglContext":Z
    .restart local v3    # "createEglContext":Z
    :goto_2ce
    :try_start_2ce
    monitor-exit v15
    :try_end_2cf
    .catchall {:try_start_2ce .. :try_end_2cf} :catchall_48c

    .line 1509
    if-eqz v13, :cond_2d9

    .line 1510
    :try_start_2d1
    invoke-interface {v13}, Ljava/lang/Runnable;->run()V

    .line 1511
    const/4 v13, 0x0

    .line 1512
    move-object/from16 v2, v17

    goto/16 :goto_1f

    .line 1515
    :cond_2d9
    if-eqz v4, :cond_31f

    .line 1516
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetLOG_SURFACE()Z

    move-result v2

    if-eqz v2, :cond_2e8

    .line 1517
    const-string v2, "GLThread"

    const-string v15, "egl createSurface"

    invoke-static {v2, v15}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1519
    :cond_2e8
    iget-object v2, v1, Landroid/opengl/GLSurfaceView$GLThread;->mEglHelper:Landroid/opengl/GLSurfaceView$EglHelper;

    invoke-virtual {v2}, Landroid/opengl/GLSurfaceView$EglHelper;->createSurface()Z

    move-result v2

    if-eqz v2, :cond_306

    .line 1520
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Landroid/opengl/GLSurfaceView$GLThreadManager;

    move-result-object v2

    monitor-enter v2
    :try_end_2f5
    .catchall {:try_start_2d1 .. :try_end_2f5} :catchall_5b6

    .line 1521
    const/4 v15, 0x1

    :try_start_2f6
    iput-boolean v15, v1, Landroid/opengl/GLSurfaceView$GLThread;->mFinishedCreatingEglSurface:Z

    .line 1522
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Landroid/opengl/GLSurfaceView$GLThreadManager;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/Object;->notifyAll()V

    .line 1523
    monitor-exit v2

    .line 1532
    const/4 v2, 0x0

    move v4, v2

    .end local v4    # "createEglSurface":Z
    .local v2, "createEglSurface":Z
    goto :goto_31f

    .line 1523
    .end local v2    # "createEglSurface":Z
    .restart local v4    # "createEglSurface":Z
    :catchall_303
    move-exception v0

    monitor-exit v2
    :try_end_305
    .catchall {:try_start_2f6 .. :try_end_305} :catchall_303

    .end local p0    # "this":Landroid/opengl/GLSurfaceView$GLThread;
    :try_start_305
    throw v0

    .line 1525
    .restart local p0    # "this":Landroid/opengl/GLSurfaceView$GLThread;
    :cond_306
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Landroid/opengl/GLSurfaceView$GLThreadManager;

    move-result-object v2

    monitor-enter v2
    :try_end_30b
    .catchall {:try_start_305 .. :try_end_30b} :catchall_5b6

    .line 1526
    const/4 v15, 0x1

    :try_start_30c
    iput-boolean v15, v1, Landroid/opengl/GLSurfaceView$GLThread;->mFinishedCreatingEglSurface:Z

    .line 1527
    iput-boolean v15, v1, Landroid/opengl/GLSurfaceView$GLThread;->mSurfaceIsBad:Z

    .line 1528
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Landroid/opengl/GLSurfaceView$GLThreadManager;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/Object;->notifyAll()V

    .line 1529
    monitor-exit v2

    .line 1530
    move-object/from16 v2, v17

    goto/16 :goto_1f

    .line 1529
    :catchall_31c
    move-exception v0

    monitor-exit v2
    :try_end_31e
    .catchall {:try_start_30c .. :try_end_31e} :catchall_31c

    .end local p0    # "this":Landroid/opengl/GLSurfaceView$GLThread;
    :try_start_31e
    throw v0

    .line 1535
    .restart local p0    # "this":Landroid/opengl/GLSurfaceView$GLThread;
    :cond_31f
    :goto_31f
    if-eqz v5, :cond_32b

    .line 1536
    iget-object v2, v1, Landroid/opengl/GLSurfaceView$GLThread;->mEglHelper:Landroid/opengl/GLSurfaceView$EglHelper;

    invoke-virtual {v2}, Landroid/opengl/GLSurfaceView$EglHelper;->createGL()Ljavax/microedition/khronos/opengles/GL;

    move-result-object v2

    check-cast v2, Ljavax/microedition/khronos/opengles/GL10;

    .line 1538
    .end local v17    # "gl":Ljavax/microedition/khronos/opengles/GL10;
    .local v2, "gl":Ljavax/microedition/khronos/opengles/GL10;
    const/4 v5, 0x0

    goto :goto_32d

    .line 1535
    .end local v2    # "gl":Ljavax/microedition/khronos/opengles/GL10;
    .restart local v17    # "gl":Ljavax/microedition/khronos/opengles/GL10;
    :cond_32b
    move-object/from16 v2, v17

    .line 1541
    .end local v17    # "gl":Ljavax/microedition/khronos/opengles/GL10;
    .restart local v2    # "gl":Ljavax/microedition/khronos/opengles/GL10;
    :goto_32d
    move v15, v4

    move/from16 v16, v5

    .end local v4    # "createEglSurface":Z
    .end local v5    # "createGlInterface":Z
    .local v15, "createEglSurface":Z
    .local v16, "createGlInterface":Z
    if-eqz v3, :cond_377

    .line 1542
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetLOG_RENDERER()Z

    move-result v17

    if-eqz v17, :cond_340

    .line 1543
    const-string v0, "GLThread"

    const-string/jumbo v4, "onSurfaceCreated"

    invoke-static {v0, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1545
    :cond_340
    iget-object v0, v1, Landroid/opengl/GLSurfaceView$GLThread;->mGLSurfaceViewWeakRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/opengl/GLSurfaceView;
    :try_end_348
    .catchall {:try_start_31e .. :try_end_348} :catchall_5b6

    move-object v4, v0

    .line 1546
    .local v4, "view":Landroid/opengl/GLSurfaceView;
    if-eqz v4, :cond_372

    .line 1548
    :try_start_34b
    const-string/jumbo v0, "onSurfaceCreated"
    :try_end_34e
    .catchall {:try_start_34b .. :try_end_34e} :catchall_368

    move/from16 v21, v6

    const-wide/16 v5, 0x8

    .end local v6    # "lostEglContext":Z
    .local v21, "lostEglContext":Z
    :try_start_352
    invoke-static {v5, v6, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 1549
    invoke-static {v4}, Landroid/opengl/GLSurfaceView;->-$$Nest$fgetmRenderer(Landroid/opengl/GLSurfaceView;)Landroid/opengl/GLSurfaceView$Renderer;

    move-result-object v0

    iget-object v5, v1, Landroid/opengl/GLSurfaceView$GLThread;->mEglHelper:Landroid/opengl/GLSurfaceView$EglHelper;

    iget-object v5, v5, Landroid/opengl/GLSurfaceView$EglHelper;->mEglConfig:Ljavax/microedition/khronos/egl/EGLConfig;

    invoke-interface {v0, v2, v5}, Landroid/opengl/GLSurfaceView$Renderer;->onSurfaceCreated(Ljavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V
    :try_end_360
    .catchall {:try_start_352 .. :try_end_360} :catchall_366

    .line 1551
    const-wide/16 v5, 0x8

    :try_start_362
    invoke-static {v5, v6}, Landroid/os/Trace;->traceEnd(J)V

    .line 1552
    goto :goto_374

    .line 1551
    :catchall_366
    move-exception v0

    goto :goto_36b

    .end local v21    # "lostEglContext":Z
    .restart local v6    # "lostEglContext":Z
    :catchall_368
    move-exception v0

    move/from16 v21, v6

    .end local v6    # "lostEglContext":Z
    .restart local v21    # "lostEglContext":Z
    :goto_36b
    const-wide/16 v5, 0x8

    invoke-static {v5, v6}, Landroid/os/Trace;->traceEnd(J)V

    .line 1552
    nop

    .end local p0    # "this":Landroid/opengl/GLSurfaceView$GLThread;
    throw v0

    .line 1546
    .end local v21    # "lostEglContext":Z
    .restart local v6    # "lostEglContext":Z
    .restart local p0    # "this":Landroid/opengl/GLSurfaceView$GLThread;
    :cond_372
    move/from16 v21, v6

    .line 1554
    .end local v6    # "lostEglContext":Z
    .restart local v21    # "lostEglContext":Z
    :goto_374
    const/4 v0, 0x0

    move v3, v0

    .end local v3    # "createEglContext":Z
    .local v0, "createEglContext":Z
    goto :goto_379

    .line 1541
    .end local v0    # "createEglContext":Z
    .end local v4    # "view":Landroid/opengl/GLSurfaceView;
    .end local v21    # "lostEglContext":Z
    .restart local v3    # "createEglContext":Z
    .restart local v6    # "lostEglContext":Z
    :cond_377
    move/from16 v21, v6

    .line 1557
    .end local v6    # "lostEglContext":Z
    .restart local v21    # "lostEglContext":Z
    :goto_379
    if-eqz v7, :cond_3d2

    .line 1558
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetLOG_RENDERER()Z

    move-result v0

    if-eqz v0, :cond_3aa

    .line 1559
    const-string v0, "GLThread"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "onSurfaceChanged("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1561
    :cond_3aa
    iget-object v0, v1, Landroid/opengl/GLSurfaceView$GLThread;->mGLSurfaceViewWeakRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/opengl/GLSurfaceView;
    :try_end_3b2
    .catchall {:try_start_362 .. :try_end_3b2} :catchall_5b6

    move-object v4, v0

    .line 1562
    .restart local v4    # "view":Landroid/opengl/GLSurfaceView;
    if-eqz v4, :cond_3d0

    .line 1564
    :try_start_3b5
    const-string/jumbo v0, "onSurfaceChanged"

    const-wide/16 v5, 0x8

    invoke-static {v5, v6, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 1565
    invoke-static {v4}, Landroid/opengl/GLSurfaceView;->-$$Nest$fgetmRenderer(Landroid/opengl/GLSurfaceView;)Landroid/opengl/GLSurfaceView$Renderer;

    move-result-object v0

    invoke-interface {v0, v2, v11, v12}, Landroid/opengl/GLSurfaceView$Renderer;->onSurfaceChanged(Ljavax/microedition/khronos/opengles/GL10;II)V
    :try_end_3c4
    .catchall {:try_start_3b5 .. :try_end_3c4} :catchall_3c8

    .line 1567
    :try_start_3c4
    invoke-static {v5, v6}, Landroid/os/Trace;->traceEnd(J)V

    .line 1568
    goto :goto_3d0

    .line 1567
    :catchall_3c8
    move-exception v0

    const-wide/16 v5, 0x8

    invoke-static {v5, v6}, Landroid/os/Trace;->traceEnd(J)V

    .line 1568
    nop

    .end local p0    # "this":Landroid/opengl/GLSurfaceView$GLThread;
    throw v0

    .line 1570
    .restart local p0    # "this":Landroid/opengl/GLSurfaceView$GLThread;
    :cond_3d0
    :goto_3d0
    const/4 v0, 0x0

    move v7, v0

    .line 1573
    .end local v4    # "view":Landroid/opengl/GLSurfaceView;
    :cond_3d2
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetLOG_RENDERER_DRAW_FRAME()Z

    move-result v0

    if-eqz v0, :cond_3f5

    .line 1574
    const-string v0, "GLThread"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "onDrawFrame tid="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual/range {p0 .. p0}, Landroid/opengl/GLSurfaceView$GLThread;->getId()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1577
    :cond_3f5
    iget-object v0, v1, Landroid/opengl/GLSurfaceView$GLThread;->mGLSurfaceViewWeakRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/opengl/GLSurfaceView;
    :try_end_3fd
    .catchall {:try_start_3c4 .. :try_end_3fd} :catchall_5b6

    move-object v4, v0

    .line 1578
    .restart local v4    # "view":Landroid/opengl/GLSurfaceView;
    if-eqz v4, :cond_423

    .line 1580
    :try_start_400
    const-string/jumbo v0, "onDrawFrame"

    const-wide/16 v5, 0x8

    invoke-static {v5, v6, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 1581
    invoke-static {v4}, Landroid/opengl/GLSurfaceView;->-$$Nest$fgetmRenderer(Landroid/opengl/GLSurfaceView;)Landroid/opengl/GLSurfaceView$Renderer;

    move-result-object v0

    invoke-interface {v0, v2}, Landroid/opengl/GLSurfaceView$Renderer;->onDrawFrame(Ljavax/microedition/khronos/opengles/GL10;)V

    .line 1582
    if-eqz v14, :cond_415

    .line 1583
    invoke-interface {v14}, Ljava/lang/Runnable;->run()V
    :try_end_414
    .catchall {:try_start_400 .. :try_end_414} :catchall_41b

    .line 1584
    const/4 v14, 0x0

    .line 1587
    :cond_415
    const-wide/16 v5, 0x8

    :try_start_417
    invoke-static {v5, v6}, Landroid/os/Trace;->traceEnd(J)V

    .line 1588
    goto :goto_423

    .line 1587
    :catchall_41b
    move-exception v0

    const-wide/16 v5, 0x8

    invoke-static {v5, v6}, Landroid/os/Trace;->traceEnd(J)V

    .line 1588
    nop

    .end local p0    # "this":Landroid/opengl/GLSurfaceView$GLThread;
    throw v0

    .line 1591
    .end local v4    # "view":Landroid/opengl/GLSurfaceView;
    .restart local p0    # "this":Landroid/opengl/GLSurfaceView$GLThread;
    :cond_423
    :goto_423
    iget-object v0, v1, Landroid/opengl/GLSurfaceView$GLThread;->mEglHelper:Landroid/opengl/GLSurfaceView$EglHelper;

    invoke-virtual {v0}, Landroid/opengl/GLSurfaceView$EglHelper;->swap()I

    move-result v0

    move v4, v0

    .line 1592
    .local v4, "swapError":I
    sparse-switch v4, :sswitch_data_5c8

    .line 1606
    move-object v6, v2

    move/from16 v17, v3

    .end local v2    # "gl":Ljavax/microedition/khronos/opengles/GL10;
    .end local v3    # "createEglContext":Z
    .local v6, "gl":Ljavax/microedition/khronos/opengles/GL10;
    .local v17, "createEglContext":Z
    const-string v0, "GLThread"

    goto :goto_462

    .line 1596
    .end local v6    # "gl":Ljavax/microedition/khronos/opengles/GL10;
    .end local v17    # "createEglContext":Z
    .restart local v2    # "gl":Ljavax/microedition/khronos/opengles/GL10;
    .restart local v3    # "createEglContext":Z
    :sswitch_433
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetLOG_SURFACE()Z

    move-result v0

    if-eqz v0, :cond_459

    .line 1597
    const-string v0, "GLThread"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "egl context lost tid="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    move-object v6, v2

    move/from16 v17, v3

    .end local v2    # "gl":Ljavax/microedition/khronos/opengles/GL10;
    .end local v3    # "createEglContext":Z
    .restart local v6    # "gl":Ljavax/microedition/khronos/opengles/GL10;
    .restart local v17    # "createEglContext":Z
    invoke-virtual/range {p0 .. p0}, Landroid/opengl/GLSurfaceView$GLThread;->getId()J

    move-result-wide v2

    invoke-virtual {v5, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_45c

    .line 1596
    .end local v6    # "gl":Ljavax/microedition/khronos/opengles/GL10;
    .end local v17    # "createEglContext":Z
    .restart local v2    # "gl":Ljavax/microedition/khronos/opengles/GL10;
    .restart local v3    # "createEglContext":Z
    :cond_459
    move-object v6, v2

    move/from16 v17, v3

    .line 1599
    .end local v2    # "gl":Ljavax/microedition/khronos/opengles/GL10;
    .end local v3    # "createEglContext":Z
    .restart local v6    # "gl":Ljavax/microedition/khronos/opengles/GL10;
    .restart local v17    # "createEglContext":Z
    :goto_45c
    const/4 v0, 0x1

    .line 1600
    .end local v21    # "lostEglContext":Z
    .local v0, "lostEglContext":Z
    goto :goto_479

    .line 1594
    .end local v0    # "lostEglContext":Z
    .end local v6    # "gl":Ljavax/microedition/khronos/opengles/GL10;
    .end local v17    # "createEglContext":Z
    .restart local v2    # "gl":Ljavax/microedition/khronos/opengles/GL10;
    .restart local v3    # "createEglContext":Z
    .restart local v21    # "lostEglContext":Z
    :sswitch_45e
    move-object v6, v2

    move/from16 v17, v3

    .end local v2    # "gl":Ljavax/microedition/khronos/opengles/GL10;
    .end local v3    # "createEglContext":Z
    .restart local v6    # "gl":Ljavax/microedition/khronos/opengles/GL10;
    .restart local v17    # "createEglContext":Z
    goto :goto_477

    .line 1606
    :goto_462
    const-string v2, "eglSwapBuffers"

    invoke-static {v0, v2, v4}, Landroid/opengl/GLSurfaceView$EglHelper;->logEglErrorAsWarning(Ljava/lang/String;Ljava/lang/String;I)V

    .line 1608
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Landroid/opengl/GLSurfaceView$GLThreadManager;

    move-result-object v2

    monitor-enter v2
    :try_end_46c
    .catchall {:try_start_417 .. :try_end_46c} :catchall_5b6

    .line 1609
    const/4 v0, 0x1

    :try_start_46d
    iput-boolean v0, v1, Landroid/opengl/GLSurfaceView$GLThread;->mSurfaceIsBad:Z

    .line 1610
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Landroid/opengl/GLSurfaceView$GLThreadManager;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 1611
    monitor-exit v2

    .line 1615
    :goto_477
    move/from16 v0, v21

    .end local v21    # "lostEglContext":Z
    .restart local v0    # "lostEglContext":Z
    :goto_479
    if-eqz v8, :cond_47f

    .line 1616
    const/4 v2, 0x1

    .line 1617
    .end local v9    # "doRenderNotification":Z
    .local v2, "doRenderNotification":Z
    const/4 v3, 0x0

    move v9, v2

    move v8, v3

    .line 1619
    .end local v2    # "doRenderNotification":Z
    .end local v4    # "swapError":I
    .restart local v9    # "doRenderNotification":Z
    :cond_47f
    move-object v2, v6

    move v4, v15

    move/from16 v5, v16

    move/from16 v3, v17

    move v6, v0

    const/4 v0, 0x0

    goto/16 :goto_1f

    .line 1611
    .end local v0    # "lostEglContext":Z
    .restart local v4    # "swapError":I
    .restart local v21    # "lostEglContext":Z
    :catchall_489
    move-exception v0

    monitor-exit v2
    :try_end_48b
    .catchall {:try_start_46d .. :try_end_48b} :catchall_489

    .end local p0    # "this":Landroid/opengl/GLSurfaceView$GLThread;
    :try_start_48b
    throw v0
    :try_end_48c
    .catchall {:try_start_48b .. :try_end_48c} :catchall_5b6

    .line 1507
    .end local v15    # "createEglSurface":Z
    .end local v16    # "createGlInterface":Z
    .end local v21    # "lostEglContext":Z
    .restart local v3    # "createEglContext":Z
    .local v4, "createEglSurface":Z
    .restart local v5    # "createGlInterface":Z
    .local v6, "lostEglContext":Z
    .local v17, "gl":Ljavax/microedition/khronos/opengles/GL10;
    .restart local p0    # "this":Landroid/opengl/GLSurfaceView$GLThread;
    :catchall_48c
    move-exception v0

    move/from16 v21, v6

    .end local v6    # "lostEglContext":Z
    .restart local v21    # "lostEglContext":Z
    goto/16 :goto_5b2

    .end local v3    # "createEglContext":Z
    .end local v21    # "lostEglContext":Z
    .restart local v6    # "lostEglContext":Z
    .restart local v20    # "createEglContext":Z
    :catchall_491
    move-exception v0

    move/from16 v3, v20

    goto/16 :goto_5b2

    .line 1458
    .end local v20    # "createEglContext":Z
    .restart local v3    # "createEglContext":Z
    .restart local v19    # "pausing":Z
    :cond_496
    move/from16 v20, v3

    move/from16 v21, v4

    .end local v3    # "createEglContext":Z
    .end local v4    # "createEglSurface":Z
    .restart local v20    # "createEglContext":Z
    .local v21, "createEglSurface":Z
    goto :goto_4bf

    .line 1507
    .end local v5    # "createGlInterface":Z
    .end local v19    # "pausing":Z
    .end local v20    # "createEglContext":Z
    .restart local v3    # "createEglContext":Z
    .restart local v23    # "createGlInterface":Z
    :catchall_49b
    move-exception v0

    move/from16 v20, v3

    move/from16 v4, v21

    move/from16 v5, v23

    .end local v3    # "createEglContext":Z
    .restart local v20    # "createEglContext":Z
    goto/16 :goto_5b2

    .line 1483
    .restart local v19    # "pausing":Z
    :cond_4a4
    if-eqz v14, :cond_4b9

    .line 1484
    :try_start_4a6
    const-string v0, "GLSurfaceView"

    const-string v2, "Warning, !readyToDraw() but waiting for draw finished! Early reporting draw finished."

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1486
    invoke-interface {v14}, Ljava/lang/Runnable;->run()V
    :try_end_4b0
    .catchall {:try_start_4a6 .. :try_end_4b0} :catchall_591

    .line 1487
    const/4 v0, 0x0

    move-object v14, v0

    move/from16 v3, v20

    move/from16 v4, v21

    move/from16 v5, v23

    .end local v14    # "finishDrawingRunnable":Ljava/lang/Runnable;
    .local v0, "finishDrawingRunnable":Ljava/lang/Runnable;
    goto :goto_4bf

    .line 1483
    .end local v0    # "finishDrawingRunnable":Ljava/lang/Runnable;
    .restart local v14    # "finishDrawingRunnable":Ljava/lang/Runnable;
    :cond_4b9
    move/from16 v3, v20

    move/from16 v4, v21

    move/from16 v5, v23

    .line 1491
    .end local v20    # "createEglContext":Z
    .end local v21    # "createEglSurface":Z
    .end local v23    # "createGlInterface":Z
    .restart local v3    # "createEglContext":Z
    .restart local v4    # "createEglSurface":Z
    .restart local v5    # "createGlInterface":Z
    :goto_4bf
    :try_start_4bf
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetLOG_THREADS()Z

    move-result v0

    if-eqz v0, :cond_571

    .line 1492
    const-string v0, "GLThread"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_4cc
    .catchall {:try_start_4bf .. :try_end_4cc} :catchall_58b

    move/from16 v16, v3

    .end local v3    # "createEglContext":Z
    .local v16, "createEglContext":Z
    :try_start_4ce
    const-string/jumbo v3, "waiting tid="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2
    :try_end_4d5
    .catchall {:try_start_4ce .. :try_end_4d5} :catchall_56b

    move/from16 v18, v4

    .end local v4    # "createEglSurface":Z
    .local v18, "createEglSurface":Z
    :try_start_4d7
    invoke-virtual/range {p0 .. p0}, Landroid/opengl/GLSurfaceView$GLThread;->getId()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " mHaveEglContext: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, v1, Landroid/opengl/GLSurfaceView$GLThread;->mHaveEglContext:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " mHaveEglSurface: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, v1, Landroid/opengl/GLSurfaceView$GLThread;->mHaveEglSurface:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " mFinishedCreatingEglSurface: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, v1, Landroid/opengl/GLSurfaceView$GLThread;->mFinishedCreatingEglSurface:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " mPaused: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, v1, Landroid/opengl/GLSurfaceView$GLThread;->mPaused:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " mHasSurface: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, v1, Landroid/opengl/GLSurfaceView$GLThread;->mHasSurface:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " mSurfaceIsBad: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, v1, Landroid/opengl/GLSurfaceView$GLThread;->mSurfaceIsBad:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " mWaitingForSurface: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, v1, Landroid/opengl/GLSurfaceView$GLThread;->mWaitingForSurface:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " mWidth: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v1, Landroid/opengl/GLSurfaceView$GLThread;->mWidth:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " mHeight: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v1, Landroid/opengl/GLSurfaceView$GLThread;->mHeight:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " mRequestRender: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, v1, Landroid/opengl/GLSurfaceView$GLThread;->mRequestRender:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " mRenderMode: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v1, Landroid/opengl/GLSurfaceView$GLThread;->mRenderMode:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_575

    .line 1507
    .end local v18    # "createEglSurface":Z
    .end local v19    # "pausing":Z
    .restart local v4    # "createEglSurface":Z
    :catchall_56b
    move-exception v0

    move/from16 v18, v4

    move/from16 v3, v16

    .end local v4    # "createEglSurface":Z
    .restart local v18    # "createEglSurface":Z
    goto :goto_5b2

    .line 1491
    .end local v16    # "createEglContext":Z
    .end local v18    # "createEglSurface":Z
    .restart local v3    # "createEglContext":Z
    .restart local v4    # "createEglSurface":Z
    .restart local v19    # "pausing":Z
    :cond_571
    move/from16 v16, v3

    move/from16 v18, v4

    .line 1505
    .end local v3    # "createEglContext":Z
    .end local v4    # "createEglSurface":Z
    .restart local v16    # "createEglContext":Z
    .restart local v18    # "createEglSurface":Z
    :goto_575
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Landroid/opengl/GLSurfaceView$GLThreadManager;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V
    :try_end_57c
    .catchall {:try_start_4d7 .. :try_end_57c} :catchall_585

    .line 1506
    .end local v19    # "pausing":Z
    move/from16 v3, v16

    move-object/from16 v2, v17

    move/from16 v4, v18

    const/4 v0, 0x0

    goto/16 :goto_24

    .line 1507
    :catchall_585
    move-exception v0

    move/from16 v3, v16

    move/from16 v4, v18

    goto :goto_5b2

    .end local v16    # "createEglContext":Z
    .end local v18    # "createEglSurface":Z
    .restart local v3    # "createEglContext":Z
    .restart local v4    # "createEglSurface":Z
    :catchall_58b
    move-exception v0

    move/from16 v16, v3

    move/from16 v18, v4

    .end local v3    # "createEglContext":Z
    .end local v4    # "createEglSurface":Z
    .restart local v16    # "createEglContext":Z
    .restart local v18    # "createEglSurface":Z
    goto :goto_5b2

    .end local v5    # "createGlInterface":Z
    .end local v16    # "createEglContext":Z
    .end local v18    # "createEglSurface":Z
    .restart local v20    # "createEglContext":Z
    .restart local v21    # "createEglSurface":Z
    .restart local v23    # "createGlInterface":Z
    :catchall_591
    move-exception v0

    move/from16 v3, v20

    move/from16 v4, v21

    move/from16 v5, v23

    goto :goto_5b2

    .end local v23    # "createGlInterface":Z
    .restart local v5    # "createGlInterface":Z
    :catchall_599
    move-exception v0

    move/from16 v23, v5

    move/from16 v3, v20

    move/from16 v4, v21

    .end local v5    # "createGlInterface":Z
    .restart local v23    # "createGlInterface":Z
    goto :goto_5b2

    .end local v20    # "createEglContext":Z
    .end local v21    # "createEglSurface":Z
    .end local v23    # "createGlInterface":Z
    .restart local v3    # "createEglContext":Z
    .restart local v4    # "createEglSurface":Z
    .restart local v5    # "createGlInterface":Z
    :catchall_5a1
    move-exception v0

    move/from16 v20, v3

    move/from16 v21, v4

    move/from16 v23, v5

    .end local v3    # "createEglContext":Z
    .end local v4    # "createEglSurface":Z
    .end local v5    # "createGlInterface":Z
    .restart local v20    # "createEglContext":Z
    .restart local v21    # "createEglSurface":Z
    .restart local v23    # "createGlInterface":Z
    goto :goto_5b2

    .end local v17    # "gl":Ljavax/microedition/khronos/opengles/GL10;
    .end local v20    # "createEglContext":Z
    .end local v21    # "createEglSurface":Z
    .end local v23    # "createGlInterface":Z
    .local v2, "gl":Ljavax/microedition/khronos/opengles/GL10;
    .restart local v3    # "createEglContext":Z
    .restart local v4    # "createEglSurface":Z
    .restart local v5    # "createGlInterface":Z
    :catchall_5a9
    move-exception v0

    move-object/from16 v17, v2

    move/from16 v20, v3

    move/from16 v21, v4

    move/from16 v23, v5

    .end local v2    # "gl":Ljavax/microedition/khronos/opengles/GL10;
    .restart local v17    # "gl":Ljavax/microedition/khronos/opengles/GL10;
    :goto_5b2
    :try_start_5b2
    monitor-exit v15
    :try_end_5b3
    .catchall {:try_start_5b2 .. :try_end_5b3} :catchall_5b4

    .end local p0    # "this":Landroid/opengl/GLSurfaceView$GLThread;
    :try_start_5b3
    throw v0
    :try_end_5b4
    .catchall {:try_start_5b3 .. :try_end_5b4} :catchall_5b6

    .restart local p0    # "this":Landroid/opengl/GLSurfaceView$GLThread;
    :catchall_5b4
    move-exception v0

    goto :goto_5b2

    .line 1625
    .end local v3    # "createEglContext":Z
    .end local v4    # "createEglSurface":Z
    .end local v5    # "createGlInterface":Z
    .end local v6    # "lostEglContext":Z
    .end local v7    # "sizeChanged":Z
    .end local v8    # "wantRenderNotification":Z
    .end local v9    # "doRenderNotification":Z
    .end local v10    # "askedToReleaseEglContext":Z
    .end local v11    # "w":I
    .end local v12    # "h":I
    .end local v13    # "event":Ljava/lang/Runnable;
    .end local v14    # "finishDrawingRunnable":Ljava/lang/Runnable;
    .end local v17    # "gl":Ljavax/microedition/khronos/opengles/GL10;
    :catchall_5b6
    move-exception v0

    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Landroid/opengl/GLSurfaceView$GLThreadManager;

    move-result-object v2

    monitor-enter v2

    .line 1626
    :try_start_5bc
    invoke-direct/range {p0 .. p0}, Landroid/opengl/GLSurfaceView$GLThread;->stopEglSurfaceLocked()V

    .line 1627
    invoke-direct/range {p0 .. p0}, Landroid/opengl/GLSurfaceView$GLThread;->stopEglContextLocked()V

    .line 1628
    monitor-exit v2
    :try_end_5c3
    .catchall {:try_start_5bc .. :try_end_5c3} :catchall_5c4

    .line 1629
    throw v0

    .line 1628
    :catchall_5c4
    move-exception v0

    :try_start_5c5
    monitor-exit v2
    :try_end_5c6
    .catchall {:try_start_5c5 .. :try_end_5c6} :catchall_5c4

    throw v0

    nop

    :sswitch_data_5c8
    .sparse-switch
        0x3000 -> :sswitch_45e
        0x300e -> :sswitch_433
    .end sparse-switch
.end method

.method static synthetic blacklist lambda$requestRenderAndNotify$0(Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .registers 2
    .param p0, "oldCallback"    # Ljava/lang/Runnable;
    .param p1, "finishDrawing"    # Ljava/lang/Runnable;

    .line 1680
    if-eqz p0, :cond_5

    .line 1681
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 1683
    :cond_5
    if-eqz p1, :cond_a

    .line 1684
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 1686
    :cond_a
    return-void
.end method

.method private greylist-max-o readyToDraw()Z
    .registers 3

    .line 1637
    iget-boolean v0, p0, Landroid/opengl/GLSurfaceView$GLThread;->mPaused:Z

    if-nez v0, :cond_1e

    iget-boolean v0, p0, Landroid/opengl/GLSurfaceView$GLThread;->mHasSurface:Z

    if-eqz v0, :cond_1e

    iget-boolean v0, p0, Landroid/opengl/GLSurfaceView$GLThread;->mSurfaceIsBad:Z

    if-nez v0, :cond_1e

    iget v0, p0, Landroid/opengl/GLSurfaceView$GLThread;->mWidth:I

    if-lez v0, :cond_1e

    iget v0, p0, Landroid/opengl/GLSurfaceView$GLThread;->mHeight:I

    if-lez v0, :cond_1e

    iget-boolean v0, p0, Landroid/opengl/GLSurfaceView$GLThread;->mRequestRender:Z

    const/4 v1, 0x1

    if-nez v0, :cond_1d

    iget v0, p0, Landroid/opengl/GLSurfaceView$GLThread;->mRenderMode:I

    if-ne v0, v1, :cond_1e

    :cond_1d
    goto :goto_1f

    :cond_1e
    const/4 v1, 0x0

    :goto_1f
    return v1
.end method

.method private greylist-max-o stopEglContextLocked()V
    .registers 2

    .line 1304
    iget-boolean v0, p0, Landroid/opengl/GLSurfaceView$GLThread;->mHaveEglContext:Z

    if-eqz v0, :cond_13

    .line 1305
    iget-object v0, p0, Landroid/opengl/GLSurfaceView$GLThread;->mEglHelper:Landroid/opengl/GLSurfaceView$EglHelper;

    invoke-virtual {v0}, Landroid/opengl/GLSurfaceView$EglHelper;->finish()V

    .line 1306
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/opengl/GLSurfaceView$GLThread;->mHaveEglContext:Z

    .line 1307
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Landroid/opengl/GLSurfaceView$GLThreadManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/opengl/GLSurfaceView$GLThreadManager;->releaseEglContextLocked(Landroid/opengl/GLSurfaceView$GLThread;)V

    .line 1309
    :cond_13
    return-void
.end method

.method private greylist-max-o stopEglSurfaceLocked()V
    .registers 2

    .line 1293
    iget-boolean v0, p0, Landroid/opengl/GLSurfaceView$GLThread;->mHaveEglSurface:Z

    if-eqz v0, :cond_c

    .line 1294
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/opengl/GLSurfaceView$GLThread;->mHaveEglSurface:Z

    .line 1295
    iget-object v0, p0, Landroid/opengl/GLSurfaceView$GLThread;->mEglHelper:Landroid/opengl/GLSurfaceView$EglHelper;

    invoke-virtual {v0}, Landroid/opengl/GLSurfaceView$EglHelper;->destroySurface()V

    .line 1297
    :cond_c
    return-void
.end method


# virtual methods
.method public greylist-max-o ableToDraw()Z
    .registers 2

    .line 1633
    iget-boolean v0, p0, Landroid/opengl/GLSurfaceView$GLThread;->mHaveEglContext:Z

    if-eqz v0, :cond_10

    iget-boolean v0, p0, Landroid/opengl/GLSurfaceView$GLThread;->mHaveEglSurface:Z

    if-eqz v0, :cond_10

    invoke-direct {p0}, Landroid/opengl/GLSurfaceView$GLThread;->readyToDraw()Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0
.end method

.method public greylist-max-o getRenderMode()I
    .registers 3

    .line 1653
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Landroid/opengl/GLSurfaceView$GLThreadManager;

    move-result-object v0

    monitor-enter v0

    .line 1654
    :try_start_5
    iget v1, p0, Landroid/opengl/GLSurfaceView$GLThread;->mRenderMode:I

    monitor-exit v0

    return v1

    .line 1655
    :catchall_9
    move-exception v1

    monitor-exit v0
    :try_end_b
    .catchall {:try_start_5 .. :try_end_b} :catchall_9

    throw v1
.end method

.method public greylist-max-o onPause()V
    .registers 6

    .line 1730
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Landroid/opengl/GLSurfaceView$GLThreadManager;

    move-result-object v0

    monitor-enter v0

    .line 1731
    :try_start_5
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetLOG_PAUSE_RESUME()Z

    move-result v1

    if-eqz v1, :cond_28

    .line 1732
    const-string v1, "GLThread"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "onPause tid="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0}, Landroid/opengl/GLSurfaceView$GLThread;->getId()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1734
    :cond_28
    const/4 v1, 0x1

    iput-boolean v1, p0, Landroid/opengl/GLSurfaceView$GLThread;->mRequestPaused:Z

    .line 1735
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Landroid/opengl/GLSurfaceView$GLThreadManager;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 1736
    :goto_32
    iget-boolean v1, p0, Landroid/opengl/GLSurfaceView$GLThread;->mExited:Z

    if-nez v1, :cond_59

    iget-boolean v1, p0, Landroid/opengl/GLSurfaceView$GLThread;->mPaused:Z

    if-nez v1, :cond_59

    .line 1737
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetLOG_PAUSE_RESUME()Z

    move-result v1

    if-eqz v1, :cond_48

    .line 1738
    const-string v1, "Main thread"

    const-string/jumbo v2, "onPause waiting for mPaused."

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_48
    .catchall {:try_start_5 .. :try_end_48} :catchall_5b

    .line 1741
    :cond_48
    :try_start_48
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Landroid/opengl/GLSurfaceView$GLThreadManager;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_4f
    .catch Ljava/lang/InterruptedException; {:try_start_48 .. :try_end_4f} :catch_50
    .catchall {:try_start_48 .. :try_end_4f} :catchall_5b

    .line 1744
    :goto_4f
    goto :goto_32

    .line 1742
    :catch_50
    move-exception v1

    .line 1743
    .local v1, "ex":Ljava/lang/InterruptedException;
    :try_start_51
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->interrupt()V

    .end local v1    # "ex":Ljava/lang/InterruptedException;
    goto :goto_4f

    .line 1746
    :cond_59
    monitor-exit v0

    .line 1747
    return-void

    .line 1746
    :catchall_5b
    move-exception v1

    monitor-exit v0
    :try_end_5d
    .catchall {:try_start_51 .. :try_end_5d} :catchall_5b

    throw v1
.end method

.method public greylist-max-o onResume()V
    .registers 6

    .line 1750
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Landroid/opengl/GLSurfaceView$GLThreadManager;

    move-result-object v0

    monitor-enter v0

    .line 1751
    :try_start_5
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetLOG_PAUSE_RESUME()Z

    move-result v1

    if-eqz v1, :cond_28

    .line 1752
    const-string v1, "GLThread"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "onResume tid="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0}, Landroid/opengl/GLSurfaceView$GLThread;->getId()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1754
    :cond_28
    const/4 v1, 0x0

    iput-boolean v1, p0, Landroid/opengl/GLSurfaceView$GLThread;->mRequestPaused:Z

    .line 1755
    const/4 v2, 0x1

    iput-boolean v2, p0, Landroid/opengl/GLSurfaceView$GLThread;->mRequestRender:Z

    .line 1756
    iput-boolean v1, p0, Landroid/opengl/GLSurfaceView$GLThread;->mRenderComplete:Z

    .line 1757
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Landroid/opengl/GLSurfaceView$GLThreadManager;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 1758
    :goto_37
    iget-boolean v1, p0, Landroid/opengl/GLSurfaceView$GLThread;->mExited:Z

    if-nez v1, :cond_62

    iget-boolean v1, p0, Landroid/opengl/GLSurfaceView$GLThread;->mPaused:Z

    if-eqz v1, :cond_62

    iget-boolean v1, p0, Landroid/opengl/GLSurfaceView$GLThread;->mRenderComplete:Z

    if-nez v1, :cond_62

    .line 1759
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetLOG_PAUSE_RESUME()Z

    move-result v1

    if-eqz v1, :cond_51

    .line 1760
    const-string v1, "Main thread"

    const-string/jumbo v2, "onResume waiting for !mPaused."

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_51
    .catchall {:try_start_5 .. :try_end_51} :catchall_64

    .line 1763
    :cond_51
    :try_start_51
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Landroid/opengl/GLSurfaceView$GLThreadManager;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_58
    .catch Ljava/lang/InterruptedException; {:try_start_51 .. :try_end_58} :catch_59
    .catchall {:try_start_51 .. :try_end_58} :catchall_64

    .line 1766
    :goto_58
    goto :goto_37

    .line 1764
    :catch_59
    move-exception v1

    .line 1765
    .local v1, "ex":Ljava/lang/InterruptedException;
    :try_start_5a
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->interrupt()V

    .end local v1    # "ex":Ljava/lang/InterruptedException;
    goto :goto_58

    .line 1768
    :cond_62
    monitor-exit v0

    .line 1769
    return-void

    .line 1768
    :catchall_64
    move-exception v1

    monitor-exit v0
    :try_end_66
    .catchall {:try_start_5a .. :try_end_66} :catchall_64

    throw v1
.end method

.method public greylist-max-o onWindowResize(II)V
    .registers 8
    .param p1, "w"    # I
    .param p2, "h"    # I

    .line 1772
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Landroid/opengl/GLSurfaceView$GLThreadManager;

    move-result-object v0

    monitor-enter v0

    .line 1773
    :try_start_5
    iput p1, p0, Landroid/opengl/GLSurfaceView$GLThread;->mWidth:I

    .line 1774
    iput p2, p0, Landroid/opengl/GLSurfaceView$GLThread;->mHeight:I

    .line 1775
    const/4 v1, 0x1

    iput-boolean v1, p0, Landroid/opengl/GLSurfaceView$GLThread;->mSizeChanged:Z

    .line 1776
    iput-boolean v1, p0, Landroid/opengl/GLSurfaceView$GLThread;->mRequestRender:Z

    .line 1777
    const/4 v1, 0x0

    iput-boolean v1, p0, Landroid/opengl/GLSurfaceView$GLThread;->mRenderComplete:Z

    .line 1784
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    if-ne v1, p0, :cond_19

    .line 1785
    monitor-exit v0

    return-void

    .line 1788
    :cond_19
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Landroid/opengl/GLSurfaceView$GLThreadManager;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 1791
    :goto_20
    iget-boolean v1, p0, Landroid/opengl/GLSurfaceView$GLThread;->mExited:Z

    if-nez v1, :cond_66

    iget-boolean v1, p0, Landroid/opengl/GLSurfaceView$GLThread;->mPaused:Z

    if-nez v1, :cond_66

    iget-boolean v1, p0, Landroid/opengl/GLSurfaceView$GLThread;->mRenderComplete:Z

    if-nez v1, :cond_66

    .line 1792
    invoke-virtual {p0}, Landroid/opengl/GLSurfaceView$GLThread;->ableToDraw()Z

    move-result v1

    if-eqz v1, :cond_66

    .line 1793
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetLOG_SURFACE()Z

    move-result v1

    if-eqz v1, :cond_55

    .line 1794
    const-string v1, "Main thread"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "onWindowResize waiting for render complete from tid="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0}, Landroid/opengl/GLSurfaceView$GLThread;->getId()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_55
    .catchall {:try_start_5 .. :try_end_55} :catchall_68

    .line 1797
    :cond_55
    :try_start_55
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Landroid/opengl/GLSurfaceView$GLThreadManager;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_5c
    .catch Ljava/lang/InterruptedException; {:try_start_55 .. :try_end_5c} :catch_5d
    .catchall {:try_start_55 .. :try_end_5c} :catchall_68

    .line 1800
    :goto_5c
    goto :goto_20

    .line 1798
    :catch_5d
    move-exception v1

    .line 1799
    .local v1, "ex":Ljava/lang/InterruptedException;
    :try_start_5e
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->interrupt()V

    .end local v1    # "ex":Ljava/lang/InterruptedException;
    goto :goto_5c

    .line 1802
    :cond_66
    monitor-exit v0

    .line 1803
    return-void

    .line 1802
    :catchall_68
    move-exception v1

    monitor-exit v0
    :try_end_6a
    .catchall {:try_start_5e .. :try_end_6a} :catchall_68

    throw v1
.end method

.method public greylist-max-o queueEvent(Ljava/lang/Runnable;)V
    .registers 4
    .param p1, "r"    # Ljava/lang/Runnable;

    .line 1831
    if-eqz p1, :cond_18

    .line 1834
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Landroid/opengl/GLSurfaceView$GLThreadManager;

    move-result-object v0

    monitor-enter v0

    .line 1835
    :try_start_7
    iget-object v1, p0, Landroid/opengl/GLSurfaceView$GLThread;->mEventQueue:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1836
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Landroid/opengl/GLSurfaceView$GLThreadManager;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 1837
    monitor-exit v0

    .line 1838
    return-void

    .line 1837
    :catchall_15
    move-exception v1

    monitor-exit v0
    :try_end_17
    .catchall {:try_start_7 .. :try_end_17} :catchall_15

    throw v1

    .line 1832
    :cond_18
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo v1, "r must not be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public greylist-max-o requestExitAndWait()V
    .registers 4

    .line 1808
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Landroid/opengl/GLSurfaceView$GLThreadManager;

    move-result-object v0

    monitor-enter v0

    .line 1809
    const/4 v1, 0x1

    :try_start_6
    iput-boolean v1, p0, Landroid/opengl/GLSurfaceView$GLThread;->mShouldExit:Z

    .line 1810
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Landroid/opengl/GLSurfaceView$GLThreadManager;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 1811
    :goto_f
    iget-boolean v1, p0, Landroid/opengl/GLSurfaceView$GLThread;->mExited:Z
    :try_end_11
    .catchall {:try_start_6 .. :try_end_11} :catchall_26

    if-nez v1, :cond_24

    .line 1813
    :try_start_13
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Landroid/opengl/GLSurfaceView$GLThreadManager;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_1a
    .catch Ljava/lang/InterruptedException; {:try_start_13 .. :try_end_1a} :catch_1b
    .catchall {:try_start_13 .. :try_end_1a} :catchall_26

    .line 1816
    :goto_1a
    goto :goto_f

    .line 1814
    :catch_1b
    move-exception v1

    .line 1815
    .local v1, "ex":Ljava/lang/InterruptedException;
    :try_start_1c
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->interrupt()V

    .end local v1    # "ex":Ljava/lang/InterruptedException;
    goto :goto_1a

    .line 1818
    :cond_24
    monitor-exit v0

    .line 1819
    return-void

    .line 1818
    :catchall_26
    move-exception v1

    monitor-exit v0
    :try_end_28
    .catchall {:try_start_1c .. :try_end_28} :catchall_26

    throw v1
.end method

.method public greylist-max-o requestReleaseEglContextLocked()V
    .registers 2

    .line 1822
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/opengl/GLSurfaceView$GLThread;->mShouldReleaseEglContext:Z

    .line 1823
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Landroid/opengl/GLSurfaceView$GLThreadManager;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 1824
    return-void
.end method

.method public greylist-max-o requestRender()V
    .registers 3

    .line 1659
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Landroid/opengl/GLSurfaceView$GLThreadManager;

    move-result-object v0

    monitor-enter v0

    .line 1660
    const/4 v1, 0x1

    :try_start_6
    iput-boolean v1, p0, Landroid/opengl/GLSurfaceView$GLThread;->mRequestRender:Z

    .line 1661
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Landroid/opengl/GLSurfaceView$GLThreadManager;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 1662
    monitor-exit v0

    .line 1663
    return-void

    .line 1662
    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_6 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public greylist-max-o requestRenderAndNotify(Ljava/lang/Runnable;)V
    .registers 5
    .param p1, "finishDrawing"    # Ljava/lang/Runnable;

    .line 1666
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Landroid/opengl/GLSurfaceView$GLThreadManager;

    move-result-object v0

    monitor-enter v0

    .line 1671
    :try_start_5
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    if-ne v1, p0, :cond_d

    .line 1672
    monitor-exit v0

    return-void

    .line 1675
    :cond_d
    const/4 v1, 0x1

    iput-boolean v1, p0, Landroid/opengl/GLSurfaceView$GLThread;->mWantRenderNotification:Z

    .line 1676
    iput-boolean v1, p0, Landroid/opengl/GLSurfaceView$GLThread;->mRequestRender:Z

    .line 1677
    const/4 v1, 0x0

    iput-boolean v1, p0, Landroid/opengl/GLSurfaceView$GLThread;->mRenderComplete:Z

    .line 1678
    iget-object v1, p0, Landroid/opengl/GLSurfaceView$GLThread;->mFinishDrawingRunnable:Ljava/lang/Runnable;

    .line 1679
    .local v1, "oldCallback":Ljava/lang/Runnable;
    new-instance v2, Landroid/opengl/GLSurfaceView$GLThread$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1, p1}, Landroid/opengl/GLSurfaceView$GLThread$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    iput-object v2, p0, Landroid/opengl/GLSurfaceView$GLThread;->mFinishDrawingRunnable:Ljava/lang/Runnable;

    .line 1688
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Landroid/opengl/GLSurfaceView$GLThreadManager;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->notifyAll()V

    .line 1689
    .end local v1    # "oldCallback":Ljava/lang/Runnable;
    monitor-exit v0

    .line 1690
    return-void

    .line 1689
    :catchall_27
    move-exception v1

    monitor-exit v0
    :try_end_29
    .catchall {:try_start_5 .. :try_end_29} :catchall_27

    throw v1
.end method

.method public whitelist test-api run()V
    .registers 4

    .line 1274
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "GLThread "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Landroid/opengl/GLSurfaceView$GLThread;->getId()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/opengl/GLSurfaceView$GLThread;->setName(Ljava/lang/String;)V

    .line 1275
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetLOG_THREADS()Z

    move-result v0

    if-eqz v0, :cond_3d

    .line 1276
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "starting tid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Landroid/opengl/GLSurfaceView$GLThread;->getId()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GLThread"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1280
    :cond_3d
    :try_start_3d
    invoke-direct {p0}, Landroid/opengl/GLSurfaceView$GLThread;->guardedRun()V
    :try_end_40
    .catch Ljava/lang/InterruptedException; {:try_start_3d .. :try_end_40} :catch_51
    .catchall {:try_start_3d .. :try_end_40} :catchall_48

    .line 1284
    :goto_40
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Landroid/opengl/GLSurfaceView$GLThreadManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/opengl/GLSurfaceView$GLThreadManager;->threadExiting(Landroid/opengl/GLSurfaceView$GLThread;)V

    .line 1285
    goto :goto_53

    .line 1284
    :catchall_48
    move-exception v0

    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Landroid/opengl/GLSurfaceView$GLThreadManager;

    move-result-object v1

    invoke-virtual {v1, p0}, Landroid/opengl/GLSurfaceView$GLThreadManager;->threadExiting(Landroid/opengl/GLSurfaceView$GLThread;)V

    .line 1285
    throw v0

    .line 1281
    :catch_51
    move-exception v0

    goto :goto_40

    .line 1286
    :goto_53
    return-void
.end method

.method public greylist-max-o setRenderMode(I)V
    .registers 4
    .param p1, "renderMode"    # I

    .line 1643
    if-ltz p1, :cond_18

    const/4 v0, 0x1

    if-gt p1, v0, :cond_18

    .line 1646
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Landroid/opengl/GLSurfaceView$GLThreadManager;

    move-result-object v0

    monitor-enter v0

    .line 1647
    :try_start_a
    iput p1, p0, Landroid/opengl/GLSurfaceView$GLThread;->mRenderMode:I

    .line 1648
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Landroid/opengl/GLSurfaceView$GLThreadManager;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 1649
    monitor-exit v0

    .line 1650
    return-void

    .line 1649
    :catchall_15
    move-exception v1

    monitor-exit v0
    :try_end_17
    .catchall {:try_start_a .. :try_end_17} :catchall_15

    throw v1

    .line 1644
    :cond_18
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo v1, "renderMode"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public greylist-max-o surfaceCreated()V
    .registers 6

    .line 1693
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Landroid/opengl/GLSurfaceView$GLThreadManager;

    move-result-object v0

    monitor-enter v0

    .line 1694
    :try_start_5
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetLOG_THREADS()Z

    move-result v1

    if-eqz v1, :cond_28

    .line 1695
    const-string v1, "GLThread"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "surfaceCreated tid="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0}, Landroid/opengl/GLSurfaceView$GLThread;->getId()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1697
    :cond_28
    const/4 v1, 0x1

    iput-boolean v1, p0, Landroid/opengl/GLSurfaceView$GLThread;->mHasSurface:Z

    .line 1698
    const/4 v1, 0x0

    iput-boolean v1, p0, Landroid/opengl/GLSurfaceView$GLThread;->mFinishedCreatingEglSurface:Z

    .line 1699
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Landroid/opengl/GLSurfaceView$GLThreadManager;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 1700
    :goto_35
    iget-boolean v1, p0, Landroid/opengl/GLSurfaceView$GLThread;->mWaitingForSurface:Z

    if-eqz v1, :cond_52

    iget-boolean v1, p0, Landroid/opengl/GLSurfaceView$GLThread;->mFinishedCreatingEglSurface:Z

    if-nez v1, :cond_52

    iget-boolean v1, p0, Landroid/opengl/GLSurfaceView$GLThread;->mExited:Z
    :try_end_3f
    .catchall {:try_start_5 .. :try_end_3f} :catchall_54

    if-nez v1, :cond_52

    .line 1704
    :try_start_41
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Landroid/opengl/GLSurfaceView$GLThreadManager;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_48
    .catch Ljava/lang/InterruptedException; {:try_start_41 .. :try_end_48} :catch_49
    .catchall {:try_start_41 .. :try_end_48} :catchall_54

    .line 1707
    :goto_48
    goto :goto_35

    .line 1705
    :catch_49
    move-exception v1

    .line 1706
    .local v1, "e":Ljava/lang/InterruptedException;
    :try_start_4a
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->interrupt()V

    .end local v1    # "e":Ljava/lang/InterruptedException;
    goto :goto_48

    .line 1709
    :cond_52
    monitor-exit v0

    .line 1710
    return-void

    .line 1709
    :catchall_54
    move-exception v1

    monitor-exit v0
    :try_end_56
    .catchall {:try_start_4a .. :try_end_56} :catchall_54

    throw v1
.end method

.method public greylist-max-o surfaceDestroyed()V
    .registers 6

    .line 1713
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Landroid/opengl/GLSurfaceView$GLThreadManager;

    move-result-object v0

    monitor-enter v0

    .line 1714
    :try_start_5
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetLOG_THREADS()Z

    move-result v1

    if-eqz v1, :cond_28

    .line 1715
    const-string v1, "GLThread"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "surfaceDestroyed tid="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0}, Landroid/opengl/GLSurfaceView$GLThread;->getId()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1717
    :cond_28
    const/4 v1, 0x0

    iput-boolean v1, p0, Landroid/opengl/GLSurfaceView$GLThread;->mHasSurface:Z

    .line 1718
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Landroid/opengl/GLSurfaceView$GLThreadManager;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 1719
    :goto_32
    iget-boolean v1, p0, Landroid/opengl/GLSurfaceView$GLThread;->mWaitingForSurface:Z

    if-nez v1, :cond_4b

    iget-boolean v1, p0, Landroid/opengl/GLSurfaceView$GLThread;->mExited:Z
    :try_end_38
    .catchall {:try_start_5 .. :try_end_38} :catchall_4d

    if-nez v1, :cond_4b

    .line 1721
    :try_start_3a
    invoke-static {}, Landroid/opengl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Landroid/opengl/GLSurfaceView$GLThreadManager;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_41
    .catch Ljava/lang/InterruptedException; {:try_start_3a .. :try_end_41} :catch_42
    .catchall {:try_start_3a .. :try_end_41} :catchall_4d

    .line 1724
    :goto_41
    goto :goto_32

    .line 1722
    :catch_42
    move-exception v1

    .line 1723
    .local v1, "e":Ljava/lang/InterruptedException;
    :try_start_43
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->interrupt()V

    .end local v1    # "e":Ljava/lang/InterruptedException;
    goto :goto_41

    .line 1726
    :cond_4b
    monitor-exit v0

    .line 1727
    return-void

    .line 1726
    :catchall_4d
    move-exception v1

    monitor-exit v0
    :try_end_4f
    .catchall {:try_start_43 .. :try_end_4f} :catchall_4d

    throw v1
.end method
