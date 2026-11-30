.class public Lcom/android/server/art/ArtdRefCache$Injector;
.super Ljava/lang/Object;
.source "ArtdRefCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/ArtdRefCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Injector"
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 222
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 224
    invoke-static {}, Lcom/android/server/art/GlobalInjector;->getInstance()Lcom/android/server/art/GlobalInjector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/art/GlobalInjector;->checkArtModuleServiceManager()V

    return-void
.end method


# virtual methods
.method public createScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;
    .registers 1

    const/4 p0, 0x1

    .line 234
    invoke-static {p0}, Ljava/util/concurrent/Executors;->newScheduledThreadPool(I)Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object p0

    return-object p0
.end method

.method public getArtd()Lcom/android/server/art/IArtd;
    .registers 1

    .line 229
    invoke-static {}, Lcom/android/server/art/GlobalInjector;->getInstance()Lcom/android/server/art/GlobalInjector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/art/GlobalInjector;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object p0

    return-object p0
.end method
