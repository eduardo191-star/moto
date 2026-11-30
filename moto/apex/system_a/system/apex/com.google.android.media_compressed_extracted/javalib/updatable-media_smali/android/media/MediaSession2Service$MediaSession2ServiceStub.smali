.class final Landroid/media/MediaSession2Service$MediaSession2ServiceStub;
.super Landroid/media/IMediaSession2Service$Stub;
.source "MediaSession2Service.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/media/MediaSession2Service;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "MediaSession2ServiceStub"
.end annotation


# instance fields
.field final blacklist mHandler:Landroid/os/Handler;

.field final blacklist mService:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/media/MediaSession2Service;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic blacklist $r8$lambda$bNbLbED8AgSvfGQVi08tRnLg0AI(Landroid/media/MediaSession2Service$MediaSession2ServiceStub;Landroid/os/Bundle;IILandroid/media/Controller2Link;I)V
    .registers 6

    .line 0
    invoke-direct/range {p0 .. p5}, Landroid/media/MediaSession2Service$MediaSession2ServiceStub;->lambda$connect$0(Landroid/os/Bundle;IILandroid/media/Controller2Link;I)V

    return-void
.end method

.method constructor blacklist <init>(Landroid/media/MediaSession2Service;)V
    .registers 3

    .line 357
    invoke-direct {p0}, Landroid/media/IMediaSession2Service$Stub;-><init>()V

    .line 358
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Landroid/media/MediaSession2Service$MediaSession2ServiceStub;->mService:Ljava/lang/ref/WeakReference;

    .line 359
    new-instance v0, Landroid/os/Handler;

    invoke-virtual {p1}, Landroid/app/Service;->getMainLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {v0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Landroid/media/MediaSession2Service$MediaSession2ServiceStub;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method private synthetic blacklist lambda$connect$0(Landroid/os/Bundle;IILandroid/media/Controller2Link;I)V
    .registers 18

    move-object/from16 v1, p4

    .line 382
    const-string v6, "Notifying the controller of its disconnection"

    const-string v7, "MediaSession2Service"

    const-string v0, "Rejecting incoming connection request from the controller="

    const-string v2, "Handling incoming connection request from the controller="

    const/4 v8, 0x0

    const/4 v3, 0x1

    .line 384
    :try_start_c
    iget-object p0, p0, Landroid/media/MediaSession2Service$MediaSession2ServiceStub;->mService:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/MediaSession2Service;
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_14} :catch_d8
    .catchall {:try_start_c .. :try_end_14} :catchall_d4

    if-nez p0, :cond_37

    .line 386
    :try_start_16
    invoke-static {}, Landroid/media/MediaSession2Service;->-$$Nest$sfgetDEBUG()Z

    move-result p0

    if-eqz p0, :cond_2a

    .line 387
    const-string p0, "Service isn\'t available"

    invoke-static {v7, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_21} :catch_26
    .catchall {:try_start_16 .. :try_end_21} :catchall_22

    goto :goto_2a

    :catchall_22
    move-exception v0

    :goto_23
    move-object p0, v0

    goto/16 :goto_f0

    :catch_26
    move-exception v0

    :goto_27
    move-object p0, v0

    goto/16 :goto_dc

    .line 442
    :cond_2a
    :goto_2a
    invoke-static {}, Landroid/media/MediaSession2Service;->-$$Nest$sfgetDEBUG()Z

    move-result p0

    if-eqz p0, :cond_33

    .line 443
    invoke-static {v7, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 446
    :cond_33
    :try_start_33
    invoke-virtual {v1, v8}, Landroid/media/Controller2Link;->notifyDisconnected(I)V
    :try_end_36
    .catch Ljava/lang/RuntimeException; {:try_start_33 .. :try_end_36} :catch_be

    return-void

    .line 392
    :cond_37
    :try_start_37
    const-string v4, "android.media.key.PACKAGE_NAME"

    invoke-virtual {p1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 395
    new-instance v5, Landroid/media/session/MediaSessionManager$RemoteUserInfo;
    :try_end_3f
    .catch Ljava/lang/Exception; {:try_start_37 .. :try_end_3f} :catch_d8
    .catchall {:try_start_37 .. :try_end_3f} :catchall_d4

    if-nez p2, :cond_49

    .line 397
    :try_start_41
    const-string v9, "android.media.key.PID"

    invoke-virtual {p1, v9}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v9
    :try_end_47
    .catch Ljava/lang/Exception; {:try_start_41 .. :try_end_47} :catch_26
    .catchall {:try_start_41 .. :try_end_47} :catchall_22

    :goto_47
    move v10, v3

    goto :goto_4b

    :cond_49
    move v9, p2

    goto :goto_47

    :goto_4b
    :try_start_4b
    invoke-direct {v5, v4, v9, p3}, Landroid/media/session/MediaSessionManager$RemoteUserInfo;-><init>(Ljava/lang/String;II)V

    .line 400
    const-string v4, "android.media.key.CONNECTION_HINTS"

    invoke-virtual {p1, v4}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v4

    if-nez v4, :cond_68

    .line 402
    const-string v4, "connectionHints shouldn\'t be null."

    invoke-static {v7, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 403
    sget-object v4, Landroid/os/Bundle;->EMPTY:Landroid/os/Bundle;

    goto :goto_75

    :catchall_5e
    move-exception v0

    move-object p0, v0

    move v3, v10

    goto/16 :goto_f0

    :catch_63
    move-exception v0

    move-object p0, v0

    move v3, v10

    goto/16 :goto_dc

    .line 404
    :cond_68
    invoke-static {v4}, Landroid/media/MediaSession2;->hasCustomParcelable(Landroid/os/Bundle;)Z

    move-result v9

    if-eqz v9, :cond_75

    .line 405
    const-string v4, "connectionHints contain custom parcelable. Ignoring."

    invoke-static {v7, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 406
    sget-object v4, Landroid/os/Bundle;->EMPTY:Landroid/os/Bundle;

    .line 409
    :cond_75
    :goto_75
    new-instance v9, Landroid/media/MediaSession2$ControllerInfo;

    .line 411
    invoke-virtual {p0}, Landroid/media/MediaSession2Service;->getMediaSessionManager()Landroid/media/session/MediaSessionManager;

    move-result-object v11

    .line 412
    invoke-virtual {v11, v5}, Landroid/media/session/MediaSessionManager;->isTrustedForMediaControl(Landroid/media/session/MediaSessionManager$RemoteUserInfo;)Z

    move-result v11

    invoke-direct {v9, v5, v11, v1, v4}, Landroid/media/MediaSession2$ControllerInfo;-><init>(Landroid/media/session/MediaSessionManager$RemoteUserInfo;ZLandroid/media/Controller2Link;Landroid/os/Bundle;)V

    .line 416
    invoke-static {}, Landroid/media/MediaSession2Service;->-$$Nest$sfgetDEBUG()Z

    move-result v4

    if-eqz v4, :cond_97

    .line 417
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v7, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 422
    :cond_97
    invoke-virtual {p0, v9}, Landroid/media/MediaSession2Service;->onGetSession(Landroid/media/MediaSession2$ControllerInfo;)Landroid/media/MediaSession2;

    move-result-object v2

    if-nez v2, :cond_bf

    .line 425
    invoke-static {}, Landroid/media/MediaSession2Service;->-$$Nest$sfgetDEBUG()Z

    move-result p0

    if-eqz p0, :cond_b2

    .line 426
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v7, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_b2
    .catch Ljava/lang/Exception; {:try_start_4b .. :try_end_b2} :catch_63
    .catchall {:try_start_4b .. :try_end_b2} :catchall_5e

    .line 442
    :cond_b2
    invoke-static {}, Landroid/media/MediaSession2Service;->-$$Nest$sfgetDEBUG()Z

    move-result p0

    if-eqz p0, :cond_bb

    .line 443
    invoke-static {v7, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 446
    :cond_bb
    :try_start_bb
    invoke-virtual {v1, v8}, Landroid/media/Controller2Link;->notifyDisconnected(I)V
    :try_end_be
    .catch Ljava/lang/RuntimeException; {:try_start_bb .. :try_end_be} :catch_be

    :catch_be
    return-void

    .line 433
    :cond_bf
    :try_start_bf
    invoke-virtual {p0, v2}, Landroid/media/MediaSession2Service;->addSession(Landroid/media/MediaSession2;)V
    :try_end_c2
    .catch Ljava/lang/Exception; {:try_start_bf .. :try_end_c2} :catch_63
    .catchall {:try_start_bf .. :try_end_c2} :catchall_5e

    move-object v5, p1

    move v3, p3

    move/from16 v4, p5

    move-object v0, v2

    move v2, p2

    .line 435
    :try_start_c8
    invoke-virtual/range {v0 .. v5}, Landroid/media/MediaSession2;->onConnect(Landroid/media/Controller2Link;IIILandroid/os/Bundle;)V
    :try_end_cb
    .catch Ljava/lang/Exception; {:try_start_c8 .. :try_end_cb} :catch_d0
    .catchall {:try_start_c8 .. :try_end_cb} :catchall_cc

    return-void

    :catchall_cc
    move-exception v0

    move-object p0, v0

    move v3, v8

    goto :goto_f0

    :catch_d0
    move-exception v0

    move-object p0, v0

    move v3, v8

    goto :goto_dc

    :catchall_d4
    move-exception v0

    move v10, v3

    goto/16 :goto_23

    :catch_d8
    move-exception v0

    move v10, v3

    goto/16 :goto_27

    .line 438
    :goto_dc
    :try_start_dc
    const-string p1, "Failed to add a session to session service"

    invoke-static {v7, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_e1
    .catchall {:try_start_dc .. :try_end_e1} :catchall_22

    if-eqz v3, :cond_ef

    .line 442
    invoke-static {}, Landroid/media/MediaSession2Service;->-$$Nest$sfgetDEBUG()Z

    move-result p0

    if-eqz p0, :cond_ec

    .line 443
    invoke-static {v7, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 446
    :cond_ec
    :try_start_ec
    invoke-virtual {v1, v8}, Landroid/media/Controller2Link;->notifyDisconnected(I)V
    :try_end_ef
    .catch Ljava/lang/RuntimeException; {:try_start_ec .. :try_end_ef} :catch_ef

    :catch_ef
    :cond_ef
    return-void

    :goto_f0
    if-eqz v3, :cond_fe

    .line 442
    invoke-static {}, Landroid/media/MediaSession2Service;->-$$Nest$sfgetDEBUG()Z

    move-result p1

    if-eqz p1, :cond_fb

    .line 443
    invoke-static {v7, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 446
    :cond_fb
    :try_start_fb
    invoke-virtual {v1, v8}, Landroid/media/Controller2Link;->notifyDisconnected(I)V
    :try_end_fe
    .catch Ljava/lang/RuntimeException; {:try_start_fb .. :try_end_fe} :catch_fe

    .line 452
    :catch_fe
    :cond_fe
    throw p0
.end method


# virtual methods
.method public whitelist test-api close()V
    .registers 3

    .line 461
    iget-object v0, p0, Landroid/media/MediaSession2Service$MediaSession2ServiceStub;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 462
    iget-object p0, p0, Landroid/media/MediaSession2Service$MediaSession2ServiceStub;->mService:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->clear()V

    return-void
.end method

.method public blacklist connect(Landroid/media/Controller2Link;ILandroid/os/Bundle;)V
    .registers 15

    .line 364
    iget-object v0, p0, Landroid/media/MediaSession2Service$MediaSession2ServiceStub;->mService:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "MediaSession2Service"

    if-nez v0, :cond_16

    .line 365
    invoke-static {}, Landroid/media/MediaSession2Service;->-$$Nest$sfgetDEBUG()Z

    move-result p0

    if-eqz p0, :cond_60

    .line 366
    const-string p0, "Service is already destroyed"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_16
    if-eqz p1, :cond_1a

    if-nez p3, :cond_1d

    :cond_1a
    move-object v7, p1

    move-object v4, p3

    goto :goto_41

    .line 377
    :cond_1d
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v5

    .line 378
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v6

    .line 379
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v9

    .line 381
    :try_start_29
    iget-object v0, p0, Landroid/media/MediaSession2Service$MediaSession2ServiceStub;->mHandler:Landroid/os/Handler;

    new-instance v2, Landroid/media/MediaSession2Service$MediaSession2ServiceStub$$ExternalSyntheticLambda0;

    move-object v3, p0

    move-object v7, p1

    move v8, p2

    move-object v4, p3

    invoke-direct/range {v2 .. v8}, Landroid/media/MediaSession2Service$MediaSession2ServiceStub$$ExternalSyntheticLambda0;-><init>(Landroid/media/MediaSession2Service$MediaSession2ServiceStub;Landroid/os/Bundle;IILandroid/media/Controller2Link;I)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_37
    .catchall {:try_start_29 .. :try_end_37} :catchall_3b

    .line 455
    invoke-static {v9, v10}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_3b
    move-exception v0

    move-object p0, v0

    invoke-static {v9, v10}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 456
    throw p0

    .line 371
    :goto_41
    invoke-static {}, Landroid/media/MediaSession2Service;->-$$Nest$sfgetDEBUG()Z

    move-result p0

    if-eqz p0, :cond_60

    .line 372
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Ignoring calls with illegal arguments, caller="

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", connectionRequest="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_60
    return-void
.end method
