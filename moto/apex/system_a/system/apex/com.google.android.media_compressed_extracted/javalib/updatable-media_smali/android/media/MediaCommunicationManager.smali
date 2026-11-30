.class public Landroid/media/MediaCommunicationManager;
.super Ljava/lang/Object;
.source "MediaCommunicationManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/media/MediaCommunicationManager$SessionCallbackRecord;,
        Landroid/media/MediaCommunicationManager$SessionCallback;,
        Landroid/media/MediaCommunicationManager$MediaCommunicationServiceCallbackStub;
    }
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# static fields
.field private static final blacklist CURRENT_VERSION:I = 0x1

.field private static final blacklist TAG:Ljava/lang/String; = "MediaCommunicationManager"

.field private static final blacklist VERSION_1:I = 0x1


# instance fields
.field private blacklist mCallbackStub:Landroid/media/MediaCommunicationManager$MediaCommunicationServiceCallbackStub;

.field private final blacklist mContext:Landroid/content/Context;

.field private final blacklist mLock:Ljava/lang/Object;

.field private blacklist mMediaSessionManager:Landroid/media/session/MediaSessionManager;

.field private blacklist mService:Landroid/media/IMediaCommunicationService;

.field private final blacklist mTokenCallbackRecords:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Landroid/media/MediaCommunicationManager$SessionCallbackRecord;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmTokenCallbackRecords(Landroid/media/MediaCommunicationManager;)Ljava/util/concurrent/CopyOnWriteArrayList;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/media/MediaCommunicationManager;->mTokenCallbackRecords:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object p0
.end method

.method public constructor blacklist <init>(Landroid/content/Context;)V
    .registers 3

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/media/MediaCommunicationManager;->mLock:Ljava/lang/Object;

    .line 83
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Landroid/media/MediaCommunicationManager;->mTokenCallbackRecords:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 96
    invoke-static {}, Landroid/media/internal/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 99
    iput-object p1, p0, Landroid/media/MediaCommunicationManager;->mContext:Landroid/content/Context;

    return-void

    .line 97
    :cond_1a
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Android version must be S or greater."

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private blacklist getMediaSessionManager()Landroid/media/session/MediaSessionManager;
    .registers 3

    .line 247
    iget-object v0, p0, Landroid/media/MediaCommunicationManager;->mMediaSessionManager:Landroid/media/session/MediaSessionManager;

    if-nez v0, :cond_10

    .line 248
    iget-object v0, p0, Landroid/media/MediaCommunicationManager;->mContext:Landroid/content/Context;

    const-class v1, Landroid/media/session/MediaSessionManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/session/MediaSessionManager;

    iput-object v0, p0, Landroid/media/MediaCommunicationManager;->mMediaSessionManager:Landroid/media/session/MediaSessionManager;

    .line 250
    :cond_10
    iget-object p0, p0, Landroid/media/MediaCommunicationManager;->mMediaSessionManager:Landroid/media/session/MediaSessionManager;

    return-object p0
.end method

.method private blacklist getService()Landroid/media/IMediaCommunicationService;
    .registers 2

    .line 236
    iget-object v0, p0, Landroid/media/MediaCommunicationManager;->mService:Landroid/media/IMediaCommunicationService;

    if-nez v0, :cond_16

    .line 238
    invoke-static {}, Landroid/media/MediaFrameworkInitializer;->getMediaServiceManager()Landroid/media/MediaServiceManager;

    move-result-object v0

    .line 239
    invoke-virtual {v0}, Landroid/media/MediaServiceManager;->getMediaCommunicationServiceRegisterer()Landroid/media/MediaServiceManager$ServiceRegisterer;

    move-result-object v0

    .line 240
    invoke-virtual {v0}, Landroid/media/MediaServiceManager$ServiceRegisterer;->get()Landroid/os/IBinder;

    move-result-object v0

    .line 237
    invoke-static {v0}, Landroid/media/IMediaCommunicationService$Stub;->asInterface(Landroid/os/IBinder;)Landroid/media/IMediaCommunicationService;

    move-result-object v0

    iput-object v0, p0, Landroid/media/MediaCommunicationManager;->mService:Landroid/media/IMediaCommunicationService;

    .line 242
    :cond_16
    iget-object p0, p0, Landroid/media/MediaCommunicationManager;->mService:Landroid/media/IMediaCommunicationService;

    return-object p0
