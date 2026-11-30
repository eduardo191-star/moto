.class public final Lcom/android/server/stats/StatsCompanion$Lifecycle;
.super Lcom/android/server/SystemService;
.source "StatsCompanion.java"


# instance fields
.field private mStatsCompanionService:Lcom/android/server/stats/StatsCompanionService;

.field private mStatsManagerService:Lcom/android/server/stats/StatsManagerService;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 64
    invoke-direct {p0, p1}, Lcom/android/server/SystemService;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public onBootPhase(I)V
    .registers 3

    .line 86
    invoke-super {p0, p1}, Lcom/android/server/SystemService;->onBootPhase(I)V

    const/16 v0, 0x258

    if-ne p1, v0, :cond_c

    .line 88
    iget-object v0, p0, Lcom/android/server/stats/StatsCompanion$Lifecycle;->mStatsCompanionService:Lcom/android/server/stats/StatsCompanionService;

    invoke-virtual {v0}, Lcom/android/server/stats/StatsCompanionService;->systemReady()V

    :cond_c
    const/16 v0, 0x3e8

    if-ne p1, v0, :cond_15

    .line 91
    iget-object p0, p0, Lcom/android/server/stats/StatsCompanion$Lifecycle;->mStatsCompanionService:Lcom/android/server/stats/StatsCompanionService;

    invoke-virtual {p0}, Lcom/android/server/stats/StatsCompanionService;->bootCompleted()V

    :cond_15
    return-void
.end method

.method public onStart()V
    .registers 3

    .line 69
    new-instance v0, Lcom/android/server/stats/StatsCompanionService;

    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/server/stats/StatsCompanionService;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/server/stats/StatsCompanion$Lifecycle;->mStatsCompanionService:Lcom/android/server/stats/StatsCompanionService;

    .line 70
    new-instance v0, Lcom/android/server/stats/StatsManagerService;

    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/server/stats/StatsManagerService;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/server/stats/StatsCompanion$Lifecycle;->mStatsManagerService:Lcom/android/server/stats/StatsManagerService;

    .line 71
    iget-object v1, p0, Lcom/android/server/stats/StatsCompanion$Lifecycle;->mStatsCompanionService:Lcom/android/server/stats/StatsCompanionService;

    invoke-virtual {v1, v0}, Lcom/android/server/stats/StatsCompanionService;->setStatsManagerService(Lcom/android/server/stats/StatsManagerService;)V

    .line 72
    iget-object v0, p0, Lcom/android/server/stats/StatsCompanion$Lifecycle;->mStatsManagerService:Lcom/android/server/stats/StatsManagerService;

    iget-object v1, p0, Lcom/android/server/stats/StatsCompanion$Lifecycle;->mStatsCompanionService:Lcom/android/server/stats/StatsCompanionService;

    invoke-virtual {v0, v1}, Lcom/android/server/stats/StatsManagerService;->setStatsCompanionService(Lcom/android/server/stats/StatsCompanionService;)V

    .line 75
    :try_start_22
    const-string v0, "statscompanion"

    iget-object v1, p0, Lcom/android/server/stats/StatsCompanion$Lifecycle;->mStatsCompanionService:Lcom/android/server/stats/StatsCompanionService;

    invoke-virtual {p0, v0, v1}, Lcom/android/server/SystemService;->publishBinderService(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 77
    const-string v0, "statsmanager"

    iget-object v1, p0, Lcom/android/server/stats/StatsCompanion$Lifecycle;->mStatsManagerService:Lcom/android/server/stats/StatsManagerService;

    invoke-virtual {p0, v0, v1}, Lcom/android/server/SystemService;->publishBinderService(Ljava/lang/String;Landroid/os/IBinder;)V
    :try_end_30
    .catch Ljava/lang/Exception; {:try_start_22 .. :try_end_30} :catch_31

    return-void

    :catch_31
    move-exception p0

    .line 80
    const-string v0, "StatsCompanion"

    const-string v1, "Failed to publishBinderService"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method
