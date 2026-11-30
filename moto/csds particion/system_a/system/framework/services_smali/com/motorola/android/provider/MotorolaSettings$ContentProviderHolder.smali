.class final Lcom/motorola/android/provider/MotorolaSettings$ContentProviderHolder;
.super Ljava/lang/Object;
.source "MotorolaSettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/android/provider/MotorolaSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ContentProviderHolder"
.end annotation


# instance fields
.field private mContentProvider:Landroid/content/IContentProvider;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field private final mLock:Ljava/lang/Object;

.field private final mUri:Landroid/net/Uri;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$fgetmUri(Lcom/motorola/android/provider/MotorolaSettings$ContentProviderHolder;)Landroid/net/Uri;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/android/provider/MotorolaSettings$ContentProviderHolder;->mUri:Landroid/net/Uri;

    return-object p0
.end method

.method public constructor <init>(Landroid/net/Uri;)V
    .registers 3
    .param p1, "uri"    # Landroid/net/Uri;

    .line 322
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 315
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/motorola/android/provider/MotorolaSettings$ContentProviderHolder;->mLock:Ljava/lang/Object;

    .line 323
    iput-object p1, p0, Lcom/motorola/android/provider/MotorolaSettings$ContentProviderHolder;->mUri:Landroid/net/Uri;

    .line 324
    return-void
.end method


# virtual methods
.method public getProvider(Landroid/content/ContentResolver;)Landroid/content/IContentProvider;
    .registers 4
    .param p1, "contentResolver"    # Landroid/content/ContentResolver;

    .line 327
    iget-object v0, p0, Lcom/motorola/android/provider/MotorolaSettings$ContentProviderHolder;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 328
    :try_start_3
    iget-object v1, p0, Lcom/motorola/android/provider/MotorolaSettings$ContentProviderHolder;->mContentProvider:Landroid/content/IContentProvider;

    if-nez v1, :cond_16

    .line 329
    iget-object v1, p0, Lcom/motorola/android/provider/MotorolaSettings$ContentProviderHolder;->mUri:Landroid/net/Uri;

    .line 330
    invoke-virtual {v1}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/content/ContentResolver;->acquireProvider(Ljava/lang/String;)Landroid/content/IContentProvider;

    move-result-object v1

    iput-object v1, p0, Lcom/motorola/android/provider/MotorolaSettings$ContentProviderHolder;->mContentProvider:Landroid/content/IContentProvider;

    goto :goto_16

    .line 333
    :catchall_14
    move-exception v1

    goto :goto_1a

    .line 332
    :cond_16
    :goto_16
    iget-object v1, p0, Lcom/motorola/android/provider/MotorolaSettings$ContentProviderHolder;->mContentProvider:Landroid/content/IContentProvider;

    monitor-exit v0

    return-object v1

    .line 333
    :goto_1a
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_14

    throw v1
.end method
