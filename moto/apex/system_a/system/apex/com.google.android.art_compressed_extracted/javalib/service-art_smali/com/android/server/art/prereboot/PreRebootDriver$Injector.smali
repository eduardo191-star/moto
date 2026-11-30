.class public Lcom/android/server/art/prereboot/PreRebootDriver$Injector;
.super Ljava/lang/Object;
.source "PreRebootDriver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/prereboot/PreRebootDriver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Injector"
.end annotation


# instance fields
.field private final mArtManagerLocal:Lcom/android/server/art/ArtManagerLocal;

.field private final mContext:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/android/server/art/ArtManagerLocal;)V
    .registers 3

    .line 279
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 280
    iput-object p1, p0, Lcom/android/server/art/prereboot/PreRebootDriver$Injector;->mContext:Landroid/content/Context;

    .line 281
    iput-object p2, p0, Lcom/android/server/art/prereboot/PreRebootDriver$Injector;->mArtManagerLocal:Lcom/android/server/art/ArtManagerLocal;

    return-void
.end method


# virtual methods
.method public getArtManagerLocal()Lcom/android/server/art/ArtManagerLocal;
    .registers 1

    .line 301
    iget-object p0, p0, Lcom/android/server/art/prereboot/PreRebootDriver$Injector;->mArtManagerLocal:Lcom/android/server/art/ArtManagerLocal;

    return-object p0
.end method

.method public getArtd()Lcom/android/server/art/IArtd;
    .registers 1

    .line 296
    invoke-static {}, Lcom/android/server/art/ArtdRefCache;->getInstance()Lcom/android/server/art/ArtdRefCache;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/art/ArtdRefCache;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object p0

    return-object p0
.end method

.method public getContext()Landroid/content/Context;
    .registers 1

    .line 286
    iget-object p0, p0, Lcom/android/server/art/prereboot/PreRebootDriver$Injector;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method public getDexoptChrootSetup()Lcom/android/server/art/IDexoptChrootSetup;
    .registers 1

    .line 291
    invoke-static {}, Lcom/android/server/art/GlobalInjector;->getInstance()Lcom/android/server/art/GlobalInjector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/art/GlobalInjector;->getDexoptChrootSetup()Lcom/android/server/art/IDexoptChrootSetup;

    move-result-object p0

    return-object p0
.end method

.method public getPackageManagerLocal()Lcom/android/server/pm/PackageManagerLocal;
    .registers 1

    .line 306
    const-class p0, Lcom/android/server/pm/PackageManagerLocal;

    .line 307
    invoke-static {p0}, Lcom/android/server/LocalManagerRegistry;->getManager(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/pm/PackageManagerLocal;

    .line 306
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    check-cast p0, Lcom/android/server/pm/PackageManagerLocal;

    return-object p0
.end method
