.class public final synthetic Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;


# virtual methods
.method public final run()V
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;->writeBatchAndScheduleNextWrite(Z)V

    .line 5
    .line 6
    .line 7
    return-void
.end method