.end method

.method private blacklist getSession2Tokens(I)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Landroid/media/Session2Token;",
            ">;"
        }
    .end annotation

    .line 255
    :try_start_0
    invoke-direct {p0}, Landroid/media/MediaCommunicationManager;->getService()Landroid/media/IMediaCommunicationService;

    move-result-object p0

    invoke-interface {p0, p1}, Landroid/media/IMediaCommunicationService;->getSession2Tokens(I)Landroid/media/MediaParceledListSlice;

    move-result-object p0

    if-nez p0, :cond_d

    .line 256
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0

    :cond_d
    invoke-virtual {p0}, Landroid/media/MediaParceledListSlice;->getList()Ljava/util/List;

    move-result-object p0
    :try_end_11
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_11} :catch_12

    return-object p0

    :catch_12
    move-exception p0

    .line 258
    const-string p1, "MediaCommunicationManager"

    const-string v0, "Failed to get session tokens"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 260
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0
.end method


# virtual methods
.method public blacklist dispatchMediaKeyEvent(Landroid/view/KeyEvent;Z)V
    .registers 4
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .line 274
    const-string v0, "keyEvent shouldn\'t be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    if-nez p2, :cond_10

    .line 279
    invoke-direct {p0}, Landroid/media/MediaCommunicationManager;->getMediaSessionManager()Landroid/media/session/MediaSessionManager;

    move-result-object p0

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Landroid/media/session/MediaSessionManager;->dispatchMediaKeyEvent(Landroid/view/KeyEvent;Z)V

    return-void

    .line 284
    :cond_10
    :try_start_10
    invoke-direct {p0}, Landroid/media/MediaCommunicationManager;->getService()Landroid/media/IMediaCommunicationService;

    move-result-object v0

    iget-object p0, p0, Landroid/media/MediaCommunicationManager;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0, p1, p2}, Landroid/media/IMediaCommunicationService;->dispatchMediaKeyEvent(Ljava/lang/String;Landroid/view/KeyEvent;Z)V
    :try_end_1d
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1d} :catch_1e

    return-void

    :catch_1e
    move-exception p0

    .line 287
    const-string p1, "MediaCommunicationManager"

    const-string p2, "Failed to send key event."

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public whitelist getSession2Tokens()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/media/Session2Token;",
            ">;"
        }
    .end annotation

    .line 170
    invoke-static {}, Landroid/os/UserHandle;->myUserId()I

    move-result v0

    invoke-direct {p0, v0}, Landroid/media/MediaCommunicationManager;->getSession2Tokens(I)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public whitelist getVersion()I
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public blacklist isTrustedForMediaControl(Landroid/media/session/MediaSessionManager$RemoteUserInfo;)Z
    .registers 5

    .line 141
    const-string v0, "userInfo shouldn\'t be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 142
    invoke-virtual {p1}, Landroid/media/session/MediaSessionManager$RemoteUserInfo;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_d

    return v1

    .line 146
    :cond_d
    :try_start_d
    invoke-direct {p0}, Landroid/media/MediaCommunicationManager;->getService()Landroid/media/IMediaCommunicationService;

    move-result-object p0

    .line 147
    invoke-virtual {p1}, Landroid/media/session/MediaSessionManager$RemoteUserInfo;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Landroid/media/session/MediaSessionManager$RemoteUserInfo;->getPid()I

    move-result v2

    invoke-virtual {p1}, Landroid/media/session/MediaSessionManager$RemoteUserInfo;->getUid()I

    move-result p1

    .line 146
    invoke-interface {p0, v0, v2, p1}, Landroid/media/IMediaCommunicationService;->isTrusted(Ljava/lang/String;II)Z

    move-result p0
    :try_end_21
    .catch Landroid/os/RemoteException; {:try_start_d .. :try_end_21} :catch_22

    return p0

    :catch_22
    move-exception p0

    .line 149
    const-string p1, "MediaCommunicationManager"

    const-string v0, "Cannot communicate with the service."

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v1
.end method

