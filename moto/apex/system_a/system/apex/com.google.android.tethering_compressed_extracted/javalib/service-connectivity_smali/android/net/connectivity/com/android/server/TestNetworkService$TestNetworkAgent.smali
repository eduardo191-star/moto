.class public Landroid/net/connectivity/com/android/server/TestNetworkService$TestNetworkAgent;
.super Landroid/net/NetworkAgent;
.source "TestNetworkService.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/TestNetworkService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "TestNetworkAgent"
.end annotation


# instance fields
.field private mBinder:Landroid/os/IBinder;

.field private final mBinderLock:Ljava/lang/Object;

.field private final mUid:I

.field final synthetic this$0:Landroid/net/connectivity/com/android/server/TestNetworkService;


# direct methods
.method static bridge synthetic -$$Nest$fgetmUid(Landroid/net/connectivity/com/android/server/TestNetworkService$TestNetworkAgent;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/net/connectivity/com/android/server/TestNetworkService$TestNetworkAgent;->mUid:I

    return p0
.end method

.method static bridge synthetic -$$Nest$mteardown(Landroid/net/connectivity/com/android/server/TestNetworkService$TestNetworkAgent;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/TestNetworkService$TestNetworkAgent;->teardown()V

    return-void
.end method

.method private constructor <init>(Landroid/net/connectivity/com/android/server/TestNetworkService;Landroid/content/Context;Landroid/os/Looper;Landroid/net/NetworkCapabilities;Landroid/net/LinkProperties;Landroid/net/NetworkAgentConfig;ILandroid/os/IBinder;Landroid/net/NetworkProvider;)V
    .registers 20

    move-object/from16 v0, p8

    .line 192
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/TestNetworkService$TestNetworkAgent;->this$0:Landroid/net/connectivity/com/android/server/TestNetworkService;

    .line 193
    const-string v4, "TestNetworkAgent"

    const/4 v7, 0x1

    move-object v1, p0

    move-object v2, p2

    move-object v3, p3

    move-object v5, p4

    move-object v6, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p9

    invoke-direct/range {v1 .. v9}, Landroid/net/NetworkAgent;-><init>(Landroid/content/Context;Landroid/os/Looper;Ljava/lang/String;Landroid/net/NetworkCapabilities;Landroid/net/LinkProperties;ILandroid/net/NetworkAgentConfig;Landroid/net/NetworkProvider;)V

    .line 181
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/TestNetworkService$TestNetworkAgent;->mBinderLock:Ljava/lang/Object;

    move/from16 p2, p7

    .line 194
    iput p2, p0, Landroid/net/connectivity/com/android/server/TestNetworkService$TestNetworkAgent;->mUid:I

    .line 195
    monitor-enter p1

    .line 196
    :try_start_1f
    iput-object v0, p0, Landroid/net/connectivity/com/android/server/TestNetworkService$TestNetworkAgent;->mBinder:Landroid/os/IBinder;
    :try_end_21
    .catchall {:try_start_1f .. :try_end_21} :catchall_27

    const/4 p2, 0x0

    .line 199
    :try_start_22
    invoke-interface {v0, p0, p2}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_25
    .catch Landroid/os/RemoteException; {:try_start_22 .. :try_end_25} :catch_2a
    .catchall {:try_start_22 .. :try_end_25} :catchall_27

    .line 204
    :try_start_25
    monitor-exit p1

    return-void

    :catchall_27
    move-exception v0

    move-object p0, v0

    goto :goto_30

    :catch_2a
    move-exception v0

    move-object p2, v0

    .line 201
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/TestNetworkService$TestNetworkAgent;->binderDied()V

    .line 202
    throw p2

    .line 204
    :goto_30
    monitor-exit p1
    :try_end_31
    .catchall {:try_start_25 .. :try_end_31} :catchall_27

    throw p0
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/server/TestNetworkService;Landroid/content/Context;Landroid/os/Looper;Landroid/net/NetworkCapabilities;Landroid/net/LinkProperties;Landroid/net/NetworkAgentConfig;ILandroid/os/IBinder;Landroid/net/NetworkProvider;Landroid/net/connectivity/com/android/server/TestNetworkService-IA;)V
    .registers 11

    .line 0
    invoke-direct/range {p0 .. p9}, Landroid/net/connectivity/com/android/server/TestNetworkService$TestNetworkAgent;-><init>(Landroid/net/connectivity/com/android/server/TestNetworkService;Landroid/content/Context;Landroid/os/Looper;Landroid/net/NetworkCapabilities;Landroid/net/LinkProperties;Landroid/net/NetworkAgentConfig;ILandroid/os/IBinder;Landroid/net/NetworkProvider;)V

    return-void
.end method

.method private teardown()V
    .registers 4

    .line 222
    invoke-virtual {p0}, Landroid/net/NetworkAgent;->unregister()V

    .line 226
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/TestNetworkService$TestNetworkAgent;->mBinderLock:Ljava/lang/Object;

    monitor-enter v0

    .line 228
    :try_start_6
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/TestNetworkService$TestNetworkAgent;->mBinder:Landroid/os/IBinder;

    if-nez v1, :cond_e

    monitor-exit v0

    return-void

    :catchall_c
    move-exception p0

    goto :goto_33

    :cond_e
    const/4 v2, 0x0

    .line 229
    invoke-interface {v1, p0, v2}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    const/4 v1, 0x0

    .line 230
    iput-object v1, p0, Landroid/net/connectivity/com/android/server/TestNetworkService$TestNetworkAgent;->mBinder:Landroid/os/IBinder;

    .line 231
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_6 .. :try_end_16} :catchall_c

    .line 235
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/TestNetworkService$TestNetworkAgent;->this$0:Landroid/net/connectivity/com/android/server/TestNetworkService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/TestNetworkService;->-$$Nest$fgetmTestNetworkTracker(Landroid/net/connectivity/com/android/server/TestNetworkService;)Landroid/util/SparseArray;

    move-result-object v1

    monitor-enter v1

    .line 236
    :try_start_1d
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/TestNetworkService$TestNetworkAgent;->this$0:Landroid/net/connectivity/com/android/server/TestNetworkService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/TestNetworkService;->-$$Nest$fgetmTestNetworkTracker(Landroid/net/connectivity/com/android/server/TestNetworkService;)Landroid/util/SparseArray;

    move-result-object v0

    invoke-virtual {p0}, Landroid/net/NetworkAgent;->getNetwork()Landroid/net/Network;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/Network;->getNetId()I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/util/SparseArray;->remove(I)V

    .line 237
    monitor-exit v1

    return-void

    :catchall_30
    move-exception p0

    monitor-exit v1
    :try_end_32
    .catchall {:try_start_1d .. :try_end_32} :catchall_30

    throw p0

    .line 231
    :goto_33
    :try_start_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_33 .. :try_end_34} :catchall_c

    throw p0
.end method


# virtual methods
.method public binderDied()V
    .registers 1

    .line 213
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/TestNetworkService$TestNetworkAgent;->teardown()V

    return-void
.end method
