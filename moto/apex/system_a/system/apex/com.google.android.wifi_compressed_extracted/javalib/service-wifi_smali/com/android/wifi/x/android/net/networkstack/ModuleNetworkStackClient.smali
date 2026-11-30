.class public Lcom/android/wifi/x/android/net/networkstack/ModuleNetworkStackClient;
.super Lcom/android/wifi/x/android/net/networkstack/NetworkStackClientBase;
.source "ModuleNetworkStackClient.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "ModuleNetworkStackClient"

.field private static sInstance:Lcom/android/wifi/x/android/net/networkstack/ModuleNetworkStackClient;


# instance fields
.field private final mDeps:Lcom/android/wifi/x/android/net/networkstack/ModuleNetworkStackClient$Dependencies;


# direct methods
.method static bridge synthetic -$$Nest$mgetAliveNetworkStack(Lcom/android/wifi/x/android/net/networkstack/ModuleNetworkStackClient;)Landroid/os/IBinder;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/wifi/x/android/net/networkstack/ModuleNetworkStackClient;->getAliveNetworkStack()Landroid/os/IBinder;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/wifi/x/android/net/networkstack/ModuleNetworkStackClient;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method private constructor <init>(Lcom/android/wifi/x/android/net/networkstack/ModuleNetworkStackClient$Dependencies;)V
    .registers 2

    .line 39
    invoke-direct {p0}, Lcom/android/wifi/x/android/net/networkstack/NetworkStackClientBase;-><init>()V

    .line 40
    iput-object p1, p0, Lcom/android/wifi/x/android/net/networkstack/ModuleNetworkStackClient;->mDeps:Lcom/android/wifi/x/android/net/networkstack/ModuleNetworkStackClient$Dependencies;

    return-void
.end method

.method private getAliveNetworkStack()Landroid/os/IBinder;
    .registers 2

    .line 83
    iget-object p0, p0, Lcom/android/wifi/x/android/net/networkstack/ModuleNetworkStackClient;->mDeps:Lcom/android/wifi/x/android/net/networkstack/ModuleNetworkStackClient$Dependencies;

    invoke-virtual {p0}, Lcom/android/wifi/x/android/net/networkstack/ModuleNetworkStackClient$Dependencies;->getNetworkStack()Landroid/os/IBinder;

    move-result-object p0

    if-eqz p0, :cond_f

    .line 86
    invoke-interface {p0}, Landroid/os/IBinder;->isBinderAlive()Z

    move-result v0

    if-eqz v0, :cond_f

    return-object p0

    :cond_f
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getInstance()Lcom/android/wifi/x/android/net/networkstack/ModuleNetworkStackClient;
    .registers 1

    .line 48
    new-instance v0, Lcom/android/wifi/x/android/net/networkstack/ModuleNetworkStackClient$Dependencies;

    invoke-direct {v0}, Lcom/android/wifi/x/android/net/networkstack/ModuleNetworkStackClient$Dependencies;-><init>()V

    invoke-static {v0}, Lcom/android/wifi/x/android/net/networkstack/ModuleNetworkStackClient;->getInstance(Lcom/android/wifi/x/android/net/networkstack/ModuleNetworkStackClient$Dependencies;)Lcom/android/wifi/x/android/net/networkstack/ModuleNetworkStackClient;

    move-result-object v0

    return-object v0
.end method

.method public static declared-synchronized getInstance(Lcom/android/wifi/x/android/net/networkstack/ModuleNetworkStackClient$Dependencies;)Lcom/android/wifi/x/android/net/networkstack/ModuleNetworkStackClient;
    .registers 3

    const-class v0, Lcom/android/wifi/x/android/net/networkstack/ModuleNetworkStackClient;

    monitor-enter v0

    .line 63
    :try_start_3
    sget-object v1, Lcom/android/wifi/x/android/net/networkstack/ModuleNetworkStackClient;->sInstance:Lcom/android/wifi/x/android/net/networkstack/ModuleNetworkStackClient;

    if-nez v1, :cond_14

    .line 64
    new-instance v1, Lcom/android/wifi/x/android/net/networkstack/ModuleNetworkStackClient;

    invoke-direct {v1, p0}, Lcom/android/wifi/x/android/net/networkstack/ModuleNetworkStackClient;-><init>(Lcom/android/wifi/x/android/net/networkstack/ModuleNetworkStackClient$Dependencies;)V

    sput-object v1, Lcom/android/wifi/x/android/net/networkstack/ModuleNetworkStackClient;->sInstance:Lcom/android/wifi/x/android/net/networkstack/ModuleNetworkStackClient;

    .line 65
    invoke-direct {v1}, Lcom/android/wifi/x/android/net/networkstack/ModuleNetworkStackClient;->startPolling()V

    goto :goto_14

    :catchall_12
    move-exception p0

    goto :goto_18

    .line 67
    :cond_14
    :goto_14
    sget-object p0, Lcom/android/wifi/x/android/net/networkstack/ModuleNetworkStackClient;->sInstance:Lcom/android/wifi/x/android/net/networkstack/ModuleNetworkStackClient;
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_12

    monitor-exit v0

    return-object p0

    :goto_18
    :try_start_18
    monitor-exit v0
    :try_end_19
    .catchall {:try_start_18 .. :try_end_19} :catchall_12

    throw p0
.end method

.method protected static declared-synchronized resetInstanceForTest()V
    .registers 2

    const-class v0, Lcom/android/wifi/x/android/net/networkstack/ModuleNetworkStackClient;

    monitor-enter v0

    const/4 v1, 0x0

    .line 72
    :try_start_4
    sput-object v1, Lcom/android/wifi/x/android/net/networkstack/ModuleNetworkStackClient;->sInstance:Lcom/android/wifi/x/android/net/networkstack/ModuleNetworkStackClient;
    :try_end_6
    .catchall {:try_start_4 .. :try_end_6} :catchall_8

    .line 73
    monitor-exit v0

    return-void

    :catchall_8
    move-exception v1

    :try_start_9
    monitor-exit v0
    :try_end_a
    .catchall {:try_start_9 .. :try_end_a} :catchall_8

    throw v1
.end method

.method private startPolling()V
    .registers 4

    .line 95
    invoke-direct {p0}, Lcom/android/wifi/x/android/net/networkstack/ModuleNetworkStackClient;->getAliveNetworkStack()Landroid/os/IBinder;

    move-result-object v0

    if-eqz v0, :cond_e

    .line 100
    invoke-static {v0}, Lcom/android/wifi/x/android/net/INetworkStackConnector$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/wifi/x/android/net/INetworkStackConnector;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/android/net/networkstack/NetworkStackClientBase;->onNetworkStackConnected(Lcom/android/wifi/x/android/net/INetworkStackConnector;)V

    return-void

    .line 103
    :cond_e
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/android/wifi/x/android/net/networkstack/ModuleNetworkStackClient$PollingRunner;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/android/wifi/x/android/net/networkstack/ModuleNetworkStackClient$PollingRunner;-><init>(Lcom/android/wifi/x/android/net/networkstack/ModuleNetworkStackClient;Lcom/android/wifi/x/android/net/networkstack/ModuleNetworkStackClient-IA;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method
