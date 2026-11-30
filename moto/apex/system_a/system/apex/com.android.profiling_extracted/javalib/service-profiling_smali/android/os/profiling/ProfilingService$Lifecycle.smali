.class public final Landroid/os/profiling/ProfilingService$Lifecycle;
.super Lcom/android/server/SystemService;
.source "ProfilingService.java"


# instance fields
.field final mService:Landroid/os/profiling/ProfilingService;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 1429
    new-instance v0, Landroid/os/profiling/ProfilingService;

    invoke-direct {v0, p1}, Landroid/os/profiling/ProfilingService;-><init>(Landroid/content/Context;)V

    invoke-direct {p0, p1, v0}, Landroid/os/profiling/ProfilingService$Lifecycle;-><init>(Landroid/content/Context;Landroid/os/profiling/ProfilingService;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/profiling/ProfilingService;)V
    .registers 3

    .line 1434
    invoke-direct {p0, p1}, Lcom/android/server/SystemService;-><init>(Landroid/content/Context;)V

    .line 1435
    iput-object p2, p0, Landroid/os/profiling/ProfilingService$Lifecycle;->mService:Landroid/os/profiling/ProfilingService;

    return-void
.end method


# virtual methods
.method public onBootPhase(I)V
    .registers 2

    .line 1449
    invoke-super {p0, p1}, Lcom/android/server/SystemService;->onBootPhase(I)V

    return-void
.end method

.method public onStart()V
    .registers 3

    .line 1441
    :try_start_0
    const-string v0, "profiling_service"

    iget-object v1, p0, Landroid/os/profiling/ProfilingService$Lifecycle;->mService:Landroid/os/profiling/ProfilingService;

    invoke-virtual {p0, v0, v1}, Lcom/android/server/SystemService;->publishBinderService(Ljava/lang/String;Landroid/os/IBinder;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_7} :catch_7

    :catch_7
    return-void
.end method
