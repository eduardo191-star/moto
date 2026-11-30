.class public abstract Lcom/android/server/art/GlobalInjector;
.super Ljava/lang/Object;
.source "GlobalInjector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/GlobalInjector$DefaultGlobalInjector;
    }
.end annotation


# static fields
.field private static sInstance:Lcom/android/server/art/GlobalInjector;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized getInstance()Lcom/android/server/art/GlobalInjector;
    .registers 2

    const-class v0, Lcom/android/server/art/GlobalInjector;

    monitor-enter v0

    .line 49
    :try_start_3
    sget-object v1, Lcom/android/server/art/GlobalInjector;->sInstance:Lcom/android/server/art/GlobalInjector;

    if-nez v1, :cond_11

    .line 50
    new-instance v1, Lcom/android/server/art/GlobalInjector$DefaultGlobalInjector;

    invoke-direct {v1}, Lcom/android/server/art/GlobalInjector$DefaultGlobalInjector;-><init>()V

    sput-object v1, Lcom/android/server/art/GlobalInjector;->sInstance:Lcom/android/server/art/GlobalInjector;

    goto :goto_11

    :catchall_f
    move-exception v1

    goto :goto_15

    .line 52
    :cond_11
    :goto_11
    sget-object v1, Lcom/android/server/art/GlobalInjector;->sInstance:Lcom/android/server/art/GlobalInjector;
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_f

    monitor-exit v0

    return-object v1

    :goto_15
    :try_start_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_15 .. :try_end_16} :catchall_f

    throw v1
.end method

.method public static declared-synchronized setInstance(Lcom/android/server/art/GlobalInjector;)V
    .registers 3

    const-class v0, Lcom/android/server/art/GlobalInjector;

    monitor-enter v0

    .line 60
    :try_start_3
    sget-object v1, Lcom/android/server/art/GlobalInjector;->sInstance:Lcom/android/server/art/GlobalInjector;

    if-nez v1, :cond_d

    .line 63
    sput-object p0, Lcom/android/server/art/GlobalInjector;->sInstance:Lcom/android/server/art/GlobalInjector;
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_b

    .line 64
    monitor-exit v0

    return-void

    :catchall_b
    move-exception p0

    goto :goto_15

    .line 61
    :cond_d
    :try_start_d
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v1, "GlobalInjector already initialized"

    invoke-direct {p0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 64
    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_d .. :try_end_16} :catchall_b

    throw p0
.end method


# virtual methods
.method public abstract checkArtModuleServiceManager()V
.end method

.method public abstract getArtd()Lcom/android/server/art/IArtd;
.end method

.method public abstract getDexUseManager()Lcom/android/server/art/DexUseManagerLocal;
.end method

.method public abstract getDexoptChrootSetup()Lcom/android/server/art/IDexoptChrootSetup;
.end method

.method public abstract isPreReboot()Z
.end method
