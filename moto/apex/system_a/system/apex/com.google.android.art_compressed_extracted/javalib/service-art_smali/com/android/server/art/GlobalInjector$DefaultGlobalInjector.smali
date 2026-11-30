.class public Lcom/android/server/art/GlobalInjector$DefaultGlobalInjector;
.super Lcom/android/server/art/GlobalInjector;
.source "GlobalInjector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/GlobalInjector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DefaultGlobalInjector"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 83
    invoke-direct {p0}, Lcom/android/server/art/GlobalInjector;-><init>()V

    return-void
.end method


# virtual methods
.method public checkArtModuleServiceManager()V
    .registers 1

    .line 91
    invoke-static {}, Lcom/android/server/art/ArtModuleServiceInitializer;->getArtModuleServiceManager()Landroid/os/ArtModuleServiceManager;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public getArtd()Lcom/android/server/art/IArtd;
    .registers 2

    .line 98
    invoke-static {}, Lcom/android/server/art/ArtModuleServiceInitializer;->getArtModuleServiceManager()Landroid/os/ArtModuleServiceManager;

    move-result-object p0

    .line 99
    invoke-virtual {p0}, Landroid/os/ArtModuleServiceManager;->getArtdServiceRegisterer()Landroid/os/ArtModuleServiceManager$ServiceRegisterer;

    move-result-object p0

    .line 100
    invoke-virtual {p0}, Landroid/os/ArtModuleServiceManager$ServiceRegisterer;->waitForService()Landroid/os/IBinder;

    move-result-object p0

    .line 98
    invoke-static {p0}, Lcom/android/server/art/IArtd$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/server/art/IArtd;

    move-result-object p0

    if-eqz p0, :cond_13

    return-object p0

    .line 102
    :cond_13
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Unable to connect to artd"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getDexUseManager()Lcom/android/server/art/DexUseManagerLocal;
    .registers 1

    .line 124
    const-class p0, Lcom/android/server/art/DexUseManagerLocal;

    .line 125
    invoke-static {p0}, Lcom/android/server/LocalManagerRegistry;->getManager(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/art/DexUseManagerLocal;

    .line 124
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public getDexoptChrootSetup()Lcom/android/server/art/IDexoptChrootSetup;
    .registers 2

    .line 112
    invoke-static {}, Lcom/android/server/art/ArtModuleServiceInitializer;->getArtModuleServiceManager()Landroid/os/ArtModuleServiceManager;

    move-result-object p0

    .line 113
    invoke-virtual {p0}, Landroid/os/ArtModuleServiceManager;->getDexoptChrootSetupServiceRegisterer()Landroid/os/ArtModuleServiceManager$ServiceRegisterer;

    move-result-object p0

    .line 114
    invoke-virtual {p0}, Landroid/os/ArtModuleServiceManager$ServiceRegisterer;->waitForService()Landroid/os/IBinder;

    move-result-object p0

    .line 111
    invoke-static {p0}, Lcom/android/server/art/IDexoptChrootSetup$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/server/art/IDexoptChrootSetup;

    move-result-object p0

    if-eqz p0, :cond_13

    return-object p0

    .line 116
    :cond_13
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Unable to connect to dexopt_chroot_setup"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public isPreReboot()Z
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method
