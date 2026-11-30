.class public final synthetic Lcom/android/server/healthconnect/fitness/recordhelpers/ExerciseLapRecordHelper$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public synthetic f$0:Ljava/util/List;


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 5

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/fitness/recordhelpers/ExerciseLapRecordHelper$$ExternalSyntheticLambda0;->f$0:Ljava/util/List;

    .line 2
    .line 3
    check-cast p1, Landroid/health/connect/internal/datatypes/ExerciseLapInternal;

    .line 4
    .line 5
    new-instance v0, Landroid/content/ContentValues;

    .line 6
    .line 7
    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 8
    .line 9
    .line 10
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseLapInternal;->getStartTime()J

    .line 11
    .line 12
    .line 13
    move-result-wide v1

    .line 14
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 15
    .line 16
    .line 17
    move-result-object v1

    .line 18
    const-string v2, "lap_start_time"

    .line 19
    .line 20
    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 21
    .line 22
    .line 23
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseLapInternal;->getEndTime()J

    .line 24
    .line 25
    .line 26
    move-result-wide v1

    .line 27
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    const-string v2, "lap_end_time"

    .line 32
    .line 33
    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 34
    .line 35
    .line 36
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseLapInternal;->getLength()D

    .line 37
    .line 38
    .line 39
    move-result-wide v1

    .line 40
    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 41
    .line 42
    .line 43
    move-result-object p1

    .line 44
    const-string v1, "lap_length"

    .line 45
    .line 46
    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 47
    .line 48
    .line 49
    new-instance p1, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;

    .line 50
    .line 51
    const-string v1, "exercise_laps_table"

    .line 52
    .line 53
    invoke-direct {p1, v1, v0}, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;-><init>(Ljava/lang/String;Landroid/content/ContentValues;)V

    .line 54
    .line 55
    .line 56
    const-string v0, "parent_key"

    .line 57
    .line 58
    iput-object v0, p1, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->mParentCol:Ljava/lang/String;

    .line 59
    .line 60
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 61
    .line 62
    .line 63
    return-void
.end method
