.class public final Lcom/android/server/healthconnect/fitness/recordhelpers/ExerciseSessionRecordHelper$1;
.super Lcom/android/server/healthconnect/storage/request/ReadTableRequest;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public final synthetic val$session:Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;


# direct methods
.method public constructor <init>(Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;)V
    .registers 2

    .line 1
    iput-object p1, p0, Lcom/android/server/healthconnect/fitness/recordhelpers/ExerciseSessionRecordHelper$1;->val$session:Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;

    .line 2
    .line 3
    const-string p1, "planned_exercise_session_record_table"

    .line 4
    .line 5
    invoke-direct {p0, p1}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final getReadCommand()Ljava/lang/String;
    .registers 4

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "SELECT column1 as uuid,column2 as app_info_id FROM (VALUES ("

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget-object v1, p0, Lcom/android/server/healthconnect/fitness/recordhelpers/ExerciseSessionRecordHelper$1;->val$session:Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;

    .line 9
    .line 10
    invoke-virtual {v1}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getPlannedExerciseSessionId()Ljava/util/UUID;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    invoke-static {v1}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getHexString(Ljava/util/UUID;)Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object v1

    .line 18
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 19
    .line 20
    .line 21
    const-string v1, ","

    .line 22
    .line 23
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 24
    .line 25
    .line 26
    iget-object p0, p0, Lcom/android/server/healthconnect/fitness/recordhelpers/ExerciseSessionRecordHelper$1;->val$session:Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;

    .line 27
    .line 28
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getAppInfoId()J

    .line 29
    .line 30
    .line 31
    move-result-wide v1

    .line 32
    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 33
    .line 34
    .line 35
    const-string p0, "))"

    .line 36
    .line 37
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 38
    .line 39
    .line 40
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    return-object p0
.end method
