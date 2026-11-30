.class public final synthetic Lcom/android/server/healthconnect/exportimport/DatabaseMerger$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/Consumer;


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 2

    .line 1
    check-cast p1, Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 2
    .line 3
    check-cast p1, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;

    .line 4
    .line 5
    const/4 p0, 0x0

    .line 6
    invoke-virtual {p1, p0}, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->setCompletedExerciseSessionId(Ljava/util/UUID;)Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;

    .line 7
    .line 8
    .line 9
    return-void
.end method
