.class public Lcom/android/server/art/ArtdRefCache;
.super Ljava/lang/Object;
.source "ArtdRefCache.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/ArtdRefCache$Injector;,
        Lcom/android/server/art/ArtdRefCache$CacheDeathRecipient;,
        Lcom/android/server/art/ArtdRefCache$Pin;
    }
.end annotation


# static fields
.field public static final CACHE_TIMEOUT_MS:J = 0x3a98L

.field private static sInstance:Lcom/android/server/art/ArtdRefCache;


# instance fields
.field private mArtd:Lcom/android/server/art/IArtd;

.field private final mDebouncer:Lcom/android/server/art/Debouncer;

.field private final mInjector:Lcom/android/server/art/ArtdRefCache$Injector;

.field private final mLock:Ljava/lang/Object;

.field private mPinCount:I


# direct methods
.method public static synthetic $r8$lambda$D7HOYUzY9EeBoXJ2Yw6cGoOky5o(Lcom/android/server/art/ArtdRefCache;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/art/ArtdRefCache;->dropIfNoPin()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmArtd(Lcom/android/server/art/ArtdRefCache;)Lcom/android/server/art/IArtd;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/art/ArtdRefCache;->mArtd:Lcom/android/server/art/IArtd;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLock(Lcom/android/server/art/ArtdRefCache;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/art/ArtdRefCache;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPinCount(Lcom/android/server/art/ArtdRefCache;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/art/ArtdRefCache;->mPinCount:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmArtd(Lcom/android/server/art/ArtdRefCache;Lcom/android/server/art/IArtd;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/art/ArtdRefCache;->mArtd:Lcom/android/server/art/IArtd;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmPinCount(Lcom/android/server/art/ArtdRefCache;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/art/ArtdRefCache;->mPinCount:I

    return-void
.end method

.method static bridge synthetic -$$Nest$mdelayedDropIfNoPinLocked(Lcom/android/server/art/ArtdRefCache;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/art/ArtdRefCache;->delayedDropIfNoPinLocked()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 71
    new-instance v0, Lcom/android/server/art/ArtdRefCache$Injector;

    invoke-direct {v0}, Lcom/android/server/art/ArtdRefCache$Injector;-><init>()V

    invoke-direct {p0, v0}, Lcom/android/server/art/ArtdRefCache;-><init>(Lcom/android/server/art/ArtdRefCache$Injector;)V

    return-void
.end method

.method public constructor <init>(Lcom/android/server/art/ArtdRefCache$Injector;)V
    .registers 6

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/art/ArtdRefCache;->mLock:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 67
    iput v0, p0, Lcom/android/server/art/ArtdRefCache;->mPinCount:I

    const/4 v0, 0x0

    .line 68
    iput-object v0, p0, Lcom/android/server/art/ArtdRefCache;->mArtd:Lcom/android/server/art/IArtd;

    .line 76
    iput-object p1, p0, Lcom/android/server/art/ArtdRefCache;->mInjector:Lcom/android/server/art/ArtdRefCache$Injector;

    .line 77
    new-instance v0, Lcom/android/server/art/Debouncer;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/android/server/art/ArtdRefCache$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1}, Lcom/android/server/art/ArtdRefCache$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/art/ArtdRefCache$Injector;)V

    const-wide/16 v2, 0x3a98

    invoke-direct {v0, v2, v3, v1}, Lcom/android/server/art/Debouncer;-><init>(JLjava/util/function/Supplier;)V

    iput-object v0, p0, Lcom/android/server/art/ArtdRefCache;->mDebouncer:Lcom/android/server/art/Debouncer;

    return-void
.end method

.method private delayedDropIfNoPinLocked()V
    .registers 3

    .line 133
    iget v0, p0, Lcom/android/server/art/ArtdRefCache;->mPinCount:I

    if-nez v0, :cond_e

    .line 140
    iget-object v0, p0, Lcom/android/server/art/ArtdRefCache;->mDebouncer:Lcom/android/server/art/Debouncer;

    new-instance v1, Lcom/android/server/art/ArtdRefCache$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/android/server/art/ArtdRefCache$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/art/ArtdRefCache;)V

    invoke-virtual {v0, v1}, Lcom/android/server/art/Debouncer;->maybeRunAsync(Ljava/lang/Runnable;)V

    :cond_e
    return-void
.end method

.method private dropIfNoPin()V
    .registers 3

    .line 145
    iget-object v0, p0, Lcom/android/server/art/ArtdRefCache;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 146
    :try_start_3
    iget v1, p0, Lcom/android/server/art/ArtdRefCache;->mPinCount:I

    if-nez v1, :cond_d

    const/4 v1, 0x0

    .line 147
    iput-object v1, p0, Lcom/android/server/art/ArtdRefCache;->mArtd:Lcom/android/server/art/IArtd;

    goto :goto_d

    :catchall_b
    move-exception p0

    goto :goto_f

    .line 149
    :cond_d
    :goto_d
    monitor-exit v0

    return-void

    :goto_f
    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_b

    throw p0
.end method

.method public static declared-synchronized getInstance()Lcom/android/server/art/ArtdRefCache;
    .registers 2

    const-class v0, Lcom/android/server/art/ArtdRefCache;

    monitor-enter v0

    .line 82
    :try_start_3
    sget-object v1, Lcom/android/server/art/ArtdRefCache;->sInstance:Lcom/android/server/art/ArtdRefCache;

    if-nez v1, :cond_11

    .line 83
    new-instance v1, Lcom/android/server/art/ArtdRefCache;

    invoke-direct {v1}, Lcom/android/server/art/ArtdRefCache;-><init>()V

    sput-object v1, Lcom/android/server/art/ArtdRefCache;->sInstance:Lcom/android/server/art/ArtdRefCache;

    goto :goto_11

    :catchall_f
    move-exception v1

    goto :goto_15

    .line 85
    :cond_11
    :goto_11
    sget-object v1, Lcom/android/server/art/ArtdRefCache;->sInstance:Lcom/android/server/art/ArtdRefCache;
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_f

    monitor-exit v0

    return-object v1

    :goto_15
    :try_start_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_15 .. :try_end_16} :catchall_f

    throw v1
.end method


# virtual methods
.method public getArtd()Lcom/android/server/art/IArtd;
    .registers 6

    .line 96
    iget-object v0, p0, Lcom/android/server/art/ArtdRefCache;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 97
    :try_start_3
    iget-object v1, p0, Lcom/android/server/art/ArtdRefCache;->mArtd:Lcom/android/server/art/IArtd;

    if-nez v1, :cond_26

    .line 98
    iget-object v1, p0, Lcom/android/server/art/ArtdRefCache;->mInjector:Lcom/android/server/art/ArtdRefCache$Injector;

    invoke-virtual {v1}, Lcom/android/server/art/ArtdRefCache$Injector;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object v1
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_1e

    .line 101
    :try_start_d
    invoke-interface {v1}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v2

    new-instance v3, Lcom/android/server/art/ArtdRefCache$CacheDeathRecipient;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/android/server/art/ArtdRefCache$CacheDeathRecipient;-><init>(Lcom/android/server/art/ArtdRefCache;Lcom/android/server/art/ArtdRefCache-IA;)V

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    .line 103
    iput-object v1, p0, Lcom/android/server/art/ArtdRefCache;->mArtd:Lcom/android/server/art/IArtd;
    :try_end_1d
    .catch Landroid/os/RemoteException; {:try_start_d .. :try_end_1d} :catch_20
    .catchall {:try_start_d .. :try_end_1d} :catchall_1e

    goto :goto_26

    :catchall_1e
    move-exception p0

    goto :goto_2d

    :catch_20
    move-exception p0

    .line 105
    :try_start_21
    invoke-static {p0}, Lcom/android/server/art/Utils;->logArtdException(Landroid/os/RemoteException;)V

    .line 107
    monitor-exit v0

    return-object v1

    .line 110
    :cond_26
    :goto_26
    invoke-direct {p0}, Lcom/android/server/art/ArtdRefCache;->delayedDropIfNoPinLocked()V

    .line 111
    iget-object p0, p0, Lcom/android/server/art/ArtdRefCache;->mArtd:Lcom/android/server/art/IArtd;

    monitor-exit v0

    return-object p0

    .line 112
    :goto_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_21 .. :try_end_2e} :catchall_1e

    throw p0
.end method

.method public reset()V
    .registers 3

    .line 122
    iget-object v0, p0, Lcom/android/server/art/ArtdRefCache;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 123
    :try_start_3
    iget v1, p0, Lcom/android/server/art/ArtdRefCache;->mPinCount:I

    if-nez v1, :cond_13

    const/4 v1, 0x0

    .line 126
    iput-object v1, p0, Lcom/android/server/art/ArtdRefCache;->mArtd:Lcom/android/server/art/IArtd;

    .line 127
    iget-object p0, p0, Lcom/android/server/art/ArtdRefCache;->mDebouncer:Lcom/android/server/art/Debouncer;

    invoke-virtual {p0}, Lcom/android/server/art/Debouncer;->cancel()V

    .line 128
    monitor-exit v0

    return-void

    :catchall_11
    move-exception p0

    goto :goto_1b

    .line 124
    :cond_13
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v1, "Cannot reset ArtdRefCache when there are pins"

    invoke-direct {p0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 128
    :goto_1b
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_11

    throw p0
.end method
