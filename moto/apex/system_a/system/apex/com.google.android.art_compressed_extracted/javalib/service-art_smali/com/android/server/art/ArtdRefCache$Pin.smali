.class public Lcom/android/server/art/ArtdRefCache$Pin;
.super Ljava/lang/Object;
.source "ArtdRefCache.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/ArtdRefCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Pin"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/ArtdRefCache$Pin$Cleanup;
    }
.end annotation


# instance fields
.field private final mCleanable:Ljava/lang/ref/Cleaner$Cleanable;

.field private final mGuard:Landroid/util/CloseGuard;


# direct methods
.method public constructor <init>(Lcom/android/server/art/ArtdRefCache;)V
    .registers 5

    .line 160
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 157
    new-instance v0, Landroid/util/CloseGuard;

    invoke-direct {v0}, Landroid/util/CloseGuard;-><init>()V

    iput-object v0, p0, Lcom/android/server/art/ArtdRefCache$Pin;->mGuard:Landroid/util/CloseGuard;

    .line 161
    invoke-static {p1}, Lcom/android/server/art/ArtdRefCache;->-$$Nest$fgetmLock(Lcom/android/server/art/ArtdRefCache;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 162
    :try_start_f
    invoke-static {p1}, Lcom/android/server/art/ArtdRefCache;->-$$Nest$fgetmPinCount(Lcom/android/server/art/ArtdRefCache;)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-static {p1, v2}, Lcom/android/server/art/ArtdRefCache;->-$$Nest$fputmPinCount(Lcom/android/server/art/ArtdRefCache;I)V

    .line 163
    monitor-exit v1
    :try_end_19
    .catchall {:try_start_f .. :try_end_19} :catchall_2e

    .line 164
    const-string v1, "close"

    invoke-virtual {v0, v1}, Landroid/util/CloseGuard;->open(Ljava/lang/String;)V

    .line 166
    invoke-static {}, Landroid/system/SystemCleaner;->cleaner()Ljava/lang/ref/Cleaner;

    move-result-object v1

    new-instance v2, Lcom/android/server/art/ArtdRefCache$Pin$Cleanup;

    invoke-direct {v2, p1, v0}, Lcom/android/server/art/ArtdRefCache$Pin$Cleanup;-><init>(Lcom/android/server/art/ArtdRefCache;Landroid/util/CloseGuard;)V

    invoke-virtual {v1, p0, v2}, Ljava/lang/ref/Cleaner;->register(Ljava/lang/Object;Ljava/lang/Runnable;)Ljava/lang/ref/Cleaner$Cleanable;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/art/ArtdRefCache$Pin;->mCleanable:Ljava/lang/ref/Cleaner$Cleanable;

    return-void

    :catchall_2e
    move-exception p0

    .line 163
    :try_start_2f
    monitor-exit v1
    :try_end_30
    .catchall {:try_start_2f .. :try_end_30} :catchall_2e

    throw p0
.end method


# virtual methods
.method public close()V
    .registers 2

    .line 172
    :try_start_0
    iget-object v0, p0, Lcom/android/server/art/ArtdRefCache$Pin;->mGuard:Landroid/util/CloseGuard;

    invoke-virtual {v0}, Landroid/util/CloseGuard;->close()V

    .line 173
    iget-object v0, p0, Lcom/android/server/art/ArtdRefCache$Pin;->mCleanable:Ljava/lang/ref/Cleaner$Cleanable;

    invoke-interface {v0}, Ljava/lang/ref/Cleaner$Cleanable;->clean()V
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_e

    .line 177
    invoke-static {p0}, Ljava/lang/ref/Reference;->reachabilityFence(Ljava/lang/Object;)V

    return-void

    :catchall_e
    move-exception v0

    invoke-static {p0}, Ljava/lang/ref/Reference;->reachabilityFence(Ljava/lang/Object;)V

    .line 178
    throw v0
.end method
