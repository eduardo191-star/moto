.class public Lcom/android/server/art/ArtShellCommand$Injector;
.super Ljava/lang/Object;
.source "ArtShellCommand.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/ArtShellCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Injector"
.end annotation


# instance fields
.field private final mArtManagerLocal:Lcom/android/server/art/ArtManagerLocal;

.field private final mPackageManagerLocal:Lcom/android/server/pm/PackageManagerLocal;


# direct methods
.method public constructor <init>(Lcom/android/server/art/ArtManagerLocal;Lcom/android/server/pm/PackageManagerLocal;)V
    .registers 3

    .line 1450
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1451
    iput-object p1, p0, Lcom/android/server/art/ArtShellCommand$Injector;->mArtManagerLocal:Lcom/android/server/art/ArtManagerLocal;

    .line 1452
    iput-object p2, p0, Lcom/android/server/art/ArtShellCommand$Injector;->mPackageManagerLocal:Lcom/android/server/pm/PackageManagerLocal;

    return-void
.end method


# virtual methods
.method public getArtManagerLocal()Lcom/android/server/art/ArtManagerLocal;
    .registers 1

    .line 1457
    iget-object p0, p0, Lcom/android/server/art/ArtShellCommand$Injector;->mArtManagerLocal:Lcom/android/server/art/ArtManagerLocal;

    return-object p0
.end method

.method public getCallingUid()I
    .registers 1

    .line 1466
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p0

    return p0
.end method

.method public getPackageManagerLocal()Lcom/android/server/pm/PackageManagerLocal;
    .registers 1

    .line 1462
    iget-object p0, p0, Lcom/android/server/art/ArtShellCommand$Injector;->mPackageManagerLocal:Lcom/android/server/pm/PackageManagerLocal;

    return-object p0
.end method
