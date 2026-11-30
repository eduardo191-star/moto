.class Lcom/android/server/art/ArtdRefCache$Pin$Cleanup;
.super Ljava/lang/Object;
.source "ArtdRefCache.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/ArtdRefCache$Pin;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Cleanup"
.end annotation


# instance fields
.field private final mGuard:Landroid/util/CloseGuard;

.field private final mRefCache:Lcom/android/server/art/ArtdRefCache;


# direct methods
.method constructor <init>(Lcom/android/server/art/ArtdRefCache;Landroid/util/CloseGuard;)V
    .registers 3

    .line 186
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 187
    iput-object p1, p0, Lcom/android/server/art/ArtdRefCache$Pin$Cleanup;->mRefCache:Lcom/android/server/art/ArtdRefCache;

    .line 188
    iput-object p2, p0, Lcom/android/server/art/ArtdRefCache$Pin$Cleanup;->mGuard:Landroid/util/CloseGuard;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 193
    iget-object v0, p0, Lcom/android/server/art/ArtdRefCache$Pin$Cleanup;->mGuard:Landroid/util/CloseGuard;

    invoke-virtual {v0}, Landroid/util/CloseGuard;->warnIfOpen()V

    .line 194
    iget-object v0, p0, Lcom/android/server/art/ArtdRefCache$Pin$Cleanup;->mRefCache:Lcom/android/server/art/ArtdRefCache;

    invoke-static {v0}, Lcom/android/server/art/ArtdRefCache;->-$$Nest$fgetmLock(Lcom/android/server/art/ArtdRefCache;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 195
    :try_start_c
    iget-object v1, p0, Lcom/android/server/art/ArtdRefCache$Pin$Cleanup;->mRefCache:Lcom/android/server/art/ArtdRefCache;

    invoke-static {v1}, Lcom/android/server/art/ArtdRefCache;->-$$Nest$fgetmPinCount(Lcom/android/server/art/ArtdRefCache;)I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    invoke-static {v1, v2}, Lcom/android/server/art/ArtdRefCache;->-$$Nest$fputmPinCount(Lcom/android/server/art/ArtdRefCache;I)V

    .line 196
    iget-object v1, p0, Lcom/android/server/art/ArtdRefCache$Pin$Cleanup;->mRefCache:Lcom/android/server/art/ArtdRefCache;

    invoke-static {v1}, Lcom/android/server/art/ArtdRefCache;->-$$Nest$fgetmPinCount(Lcom/android/server/art/ArtdRefCache;)I

    move-result v1

    if-ltz v1, :cond_20

    goto :goto_21

    :cond_20
    const/4 v3, 0x0

    :goto_21
    invoke-static {v3}, Lcom/android/server/art/Utils;->check(Z)V

    .line 197
    iget-object p0, p0, Lcom/android/server/art/ArtdRefCache$Pin$Cleanup;->mRefCache:Lcom/android/server/art/ArtdRefCache;

    invoke-static {p0}, Lcom/android/server/art/ArtdRefCache;->-$$Nest$mdelayedDropIfNoPinLocked(Lcom/android/server/art/ArtdRefCache;)V

    .line 198
    monitor-exit v0

    return-void

    :catchall_2b
    move-exception p0

    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_c .. :try_end_2d} :catchall_2b

    throw p0
.end method
