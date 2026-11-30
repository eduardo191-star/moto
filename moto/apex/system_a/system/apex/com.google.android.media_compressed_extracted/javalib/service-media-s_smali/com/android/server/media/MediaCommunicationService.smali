.class public Lcom/android/server/media/MediaCommunicationService;
.super Lcom/android/server/SystemService;
.source "MediaCommunicationService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/media/MediaCommunicationService$Stub;,
        Lcom/android/server/media/MediaCommunicationService$FullUserRecord;,
        Lcom/android/server/media/MediaCommunicationService$CallbackRecord;,
        Lcom/android/server/media/MediaCommunicationService$Session2Record;
    }
.end annotation


# static fields
.field private static final DEBUG:Z

.field private static final TAG:Ljava/lang/String; = "MediaCommunicationSrv"


# instance fields
.field final mCallbackRecords:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/server/media/MediaCommunicationService$CallbackRecord;",
            ">;"
        }
    .end annotation
.end field

.field final mContext:Landroid/content/Context;

.field private final mFullUserIds:Landroid/util/SparseIntArray;

.field final mHandler:Landroid/os/Handler;

.field final mLock:Ljava/lang/Object;

.field final mNotificationManager:Landroid/app/NotificationManager;

.field final mRecordExecutor:Ljava/util/concurrent/Executor;

.field mSessionManager:Landroid/media/session/MediaSessionManager;