.method public blacklist notifySession2Created(Landroid/media/Session2Token;)V
    .registers 3

    .line 116
    const-string v0, "token shouldn\'t be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 117
    invoke-virtual {p1}, Landroid/media/Session2Token;->getType()I

    move-result v0

    if-nez v0, :cond_18

    .line 121
    :try_start_b
    invoke-direct {p0}, Landroid/media/MediaCommunicationManager;->getService()Landroid/media/IMediaCommunicationService;

    move-result-object p0

    invoke-interface {p0, p1}, Landroid/media/IMediaCommunicationService;->notifySession2Created(Landroid/media/Session2Token;)V
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_12} :catch_13

    return-void

    :catch_13
    move-exception p0

    .line 123
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    return-void

    .line 118
    :cond_18
    const-string p0, "token\'s type should be TYPE_SESSION"

    invoke-static {p0}, Landroid/media/MediaSession2$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public blacklist registerSessionCallback(Ljava/util/concurrent/Executor;Landroid/media/MediaCommunicationManager$SessionCallback;)V
    .registers 6
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .line 185
    const-string v0, "executor must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 186
    const-string v0, "callback must not be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 188
    new-instance v0, Landroid/media/MediaCommunicationManager$SessionCallbackRecord;

    invoke-direct {v0, p1, p2}, Landroid/media/MediaCommunicationManager$SessionCallbackRecord;-><init>(Ljava/util/concurrent/Executor;Landroid/media/MediaCommunicationManager$SessionCallback;)V

    .line 189
    iget-object p1, p0, Landroid/media/MediaCommunicationManager;->mTokenCallbackRecords:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->addIfAbsent(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1f

    .line 190
    const-string p0, "MediaCommunicationManager"

    const-string p1, "registerSession2TokenCallback: Ignoring the same callback"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 193
    :cond_1f
    iget-object p1, p0, Landroid/media/MediaCommunicationManager;->mLock:Ljava/lang/Object;

    monitor-enter p1

    .line 194
    :try_start_22
    iget-object p2, p0, Landroid/media/MediaCommunicationManager;->mCallbackStub:Landroid/media/MediaCommunicationManager$MediaCommunicationServiceCallbackStub;

    if-nez p2, :cond_57

    .line 195
    new-instance p2, Landroid/media/MediaCommunicationManager$MediaCommunicationServiceCallbackStub;

    invoke-direct {p2, p0}, Landroid/media/MediaCommunicationManager$MediaCommunicationServiceCallbackStub;-><init>(Landroid/media/MediaCommunicationManager;)V
    :try_end_2b
    .catchall {:try_start_22 .. :try_end_2b} :catchall_4b

    .line 198
    :try_start_2b
    invoke-direct {p0}, Landroid/media/MediaCommunicationManager;->getService()Landroid/media/IMediaCommunicationService;

    move-result-object v1

    iget-object v2, p0, Landroid/media/MediaCommunicationManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, p2, v2}, Landroid/media/IMediaCommunicationService;->registerCallback(Landroid/media/IMediaCommunicationServiceCallback;Ljava/lang/String;)V

    .line 199
    iput-object p2, p0, Landroid/media/MediaCommunicationManager;->mCallbackStub:Landroid/media/MediaCommunicationManager$MediaCommunicationServiceCallbackStub;
    :try_end_3a
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_3a} :catch_3d
    .catchall {:try_start_2b .. :try_end_3a} :catchall_3b

    goto :goto_57

    :catchall_3b
    move-exception p2

    goto :goto_4d

    :catch_3d
    move-exception p2

    .line 201
    :try_start_3e
    invoke-virtual {p2}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;
    :try_end_41
    .catchall {:try_start_3e .. :try_end_41} :catchall_3b

    .line 204
    :try_start_41
    iget-object p2, p0, Landroid/media/MediaCommunicationManager;->mCallbackStub:Landroid/media/MediaCommunicationManager$MediaCommunicationServiceCallbackStub;

    if-nez p2, :cond_57

    .line 205
    iget-object p0, p0, Landroid/media/MediaCommunicationManager;->mTokenCallbackRecords:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    goto :goto_57

    :catchall_4b
    move-exception p0

    goto :goto_59

    .line 204
    :goto_4d
    iget-object v1, p0, Landroid/media/MediaCommunicationManager;->mCallbackStub:Landroid/media/MediaCommunicationManager$MediaCommunicationServiceCallbackStub;

    if-nez v1, :cond_56

    .line 205
    iget-object p0, p0, Landroid/media/MediaCommunicationManager;->mTokenCallbackRecords:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 207
    :cond_56
    throw p2

    .line 209
    :cond_57
    :goto_57
    monitor-exit p1

    return-void

    :goto_59
    monitor-exit p1
    :try_end_5a
    .catchall {:try_start_41 .. :try_end_5a} :catchall_4b

    throw p0
