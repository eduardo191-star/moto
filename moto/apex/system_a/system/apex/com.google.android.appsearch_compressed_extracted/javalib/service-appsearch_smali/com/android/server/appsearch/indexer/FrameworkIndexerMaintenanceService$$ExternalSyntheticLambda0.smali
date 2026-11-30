.class public final synthetic Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceService$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public synthetic f$0:Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceService;

.field public synthetic f$1:Landroid/app/job/JobParameters;

.field public synthetic f$2:Landroid/os/UserHandle;

.field public synthetic f$3:Landroid/os/CancellationSignal;


# virtual methods
.method public final run()V
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceService$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceService;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceService$$ExternalSyntheticLambda0;->f$1:Landroid/app/job/JobParameters;

    .line 4
    .line 5
    iget-object v2, p0, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceService$$ExternalSyntheticLambda0;->f$2:Landroid/os/UserHandle;

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceService$$ExternalSyntheticLambda0;->f$3:Landroid/os/CancellationSignal;

    .line 8
    .line 9
    sget-object v3, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceService;->EXTRA_USER_ID:Ljava/lang/String;

    .line 10
    .line 11
    invoke-virtual {v0, v0, v1, v2, p0}, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceService;->doUpdateForUser(Landroid/content/Context;Landroid/app/job/JobParameters;Landroid/os/UserHandle;Landroid/os/CancellationSignal;)Z

    .line 12
    .line 13
    .line 14
    return-void
.end method
