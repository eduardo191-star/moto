.class public Lcom/android/server/art/prereboot/PreRebootStatsReporter$Injector;
.super Ljava/lang/Object;
.source "PreRebootStatsReporter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/prereboot/PreRebootStatsReporter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Injector"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 385
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createArtdPin()Lcom/android/server/art/ArtdRefCache$Pin;
    .registers 2

    .line 408
    new-instance p0, Lcom/android/server/art/ArtdRefCache$Pin;

    invoke-static {}, Lcom/android/server/art/ArtdRefCache;->getInstance()Lcom/android/server/art/ArtdRefCache;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {p0, v0}, Lcom/android/server/art/ArtdRefCache$Pin;-><init>(Lcom/android/server/art/ArtdRefCache;)V

    return-object p0
.end method

.method public getArtManagerLocal()Lcom/android/server/art/ArtManagerLocal;
    .registers 1

    .line 403
    const-class p0, Lcom/android/server/art/ArtManagerLocal;

    invoke-static {p0}, Lcom/android/server/LocalManagerRegistry;->getManager(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/art/ArtManagerLocal;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public getCurrentTimeMillis()J
    .registers 3

    .line 392
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method public getExecutor()Ljava/util/concurrent/Executor;
    .registers 1

    .line 430
    invoke-static {}, Ljava/util/concurrent/ForkJoinPool;->commonPool()Ljava/util/concurrent/ForkJoinPool;

    move-result-object p0

    return-object p0
.end method

.method public getFilename()Ljava/lang/String;
    .registers 1

    .line 388
    const-string p0, "/data/system/pre-reboot-stats.pb"

    return-object p0
.end method

.method public getPackageManagerLocal()Lcom/android/server/pm/PackageManagerLocal;
    .registers 1

    .line 397
    const-class p0, Lcom/android/server/pm/PackageManagerLocal;

    .line 398
    invoke-static {p0}, Lcom/android/server/LocalManagerRegistry;->getManager(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/pm/PackageManagerLocal;

    .line 397
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    check-cast p0, Lcom/android/server/pm/PackageManagerLocal;

    return-object p0
.end method

.method public writeStats(IIIIIIJJIIIIIIIJ)V
    .registers 20

    .line 420
    invoke-static/range {p1 .. p19}, Lcom/android/server/art/ArtStatsLog;->write(IIIIIIJJIIIIIIIJ)V

    return-void
.end method
