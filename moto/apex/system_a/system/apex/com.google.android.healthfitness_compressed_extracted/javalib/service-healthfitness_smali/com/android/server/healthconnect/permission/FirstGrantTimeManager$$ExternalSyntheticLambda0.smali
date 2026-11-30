.class public final synthetic Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;

.field public synthetic f$1:I

.field public synthetic f$2:Landroid/os/UserHandle;

.field public synthetic f$3:[Ljava/lang/String;


# virtual methods
.method public final run()V
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;

    .line 2
    .line 3
    iget v1, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$$ExternalSyntheticLambda0;->f$1:I

    .line 4
    .line 5
    iget-object v2, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$$ExternalSyntheticLambda0;->f$2:Landroid/os/UserHandle;

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$$ExternalSyntheticLambda0;->f$3:[Ljava/lang/String;

    .line 8
    .line 9
    invoke-virtual {v0, v1, v2, p0}, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->updateFirstGrantTimesFromPermissionState(ILandroid/os/UserHandle;[Ljava/lang/String;)V

    .line 10
    .line 11
    .line 12
    return-void
.end method
