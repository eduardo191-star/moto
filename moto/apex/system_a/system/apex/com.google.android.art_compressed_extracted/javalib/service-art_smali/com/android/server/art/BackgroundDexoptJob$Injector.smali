.class public Lcom/android/server/art/BackgroundDexoptJob$Injector;
.super Ljava/lang/Object;
.source "BackgroundDexoptJob.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/BackgroundDexoptJob;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Injector"
.end annotation


# instance fields
.field private final mArtManagerLocal:Lcom/android/server/art/ArtManagerLocal;

.field private final mConfig:Lcom/android/server/art/model/Config;

.field private final mContext:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/android/server/art/ArtManagerLocal;Lcom/android/server/art/model/Config;)V
    .registers 4

    .line 394
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 395
    iput-object p1, p0, Lcom/android/server/art/BackgroundDexoptJob$Injector;->mContext:Landroid/content/Context;

    .line 396
    iput-object p2, p0, Lcom/android/server/art/BackgroundDexoptJob$Injector;->mArtManagerLocal:Lcom/android/server/art/ArtManagerLocal;

    .line 397
    iput-object p3, p0, Lcom/android/server/art/BackgroundDexoptJob$Injector;->mConfig:Lcom/android/server/art/model/Config;

    .line 400
    invoke-virtual {p0}, Lcom/android/server/art/BackgroundDexoptJob$Injector;->getPackageManagerLocal()Lcom/android/server/pm/PackageManagerLocal;

    .line 401
    invoke-virtual {p0}, Lcom/android/server/art/BackgroundDexoptJob$Injector;->getJobScheduler()Landroid/app/job/JobScheduler;

    return-void
.end method


# virtual methods
.method public getArtManagerLocal()Lcom/android/server/art/ArtManagerLocal;
    .registers 1

    .line 406
    iget-object p0, p0, Lcom/android/server/art/BackgroundDexoptJob$Injector;->mArtManagerLocal:Lcom/android/server/art/ArtManagerLocal;

    return-object p0
.end method

.method public getConfig()Lcom/android/server/art/model/Config;
    .registers 1

    .line 417
    iget-object p0, p0, Lcom/android/server/art/BackgroundDexoptJob$Injector;->mConfig:Lcom/android/server/art/model/Config;

    return-object p0
.end method

.method public getJobScheduler()Landroid/app/job/JobScheduler;
    .registers 2

    .line 422
    iget-object p0, p0, Lcom/android/server/art/BackgroundDexoptJob$Injector;->mContext:Landroid/content/Context;

    const-class v0, Landroid/app/job/JobScheduler;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/job/JobScheduler;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, p0

    check-cast v0, Landroid/app/job/JobScheduler;

    return-object p0
.end method

.method public getPackageManagerLocal()Lcom/android/server/pm/PackageManagerLocal;
    .registers 1

    .line 411
    const-class p0, Lcom/android/server/pm/PackageManagerLocal;

    .line 412
    invoke-static {p0}, Lcom/android/server/LocalManagerRegistry;->getManager(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/pm/PackageManagerLocal;

    .line 411
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    check-cast p0, Lcom/android/server/pm/PackageManagerLocal;

    return-object p0
.end method
