.class Lcom/android/server/art/ArtdRefCache$CacheDeathRecipient;
.super Ljava/lang/Object;
.source "ArtdRefCache.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/ArtdRefCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CacheDeathRecipient"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/art/ArtdRefCache;


# direct methods
.method private constructor <init>(Lcom/android/server/art/ArtdRefCache;)V
    .registers 2

    .line 203
    iput-object p1, p0, Lcom/android/server/art/ArtdRefCache$CacheDeathRecipient;->this$0:Lcom/android/server/art/ArtdRefCache;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/art/ArtdRefCache;Lcom/android/server/art/ArtdRefCache-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/art/ArtdRefCache$CacheDeathRecipient;-><init>(Lcom/android/server/art/ArtdRefCache;)V

    return-void
.end method


# virtual methods
.method public binderDied()V
    .registers 1

    .line 0
    return-void
.end method

.method public binderDied(Landroid/os/IBinder;)V
    .registers 4

    .line 211
    iget-object v0, p0, Lcom/android/server/art/ArtdRefCache$CacheDeathRecipient;->this$0:Lcom/android/server/art/ArtdRefCache;

    invoke-static {v0}, Lcom/android/server/art/ArtdRefCache;->-$$Nest$fgetmLock(Lcom/android/server/art/ArtdRefCache;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 212
    :try_start_7
    iget-object v1, p0, Lcom/android/server/art/ArtdRefCache$CacheDeathRecipient;->this$0:Lcom/android/server/art/ArtdRefCache;

    invoke-static {v1}, Lcom/android/server/art/ArtdRefCache;->-$$Nest$fgetmArtd(Lcom/android/server/art/ArtdRefCache;)Lcom/android/server/art/IArtd;

    move-result-object v1

    if-eqz v1, :cond_24

    iget-object v1, p0, Lcom/android/server/art/ArtdRefCache$CacheDeathRecipient;->this$0:Lcom/android/server/art/ArtdRefCache;

    invoke-static {v1}, Lcom/android/server/art/ArtdRefCache;->-$$Nest$fgetmArtd(Lcom/android/server/art/ArtdRefCache;)Lcom/android/server/art/IArtd;

    move-result-object v1

    invoke-interface {v1}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    if-ne v1, p1, :cond_24

    .line 213
    iget-object p0, p0, Lcom/android/server/art/ArtdRefCache$CacheDeathRecipient;->this$0:Lcom/android/server/art/ArtdRefCache;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/android/server/art/ArtdRefCache;->-$$Nest$fputmArtd(Lcom/android/server/art/ArtdRefCache;Lcom/android/server/art/IArtd;)V

    goto :goto_24

    :catchall_22
    move-exception p0

    goto :goto_26

    .line 215
    :cond_24
    :goto_24
    monitor-exit v0

    return-void

    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_7 .. :try_end_27} :catchall_22

    throw p0
.end method
