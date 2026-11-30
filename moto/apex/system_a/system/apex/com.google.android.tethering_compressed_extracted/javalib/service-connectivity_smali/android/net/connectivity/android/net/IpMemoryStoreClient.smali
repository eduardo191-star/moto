.class public abstract Landroid/net/connectivity/android/net/IpMemoryStoreClient;
.super Ljava/lang/Object;
.source "IpMemoryStoreClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/android/net/IpMemoryStoreClient$ThrowingRunnable;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "IpMemoryStoreClient"


# instance fields
.field private final mContext:Landroid/content/Context;


# direct methods
.method public static synthetic $r8$lambda$ElHM7-xTl7aYNXJZvQhhpuXdqUs(Landroid/net/connectivity/android/net/IpMemoryStoreClient;Landroid/net/connectivity/android/net/IIpMemoryStore;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/android/net/IpMemoryStoreClient;->lambda$factoryReset$25(Landroid/net/connectivity/android/net/IIpMemoryStore;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Tzmwm-srKKDQAfnlwibqo61jrFw(Landroid/net/connectivity/android/net/IIpMemoryStore;)V
    .registers 1

    .line 288
    invoke-interface {p0}, Landroid/net/connectivity/android/net/IIpMemoryStore;->factoryReset()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_8

    .line 49
    iput-object p1, p0, Landroid/net/connectivity/android/net/IpMemoryStoreClient;->mContext:Landroid/content/Context;

    return-void

    .line 48
    :cond_8
    const-string p0, "missing context"

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private ignoringRemoteException(Landroid/net/connectivity/android/net/IpMemoryStoreClient$ThrowingRunnable;)V
    .registers 3

    .line 61
    const-string v0, "Failed to execute remote procedure call"

    invoke-direct {p0, v0, p1}, Landroid/net/connectivity/android/net/IpMemoryStoreClient;->ignoringRemoteException(Ljava/lang/String;Landroid/net/connectivity/android/net/IpMemoryStoreClient$ThrowingRunnable;)V

    return-void
.end method

.method private ignoringRemoteException(Ljava/lang/String;Landroid/net/connectivity/android/net/IpMemoryStoreClient$ThrowingRunnable;)V
    .registers 3

    .line 66
    :try_start_0
    invoke-interface {p2}, Landroid/net/connectivity/android/net/IpMemoryStoreClient$ThrowingRunnable;->run()V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    :catch_4
    move-exception p0

    .line 68
    sget-object p2, Landroid/net/connectivity/android/net/IpMemoryStoreClient;->TAG:Ljava/lang/String;

    invoke-static {p2, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private synthetic lambda$factoryReset$25(Landroid/net/connectivity/android/net/IIpMemoryStore;)V
    .registers 3

    .line 287
    new-instance v0, Landroid/net/connectivity/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda1;

    invoke-direct {v0, p1}, Landroid/net/connectivity/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda1;-><init>(Landroid/net/connectivity/android/net/IIpMemoryStore;)V

    invoke-direct {p0, v0}, Landroid/net/connectivity/android/net/IpMemoryStoreClient;->ignoringRemoteException(Landroid/net/connectivity/android/net/IpMemoryStoreClient$ThrowingRunnable;)V

    return-void
.end method


# virtual methods
.method public factoryReset()V
    .registers 3

    .line 287
    :try_start_0
    new-instance v0, Landroid/net/connectivity/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Landroid/net/connectivity/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/android/net/IpMemoryStoreClient;)V

    invoke-virtual {p0, v0}, Landroid/net/connectivity/android/net/IpMemoryStoreClient;->runWhenServiceReady(Ljava/util/function/Consumer;)V
    :try_end_8
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_8} :catch_9

    return-void

    :catch_9
    move-exception p0

    .line 290
    sget-object v0, Landroid/net/connectivity/android/net/IpMemoryStoreClient;->TAG:Ljava/lang/String;

    const-string v1, "Error executing factory reset"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method protected abstract runWhenServiceReady(Ljava/util/function/Consumer;)V
.end method
