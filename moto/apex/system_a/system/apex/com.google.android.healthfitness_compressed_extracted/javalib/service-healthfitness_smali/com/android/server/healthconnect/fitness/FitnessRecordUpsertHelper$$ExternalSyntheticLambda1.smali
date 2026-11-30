.class public final synthetic Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;

.field public synthetic f$1:Ljava/util/List;


# virtual methods
.method public final run()V
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper$$ExternalSyntheticLambda1;->f$1:Ljava/util/List;

    .line 4
    .line 5
    iget-object v0, v0, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;->mRecordDateHelper:Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper;

    .line 6
    .line 7
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    new-instance v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda40;

    .line 12
    .line 13
    const/16 v2, 0xb

    .line 14
    .line 15
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda40;-><init>(I)V

    .line 16
    .line 17
    .line 18
    invoke-interface {p0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    invoke-interface {p0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    invoke-virtual {v0, p0}, Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper;->reSyncByRecordTypeIds(Ljava/util/List;)V

    .line 27
    .line 28
    .line 29
    return-void
.end method
