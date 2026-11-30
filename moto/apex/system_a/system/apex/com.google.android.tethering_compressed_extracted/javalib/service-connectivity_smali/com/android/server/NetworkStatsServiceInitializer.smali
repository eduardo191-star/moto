.class public final Lcom/android/server/NetworkStatsServiceInitializer;
.super Lcom/android/server/SystemService;
.source "NetworkStatsServiceInitializer.java"


# static fields
.field private static final ENABLE_NETWORK_TRACING:Ljava/lang/String; = "enable_network_tracing"

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final mNetworkTracingFlagEnabled:Z

.field private final mStatsService:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 33
    const-class v0, Lcom/android/server/NetworkStatsServiceInitializer;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/NetworkStatsServiceInitializer;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 39
    invoke-direct {p0, p1}, Lcom/android/server/SystemService;-><init>(Landroid/content/Context;)V

    .line 41
    const-string v0, "service-connectivity"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 42
    invoke-direct {p0, p1}, Lcom/android/server/NetworkStatsServiceInitializer;->maybeCreateNetworkStatsService(Landroid/content/Context;)Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/NetworkStatsServiceInitializer;->mStatsService:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    .line 43
    const-string v0, "enable_network_tracing"

    invoke-static {p1, v0}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->isTetheringFeatureEnabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/server/NetworkStatsServiceInitializer;->mNetworkTracingFlagEnabled:Z

    return-void
.end method

.method private maybeCreateNetworkStatsService(Landroid/content/Context;)Landroid/net/connectivity/com/android/server/net/NetworkStatsService;
    .registers 2

    .line 78
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result p0

    if-nez p0, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 80
    :cond_8
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->create(Landroid/content/Context;)Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public onBootPhase(I)V
    .registers 3

    const/16 v0, 0x226

    if-ne p1, v0, :cond_b

    .line 69
    iget-object p0, p0, Lcom/android/server/NetworkStatsServiceInitializer;->mStatsService:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    if-eqz p0, :cond_b

    .line 70
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->systemReady()V

    :cond_b
    return-void
.end method

.method public onStart()V
    .registers 4

    .line 49
    iget-object v0, p0, Lcom/android/server/NetworkStatsServiceInitializer;->mStatsService:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    if-eqz v0, :cond_1a

    .line 50
    sget-object v0, Lcom/android/server/NetworkStatsServiceInitializer;->TAG:Ljava/lang/String;

    const-string v1, "Registering netstats"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 51
    iget-object v0, p0, Lcom/android/server/NetworkStatsServiceInitializer;->mStatsService:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    const/4 v1, 0x0

    const-string v2, "netstats"

    invoke-virtual {p0, v2, v0, v1}, Lcom/android/server/SystemService;->publishBinderService(Ljava/lang/String;Landroid/os/IBinder;Z)V

    .line 53
    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/net/TrafficStats;->init(Landroid/content/Context;)V

    .line 59
    :cond_1a
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-eqz v0, :cond_38

    iget-boolean p0, p0, Lcom/android/server/NetworkStatsServiceInitializer;->mNetworkTracingFlagEnabled:Z

    if-nez p0, :cond_2e

    sget-object p0, Landroid/os/Build;->TYPE:Ljava/lang/String;

    const-string v0, "user"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_38

    .line 60
    :cond_2e
    sget-object p0, Lcom/android/server/NetworkStatsServiceInitializer;->TAG:Ljava/lang/String;

    const-string v0, "Initializing network tracing hooks"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 61
    invoke-static {}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->nativeInitNetworkTracing()V

    :cond_38
    return-void
.end method
