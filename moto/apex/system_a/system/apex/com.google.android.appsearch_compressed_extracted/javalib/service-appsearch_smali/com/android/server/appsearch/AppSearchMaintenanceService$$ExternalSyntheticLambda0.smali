.class public final synthetic Lcom/android/server/appsearch/AppSearchMaintenanceService$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public synthetic f$0:Lcom/android/server/appsearch/AppSearchMaintenanceService;

.field public synthetic f$1:Landroid/app/job/JobParameters;

.field public synthetic f$2:I

.field public synthetic f$3:Landroid/os/CancellationSignal;


# virtual methods
.method public final run()V
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchMaintenanceService$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/appsearch/AppSearchMaintenanceService;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/appsearch/AppSearchMaintenanceService$$ExternalSyntheticLambda0;->f$1:Landroid/app/job/JobParameters;

    .line 4
    .line 5
    iget v2, p0, Lcom/android/server/appsearch/AppSearchMaintenanceService$$ExternalSyntheticLambda0;->f$2:I

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchMaintenanceService$$ExternalSyntheticLambda0;->f$3:Landroid/os/CancellationSignal;

    .line 8
    .line 9
    sget v3, Lcom/android/server/appsearch/AppSearchMaintenanceService;->$r8$clinit:I

    .line 10
    .line 11
    invoke-virtual {v0, v0, v1, v2, p0}, Lcom/android/server/appsearch/AppSearchMaintenanceService;->doFullyPersistJobForUser(Landroid/content/Context;Landroid/app/job/JobParameters;ILandroid/os/CancellationSignal;)Z

    .line 12
    .line 13
    .line 14
    return-void
.end method
