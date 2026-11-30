.class public final synthetic Lcom/android/server/healthconnect/common/jobs/DailyCleanupJob$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public synthetic f$0:I

.field public synthetic f$1:Ljava/util/List;


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 10

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/common/jobs/DailyCleanupJob$$ExternalSyntheticLambda0;->f$0:I

    .line 2
    .line 3
    iget-object p0, p0, Lcom/android/server/healthconnect/common/jobs/DailyCleanupJob$$ExternalSyntheticLambda0;->f$1:Ljava/util/List;

    .line 4
    .line 5
    check-cast p1, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 6
    .line 7
    new-instance v1, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;

    .line 8
    .line 9
    invoke-virtual {p1}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getMainTableName()Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object v2

    .line 13
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;-><init>(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    invoke-virtual {p1}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getStartTimeColumnName()Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object v2

    .line 20
    sget-object v3, Ljava/time/Instant;->EPOCH:Ljava/time/Instant;

    .line 21
    .line 22
    invoke-virtual {v3}, Ljava/time/Instant;->toEpochMilli()J

    .line 23
    .line 24
    .line 25
    move-result-wide v3

    .line 26
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    .line 27
    .line 28
    .line 29
    move-result-object v5

    .line 30
    int-to-long v6, v0

    .line 31
    sget-object v0, Ljava/time/temporal/ChronoUnit;->DAYS:Ljava/time/temporal/ChronoUnit;

    .line 32
    .line 33
    invoke-virtual {v5, v6, v7, v0}, Ljava/time/Instant;->minus(JLjava/time/temporal/TemporalUnit;)Ljava/time/Instant;

    .line 34
    .line 35
    .line 36
    move-result-object v0

    .line 37
    invoke-virtual {v0}, Ljava/time/Instant;->toEpochMilli()J

    .line 38
    .line 39
    .line 40
    move-result-wide v5

    .line 41
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->setTimeFilter(Ljava/lang/String;JJ)V

    .line 42
    .line 43
    .line 44
    const-string v0, "app_info_id"

    .line 45
    .line 46
    iput-object v0, v1, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->mPackageColumnName:Ljava/lang/String;

    .line 47
    .line 48
    const-string v0, "uuid"

    .line 49
    .line 50
    iput-object v0, v1, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->mIdColumnName:Ljava/lang/String;

    .line 51
    .line 52
    new-instance v0, Lcom/android/server/healthconnect/fitness/RecordDeleteTableRequest;

    .line 53
    .line 54
    iget p1, p1, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->mRecordIdentifier:I

    .line 55
    .line 56
    invoke-direct {v0, v1, p1}, Lcom/android/server/healthconnect/fitness/RecordDeleteTableRequest;-><init>(Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;I)V

    .line 57
    .line 58
    .line 59
    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 60
    .line 61
    .line 62
    return-void
.end method
