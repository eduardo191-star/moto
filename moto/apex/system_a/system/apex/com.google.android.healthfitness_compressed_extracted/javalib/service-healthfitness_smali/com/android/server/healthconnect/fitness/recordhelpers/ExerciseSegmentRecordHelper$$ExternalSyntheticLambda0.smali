.class public final synthetic Lcom/android/server/healthconnect/fitness/recordhelpers/ExerciseSegmentRecordHelper$$ExternalSyntheticLambda0;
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
    iget-object p0, p0, Lcom/android/server/healthconnect/fitness/recordhelpers/ExerciseSegmentRecordHelper$$ExternalSyntheticLambda0;->f$0:Ljava/util/List;

    .line 2
    .line 3
    check-cast p1, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;

    .line 4
    .line 5
    new-instance v0, Landroid/content/ContentValues;

    .line 6
    .line 7
    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 8
    .line 9
    .line 10
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->getStartTime()J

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
    const-string v2, "segment_start_time"

    .line 19
    .line 20
    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 21
    .line 22
    .line 23
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->getEndTime()J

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
    const-string v2, "segment_end_time"

    .line 32
    .line 33
    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 34
    .line 35
    .line 36
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->getSegmentType()I

    .line 37
    .line 38
    .line 39
    move-result v1

    .line 40
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 41
    .line 42
    .line 43
    move-result-object v1

    .line 44
    const-string v2, "segment_type"

    .line 45
    .line 46
    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 47
    .line 48
    .line 49
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->getRepetitionsCount()I

    .line 50
    .line 51
    .line 52
    move-result v1

    .line 53
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 54
    .line 55
    .line 56
    move-result-object v1

    .line 57
    const-string v2, "repetitions_count"

    .line 58
    .line 59
    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 60
    .line 61
    .line 62
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isExerciseSegmentImprovementsEnabled()Z

    .line 63
    .line 64
    .line 65
    move-result v1

    .line 66
    if-eqz v1, :cond_66

    .line 67
    .line 68
    const-string v1, "weight_grams"

    .line 69
    .line 70
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->getWeightGrams()Ljava/lang/Double;

    .line 71
    .line 72
    .line 73
    move-result-object v2

    .line 74
    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 75
    .line 76
    .line 77
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->getSetIndex()I

    .line 78
    .line 79
    .line 80
    move-result v1

    .line 81
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 82
    .line 83
    .line 84
    move-result-object v1

    .line 85
    const-string v2, "set_index"

    .line 86
    .line 87
    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 88
    .line 89
    .line 90
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->getRateOfPerceivedExertion()F

    .line 91
    .line 92
    .line 93
    move-result p1

    .line 94
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 95
    .line 96
    .line 97
    move-result-object p1

    .line 98
    const-string v1, "rate_of_perceived_exertion"

    .line 99
    .line 100
    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 101
    .line 102
    .line 103
    :cond_66
    new-instance p1, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;

    .line 104
    .line 105
    const-string v1, "exercise_segments_table"

    .line 106
    .line 107
    invoke-direct {p1, v1, v0}, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;-><init>(Ljava/lang/String;Landroid/content/ContentValues;)V

    .line 108
    .line 109
    .line 110
    const-string v0, "parent_key"

    .line 111
    .line 112
    iput-object v0, p1, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->mParentCol:Ljava/lang/String;

    .line 113
    .line 114
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 115
    .line 116
    .line 117
    return-void
.end method
