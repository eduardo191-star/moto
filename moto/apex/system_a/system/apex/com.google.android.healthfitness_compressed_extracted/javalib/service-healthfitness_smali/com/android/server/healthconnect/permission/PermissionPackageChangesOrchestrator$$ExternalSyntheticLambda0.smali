.class public final synthetic Lcom/android/server/healthconnect/permission/PermissionPackageChangesOrchestrator$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;


# virtual methods
.method public final run()V
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/permission/PermissionPackageChangesOrchestrator$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->initializeOrRefresh()V

    .line 4
    .line 5
    .line 6
    return-void
.end method
