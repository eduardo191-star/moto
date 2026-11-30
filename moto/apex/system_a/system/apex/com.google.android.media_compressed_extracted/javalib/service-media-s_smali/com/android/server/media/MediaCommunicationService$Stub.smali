.class Lcom/android/server/media/MediaCommunicationService$Stub;
.super Landroid/media/IMediaCommunicationService$Stub;
.source "MediaCommunicationService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/media/MediaCommunicationService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Stub"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/media/MediaCommunicationService;


# direct methods
.method private constructor <init>(Lcom/android/server/media/MediaCommunicationService;)V
    .registers 2

    .line 315
    iput-object p1, p0, Lcom/android/server/media/MediaCommunicationService$Stub;->this$0:Lcom/android/server/media/MediaCommunicationService;

    invoke-direct {p0}, Landroid/media/IMediaCommunicationService$Stub;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/media/MediaCommunicationService;Lcom/android/server/media/MediaCommunicationService-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/media/MediaCommunicationService$Stub;-><init>(Lcom/android/server/media/MediaCommunicationService;)V

    return-void
.end method

.method private getPackageUidForUser(Ljava/lang/String;Landroid/os/UserHandle;)I
    .registers 5

    .line 522
    iget-object v0, p0, Lcom/android/server/media/MediaCommunicationService$Stub;->this$0:Lcom/android/server/media/MediaCommunicationService;

    iget-object v0, v0, Lcom/android/server/media/MediaCommunicationService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 524
    iget-object p0, p0, Lcom/android/server/media/MediaCommunicationService$Stub;->this$0:Lcom/android/server/media/MediaCommunicationService;

    const/4 v1, 0x0

    if-eqz v0, :cond_18

    .line 523
    iget-object p0, p0, Lcom/android/server/media/MediaCommunicationService;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    goto :goto_22

    .line 524
    :cond_18
    iget-object p0, p0, Lcom/android/server/media/MediaCommunicationService;->mContext:Landroid/content/Context;

    invoke-virtual {p0, p2, v1}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 526
    :goto_22
    :try_start_22
    invoke-virtual {p0, p1, v1}, Landroid/content/pm/PackageManager;->getPackageUid(Ljava/lang/String;I)I

    move-result p0
    :try_end_26
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_22 .. :try_end_26} :catch_27

    return p0

    :catch_27
    const/4 p0, -0x1

    return p0
.end method

