.class public final Lcom/android/server/appsearch/external/localstorage/stats/ClickStats;
.super Landroid/app/appsearch/stats/BaseStats;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public final mIsGoodClick:Z

.field public final mResultRankGlobal:I

.field public final mResultRankInBlock:I

.field public final mTimeStayOnResultMillis:J

.field public final mTimestampMillis:J


# direct methods
.method public constructor <init>(Lcom/android/server/appsearch/external/localstorage/stats/ClickStats$Builder;)V
    .registers 4

    .line 1
    invoke-direct {p0, p1}, Landroid/app/appsearch/stats/BaseStats;-><init>(Landroid/app/appsearch/stats/BaseStats$Builder;)V

    .line 2
    .line 3
    .line 4
    iget-wide v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/ClickStats$Builder;->mTimestampMillis:J

    .line 5
    .line 6
    iput-wide v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/ClickStats;->mTimestampMillis:J

    .line 7
    .line 8
    iget-wide v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/ClickStats$Builder;->mTimeStayOnResultMillis:J

    .line 9
    .line 10
    iput-wide v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/ClickStats;->mTimeStayOnResultMillis:J

    .line 11
    .line 12
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/ClickStats$Builder;->mResultRankInBlock:I

    .line 13
    .line 14
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/ClickStats;->mResultRankInBlock:I

    .line 15
    .line 16
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/ClickStats$Builder;->mResultRankGlobal:I

    .line 17
    .line 18
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/ClickStats;->mResultRankGlobal:I

    .line 19
    .line 20
    iget-boolean p1, p1, Lcom/android/server/appsearch/external/localstorage/stats/ClickStats$Builder;->mIsGoodClick:Z

    .line 21
    .line 22
    iput-boolean p1, p0, Lcom/android/server/appsearch/external/localstorage/stats/ClickStats;->mIsGoodClick:Z

    .line 23
    .line 24
    return-void
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .registers 6

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "ClickStats {\n  timestampMillis=%d,\n  timeStayOnResultMillis=%d,\n  resultRankInBlock=%d,\n  resultRankGlobal=%d,\n  isGoodClick=%b\n"

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    invoke-super {p0}, Landroid/app/appsearch/stats/BaseStats;->toString()Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 13
    .line 14
    .line 15
    const-string v1, "}"

    .line 16
    .line 17
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 18
    .line 19
    .line 20
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    iget-wide v1, p0, Lcom/android/server/appsearch/external/localstorage/stats/ClickStats;->mTimestampMillis:J

    .line 25
    .line 26
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 27
    .line 28
    .line 29
    move-result-object v1

    .line 30
    iget-wide v2, p0, Lcom/android/server/appsearch/external/localstorage/stats/ClickStats;->mTimeStayOnResultMillis:J

    .line 31
    .line 32
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 33
    .line 34
    .line 35
    move-result-object v2

    .line 36
    iget v3, p0, Lcom/android/server/appsearch/external/localstorage/stats/ClickStats;->mResultRankInBlock:I

    .line 37
    .line 38
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 39
    .line 40
    .line 41
    move-result-object v3

    .line 42
    iget v4, p0, Lcom/android/server/appsearch/external/localstorage/stats/ClickStats;->mResultRankGlobal:I

    .line 43
    .line 44
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 45
    .line 46
    .line 47
    move-result-object v4

    .line 48
    iget-boolean p0, p0, Lcom/android/server/appsearch/external/localstorage/stats/ClickStats;->mIsGoodClick:Z

    .line 49
    .line 50
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 51
    .line 52
    .line 53
    move-result-object p0

    .line 54
    filled-new-array {v1, v2, v3, v4, p0}, [Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    move-result-object p0

    .line 58
    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 59
    .line 60
    .line 61
    move-result-object p0

    .line 62
    return-object p0
.end method
