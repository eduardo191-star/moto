.class public final Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;
.super Landroid/app/appsearch/stats/BaseStats$Builder;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public mCallReceivedTimestampMillis:J

.field public mCallType:I

.field public mDatabase:Ljava/lang/String;

.field public mEstimatedBinderLatencyMillis:I

.field public mExecutorAcquisitionLatencyMillis:I

.field public mNumOperationsFailed:I

.field public mNumOperationsSucceeded:I

.field public mOnExecutorLatencyMillis:I

.field public mPackageName:Ljava/lang/String;

.field public mStatusCode:I

.field public mTotalLatencyMillis:I


# virtual methods
.method public final build()Landroid/app/appsearch/stats/BaseStats;
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;-><init>(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 4
    .line 5
    .line 6
    return-object v0
.end method
