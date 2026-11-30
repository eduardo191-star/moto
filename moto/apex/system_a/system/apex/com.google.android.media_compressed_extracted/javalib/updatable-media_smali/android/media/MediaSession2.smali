.class public Landroid/media/MediaSession2;
.super Ljava/lang/Object;
.source "MediaSession2.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/media/MediaSession2$SessionCallback;,
        Landroid/media/MediaSession2$ForegroundServiceEventCallback;,
        Landroid/media/MediaSession2$ControllerInfo;,
        Landroid/media/MediaSession2$Builder;
    }
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# static fields
.field static final blacklist DEBUG:Z

.field private static final blacklist SESSION_ID_LIST:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final blacklist TAG:Ljava/lang/String; = "MediaSession2"


# instance fields
.field final blacklist mCallback:Landroid/media/MediaSession2$SessionCallback;

.field final blacklist mCallbackExecutor:Ljava/util/concurrent/Executor;

.field private blacklist mClosed:Z

.field private final blacklist mCommunicationManager:Landroid/media/MediaCommunicationManager;

.field final blacklist mConnectedControllers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/media/Controller2Link;",
            "Landroid/media/MediaSession2$ControllerInfo;",
            ">;"
        }
    .end annotation
.end field

.field final blacklist mContext:Landroid/content/Context;

.field private blacklist mForegroundServiceEventCallback:Landroid/media/MediaSession2$ForegroundServiceEventCallback;

.field final blacklist mLock:Ljava/lang/Object;

.field private final blacklist mMediaSessionManager:Landroid/media/session/MediaSessionManager;

.field private blacklist mPlaybackActive:Z

.field private final blacklist mResultHandler:Landroid/os/Handler;

.field private final blacklist mSessionActivity:Landroid/app/PendingIntent;

.field private final blacklist mSessionId:Ljava/lang/String;

.field final blacklist mSessionStub:Landroid/media/Session2Link;

.field private final blacklist mSessionToken:Landroid/media/Session2Token;


