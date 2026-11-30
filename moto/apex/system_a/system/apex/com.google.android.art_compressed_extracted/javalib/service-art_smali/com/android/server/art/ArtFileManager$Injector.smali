.class public Lcom/android/server/art/ArtFileManager$Injector;
.super Ljava/lang/Object;
.source "ArtFileManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/ArtFileManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Injector"
.end annotation


# instance fields
.field private final mContext:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 316
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 317
    iput-object p1, p0, Lcom/android/server/art/ArtFileManager$Injector;->mContext:Landroid/content/Context;

    .line 321
    invoke-static {}, Lcom/android/server/art/GlobalInjector;->getInstance()Lcom/android/server/art/GlobalInjector;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/art/GlobalInjector;->checkArtModuleServiceManager()V

    .line 322
    invoke-virtual {p0}, Lcom/android/server/art/ArtFileManager$Injector;->getUserManager()Landroid/os/UserManager;

    .line 323
    invoke-virtual {p0}, Lcom/android/server/art/ArtFileManager$Injector;->getDexUseManager()Lcom/android/server/art/DexUseManagerLocal;

    return-void
.end method


# virtual methods
.method public getArtd()Lcom/android/server/art/IArtd;
    .registers 1

    .line 328
    invoke-static {}, Lcom/android/server/art/ArtdRefCache;->getInstance()Lcom/android/server/art/ArtdRefCache;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/art/ArtdRefCache;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object p0

    return-object p0
.end method

.method public getCallingUserHandle()Landroid/os/UserHandle;
    .registers 1

    .line 350
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    move-result-object p0

    return-object p0
.end method

.method public getDexUseManager()Lcom/android/server/art/DexUseManagerLocal;
    .registers 1

    .line 338
    const-class p0, Lcom/android/server/art/DexUseManagerLocal;

    .line 339
    invoke-static {p0}, Lcom/android/server/LocalManagerRegistry;->getManager(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/art/DexUseManagerLocal;

    .line 338
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public getUserManager()Landroid/os/UserManager;
    .registers 2

    .line 333
    iget-object p0, p0, Lcom/android/server/art/ArtFileManager$Injector;->mContext:Landroid/content/Context;

    const-class v0, Landroid/os/UserManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/UserManager;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, p0

    check-cast v0, Landroid/os/UserManager;

    return-object p0
.end method

.method public isSystemOrRootOrShell()Z
    .registers 1

    .line 345
    invoke-static {}, Lcom/android/server/art/Utils;->isSystemOrRootOrShell()Z

    move-result p0

    return p0
.end method