.method private handleIncomingUser(IIILjava/lang/String;)I
    .registers 7

    .line 498
    invoke-static {p2}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v0

    if-ne p3, v0, :cond_b

    goto :goto_24

    .line 503
    :cond_b
    iget-object p0, p0, Lcom/android/server/media/MediaCommunicationService$Stub;->this$0:Lcom/android/server/media/MediaCommunicationService;

    iget-object p0, p0, Lcom/android/server/media/MediaCommunicationService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.INTERACT_ACROSS_USERS_FULL"

    invoke-virtual {p0, v1, p1, p2}, Landroid/content/Context;->checkPermission(Ljava/lang/String;II)I

    move-result p0

    if-nez p0, :cond_25

    .line 506
    sget-object p0, Landroid/os/UserHandle;->CURRENT:Landroid/os/UserHandle;

    invoke-virtual {p0}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p0

    if-ne p3, p0, :cond_24

    .line 507
    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result p0

    return p0

    :cond_24
    :goto_24
    return p3

    .line 512
    :cond_25
    new-instance p0, Ljava/lang/SecurityException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Permission denied while calling from "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " with user id: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "; Need to run as either the calling user id ("

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "), or with android.permission.INTERACT_ACROSS_USERS_FULL permission"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private hasEnabledNotificationListener(ILjava/lang/String;I)Z
    .registers 6

    .line 474
    invoke-static {p3}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v0

    const/4 v1, 0x0

    if-eq p1, v0, :cond_c

    return v1

    .line 480
    :cond_c
    iget-object p0, p0, Lcom/android/server/media/MediaCommunicationService$Stub;->this$0:Lcom/android/server/media/MediaCommunicationService;

    iget-object p0, p0, Lcom/android/server/media/MediaCommunicationService;->mNotificationManager:Landroid/app/NotificationManager;

    .line 481
    invoke-static {p3}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object p1

    .line 480
    invoke-virtual {p0, p2, p1}, Landroid/app/NotificationManager;->hasEnabledNotificationListener(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result p0

    if-eqz p0, :cond_1c

    const/4 p0, 0x1

    return p0

    .line 484
    :cond_1c
    invoke-static {}, Lcom/android/server/media/MediaCommunicationService;->-$$Nest$sfgetDEBUG()Z

    move-result p0

    if-eqz p0, :cond_40

    .line 485
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " (uid="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ") doesn\'t have an enabled notification listener"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "MediaCommunicationSrv"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_40
    return v1
.end method


# virtual methods
.method public dispatchMediaKeyEvent(Ljava/lang/String;Landroid/view/KeyEvent;Z)V
    .registers 6

    if-eqz p2, :cond_27

    .line 410
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    invoke-static {p1}, Lcom/android/server/media/MediaCommunicationService;->isMediaSessionKey(I)Z

    move-result p1

    if-nez p1, :cond_d

    goto :goto_27

    .line 415
    :cond_d
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 416
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 417
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 420
    :try_start_17
    iget-object p0, p0, Lcom/android/server/media/MediaCommunicationService$Stub;->this$0:Lcom/android/server/media/MediaCommunicationService;

    iget-object p0, p0, Lcom/android/server/media/MediaCommunicationService;->mSessionManager:Landroid/media/session/MediaSessionManager;

    invoke-virtual {p0, p2, p3}, Landroid/media/session/MediaSessionManager;->dispatchMediaKeyEvent(Landroid/view/KeyEvent;Z)V
    :try_end_1e
    .catchall {:try_start_17 .. :try_end_1e} :catchall_22

    .line 422
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_22
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 423
    throw p0

    .line 411
    :cond_27
    :goto_27
    const-string p0, "MediaCommunicationSrv"

    const-string p1, "Attempted to dispatch null or non-media key event."

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public getSession2Tokens(I)Landroid/media/MediaParceledListSlice;
    .registers 7

    .line 388
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v0

    .line 389
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    .line 390
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    const/4 v4, 0x0

    .line 394
    :try_start_d
    invoke-direct {p0, v0, v1, p1, v4}, Lcom/android/server/media/MediaCommunicationService$Stub;->handleIncomingUser(IIILjava/lang/String;)I

    move-result p1

    .line 396
    iget-object v0, p0, Lcom/android/server/media/MediaCommunicationService$Stub;->this$0:Lcom/android/server/media/MediaCommunicationService;

    iget-object v0, v0, Lcom/android/server/media/MediaCommunicationService;->mLock:Ljava/lang/Object;

    monitor-enter v0
    :try_end_16
    .catchall {:try_start_d .. :try_end_16} :catchall_2a

    .line 397
    :try_start_16
    iget-object p0, p0, Lcom/android/server/media/MediaCommunicationService$Stub;->this$0:Lcom/android/server/media/MediaCommunicationService;

    invoke-virtual {p0, p1}, Lcom/android/server/media/MediaCommunicationService;->getSession2TokensLocked(I)Ljava/util/ArrayList;

    move-result-object p0

    .line 398
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_16 .. :try_end_1d} :catchall_2c

    .line 399
    :try_start_1d
    new-instance p1, Landroid/media/MediaParceledListSlice;

    invoke-direct {p1, p0}, Landroid/media/MediaParceledListSlice;-><init>(Ljava/util/List;)V

    const/4 p0, 0x1

    .line 400
    invoke-virtual {p1, p0}, Landroid/media/MediaParceledListSlice;->setInlineCountLimit(I)V
    :try_end_26
    .catchall {:try_start_1d .. :try_end_26} :catchall_2a

    .line 403
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p1

    :catchall_2a
    move-exception p0

    goto :goto_2f

    :catchall_2c
    move-exception p0

    .line 398
    :try_start_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_2d .. :try_end_2e} :catchall_2c

    :try_start_2e
    throw p0
    :try_end_2f
    .catchall {:try_start_2e .. :try_end_2f} :catchall_2a

    .line 403
    :goto_2f
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 404
    throw p0
