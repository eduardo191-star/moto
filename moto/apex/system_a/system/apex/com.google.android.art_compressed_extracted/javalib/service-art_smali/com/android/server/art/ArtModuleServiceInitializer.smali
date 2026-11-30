.class public Lcom/android/server/art/ArtModuleServiceInitializer;
.super Ljava/lang/Object;
.source "ArtModuleServiceInitializer.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
    client = .enum Landroid/annotation/SystemApi$Client;->SYSTEM_SERVER:Landroid/annotation/SystemApi$Client;
.end annotation


# static fields
.field private static sArtModuleServiceManager:Landroid/os/ArtModuleServiceManager;

.field private static sLock:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 41
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/android/server/art/ArtModuleServiceInitializer;->sLock:Ljava/lang/Object;

    return-void
.end method

.method public static getArtModuleServiceManager()Landroid/os/ArtModuleServiceManager;
    .registers 3

    .line 66
    sget-object v0, Lcom/android/server/art/ArtModuleServiceInitializer;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 67
    :try_start_3
    sget-object v1, Lcom/android/server/art/ArtModuleServiceInitializer;->sArtModuleServiceManager:Landroid/os/ArtModuleServiceManager;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v2, v1

    check-cast v2, Landroid/os/ArtModuleServiceManager;

    monitor-exit v0

    return-object v1

    :catchall_d
    move-exception v1

    .line 68
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_d

    throw v1
.end method

.method public static setArtModuleServiceManager(Landroid/os/ArtModuleServiceManager;)V
    .registers 3

    .line 55
    sget-object v0, Lcom/android/server/art/ArtModuleServiceInitializer;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 56
    :try_start_3
    sget-object v1, Lcom/android/server/art/ArtModuleServiceInitializer;->sArtModuleServiceManager:Landroid/os/ArtModuleServiceManager;

    if-nez v1, :cond_d

    .line 59
    sput-object p0, Lcom/android/server/art/ArtModuleServiceInitializer;->sArtModuleServiceManager:Landroid/os/ArtModuleServiceManager;

    .line 60
    monitor-exit v0

    return-void

    :catchall_b
    move-exception p0

    goto :goto_15

    .line 57
    :cond_d
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v1, "ArtModuleServiceManager is already set"

    invoke-direct {p0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 60
    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_b

    throw p0
.end method
