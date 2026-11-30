.class public final Lcom/android/server/appsearch/external/localstorage/stats/ClickStats$Builder;
.super Landroid/app/appsearch/stats/BaseStats$Builder;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public mIsGoodClick:Z

.field public mResultRankGlobal:I

.field public mResultRankInBlock:I

.field public mTimeStayOnResultMillis:J

.field public mTimestampMillis:J


# virtual methods
.method public final build()Landroid/app/appsearch/stats/BaseStats;
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/appsearch/external/localstorage/stats/ClickStats;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Lcom/android/server/appsearch/external/localstorage/stats/ClickStats;-><init>(Lcom/android/server/appsearch/external/localstorage/stats/ClickStats$Builder;)V

    .line 4
    .line 5
    .line 6
    return-object v0
.end method