# direct methods
.method public static synthetic blacklist $r8$lambda$EQDm50HFWbl_MktRxK0DNCyceWo(Landroid/media/MediaSession2;Landroid/media/MediaSession2$ControllerInfo;ILandroid/os/ResultReceiver;Landroid/media/Session2Command;Landroid/os/Bundle;)V
    .registers 6

    .line 0
    invoke-direct/range {p0 .. p5}, Landroid/media/MediaSession2;->lambda$onSessionCommand$2(Landroid/media/MediaSession2$ControllerInfo;ILandroid/os/ResultReceiver;Landroid/media/Session2Command;Landroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$HKPfe_va10vvTZjOE8F_tsaK6rU(Landroid/media/MediaSession2;Landroid/media/MediaSession2$ControllerInfo;Landroid/media/Controller2Link;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/media/MediaSession2;->lambda$onConnect$0(Landroid/media/MediaSession2$ControllerInfo;Landroid/media/Controller2Link;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$gFFQN2dhFh9EEuNlzHSW47eTnhM(Landroid/media/MediaSession2;Landroid/media/MediaSession2$ControllerInfo;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/media/MediaSession2;->lambda$onDisconnect$1(Landroid/media/MediaSession2$ControllerInfo;)V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 2

    .line 74
    const-string v0, "MediaSession2"

    const/4 v1, 0x3

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    sput-boolean v0, Landroid/media/MediaSession2;->DEBUG:Z

    .line 79
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Landroid/media/MediaSession2;->SESSION_ID_LIST:Ljava/util/List;

    return-void
.end method

.method constructor blacklist <init>(Landroid/content/Context;Ljava/lang/String;Landroid/app/PendingIntent;Ljava/util/concurrent/Executor;Landroid/media/MediaSession2$SessionCallback;Landroid/os/Bundle;)V
    .registers 15

    .line 112
    const-string v3, "Session ID must be unique. ID="

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 81
    new-instance v4, Ljava/lang/Object;

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    iput-object v4, p0, Landroid/media/MediaSession2;->mLock:Ljava/lang/Object;

    .line 84
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    iput-object v4, p0, Landroid/media/MediaSession2;->mConnectedControllers:Ljava/util/Map;

    .line 113
    const-class v4, Landroid/media/MediaSession2;

    monitor-enter v4

    .line 114
    :try_start_16
    sget-object v5, Landroid/media/MediaSession2;->SESSION_ID_LIST:Ljava/util/List;

    invoke-interface {v5, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_75

    .line 117
    invoke-interface {v5, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 118
    monitor-exit v4
    :try_end_22
    .catchall {:try_start_16 .. :try_end_22} :catchall_73

    .line 120
    iput-object p1, p0, Landroid/media/MediaSession2;->mContext:Landroid/content/Context;

    .line 121
    iput-object p2, p0, Landroid/media/MediaSession2;->mSessionId:Ljava/lang/String;

    .line 122
    iput-object p3, p0, Landroid/media/MediaSession2;->mSessionActivity:Landroid/app/PendingIntent;

    .line 123
    iput-object p4, p0, Landroid/media/MediaSession2;->mCallbackExecutor:Ljava/util/concurrent/Executor;

    .line 124
    iput-object p5, p0, Landroid/media/MediaSession2;->mCallback:Landroid/media/MediaSession2$SessionCallback;

    .line 125
    new-instance v6, Landroid/media/Session2Link;

    invoke-direct {v6, p0}, Landroid/media/Session2Link;-><init>(Landroid/media/MediaSession2;)V

    iput-object v6, p0, Landroid/media/MediaSession2;->mSessionStub:Landroid/media/Session2Link;

    .line 126
    new-instance v2, Landroid/media/Session2Token;

    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    move-object v7, p6

    invoke-direct/range {v2 .. v7}, Landroid/media/Session2Token;-><init>(IILjava/lang/String;Landroid/media/Session2Link;Landroid/os/Bundle;)V

    iput-object v2, p0, Landroid/media/MediaSession2;->mSessionToken:Landroid/media/Session2Token;

    .line 128
    invoke-static {}, Landroid/media/internal/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_58

    .line 129
    const-class v2, Landroid/media/MediaCommunicationManager;

    invoke-virtual {p1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/MediaCommunicationManager;

    iput-object v2, p0, Landroid/media/MediaSession2;->mCommunicationManager:Landroid/media/MediaCommunicationManager;

    .line 130
    iput-object v3, p0, Landroid/media/MediaSession2;->mMediaSessionManager:Landroid/media/session/MediaSessionManager;

    goto :goto_64

    .line 132
    :cond_58
    const-class v2, Landroid/media/session/MediaSessionManager;

    invoke-virtual {p1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/session/MediaSessionManager;

    iput-object v2, p0, Landroid/media/MediaSession2;->mMediaSessionManager:Landroid/media/session/MediaSessionManager;

    .line 133
    iput-object v3, p0, Landroid/media/MediaSession2;->mCommunicationManager:Landroid/media/MediaCommunicationManager;

    .line 136
    :goto_64
    new-instance v2, Landroid/os/Handler;

    invoke-virtual {p1}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v2, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v2, p0, Landroid/media/MediaSession2;->mResultHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    .line 137
    iput-boolean v1, p0, Landroid/media/MediaSession2;->mClosed:Z

    return-void

    :catchall_73
    move-exception v0

    goto :goto_87

    .line 115
    :cond_75
    :try_start_75
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 118
    :goto_87
    monitor-exit v4
    :try_end_88
    .catchall {:try_start_75 .. :try_end_88} :catchall_73

    throw v0
.end method

.method static blacklist hasCustomParcelable(Landroid/os/Bundle;)Z
    .registers 5

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    .line 307
    :try_start_5
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2
    :try_end_9
    .catch Landroid/os/BadParcelableException; {:try_start_5 .. :try_end_9} :catch_37
    .catchall {:try_start_5 .. :try_end_9} :catchall_35

    .line 308
    :try_start_9
    invoke-virtual {v2, p0}, Landroid/os/Parcel;->writeBundle(Landroid/os/Bundle;)V

    .line 309
    invoke-virtual {v2, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 310
    invoke-virtual {v2, v1}, Landroid/os/Parcel;->readBundle(Ljava/lang/ClassLoader;)Landroid/os/Bundle;

    move-result-object p0

    .line 312
    invoke-virtual {p0}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_31

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 313
    invoke-virtual {p0, v3}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;
    :try_end_2a
    .catch Landroid/os/BadParcelableException; {:try_start_9 .. :try_end_2a} :catch_2e
    .catchall {:try_start_9 .. :try_end_2a} :catchall_2b

    goto :goto_1b

    :catchall_2b
    move-exception p0

    move-object v1, v2

    goto :goto_46

    :catch_2e
    move-exception p0

    move-object v1, v2

    goto :goto_38

    .line 320
    :cond_31
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    return v0

    :catchall_35
    move-exception p0

    goto :goto_46

    :catch_37
    move-exception p0

    .line 316
    :goto_38
    :try_start_38
    const-string v0, "MediaSession2"

    const-string v2, "Custom parcelable in bundle."

    invoke-static {v0, v2, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3f
    .catchall {:try_start_38 .. :try_end_3f} :catchall_35

    if-eqz v1, :cond_44

    .line 320
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    :cond_44
    const/4 p0, 0x1

    return p0

    :goto_46
    if-eqz v1, :cond_4b

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 322
    :cond_4b
    throw p0
.end method

.method private synthetic blacklist lambda$onConnect$0(Landroid/media/MediaSession2$ControllerInfo;Landroid/media/Controller2Link;)V
    .registers 8

    .line 383
    const-string v0, "Controller "

    const-string v1, "Accepting connection: "

    .line 385
    :try_start_4
    invoke-virtual {p0}, Landroid/media/MediaSession2;->isClosed()Z

    move-result v2
    :try_end_8
    .catchall {:try_start_4 .. :try_end_8} :catchall_68

    if-eqz v2, :cond_31

    .line 432
    sget-boolean v0, Landroid/media/MediaSession2;->DEBUG:Z

    if-eqz v0, :cond_21

    .line 433
    const-string v0, "MediaSession2"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Rejecting connection or notifying that session is closed, controllerInfo="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 436
    :cond_21
    iget-object v2, p0, Landroid/media/MediaSession2;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 437
    :try_start_24
    iget-object p0, p0, Landroid/media/MediaSession2;->mConnectedControllers:Ljava/util/Map;

    invoke-interface {p0, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 438
    monitor-exit v2
    :try_end_2a
    .catchall {:try_start_24 .. :try_end_2a} :catchall_2e

    .line 439
    invoke-virtual {p1}, Landroid/media/MediaSession2$ControllerInfo;->notifyDisconnected()V

    return-void

    :catchall_2e
    move-exception p0

    .line 438
    :try_start_2f
    monitor-exit v2
    :try_end_30
    .catchall {:try_start_2f .. :try_end_30} :catchall_2e

    throw p0

    .line 388
    :cond_31
    :try_start_31
    iget-object v2, p0, Landroid/media/MediaSession2;->mCallback:Landroid/media/MediaSession2$SessionCallback;

    .line 389
    invoke-virtual {v2, p0, p1}, Landroid/media/MediaSession2$SessionCallback;->onConnect(Landroid/media/MediaSession2;Landroid/media/MediaSession2$ControllerInfo;)Landroid/media/Session2CommandGroup;

    move-result-object v2

    iput-object v2, p1, Landroid/media/MediaSession2$ControllerInfo;->mAllowedCommands:Landroid/media/Session2CommandGroup;

    if-nez v2, :cond_6b

    .line 393
    invoke-virtual {p1}, Landroid/media/MediaSession2$ControllerInfo;->isTrusted()Z

    move-result v2
    :try_end_3f
    .catchall {:try_start_31 .. :try_end_3f} :catchall_68

    if-nez v2, :cond_6b

    .line 432
    sget-boolean v0, Landroid/media/MediaSession2;->DEBUG:Z

    if-eqz v0, :cond_58

    .line 433
    const-string v0, "MediaSession2"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Rejecting connection or notifying that session is closed, controllerInfo="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 436
    :cond_58
    iget-object v2, p0, Landroid/media/MediaSession2;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 437
    :try_start_5b
    iget-object p0, p0, Landroid/media/MediaSession2;->mConnectedControllers:Ljava/util/Map;

    invoke-interface {p0, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 438
    monitor-exit v2
    :try_end_61
    .catchall {:try_start_5b .. :try_end_61} :catchall_65

    .line 439
    invoke-virtual {p1}, Landroid/media/MediaSession2$ControllerInfo;->notifyDisconnected()V

    return-void

    :catchall_65
    move-exception p0

    .line 438
    :try_start_66
    monitor-exit v2
    :try_end_67
    .catchall {:try_start_66 .. :try_end_67} :catchall_65

    throw p0

    :catchall_68
    move-exception v0

    goto/16 :goto_141

    .line 396
    :cond_6b
    :try_start_6b
    iget-object v2, p1, Landroid/media/MediaSession2$ControllerInfo;->mAllowedCommands:Landroid/media/Session2CommandGroup;

    if-nez v2, :cond_7a

    .line 399
    new-instance v2, Landroid/media/Session2CommandGroup$Builder;

    invoke-direct {v2}, Landroid/media/Session2CommandGroup$Builder;-><init>()V

    .line 400
    invoke-virtual {v2}, Landroid/media/Session2CommandGroup$Builder;->build()Landroid/media/Session2CommandGroup;

    move-result-object v2

    iput-object v2, p1, Landroid/media/MediaSession2$ControllerInfo;->mAllowedCommands:Landroid/media/Session2CommandGroup;

    .line 402
    :cond_7a
    sget-boolean v2, Landroid/media/MediaSession2;->DEBUG:Z

    if-eqz v2, :cond_8f

    .line 403
    const-string v3, "MediaSession2"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 408
    :cond_8f
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 409
    const-string v3, "android.media.key.SESSION2LINK"

    iget-object v4, p0, Landroid/media/MediaSession2;->mSessionStub:Landroid/media/Session2Link;

    invoke-virtual {v1, v3, v4}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 410
    const-string v3, "android.media.key.ALLOWED_COMMANDS"

    iget-object v4, p1, Landroid/media/MediaSession2$ControllerInfo;->mAllowedCommands:Landroid/media/Session2CommandGroup;

    invoke-virtual {v1, v3, v4}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 412
    const-string v3, "android.media.key.PLAYBACK_ACTIVE"

    invoke-virtual {p0}, Landroid/media/MediaSession2;->isPlaybackActive()Z

    move-result v4

    invoke-virtual {v1, v3, v4}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 413
    const-string v3, "android.media.key.TOKEN_EXTRAS"

    iget-object v4, p0, Landroid/media/MediaSession2;->mSessionToken:Landroid/media/Session2Token;

    invoke-virtual {v4}, Landroid/media/Session2Token;->getExtras()Landroid/os/Bundle;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 417
    invoke-virtual {p0}, Landroid/media/MediaSession2;->isClosed()Z

    move-result v3
    :try_end_ba
    .catchall {:try_start_6b .. :try_end_ba} :catchall_68

    if-eqz v3, :cond_e1

    if-eqz v2, :cond_d1

    .line 433
    const-string v0, "MediaSession2"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Rejecting connection or notifying that session is closed, controllerInfo="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 436
    :cond_d1
    iget-object v3, p0, Landroid/media/MediaSession2;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 437
    :try_start_d4
    iget-object p0, p0, Landroid/media/MediaSession2;->mConnectedControllers:Ljava/util/Map;

    invoke-interface {p0, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 438
    monitor-exit v3
    :try_end_da
    .catchall {:try_start_d4 .. :try_end_da} :catchall_de

    .line 439
    invoke-virtual {p1}, Landroid/media/MediaSession2$ControllerInfo;->notifyDisconnected()V

    return-void

    :catchall_de
    move-exception p0

    .line 438
    :try_start_df
    monitor-exit v3
    :try_end_e0
    .catchall {:try_start_df .. :try_end_e0} :catchall_de

    throw p0

    .line 420
    :cond_e1
    :try_start_e1
    invoke-virtual {p1, v1}, Landroid/media/MediaSession2$ControllerInfo;->notifyConnected(Landroid/os/Bundle;)V

    .line 421
    iget-object v1, p0, Landroid/media/MediaSession2;->mLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_e7
    .catchall {:try_start_e1 .. :try_end_e7} :catchall_68

    .line 422
    :try_start_e7
    iget-object v3, p0, Landroid/media/MediaSession2;->mConnectedControllers:Ljava/util/Map;

    invoke-interface {v3, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_108

    .line 423
    const-string v3, "MediaSession2"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " has sent connection request multiple times"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_108

    :catchall_106
    move-exception v0

    goto :goto_13f

    .line 426
    :cond_108
    :goto_108
    iget-object v0, p0, Landroid/media/MediaSession2;->mConnectedControllers:Ljava/util/Map;

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 427
    monitor-exit v1
    :try_end_10e
    .catchall {:try_start_e7 .. :try_end_10e} :catchall_106

    .line 428
    :try_start_10e
    iget-object v0, p0, Landroid/media/MediaSession2;->mCallback:Landroid/media/MediaSession2$SessionCallback;

    invoke-virtual {v0, p0, p1}, Landroid/media/MediaSession2$SessionCallback;->onPostConnect(Landroid/media/MediaSession2;Landroid/media/MediaSession2$ControllerInfo;)V
    :try_end_113
    .catchall {:try_start_10e .. :try_end_113} :catchall_68

    .line 431
    invoke-virtual {p0}, Landroid/media/MediaSession2;->isClosed()Z

    move-result v0

    if-eqz v0, :cond_13e

    if-eqz v2, :cond_12e

    .line 433
    const-string v0, "MediaSession2"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Rejecting connection or notifying that session is closed, controllerInfo="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 436
    :cond_12e
    iget-object v0, p0, Landroid/media/MediaSession2;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 437
    :try_start_131
    iget-object p0, p0, Landroid/media/MediaSession2;->mConnectedControllers:Ljava/util/Map;

    invoke-interface {p0, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 438
    monitor-exit v0
    :try_end_137
    .catchall {:try_start_131 .. :try_end_137} :catchall_13b

    .line 439
    invoke-virtual {p1}, Landroid/media/MediaSession2$ControllerInfo;->notifyDisconnected()V

    return-void

    :catchall_13b
    move-exception p0

    .line 438
    :try_start_13c
    monitor-exit v0
    :try_end_13d
    .catchall {:try_start_13c .. :try_end_13d} :catchall_13b

    throw p0

    :cond_13e
    return-void

    .line 427
    :goto_13f
    :try_start_13f
    monitor-exit v1
    :try_end_140
    .catchall {:try_start_13f .. :try_end_140} :catchall_106

    :try_start_140
    throw v0
    :try_end_141
    .catchall {:try_start_140 .. :try_end_141} :catchall_68

    .line 432
    :goto_141
    sget-boolean v1, Landroid/media/MediaSession2;->DEBUG:Z

    if-eqz v1, :cond_158

    .line 433
    const-string v1, "MediaSession2"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Rejecting connection or notifying that session is closed, controllerInfo="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 436
    :cond_158
    iget-object v1, p0, Landroid/media/MediaSession2;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 437
    :try_start_15b
    iget-object p0, p0, Landroid/media/MediaSession2;->mConnectedControllers:Ljava/util/Map;

    invoke-interface {p0, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 438
    monitor-exit v1
    :try_end_161
    .catchall {:try_start_15b .. :try_end_161} :catchall_165

    .line 439
    invoke-virtual {p1}, Landroid/media/MediaSession2$ControllerInfo;->notifyDisconnected()V

    .line 441
    throw v0

    :catchall_165
    move-exception p0

    .line 438
    :try_start_166
    monitor-exit v1
    :try_end_167
    .catchall {:try_start_166 .. :try_end_167} :catchall_165

    throw p0
.end method

.method private synthetic blacklist lambda$onDisconnect$1(Landroid/media/MediaSession2$ControllerInfo;)V
    .registers 3

    .line 455
    iget-object v0, p0, Landroid/media/MediaSession2;->mCallback:Landroid/media/MediaSession2$SessionCallback;

    invoke-virtual {v0, p0, p1}, Landroid/media/MediaSession2$SessionCallback;->onDisconnected(Landroid/media/MediaSession2;Landroid/media/MediaSession2$ControllerInfo;)V

    return-void
.end method

.method private synthetic blacklist lambda$onSessionCommand$2(Landroid/media/MediaSession2$ControllerInfo;ILandroid/os/ResultReceiver;Landroid/media/Session2Command;Landroid/os/Bundle;)V
    .registers 8

    .line 479
    invoke-virtual {p1, p2}, Landroid/media/MediaSession2$ControllerInfo;->removeRequestedCommandSeqNumber(I)Z

    move-result p2

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p2, :cond_e

    if-eqz p3, :cond_27

    .line 481
    invoke-virtual {p3, v1, v0}, Landroid/os/ResultReceiver;->send(ILandroid/os/Bundle;)V

    return-void

    .line 485
    :cond_e
    iget-object p2, p0, Landroid/media/MediaSession2;->mCallback:Landroid/media/MediaSession2$SessionCallback;

    invoke-virtual {p2, p0, p1, p4, p5}, Landroid/media/MediaSession2$SessionCallback;->onSessionCommand(Landroid/media/MediaSession2;Landroid/media/MediaSession2$ControllerInfo;Landroid/media/Session2Command;Landroid/os/Bundle;)Landroid/media/Session2Command$Result;

    move-result-object p0

    if-eqz p3, :cond_27

    if-nez p0, :cond_1c

    .line 489
    invoke-virtual {p3, v1, v0}, Landroid/os/ResultReceiver;->send(ILandroid/os/Bundle;)V

    return-void

    .line 491
    :cond_1c
    invoke-virtual {p0}, Landroid/media/Session2Command$Result;->getResultCode()I

    move-result p1

    invoke-virtual {p0}, Landroid/media/Session2Command$Result;->getResultData()Landroid/os/Bundle;

    move-result-object p0

    invoke-virtual {p3, p1, p0}, Landroid/os/ResultReceiver;->send(ILandroid/os/Bundle;)V

    :cond_27
    return-void
.end method


# virtual methods
.method public whitelist broadcastSessionCommand(Landroid/media/Session2Command;Landroid/os/Bundle;)V
    .registers 5

    if-eqz p1, :cond_1c

    .line 195
    invoke-virtual {p0}, Landroid/media/MediaSession2;->getConnectedControllers()Ljava/util/List;

    move-result-object p0

    .line 196
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/MediaSession2$ControllerInfo;

    const/4 v1, 0x0

    .line 197
    invoke-virtual {v0, p1, p2, v1}, Landroid/media/MediaSession2$ControllerInfo;->sendSessionCommand(Landroid/media/Session2Command;Landroid/os/Bundle;Landroid/os/ResultReceiver;)V

    goto :goto_a

    :cond_1b
    return-void

    .line 193
    :cond_1c
    const-string p0, "command shouldn\'t be null"

    invoke-static {p0}, Landroid/media/MediaSession2$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public whitelist cancelSessionCommand(Landroid/media/MediaSession2$ControllerInfo;Ljava/lang/Object;)V
    .registers 3

    if-eqz p1, :cond_e

    if-eqz p2, :cond_8

    .line 245
    invoke-virtual {p1, p2}, Landroid/media/MediaSession2$ControllerInfo;->cancelSessionCommand(Ljava/lang/Object;)V

    return-void

    .line 243
    :cond_8
    const-string p0, "token shouldn\'t be null"

    invoke-static {p0}, Landroid/media/MediaSession2$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    .line 240
    :cond_e
    const-string p0, "controller shouldn\'t be null"

    invoke-static {p0}, Landroid/media/MediaSession2$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public whitelist test-api close()V
    .registers 6

    .line 145
    :try_start_0
    iget-object v0, p0, Landroid/media/MediaSession2;->mLock:Ljava/lang/Object;

    monitor-enter v0
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_3} :catch_46

    .line 146
    :try_start_3
    iget-boolean v1, p0, Landroid/media/MediaSession2;->mClosed:Z

    if-eqz v1, :cond_b

    .line 147
    monitor-exit v0

    return-void

    :catchall_9
    move-exception p0

    goto :goto_44

    :cond_b
    const/4 v1, 0x1

    .line 149
    iput-boolean v1, p0, Landroid/media/MediaSession2;->mClosed:Z

    .line 150
    invoke-virtual {p0}, Landroid/media/MediaSession2;->getConnectedControllers()Ljava/util/List;

    move-result-object v1

    .line 151
    iget-object v2, p0, Landroid/media/MediaSession2;->mConnectedControllers:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->clear()V

    .line 152
    iget-object v2, p0, Landroid/media/MediaSession2;->mForegroundServiceEventCallback:Landroid/media/MediaSession2$ForegroundServiceEventCallback;

    const/4 v3, 0x0

    .line 153
    iput-object v3, p0, Landroid/media/MediaSession2;->mForegroundServiceEventCallback:Landroid/media/MediaSession2$ForegroundServiceEventCallback;

    .line 154
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_3 .. :try_end_1d} :catchall_9

    .line 155
    :try_start_1d
    const-class v0, Landroid/media/MediaSession2;

    monitor-enter v0
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_20} :catch_46

    .line 156
    :try_start_20
    sget-object v3, Landroid/media/MediaSession2;->SESSION_ID_LIST:Ljava/util/List;

    iget-object v4, p0, Landroid/media/MediaSession2;->mSessionId:Ljava/lang/String;

    invoke-interface {v3, v4}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 157
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_20 .. :try_end_28} :catchall_41

    if-eqz v2, :cond_2d

    .line 159
    :try_start_2a
    invoke-virtual {v2, p0}, Landroid/media/MediaSession2$ForegroundServiceEventCallback;->onSessionClosed(Landroid/media/MediaSession2;)V

    .line 161
    :cond_2d
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_31
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_46

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/MediaSession2$ControllerInfo;

    .line 162
    invoke-virtual {v0}, Landroid/media/MediaSession2$ControllerInfo;->notifyDisconnected()V
    :try_end_40
    .catch Ljava/lang/Exception; {:try_start_2a .. :try_end_40} :catch_46

    goto :goto_31

    :catchall_41
    move-exception p0

    .line 157
    :try_start_42
    monitor-exit v0
    :try_end_43
    .catchall {:try_start_42 .. :try_end_43} :catchall_41

    :try_start_43
    throw p0
    :try_end_44
    .catch Ljava/lang/Exception; {:try_start_43 .. :try_end_44} :catch_46

    .line 154
    :goto_44
    :try_start_44
    monitor-exit v0
    :try_end_45
    .catchall {:try_start_44 .. :try_end_45} :catchall_9

    :try_start_45
    throw p0
    :try_end_46
    .catch Ljava/lang/Exception; {:try_start_45 .. :try_end_46} :catch_46

    :catch_46
    :cond_46
    return-void
.end method

.method blacklist getCallback()Landroid/media/MediaSession2$SessionCallback;
    .registers 1

    .line 333
    iget-object p0, p0, Landroid/media/MediaSession2;->mCallback:Landroid/media/MediaSession2$SessionCallback;

    return-object p0
.end method

.method public whitelist getConnectedControllers()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/media/MediaSession2$ControllerInfo;",
            ">;"
        }
    .end annotation

    .line 289
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 290
    iget-object v1, p0, Landroid/media/MediaSession2;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 291
    :try_start_8
    iget-object p0, p0, Landroid/media/MediaSession2;->mConnectedControllers:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 292
    monitor-exit v1

    return-object v0

    :catchall_13
    move-exception p0

    monitor-exit v1
    :try_end_15
    .catchall {:try_start_8 .. :try_end_15} :catchall_13

    throw p0
.end method

.method public whitelist getId()Ljava/lang/String;
    .registers 1

    .line 174
    iget-object p0, p0, Landroid/media/MediaSession2;->mSessionId:Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getToken()Landroid/media/Session2Token;
    .registers 1

    .line 182
    iget-object p0, p0, Landroid/media/MediaSession2;->mSessionToken:Landroid/media/Session2Token;

    return-object p0
.end method

.method blacklist isClosed()Z
    .registers 2

    .line 327
    iget-object v0, p0, Landroid/media/MediaSession2;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 328
    :try_start_3
    iget-boolean p0, p0, Landroid/media/MediaSession2;->mClosed:Z

    monitor-exit v0

    return p0

    :catchall_7
    move-exception p0

    .line 329
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method public whitelist isPlaybackActive()Z
    .registers 2

    .line 277
    iget-object v0, p0, Landroid/media/MediaSession2;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 278
    :try_start_3
    iget-boolean p0, p0, Landroid/media/MediaSession2;->mPlaybackActive:Z

    monitor-exit v0

    return p0

    :catchall_7
    move-exception p0

    .line 279
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method blacklist isTrustedForMediaControl(Landroid/media/session/MediaSessionManager$RemoteUserInfo;)Z
    .registers 3

    .line 337
    invoke-static {}, Landroid/media/internal/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 338
    iget-object p0, p0, Landroid/media/MediaSession2;->mCommunicationManager:Landroid/media/MediaCommunicationManager;

    invoke-virtual {p0, p1}, Landroid/media/MediaCommunicationManager;->isTrustedForMediaControl(Landroid/media/session/MediaSessionManager$RemoteUserInfo;)Z

    move-result p0

    return p0

    .line 340
    :cond_d
    iget-object p0, p0, Landroid/media/MediaSession2;->mMediaSessionManager:Landroid/media/session/MediaSessionManager;

    invoke-virtual {p0, p1}, Landroid/media/session/MediaSessionManager;->isTrustedForMediaControl(Landroid/media/session/MediaSessionManager$RemoteUserInfo;)Z

    move-result p0

    return p0
.end method

.method blacklist onCancelCommand(Landroid/media/Controller2Link;I)V
    .registers 4

    .line 500
    iget-object v0, p0, Landroid/media/MediaSession2;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 501
    :try_start_3
    iget-object p0, p0, Landroid/media/MediaSession2;->mConnectedControllers:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/MediaSession2$ControllerInfo;

    .line 502
    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_13

    if-nez p0, :cond_f

    return-void

    .line 506
    :cond_f
    invoke-virtual {p0, p2}, Landroid/media/MediaSession2$ControllerInfo;->removeRequestedCommandSeqNumber(I)Z

    return-void

    :catchall_13
    move-exception p0

    .line 502
    :try_start_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_14 .. :try_end_15} :catchall_13

    throw p0
.end method

.method blacklist onConnect(Landroid/media/Controller2Link;IIILandroid/os/Bundle;)V
    .registers 7

    if-nez p2, :cond_8

    .line 362
    const-string p2, "android.media.key.PID"

    invoke-virtual {p5, p2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p2

    .line 364
    :cond_8
    const-string p4, "android.media.key.PACKAGE_NAME"

    invoke-virtual {p5, p4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    .line 366
    new-instance v0, Landroid/media/session/MediaSessionManager$RemoteUserInfo;

    invoke-direct {v0, p4, p2, p3}, Landroid/media/session/MediaSessionManager$RemoteUserInfo;-><init>(Ljava/lang/String;II)V

    .line 368
    const-string p2, "android.media.key.CONNECTION_HINTS"

    invoke-virtual {p5, p2}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p2

    .line 369
    const-string p3, "MediaSession2"

    if-nez p2, :cond_25

    .line 370
    const-string p2, "connectionHints shouldn\'t be null."

    invoke-static {p3, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 371
    sget-object p2, Landroid/os/Bundle;->EMPTY:Landroid/os/Bundle;

    goto :goto_32

    .line 372
    :cond_25
    invoke-static {p2}, Landroid/media/MediaSession2;->hasCustomParcelable(Landroid/os/Bundle;)Z

    move-result p4

    if-eqz p4, :cond_32

    .line 373
    const-string p2, "connectionHints contain custom parcelable. Ignoring."

    invoke-static {p3, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 374
    sget-object p2, Landroid/os/Bundle;->EMPTY:Landroid/os/Bundle;

    .line 377
    :cond_32
    :goto_32
    new-instance p3, Landroid/media/MediaSession2$ControllerInfo;

    .line 379
    invoke-virtual {p0, v0}, Landroid/media/MediaSession2;->isTrustedForMediaControl(Landroid/media/session/MediaSessionManager$RemoteUserInfo;)Z

    move-result p4

    invoke-direct {p3, v0, p4, p1, p2}, Landroid/media/MediaSession2$ControllerInfo;-><init>(Landroid/media/session/MediaSessionManager$RemoteUserInfo;ZLandroid/media/Controller2Link;Landroid/os/Bundle;)V

    .line 382
    iget-object p2, p0, Landroid/media/MediaSession2;->mCallbackExecutor:Ljava/util/concurrent/Executor;

    new-instance p4, Landroid/media/MediaSession2$$ExternalSyntheticLambda2;

    invoke-direct {p4, p0, p3, p1}, Landroid/media/MediaSession2$$ExternalSyntheticLambda2;-><init>(Landroid/media/MediaSession2;Landroid/media/MediaSession2$ControllerInfo;Landroid/media/Controller2Link;)V

    invoke-interface {p2, p4}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method blacklist onDisconnect(Landroid/media/Controller2Link;I)V
    .registers 4

    .line 448
    iget-object p2, p0, Landroid/media/MediaSession2;->mLock:Ljava/lang/Object;

    monitor-enter p2

    .line 449
    :try_start_3
    iget-object v0, p0, Landroid/media/MediaSession2;->mConnectedControllers:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/MediaSession2$ControllerInfo;

    .line 450
    monitor-exit p2
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_1a

    if-nez p1, :cond_f

    return-void

    .line 454
    :cond_f
    iget-object p2, p0, Landroid/media/MediaSession2;->mCallbackExecutor:Ljava/util/concurrent/Executor;

    new-instance v0, Landroid/media/MediaSession2$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1}, Landroid/media/MediaSession2$$ExternalSyntheticLambda3;-><init>(Landroid/media/MediaSession2;Landroid/media/MediaSession2$ControllerInfo;)V

    invoke-interface {p2, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void

    :catchall_1a
    move-exception p0

    .line 450
    :try_start_1b
    monitor-exit p2
    :try_end_1c
    .catchall {:try_start_1b .. :try_end_1c} :catchall_1a

    throw p0
.end method

.method blacklist onSessionCommand(Landroid/media/Controller2Link;ILandroid/media/Session2Command;Landroid/os/Bundle;Landroid/os/ResultReceiver;)V
    .registers 15

    if-nez p1, :cond_3

    goto :goto_12

    .line 467
    :cond_3
    iget-object v1, p0, Landroid/media/MediaSession2;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 468
    :try_start_6
    iget-object v0, p0, Landroid/media/MediaSession2;->mConnectedControllers:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object v4, p1

    check-cast v4, Landroid/media/MediaSession2$ControllerInfo;

    .line 469
    monitor-exit v1
    :try_end_10
    .catchall {:try_start_6 .. :try_end_10} :catchall_2e

    if-nez v4, :cond_13

    :goto_12
    return-void

    .line 475
    :cond_13
    iget-object p1, p0, Landroid/media/MediaSession2;->mLock:Ljava/lang/Object;

    monitor-enter p1

    .line 476
    :try_start_16
    invoke-virtual {v4, p2}, Landroid/media/MediaSession2$ControllerInfo;->addRequestedCommandSeqNumber(I)V

    .line 477
    monitor-exit p1
    :try_end_1a
    .catchall {:try_start_16 .. :try_end_1a} :catchall_2a

    .line 478
    iget-object p1, p0, Landroid/media/MediaSession2;->mCallbackExecutor:Ljava/util/concurrent/Executor;

    new-instance v2, Landroid/media/MediaSession2$$ExternalSyntheticLambda1;

    move-object v3, p0

    move v5, p2

    move-object v7, p3

    move-object v8, p4

    move-object v6, p5

    invoke-direct/range {v2 .. v8}, Landroid/media/MediaSession2$$ExternalSyntheticLambda1;-><init>(Landroid/media/MediaSession2;Landroid/media/MediaSession2$ControllerInfo;ILandroid/os/ResultReceiver;Landroid/media/Session2Command;Landroid/os/Bundle;)V

    invoke-interface {p1, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void

    :catchall_2a
    move-exception v0

    move-object p0, v0

    .line 477
    :try_start_2c
    monitor-exit p1
    :try_end_2d
    .catchall {:try_start_2c .. :try_end_2d} :catchall_2a

    throw p0

    :catchall_2e
    move-exception v0

    move-object p0, v0

    .line 469
    :try_start_30
    monitor-exit v1
    :try_end_31
    .catchall {:try_start_30 .. :try_end_31} :catchall_2e

    throw p0
.end method

.method public whitelist sendSessionCommand(Landroid/media/MediaSession2$ControllerInfo;Landroid/media/Session2Command;Landroid/os/Bundle;)Ljava/lang/Object;
    .registers 6

    if-eqz p1, :cond_16

    if-eqz p2, :cond_f

    .line 219
    new-instance v0, Landroid/media/MediaSession2$1;

    iget-object v1, p0, Landroid/media/MediaSession2;->mResultHandler:Landroid/os/Handler;

    invoke-direct {v0, p0, v1, p1, p2}, Landroid/media/MediaSession2$1;-><init>(Landroid/media/MediaSession2;Landroid/os/Handler;Landroid/media/MediaSession2$ControllerInfo;Landroid/media/Session2Command;)V

    .line 228
    invoke-virtual {p1, p2, p3, v0}, Landroid/media/MediaSession2$ControllerInfo;->sendSessionCommand(Landroid/media/Session2Command;Landroid/os/Bundle;Landroid/os/ResultReceiver;)V

    return-object v0

    .line 217
    :cond_f
    const-string p0, "command shouldn\'t be null"

    invoke-static {p0}, Landroid/media/MediaSession2$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    :goto_14
    const/4 p0, 0x0

    return-object p0

    .line 214
    :cond_16
    const-string p0, "controller shouldn\'t be null"

    invoke-static {p0}, Landroid/media/MediaSession2$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_14
.end method

.method blacklist setForegroundServiceEventCallback(Landroid/media/MediaSession2$ForegroundServiceEventCallback;)V
    .registers 4

    .line 345
    iget-object v0, p0, Landroid/media/MediaSession2;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 346
    :try_start_3
    iget-object v1, p0, Landroid/media/MediaSession2;->mForegroundServiceEventCallback:Landroid/media/MediaSession2$ForegroundServiceEventCallback;

    if-ne v1, p1, :cond_b

    .line 347
    monitor-exit v0

    return-void

    :catchall_9
    move-exception p0

    goto :goto_1c

    :cond_b
    if-eqz v1, :cond_18

    if-nez p1, :cond_10

    goto :goto_18

    .line 350
    :cond_10
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "A session cannot be added to multiple services"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 352
    :cond_18
    :goto_18
    iput-object p1, p0, Landroid/media/MediaSession2;->mForegroundServiceEventCallback:Landroid/media/MediaSession2$ForegroundServiceEventCallback;

    .line 353
    monitor-exit v0

    return-void

    :goto_1c
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_3 .. :try_end_1d} :catchall_9

    throw p0
.end method

.method public whitelist setPlaybackActive(Z)V
    .registers 4

    .line 255
    iget-object v0, p0, Landroid/media/MediaSession2;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 256
    :try_start_3
    iget-boolean v1, p0, Landroid/media/MediaSession2;->mPlaybackActive:Z

    if-ne v1, p1, :cond_b

    .line 257
    monitor-exit v0

    return-void

    :catchall_9
    move-exception p0

    goto :goto_2e

    .line 259
    :cond_b
    iput-boolean p1, p0, Landroid/media/MediaSession2;->mPlaybackActive:Z

    .line 260
    iget-object v1, p0, Landroid/media/MediaSession2;->mForegroundServiceEventCallback:Landroid/media/MediaSession2$ForegroundServiceEventCallback;

    .line 261
    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_9

    if-eqz v1, :cond_15

    .line 263
    invoke-virtual {v1, p0, p1}, Landroid/media/MediaSession2$ForegroundServiceEventCallback;->onPlaybackActiveChanged(Landroid/media/MediaSession2;Z)V

    .line 265
    :cond_15
    invoke-virtual {p0}, Landroid/media/MediaSession2;->getConnectedControllers()Ljava/util/List;

    move-result-object p0

    .line 266
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/MediaSession2$ControllerInfo;

    .line 267
    invoke-virtual {v0, p1}, Landroid/media/MediaSession2$ControllerInfo;->notifyPlaybackActiveChanged(Z)V

    goto :goto_1d

    :cond_2d
    return-void

    .line 261
    :goto_2e
    :try_start_2e
    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_2e .. :try_end_2f} :catchall_9

    throw p0
.end method
