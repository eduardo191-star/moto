.class public abstract Lcom/android/server/art/ArtJni;
.super Ljava/lang/Object;
.source "ArtJni.java"


# static fields
.field private static volatile sLoaded:Z = false


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public static ensureNoProcessInDir(Ljava/lang/String;I)Ljava/lang/Void;
    .registers 3

    .line 179
    invoke-static {}, Lcom/android/server/art/GlobalInjector;->getInstance()Lcom/android/server/art/GlobalInjector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/art/GlobalInjector;->isPreReboot()Z

    move-result v0

    if-nez v0, :cond_12

    .line 183
    invoke-static {}, Lcom/android/server/art/ArtJni;->loadLibrary()V

    .line 184
    invoke-static {p0, p1}, Lcom/android/server/art/ArtJni;->ensureNoProcessInDirNative(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return-object p0

    .line 181
    :cond_12
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method private static native ensureNoProcessInDirNative(Ljava/lang/String;I)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public static getGarbageCollector()Ljava/lang/String;
    .registers 1

    .line 132
    invoke-static {}, Lcom/android/server/art/GlobalInjector;->getInstance()Lcom/android/server/art/GlobalInjector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/art/GlobalInjector;->isPreReboot()Z

    move-result v0

    if-nez v0, :cond_12

    .line 137
    invoke-static {}, Lcom/android/server/art/ArtJni;->loadLibrary()V

    .line 138
    invoke-static {}, Lcom/android/server/art/ArtJni;->getGarbageCollectorNative()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 135
    :cond_12
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method private static native getGarbageCollectorNative()Ljava/lang/String;
.end method

.method private static loadLibrary()V
    .registers 4

    .line 56
    sget-boolean v0, Lcom/android/server/art/ArtJni;->sLoaded:Z

    if-eqz v0, :cond_5

    return-void

    .line 59
    :cond_5
    invoke-static {}, Lcom/android/server/art/GlobalInjector;->getInstance()Lcom/android/server/art/GlobalInjector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/art/GlobalInjector;->isPreReboot()Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    invoke-static {v0}, Lcom/android/server/art/Utils;->check(Z)V

    .line 60
    const-class v0, Lcom/android/server/art/ArtJni;

    monitor-enter v0

    .line 61
    :try_start_15
    sget-boolean v2, Lcom/android/server/art/ArtJni;->sLoaded:Z

    if-eqz v2, :cond_1d

    .line 62
    monitor-exit v0

    return-void

    :catchall_1b
    move-exception v1

    goto :goto_3c

    .line 81
    :cond_1d
    invoke-static {}, Ldalvik/system/VMRuntime;->getRuntime()Ldalvik/system/VMRuntime;

    move-result-object v2

    invoke-virtual {v2}, Ldalvik/system/VMRuntime;->vmLibrary()Ljava/lang/String;

    move-result-object v2

    const-string v3, "libartd.so"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_33

    .line 82
    const-string v2, "artserviced"

    invoke-static {v2}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    goto :goto_38

    .line 84
    :cond_33
    const-string v2, "artservice"

    invoke-static {v2}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 86
    :goto_38
    sput-boolean v1, Lcom/android/server/art/ArtJni;->sLoaded:Z

    .line 87
    monitor-exit v0

    return-void

    :goto_3c
    monitor-exit v0
    :try_end_3d
    .catchall {:try_start_15 .. :try_end_3d} :catchall_1b

    throw v1
.end method

.method public static setPipeSize(Ljava/io/FileDescriptor;I)I
    .registers 3

    .line 197
    invoke-static {}, Lcom/android/server/art/GlobalInjector;->getInstance()Lcom/android/server/art/GlobalInjector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/art/GlobalInjector;->isPreReboot()Z

    move-result v0

    if-nez v0, :cond_12

    .line 201
    invoke-static {}, Lcom/android/server/art/ArtJni;->loadLibrary()V

    .line 202
    invoke-static {p0, p1}, Lcom/android/server/art/ArtJni;->setPipeSizeNative(Ljava/io/FileDescriptor;I)I

    move-result p0

    return p0

    .line 199
    :cond_12
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method private static native setPipeSizeNative(Ljava/io/FileDescriptor;I)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Landroid/system/ErrnoException;
        }
    .end annotation
.end method

.method public static validateClassLoaderContext(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 114
    invoke-static {}, Lcom/android/server/art/GlobalInjector;->getInstance()Lcom/android/server/art/GlobalInjector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/art/GlobalInjector;->isPreReboot()Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 116
    :try_start_a
    invoke-static {}, Lcom/android/server/art/ArtdRefCache;->getInstance()Lcom/android/server/art/ArtdRefCache;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/art/ArtdRefCache;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object v0

    invoke-interface {v0, p0, p1}, Lcom/android/server/art/IArtd;->validateClassLoaderContext(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_16} :catch_17

    return-object p0

    :catch_17
    move-exception p0

    .line 119
    invoke-static {p0}, Lcom/android/server/art/Utils;->logArtdException(Landroid/os/RemoteException;)V

    const/4 p0, 0x0

    return-object p0

    .line 123
    :cond_1d
    invoke-static {}, Lcom/android/server/art/ArtJni;->loadLibrary()V

    .line 124
    invoke-static {p0, p1}, Lcom/android/server/art/ArtJni;->validateClassLoaderContextNative(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static native validateClassLoaderContextNative(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end method

.method public static validateDexPath(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 95
    invoke-static {}, Lcom/android/server/art/GlobalInjector;->getInstance()Lcom/android/server/art/GlobalInjector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/art/GlobalInjector;->isPreReboot()Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 97
    :try_start_a
    invoke-static {}, Lcom/android/server/art/ArtdRefCache;->getInstance()Lcom/android/server/art/ArtdRefCache;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/art/ArtdRefCache;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object v0

    invoke-interface {v0, p0}, Lcom/android/server/art/IArtd;->validateDexPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_16} :catch_17

    return-object p0

    :catch_17
    move-exception p0

    .line 99
    invoke-static {p0}, Lcom/android/server/art/Utils;->logArtdException(Landroid/os/RemoteException;)V

    const/4 p0, 0x0

    return-object p0

    .line 103
    :cond_1d
    invoke-static {}, Lcom/android/server/art/ArtJni;->loadLibrary()V

    .line 104
    invoke-static {p0}, Lcom/android/server/art/ArtJni;->validateDexPathNative(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static native validateDexPathNative(Ljava/lang/String;)Ljava/lang/String;
.end method