.end method

.method public isTrusted(Ljava/lang/String;II)Z
    .registers 9

    .line 362
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 363
    invoke-static {v0}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v0

    const/4 v1, 0x0

    if-ltz p3, :cond_34

    .line 365
    invoke-direct {p0, p1, v0}, Lcom/android/server/media/MediaCommunicationService$Stub;->getPackageUidForUser(Ljava/lang/String;Landroid/os/UserHandle;)I

    move-result v2

    if-eq v2, p3, :cond_12

    goto :goto_34

    .line 368
    :cond_12
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 378
    :try_start_16
    iget-object v4, p0, Lcom/android/server/media/MediaCommunicationService$Stub;->this$0:Lcom/android/server/media/MediaCommunicationService;

    invoke-static {v4, p2, p3}, Lcom/android/server/media/MediaCommunicationService;->-$$Nest$mhasMediaControlPermission(Lcom/android/server/media/MediaCommunicationService;II)Z

    move-result p2

    if-nez p2, :cond_2b

    .line 380
    invoke-virtual {v0}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p2

    .line 379
    invoke-direct {p0, p2, p1, p3}, Lcom/android/server/media/MediaCommunicationService$Stub;->hasEnabledNotificationListener(ILjava/lang/String;I)Z

    move-result p0
    :try_end_26
    .catchall {:try_start_16 .. :try_end_26} :catchall_29

    if-eqz p0, :cond_2c

    goto :goto_2b

    :catchall_29
    move-exception p0

    goto :goto_30

    :cond_2b
    :goto_2b
    const/4 v1, 0x1

    .line 382
    :cond_2c
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return v1

    :goto_30
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 383
    throw p0

    :cond_34
    :goto_34
    return v1
.end method

.method public notifySession2Created(Landroid/media/Session2Token;)V
    .registers 10

    .line 318
    const-string v0, "Unexpected Session2Token\'s UID, expected="

    const-string v1, "Session2 is created "

    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v2

    .line 319
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v3

    .line 320
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v4

    .line 323
    :try_start_10
    invoke-static {}, Lcom/android/server/media/MediaCommunicationService;->-$$Nest$sfgetDEBUG()Z

    move-result v6

    if-eqz v6, :cond_2a

    .line 324
    const-string v6, "MediaCommunicationSrv"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v6, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2a

    :catchall_28
    move-exception p0

    goto :goto_86

    .line 326
    :cond_2a
    :goto_2a
    invoke-virtual {p1}, Landroid/media/Session2Token;->getUid()I

    move-result v1

    if-ne v3, v1, :cond_68

    .line 331
    invoke-virtual {p1}, Landroid/media/Session2Token;->getUid()I

    move-result v0

    invoke-static {v0}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v0

    .line 332
    iget-object v1, p0, Lcom/android/server/media/MediaCommunicationService$Stub;->this$0:Lcom/android/server/media/MediaCommunicationService;

    iget-object v1, v1, Lcom/android/server/media/MediaCommunicationService;->mLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_41
    .catchall {:try_start_10 .. :try_end_41} :catchall_28

    .line 333
    :try_start_41
    iget-object v3, p0, Lcom/android/server/media/MediaCommunicationService$Stub;->this$0:Lcom/android/server/media/MediaCommunicationService;

    invoke-static {v3, v0}, Lcom/android/server/media/MediaCommunicationService;->-$$Nest$mgetFullUserRecordLocked(Lcom/android/server/media/MediaCommunicationService;I)Lcom/android/server/media/MediaCommunicationService$FullUserRecord;

    move-result-object v0

    .line 334
    monitor-exit v1
    :try_end_48
    .catchall {:try_start_41 .. :try_end_48} :catchall_65

    if-nez v0, :cond_55

    .line 336
    :try_start_4a
    const-string p0, "MediaCommunicationSrv"

    const-string p1, "notifySession2Created: Ignore session of an unknown user"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_51
    .catchall {:try_start_4a .. :try_end_51} :catchall_28

    .line 347
    invoke-static {v4, v5}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    .line 339
    :cond_55
    :try_start_55
    new-instance v1, Lcom/android/server/media/MediaCommunicationService$Session2Record;

    iget-object p0, p0, Lcom/android/server/media/MediaCommunicationService$Stub;->this$0:Lcom/android/server/media/MediaCommunicationService;

    iget-object v3, p0, Lcom/android/server/media/MediaCommunicationService;->mRecordExecutor:Ljava/util/concurrent/Executor;

    invoke-direct {v1, p0, v0, p1, v3}, Lcom/android/server/media/MediaCommunicationService$Session2Record;-><init>(Lcom/android/server/media/MediaCommunicationService;Lcom/android/server/media/MediaCommunicationService$FullUserRecord;Landroid/media/Session2Token;Ljava/util/concurrent/Executor;)V

    invoke-virtual {v0, v1, v2}, Lcom/android/server/media/MediaCommunicationService$FullUserRecord;->addSession(Lcom/android/server/media/MediaCommunicationService$Session2Record;I)V
    :try_end_61
    .catchall {:try_start_55 .. :try_end_61} :catchall_28

    .line 347
    invoke-static {v4, v5}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_65
    move-exception p0

    .line 334
    :try_start_66
    monitor-exit v1
    :try_end_67
    .catchall {:try_start_66 .. :try_end_67} :catchall_65

    :try_start_67
    throw p0

    .line 327
    :cond_68
    new-instance p0, Ljava/lang/SecurityException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " but actually="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 328
    invoke-virtual {p1}, Landroid/media/Session2Token;->getUid()I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_86
    .catchall {:try_start_67 .. :try_end_86} :catchall_28

    .line 347
    :goto_86
    invoke-static {v4, v5}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 348
    throw p0