.end method

.method public blacklist unregisterSessionCallback(Landroid/media/MediaCommunicationManager$SessionCallback;)V
    .registers 6
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .line 218
    iget-object v0, p0, Landroid/media/MediaCommunicationManager;->mTokenCallbackRecords:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v1, Landroid/media/MediaCommunicationManager$SessionCallbackRecord;

    const/4 v2, 0x0

    invoke-direct {v1, v2, p1}, Landroid/media/MediaCommunicationManager$SessionCallbackRecord;-><init>(Ljava/util/concurrent/Executor;Landroid/media/MediaCommunicationManager$SessionCallback;)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_16

    .line 220
    const-string p0, "MediaCommunicationManager"

    const-string p1, "unregisterSession2TokenCallback: Ignoring an unknown callback."

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 223
    :cond_16
    iget-object p1, p0, Landroid/media/MediaCommunicationManager;->mLock:Ljava/lang/Object;

    monitor-enter p1

    .line 224
    :try_start_19
    iget-object v0, p0, Landroid/media/MediaCommunicationManager;->mCallbackStub:Landroid/media/MediaCommunicationManager$MediaCommunicationServiceCallbackStub;

    if-eqz v0, :cond_3b

    iget-object v0, p0, Landroid/media/MediaCommunicationManager;->mTokenCallbackRecords:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->isEmpty()Z

    move-result v0
    :try_end_23
    .catchall {:try_start_19 .. :try_end_23} :catchall_2f

    if-eqz v0, :cond_3b

    .line 226
    :try_start_25
    invoke-direct {p0}, Landroid/media/MediaCommunicationManager;->getService()Landroid/media/IMediaCommunicationService;

    move-result-object v0

    iget-object v1, p0, Landroid/media/MediaCommunicationManager;->mCallbackStub:Landroid/media/MediaCommunicationManager$MediaCommunicationServiceCallbackStub;

    invoke-interface {v0, v1}, Landroid/media/IMediaCommunicationService;->unregisterCallback(Landroid/media/IMediaCommunicationServiceCallback;)V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_25 .. :try_end_2e} :catch_31
    .catchall {:try_start_25 .. :try_end_2e} :catchall_2f

    goto :goto_39

    :catchall_2f
    move-exception p0

    goto :goto_3d

    :catch_31
    move-exception v0

    .line 228
    :try_start_32
    const-string v1, "MediaCommunicationManager"

    const-string v3, "Failed to unregister callback."

    invoke-static {v1, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 230
    :goto_39
    iput-object v2, p0, Landroid/media/MediaCommunicationManager;->mCallbackStub:Landroid/media/MediaCommunicationManager$MediaCommunicationServiceCallbackStub;

    .line 232
    :cond_3b
    monitor-exit p1

    return-void

    :goto_3d
    monitor-exit p1
    :try_end_3e
    .catchall {:try_start_32 .. :try_end_3e} :catchall_2f

    throw p0
.end method
