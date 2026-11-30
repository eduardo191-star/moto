.class public final synthetic Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Landroid/content/pm/PackageManager$OnPermissionsChangedListener;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;


# virtual methods
.method public final onPermissionsChanged(I)V
    .registers 3

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;

    .line 2
    .line 3
    iget-object p1, p0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

    .line 4
    .line 5
    new-instance v0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl$$ExternalSyntheticLambda4;

    .line 6
    .line 7
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    iput-object p0, v0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;

    .line 11
    .line 12
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 13
    .line 14
    .line 15
    invoke-virtual {p1, v0}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->scheduleInternalTask(Ljava/lang/Runnable;)V

    .line 16
    .line 17
    .line 18
    return-void
.end method
