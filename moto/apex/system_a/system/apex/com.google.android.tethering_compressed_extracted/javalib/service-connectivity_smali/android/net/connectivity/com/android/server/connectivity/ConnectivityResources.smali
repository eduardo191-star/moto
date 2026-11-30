.class public Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;
.super Ljava/lang/Object;
.source "ConnectivityResources.java"


# static fields
.field private static sTestResourcesContext:Landroid/content/Context;


# instance fields
.field private final mContext:Landroid/content/Context;

.field private mResourcesContext:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 37
    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;->mResourcesContext:Landroid/content/Context;

    .line 44
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;->mContext:Landroid/content/Context;

    return-void
.end method

.method public static setResourcesContextForTest(Landroid/content/Context;)V
    .registers 1

    .line 54
    sput-object p0, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;->sTestResourcesContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public get()Landroid/content/res/Resources;
    .registers 1

    .line 85
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;->getResourcesContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    return-object p0
.end method

.method public declared-synchronized getResourcesContext()Landroid/content/Context;
    .registers 4

    monitor-enter p0

    .line 61
    :try_start_1
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;->sTestResourcesContext:Landroid/content/Context;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_1e

    if-eqz v0, :cond_7

    .line 62
    monitor-exit p0

    return-object v0

    .line 65
    :cond_7
    :try_start_7
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;->mResourcesContext:Landroid/content/Context;
    :try_end_9
    .catchall {:try_start_7 .. :try_end_9} :catchall_1e

    if-eqz v0, :cond_d

    .line 66
    monitor-exit p0

    return-object v0

    .line 69
    :cond_d
    :try_start_d
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->getConnectivityResourcesPackageName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0
    :try_end_13
    .catchall {:try_start_d .. :try_end_13} :catchall_1e

    .line 72
    :try_start_13
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/content/Context;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object v0
    :try_end_1a
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_13 .. :try_end_1a} :catch_20
    .catchall {:try_start_13 .. :try_end_1a} :catchall_1e

    .line 77
    :try_start_1a
    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;->mResourcesContext:Landroid/content/Context;
    :try_end_1c
    .catchall {:try_start_1a .. :try_end_1c} :catchall_1e

    .line 78
    monitor-exit p0

    return-object v0

    :catchall_1e
    move-exception v0

    goto :goto_29

    :catch_20
    move-exception v0

    .line 74
    :try_start_21
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Resolved package not found"

    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :goto_29
    monitor-exit p0
    :try_end_2a
    .catchall {:try_start_21 .. :try_end_2a} :catchall_1e

    throw v0
.end method
