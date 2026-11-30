.class public final synthetic Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;


# virtual methods
.method public final run()V
    .registers 3

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;

    .line 2
    .line 3
    :try_start_2
    invoke-virtual {p0}, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->refreshTrackerStatus()V
    :try_end_5
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_5} :catch_6

    .line 4
    .line 5
    .line 6
    return-void

    .line 7
    :catch_6
    move-exception p0

    .line 8
    const-string v0, "HealthConnectTrackerManagerImpl"

    .line 9
    .line 10
    const-string v1, "Unhandled failure in permissions change listener"

    .line 11
    .line 12
    invoke-static {v0, v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 13
    .line 14
    .line 15
    return-void
.end method