.end method

.method public registerCallback(Landroid/media/IMediaCommunicationServiceCallback;Ljava/lang/String;)V
    .registers 11

    .line 430
    const-string v0, "registerCallback is called with already registered callback. packageName="

    const-string v1, "callback should not be null"

    invoke-static {p1, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 431
    const-string v1, "packageName should not be null"

    invoke-static {p2, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 433
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v6

    .line 434
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v7

    .line 435
    iget-object v1, p0, Lcom/android/server/media/MediaCommunicationService$Stub;->this$0:Lcom/android/server/media/MediaCommunicationService;

    invoke-static {v1, v7, v6}, Lcom/android/server/media/MediaCommunicationService;->-$$Nest$mhasMediaControlPermission(Lcom/android/server/media/MediaCommunicationService;II)Z

    move-result v1

    if-eqz v1, :cond_64

    .line 440
    iget-object v1, p0, Lcom/android/server/media/MediaCommunicationService$Stub;->this$0:Lcom/android/server/media/MediaCommunicationService;

    iget-object v1, v1, Lcom/android/server/media/MediaCommunicationService;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 441
    :try_start_21
    iget-object v2, p0, Lcom/android/server/media/MediaCommunicationService$Stub;->this$0:Lcom/android/server/media/MediaCommunicationService;

    invoke-virtual {v2, p1}, Lcom/android/server/media/MediaCommunicationService;->findCallbackRecordLocked(Landroid/media/IMediaCommunicationServiceCallback;)Lcom/android/server/media/MediaCommunicationService$CallbackRecord;

    move-result-object v2

    if-nez v2, :cond_56

    .line 442
    new-instance v2, Lcom/android/server/media/MediaCommunicationService$CallbackRecord;

    iget-object v3, p0, Lcom/android/server/media/MediaCommunicationService$Stub;->this$0:Lcom/android/server/media/MediaCommunicationService;

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v2 .. v7}, Lcom/android/server/media/MediaCommunicationService$CallbackRecord;-><init>(Lcom/android/server/media/MediaCommunicationService;Landroid/media/IMediaCommunicationServiceCallback;Ljava/lang/String;II)V

    .line 444
    iget-object p1, p0, Lcom/android/server/media/MediaCommunicationService$Stub;->this$0:Lcom/android/server/media/MediaCommunicationService;

    iget-object p1, p1, Lcom/android/server/media/MediaCommunicationService;->mCallbackRecords:Ljava/util/ArrayList;

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_39
    .catchall {:try_start_21 .. :try_end_39} :catchall_42

    .line 446
    :try_start_39
    invoke-interface {v4}, Landroid/media/IMediaCommunicationServiceCallback;->asBinder()Landroid/os/IBinder;

    move-result-object p1

    const/4 p2, 0x0

    invoke-interface {p1, v2, p2}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_41
    .catch Landroid/os/RemoteException; {:try_start_39 .. :try_end_41} :catch_45
    .catchall {:try_start_39 .. :try_end_41} :catchall_42

    goto :goto_60

    :catchall_42
    move-exception v0

    move-object p0, v0

    goto :goto_62

    :catch_45
    move-exception v0

    move-object p1, v0

    .line 448
    :try_start_47
    const-string p2, "MediaCommunicationSrv"

    const-string v0, "Failed to register callback"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 449
    iget-object p0, p0, Lcom/android/server/media/MediaCommunicationService$Stub;->this$0:Lcom/android/server/media/MediaCommunicationService;

    iget-object p0, p0, Lcom/android/server/media/MediaCommunicationService;->mCallbackRecords:Ljava/util/ArrayList;

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    goto :goto_60

    :cond_56
    move-object v5, p2

    .line 452
    const-string p0, "MediaCommunicationSrv"

    invoke-virtual {v0, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 455
    :goto_60
    monitor-exit v1

    return-void

    :goto_62
    monitor-exit v1
    :try_end_63
    .catchall {:try_start_47 .. :try_end_63} :catchall_42

    throw p0

    .line 436
    :cond_64
    new-instance p0, Ljava/lang/SecurityException;

    const-string p1, "MEDIA_CONTENT_CONTROL permission is required to register MediaCommunicationServiceCallback"

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public unregisterCallback(Landroid/media/IMediaCommunicationServiceCallback;)V
    .registers 4

    .line 461
    iget-object v0, p0, Lcom/android/server/media/MediaCommunicationService$Stub;->this$0:Lcom/android/server/media/MediaCommunicationService;

    iget-object v0, v0, Lcom/android/server/media/MediaCommunicationService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 462
    :try_start_5
    iget-object v1, p0, Lcom/android/server/media/MediaCommunicationService$Stub;->this$0:Lcom/android/server/media/MediaCommunicationService;

    invoke-virtual {v1, p1}, Lcom/android/server/media/MediaCommunicationService;->findCallbackRecordLocked(Landroid/media/IMediaCommunicationServiceCallback;)Lcom/android/server/media/MediaCommunicationService$CallbackRecord;

    move-result-object v1

    if-eqz v1, :cond_1f

    .line 464
    iget-object p0, p0, Lcom/android/server/media/MediaCommunicationService$Stub;->this$0:Lcom/android/server/media/MediaCommunicationService;

    iget-object p0, p0, Lcom/android/server/media/MediaCommunicationService;->mCallbackRecords:Ljava/util/ArrayList;

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 465
    invoke-interface {p1}, Landroid/media/IMediaCommunicationServiceCallback;->asBinder()Landroid/os/IBinder;

    move-result-object p0

    const/4 p1, 0x0

    invoke-interface {p0, v1, p1}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    goto :goto_26

    :catchall_1d
    move-exception p0

    goto :goto_28

    .line 467
    :cond_1f
    const-string p0, "MediaCommunicationSrv"

    const-string p1, "unregisterCallback is called with unregistered callback."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 469
    :goto_26
    monitor-exit v0

    return-void

    :goto_28
    monitor-exit v0
    :try_end_29
    .catchall {:try_start_5 .. :try_end_29} :catchall_1d

    throw p0
.end method