.field private final mUserRecords:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/android/server/media/MediaCommunicationService$FullUserRecord;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$mgetFullUserRecordLocked(Lcom/android/server/media/MediaCommunicationService;I)Lcom/android/server/media/MediaCommunicationService$FullUserRecord;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/media/MediaCommunicationService;->getFullUserRecordLocked(I)Lcom/android/server/media/MediaCommunicationService$FullUserRecord;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mhasMediaControlPermission(Lcom/android/server/media/MediaCommunicationService;II)Z
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/media/MediaCommunicationService;->hasMediaControlPermission(II)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mremoveSessionRecord(Lcom/android/server/media/MediaCommunicationService;Lcom/android/server/media/MediaCommunicationService$Session2Record;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/media/MediaCommunicationService;->removeSessionRecord(Lcom/android/server/media/MediaCommunicationService$Session2Record;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEBUG()Z
    .registers 1

    .line 0
    sget-boolean v0, Lcom/android/server/media/MediaCommunicationService;->DEBUG:Z

    return v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 73
    const-string v0, "MediaCommunicationSrv"

    const/4 v1, 0x3

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    sput-boolean v0, Lcom/android/server/media/MediaCommunicationService;->DEBUG:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 92
    invoke-direct {p0, p1}, Lcom/android/server/SystemService;-><init>(Landroid/content/Context;)V

    .line 77
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/media/MediaCommunicationService;->mLock:Ljava/lang/Object;

    .line 78
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/server/media/MediaCommunicationService;->mHandler:Landroid/os/Handler;

    .line 80
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/media/MediaCommunicationService;->mFullUserIds:Landroid/util/SparseIntArray;

    .line 82
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/media/MediaCommunicationService;->mUserRecords:Landroid/util/SparseArray;

    .line 85
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/media/MediaCommunicationService;->mRecordExecutor:Ljava/util/concurrent/Executor;

    .line 86
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/media/MediaCommunicationService;->mCallbackRecords:Ljava/util/ArrayList;

    .line 93
    iput-object p1, p0, Lcom/android/server/media/MediaCommunicationService;->mContext:Landroid/content/Context;

    .line 94
    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/NotificationManager;

    iput-object p1, p0, Lcom/android/server/media/MediaCommunicationService;->mNotificationManager:Landroid/app/NotificationManager;

    return-void
.end method

.method private getFullUserRecordLocked(I)Lcom/android/server/media/MediaCommunicationService$FullUserRecord;
    .registers 4

    .line 175
    iget-object v0, p0, Lcom/android/server/media/MediaCommunicationService;->mFullUserIds:Landroid/util/SparseIntArray;

    const/4 v1, -0x1

    invoke-virtual {v0, p1, v1}, Landroid/util/SparseIntArray;->get(II)I

    move-result p1

    if-gez p1, :cond_b

    const/4 p0, 0x0

    return-object p0

    .line 179
    :cond_b
    iget-object p0, p0, Lcom/android/server/media/MediaCommunicationService;->mUserRecords:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/media/MediaCommunicationService$FullUserRecord;

    return-object p0
.end method

.method private hasMediaControlPermission(II)Z
    .registers 4

    const/16 v0, 0x3e8

    if-eq p2, v0, :cond_2d

    .line 186
    iget-object p0, p0, Lcom/android/server/media/MediaCommunicationService;->mContext:Landroid/content/Context;

    const-string v0, "android.permission.MEDIA_CONTENT_CONTROL"

    invoke-virtual {p0, v0, p1, p2}, Landroid/content/Context;->checkPermission(Ljava/lang/String;II)I

    move-result p0

    if-nez p0, :cond_f

    goto :goto_2d

    .line 190
    :cond_f
    sget-boolean p0, Lcom/android/server/media/MediaCommunicationService;->DEBUG:Z

    if-eqz p0, :cond_2b

    .line 191
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "uid("

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ") hasn\'t granted MEDIA_CONTENT_CONTROL"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "MediaCommunicationSrv"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2b
    const/4 p0, 0x0

    return p0

    :cond_2d
    :goto_2d
    const/4 p0, 0x1

    return p0
.end method

.method static isMediaSessionKey(I)Z
    .registers 2

    .line 0
    const/16 v0, 0x4f

    if-eq p0, v0, :cond_15

    const/16 v0, 0x82

    if-eq p0, v0, :cond_15

    const/16 v0, 0x7e

    if-eq p0, v0, :cond_15

    const/16 v0, 0x7f

    if-eq p0, v0, :cond_15

    packed-switch p0, :pswitch_data_18

    const/4 p0, 0x0

    return p0

    :cond_15
    :pswitch_15
    const/4 p0, 0x1

    return p0

    nop

    :pswitch_data_18
    .packed-switch 0x55
        :pswitch_15
        :pswitch_15
        :pswitch_15
        :pswitch_15
        :pswitch_15
        :pswitch_15
        :pswitch_15
    .end packed-switch
.end method

.method private removeSessionRecord(Lcom/android/server/media/MediaCommunicationService$Session2Record;)V
    .registers 3

    .line 277
    sget-boolean p0, Lcom/android/server/media/MediaCommunicationService;->DEBUG:Z

    if-eqz p0, :cond_17

    .line 278
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Removing "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "MediaCommunicationSrv"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 281
    :cond_17
    invoke-virtual {p1}, Lcom/android/server/media/MediaCommunicationService$Session2Record;->getFullUser()Lcom/android/server/media/MediaCommunicationService$FullUserRecord;

    move-result-object p0

    if-eqz p0, :cond_20

    .line 283
    invoke-static {p0, p1}, Lcom/android/server/media/MediaCommunicationService$FullUserRecord;->-$$Nest$mremoveSession(Lcom/android/server/media/MediaCommunicationService$FullUserRecord;Lcom/android/server/media/MediaCommunicationService$Session2Record;)V

    :cond_20
    return-void
.end method

.method private updateUser()V
    .registers 8

    .line 197
    iget-object v0, p0, Lcom/android/server/media/MediaCommunicationService;->mContext:Landroid/content/Context;

    const-class v1, Landroid/os/UserManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/UserManager;

    const/4 v1, 0x0

    .line 198
    invoke-virtual {v0, v1}, Landroid/os/UserManager;->getUserHandles(Z)Ljava/util/List;

    move-result-object v1

    .line 200
    iget-object v2, p0, Lcom/android/server/media/MediaCommunicationService;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 201
    :try_start_12
    iget-object v3, p0, Lcom/android/server/media/MediaCommunicationService;->mFullUserIds:Landroid/util/SparseIntArray;

    invoke-virtual {v3}, Landroid/util/SparseIntArray;->clear()V

    if-eqz v1, :cond_69

    .line 203
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1d
    :goto_1d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_69

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/UserHandle;

    .line 204
    invoke-virtual {v0, v3}, Landroid/os/UserManager;->getProfileParent(Landroid/os/UserHandle;)Landroid/os/UserHandle;

    move-result-object v4
    :try_end_2d
    .catchall {:try_start_12 .. :try_end_2d} :catchall_3d

    .line 208
    iget-object v5, p0, Lcom/android/server/media/MediaCommunicationService;->mFullUserIds:Landroid/util/SparseIntArray;

    if-eqz v4, :cond_3f

    .line 206
    :try_start_31
    invoke-virtual {v3}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v3

    invoke-virtual {v4}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v4

    invoke-virtual {v5, v3, v4}, Landroid/util/SparseIntArray;->put(II)V

    goto :goto_1d

    :catchall_3d
    move-exception p0

    goto :goto_9e

    .line 208
    :cond_3f
    invoke-virtual {v3}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v4

    invoke-virtual {v3}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v6

    invoke-virtual {v5, v4, v6}, Landroid/util/SparseIntArray;->put(II)V

    .line 209
    iget-object v4, p0, Lcom/android/server/media/MediaCommunicationService;->mUserRecords:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_1d

    .line 210
    iget-object v4, p0, Lcom/android/server/media/MediaCommunicationService;->mUserRecords:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v5

    new-instance v6, Lcom/android/server/media/MediaCommunicationService$FullUserRecord;

    .line 211
    invoke-virtual {v3}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v3

    invoke-direct {v6, p0, v3}, Lcom/android/server/media/MediaCommunicationService$FullUserRecord;-><init>(Lcom/android/server/media/MediaCommunicationService;I)V

    .line 210
    invoke-virtual {v4, v5, v6}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_1d

    .line 217
    :cond_69
    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result v0

    .line 218
    iget-object v1, p0, Lcom/android/server/media/MediaCommunicationService;->mUserRecords:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/media/MediaCommunicationService$FullUserRecord;

    if-nez v1, :cond_97

    .line 220
    const-string v1, "MediaCommunicationSrv"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Cannot find FullUserInfo for the current user "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 221
    new-instance v1, Lcom/android/server/media/MediaCommunicationService$FullUserRecord;

    invoke-direct {v1, p0, v0}, Lcom/android/server/media/MediaCommunicationService$FullUserRecord;-><init>(Lcom/android/server/media/MediaCommunicationService;I)V

    .line 222
    iget-object v3, p0, Lcom/android/server/media/MediaCommunicationService;->mUserRecords:Landroid/util/SparseArray;

    invoke-virtual {v3, v0, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 224
    :cond_97
    iget-object p0, p0, Lcom/android/server/media/MediaCommunicationService;->mFullUserIds:Landroid/util/SparseIntArray;

    invoke-virtual {p0, v0, v0}, Landroid/util/SparseIntArray;->put(II)V

    .line 225
    monitor-exit v2

    return-void

    :goto_9e
    monitor-exit v2
    :try_end_9f
    .catchall {:try_start_31 .. :try_end_9f} :catchall_3d

    throw p0
.end method


# virtual methods
.method dispatchSession2Changed(I)V
    .registers 12

    .line 248
    iget-object v0, p0, Lcom/android/server/media/MediaCommunicationService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 249
    :try_start_3
    sget-object v1, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {v1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/android/server/media/MediaCommunicationService;->getSession2TokensLocked(I)Ljava/util/ArrayList;

    move-result-object v1

    .line 250
    invoke-virtual {p0, p1}, Lcom/android/server/media/MediaCommunicationService;->getSession2TokensLocked(I)Ljava/util/ArrayList;

    move-result-object v2

    .line 252
    iget-object p0, p0, Lcom/android/server/media/MediaCommunicationService;->mCallbackRecords:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    move v5, v4

    :cond_19
    :goto_19
    if-ge v5, v3, :cond_85

    invoke-virtual {p0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    check-cast v6, Lcom/android/server/media/MediaCommunicationService$CallbackRecord;

    .line 253
    invoke-static {v6}, Lcom/android/server/media/MediaCommunicationService$CallbackRecord;->-$$Nest$fgetmUserId(Lcom/android/server/media/MediaCommunicationService$CallbackRecord;)I

    move-result v7

    sget-object v8, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {v8}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v8
    :try_end_2d
    .catchall {:try_start_3 .. :try_end_2d} :catchall_3f

    if-ne v7, v8, :cond_58

    .line 255
    :try_start_2f
    new-instance v7, Landroid/media/MediaParceledListSlice;

    invoke-direct {v7, v1}, Landroid/media/MediaParceledListSlice;-><init>(Ljava/util/List;)V

    .line 257
    invoke-virtual {v7, v4}, Landroid/media/MediaParceledListSlice;->setInlineCountLimit(I)V

    .line 258
    invoke-static {v6}, Lcom/android/server/media/MediaCommunicationService$CallbackRecord;->-$$Nest$fgetmCallback(Lcom/android/server/media/MediaCommunicationService$CallbackRecord;)Landroid/media/IMediaCommunicationServiceCallback;

    move-result-object v8

    invoke-interface {v8, v7}, Landroid/media/IMediaCommunicationServiceCallback;->onSession2Changed(Landroid/media/MediaParceledListSlice;)V
    :try_end_3e
    .catch Landroid/os/RemoteException; {:try_start_2f .. :try_end_3e} :catch_41
    .catchall {:try_start_2f .. :try_end_3e} :catchall_3f

    goto :goto_19

    :catchall_3f
    move-exception p0

    goto :goto_87

    .line 260
    :catch_41
    :try_start_41
    const-string v7, "MediaCommunicationSrv"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Failed to notify session2 tokens changed "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v7, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_19

    .line 262
    :cond_58
    invoke-static {v6}, Lcom/android/server/media/MediaCommunicationService$CallbackRecord;->-$$Nest$fgetmUserId(Lcom/android/server/media/MediaCommunicationService$CallbackRecord;)I

    move-result v7
    :try_end_5c
    .catchall {:try_start_41 .. :try_end_5c} :catchall_3f

    if-ne v7, p1, :cond_19

    .line 264
    :try_start_5e
    new-instance v7, Landroid/media/MediaParceledListSlice;

    invoke-direct {v7, v2}, Landroid/media/MediaParceledListSlice;-><init>(Ljava/util/List;)V

    .line 266
    invoke-virtual {v7, v4}, Landroid/media/MediaParceledListSlice;->setInlineCountLimit(I)V

    .line 267
    invoke-static {v6}, Lcom/android/server/media/MediaCommunicationService$CallbackRecord;->-$$Nest$fgetmCallback(Lcom/android/server/media/MediaCommunicationService$CallbackRecord;)Landroid/media/IMediaCommunicationServiceCallback;

    move-result-object v8

    invoke-interface {v8, v7}, Landroid/media/IMediaCommunicationServiceCallback;->onSession2Changed(Landroid/media/MediaParceledListSlice;)V
    :try_end_6d
    .catch Landroid/os/RemoteException; {:try_start_5e .. :try_end_6d} :catch_6e
    .catchall {:try_start_5e .. :try_end_6d} :catchall_3f

    goto :goto_19

    .line 269
    :catch_6e
    :try_start_6e
    const-string v7, "MediaCommunicationSrv"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Failed to notify session2 tokens changed "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v7, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_19

    .line 273
    :cond_85
    monitor-exit v0

    return-void

    :goto_87
    monitor-exit v0
    :try_end_88
    .catchall {:try_start_6e .. :try_end_88} :catchall_3f

    throw p0
.end method

.method dispatchSession2Created(Landroid/media/Session2Token;I)V
    .registers 10

    .line 229
    iget-object v0, p0, Lcom/android/server/media/MediaCommunicationService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 230
    :try_start_3
    iget-object p0, p0, Lcom/android/server/media/MediaCommunicationService;->mCallbackRecords:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_a
    if-ge v2, v1, :cond_54

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Lcom/android/server/media/MediaCommunicationService$CallbackRecord;

    .line 231
    invoke-static {v3}, Lcom/android/server/media/MediaCommunicationService$CallbackRecord;->-$$Nest$fgetmUserId(Lcom/android/server/media/MediaCommunicationService$CallbackRecord;)I

    move-result v4

    sget-object v5, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {v5}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v5

    if-eq v4, v5, :cond_35

    invoke-static {v3}, Lcom/android/server/media/MediaCommunicationService$CallbackRecord;->-$$Nest$fgetmUserId(Lcom/android/server/media/MediaCommunicationService$CallbackRecord;)I

    move-result v4

    .line 232
    invoke-virtual {p1}, Landroid/media/Session2Token;->getUid()I

    move-result v5

    invoke-static {v5}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v5

    invoke-virtual {v5}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v5
    :try_end_30
    .catchall {:try_start_3 .. :try_end_30} :catchall_33

    if-eq v4, v5, :cond_35

    goto :goto_a

    :catchall_33
    move-exception p0

    goto :goto_56

    .line 236
    :cond_35
    :try_start_35
    invoke-static {v3}, Lcom/android/server/media/MediaCommunicationService$CallbackRecord;->-$$Nest$fgetmCallback(Lcom/android/server/media/MediaCommunicationService$CallbackRecord;)Landroid/media/IMediaCommunicationServiceCallback;

    move-result-object v4

    invoke-interface {v4, p1, p2}, Landroid/media/IMediaCommunicationServiceCallback;->onSession2Created(Landroid/media/Session2Token;I)V
    :try_end_3c
    .catch Landroid/os/RemoteException; {:try_start_35 .. :try_end_3c} :catch_3d
    .catchall {:try_start_35 .. :try_end_3c} :catchall_33

    goto :goto_a

    .line 238
    :catch_3d
    :try_start_3d
    const-string v4, "MediaCommunicationSrv"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Failed to notify session2 token created "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_a

    .line 241
    :cond_54
    monitor-exit v0

    return-void

    :goto_56
    monitor-exit v0
    :try_end_57
    .catchall {:try_start_3d .. :try_end_57} :catchall_33

    throw p0
.end method

.method findCallbackRecordLocked(Landroid/media/IMediaCommunicationServiceCallback;)Lcom/android/server/media/MediaCommunicationService$CallbackRecord;
    .registers 8

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    .line 150
    :cond_4
    iget-object p0, p0, Lcom/android/server/media/MediaCommunicationService;->mCallbackRecords:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :cond_b
    if-ge v2, v1, :cond_28

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Lcom/android/server/media/MediaCommunicationService$CallbackRecord;

    .line 151
    invoke-interface {p1}, Landroid/media/IMediaCommunicationServiceCallback;->asBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v3}, Lcom/android/server/media/MediaCommunicationService$CallbackRecord;->-$$Nest$fgetmCallback(Lcom/android/server/media/MediaCommunicationService$CallbackRecord;)Landroid/media/IMediaCommunicationServiceCallback;

    move-result-object v5

    invoke-interface {v5}, Landroid/media/IMediaCommunicationServiceCallback;->asBinder()Landroid/os/IBinder;

    move-result-object v5

    invoke-static {v4, v5}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_b

    return-object v3

    :cond_28
    return-object v0
.end method

.method getSession2TokensLocked(I)Ljava/util/ArrayList;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/ArrayList<",
            "Landroid/media/Session2Token;",
            ">;"
        }
    .end annotation

    .line 159
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 160
    sget-object v1, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {v1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v1

    if-ne p1, v1, :cond_28

    .line 161
    iget-object p1, p0, Lcom/android/server/media/MediaCommunicationService;->mUserRecords:Landroid/util/SparseArray;

    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result p1

    const/4 v1, 0x0

    :goto_14
    if-ge v1, p1, :cond_35

    .line 163
    iget-object v2, p0, Lcom/android/server/media/MediaCommunicationService;->mUserRecords:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/media/MediaCommunicationService$FullUserRecord;

    invoke-virtual {v2}, Lcom/android/server/media/MediaCommunicationService$FullUserRecord;->getAllSession2Tokens()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_14

    .line 166
    :cond_28
    invoke-direct {p0, p1}, Lcom/android/server/media/MediaCommunicationService;->getFullUserRecordLocked(I)Lcom/android/server/media/MediaCommunicationService$FullUserRecord;

    move-result-object p0

    if-eqz p0, :cond_35

    .line 168
    invoke-virtual {p0, p1}, Lcom/android/server/media/MediaCommunicationService$FullUserRecord;->getSession2Tokens(I)Ljava/util/List;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :cond_35
    return-object v0
.end method

.method public onBootPhase(I)V
    .registers 3

    .line 105
    invoke-super {p0, p1}, Lcom/android/server/SystemService;->onBootPhase(I)V

    const/16 v0, 0x3e8

    if-eq p1, v0, :cond_8

    return-void

    .line 109
    :cond_8
    iget-object p1, p0, Lcom/android/server/media/MediaCommunicationService;->mContext:Landroid/content/Context;

    const-class v0, Landroid/media/session/MediaSessionManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/session/MediaSessionManager;

    iput-object p1, p0, Lcom/android/server/media/MediaCommunicationService;->mSessionManager:Landroid/media/session/MediaSessionManager;

    return-void
.end method

.method onSessionPlaybackStateChanged(Lcom/android/server/media/MediaCommunicationService$Session2Record;Z)V
    .registers 4

    .line 288
    invoke-virtual {p1}, Lcom/android/server/media/MediaCommunicationService$Session2Record;->getFullUser()Lcom/android/server/media/MediaCommunicationService$FullUserRecord;

    move-result-object p0

    if-eqz p0, :cond_11

    .line 289
    invoke-virtual {p0, p1}, Lcom/android/server/media/MediaCommunicationService$FullUserRecord;->containsSession(Lcom/android/server/media/MediaCommunicationService$Session2Record;)Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_11

    .line 293
    :cond_d
    invoke-virtual {p0, p1, p2}, Lcom/android/server/media/MediaCommunicationService$FullUserRecord;->onPlaybackStateChanged(Lcom/android/server/media/MediaCommunicationService$Session2Record;Z)V

    return-void

    .line 290
    :cond_11
    :goto_11
    const-string p0, "MediaCommunicationSrv"

    const-string p1, "Unknown session changed playback state. Ignoring."

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onStart()V
    .registers 3

    .line 99
    new-instance v0, Lcom/android/server/media/MediaCommunicationService$Stub;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/media/MediaCommunicationService$Stub;-><init>(Lcom/android/server/media/MediaCommunicationService;Lcom/android/server/media/MediaCommunicationService-IA;)V

    const-string v1, "media_communication"

    invoke-virtual {p0, v1, v0}, Lcom/android/server/SystemService;->publishBinderService(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 100
    invoke-direct {p0}, Lcom/android/server/media/MediaCommunicationService;->updateUser()V

    return-void
.end method

.method public onUserStarting(Lcom/android/server/SystemService$TargetUser;)V
    .registers 4

    .line 116
    sget-boolean v0, Lcom/android/server/media/MediaCommunicationService;->DEBUG:Z

    if-eqz v0, :cond_17

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onUserStarting: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "MediaCommunicationSrv"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 117
    :cond_17
    invoke-direct {p0}, Lcom/android/server/media/MediaCommunicationService;->updateUser()V

    return-void
.end method

.method public onUserStopped(Lcom/android/server/SystemService$TargetUser;)V
    .registers 5

    .line 128
    invoke-virtual {p1}, Lcom/android/server/SystemService$TargetUser;->getUserHandle()Landroid/os/UserHandle;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p1

    .line 130
    sget-boolean v0, Lcom/android/server/media/MediaCommunicationService;->DEBUG:Z

    if-eqz v0, :cond_1f

    const-string v0, "MediaCommunicationSrv"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onUserStopped: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 131
    :cond_1f
    iget-object v0, p0, Lcom/android/server/media/MediaCommunicationService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 132
    :try_start_22
    invoke-direct {p0, p1}, Lcom/android/server/media/MediaCommunicationService;->getFullUserRecordLocked(I)Lcom/android/server/media/MediaCommunicationService$FullUserRecord;

    move-result-object v1

    if-eqz v1, :cond_3c

    .line 134
    invoke-virtual {v1}, Lcom/android/server/media/MediaCommunicationService$FullUserRecord;->getFullUserId()I

    move-result v2

    if-ne v2, p1, :cond_39

    .line 135
    invoke-virtual {v1}, Lcom/android/server/media/MediaCommunicationService$FullUserRecord;->destroyAllSessions()V

    .line 136
    iget-object v1, p0, Lcom/android/server/media/MediaCommunicationService;->mUserRecords:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->remove(I)V

    goto :goto_3c

    :catchall_37
    move-exception p0

    goto :goto_41

    .line 138
    :cond_39
    invoke-virtual {v1, p1}, Lcom/android/server/media/MediaCommunicationService$FullUserRecord;->destroySessionsForUser(I)V

    .line 141
    :cond_3c
    :goto_3c
    monitor-exit v0
    :try_end_3d
    .catchall {:try_start_22 .. :try_end_3d} :catchall_37

    .line 142
    invoke-direct {p0}, Lcom/android/server/media/MediaCommunicationService;->updateUser()V

    return-void

    .line 141
    :goto_41
    :try_start_41
    monitor-exit v0
    :try_end_42
    .catchall {:try_start_41 .. :try_end_42} :catchall_37

    throw p0
.end method

.method public onUserSwitching(Lcom/android/server/SystemService$TargetUser;Lcom/android/server/SystemService$TargetUser;)V
    .registers 4

    .line 122
    sget-boolean p1, Lcom/android/server/media/MediaCommunicationService;->DEBUG:Z

    if-eqz p1, :cond_17

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "onUserSwitching: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "MediaCommunicationSrv"

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 123
    :cond_17
    invoke-direct {p0}, Lcom/android/server/media/MediaCommunicationService;->updateUser()V

    return-void
.end method
