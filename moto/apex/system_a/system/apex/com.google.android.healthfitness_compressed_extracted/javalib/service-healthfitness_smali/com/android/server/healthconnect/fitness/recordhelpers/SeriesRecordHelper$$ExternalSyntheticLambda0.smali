.class public final synthetic Lcom/android/server/healthconnect/fitness/recordhelpers/SeriesRecordHelper$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/fitness/recordhelpers/SeriesRecordHelper;

.field public synthetic f$1:Ljava/util/List;


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/fitness/recordhelpers/SeriesRecordHelper$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/fitness/recordhelpers/SeriesRecordHelper;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/android/server/healthconnect/fitness/recordhelpers/SeriesRecordHelper$$ExternalSyntheticLambda0;->f$1:Ljava/util/List;

    .line 4
    .line 5
    check-cast p1, Landroid/health/connect/internal/datatypes/SeriesRecordInternal$Sample;

    .line 6
    .line 7
    new-instance v1, Landroid/content/ContentValues;

    .line 8
    .line 9
    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 10
    .line 11
    .line 12
    invoke-virtual {v0, v1, p1}, Lcom/android/server/healthconnect/fitness/recordhelpers/SeriesRecordHelper;->populateSampleTo(Landroid/content/ContentValues;Landroid/health/connect/internal/datatypes/SeriesRecordInternal$Sample;)V

    .line 13
    .line 14
    .line 15
    new-instance p1, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;

    .line 16
    .line 17
    invoke-virtual {v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/SeriesRecordHelper;->getSeriesDataTableName()Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    invoke-direct {p1, v0, v1}, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;-><init>(Ljava/lang/String;Landroid/content/ContentValues;)V

    .line 22
    .line 23
    .line 24
    const-string v0, "parent_key"

    .line 25
    .line 26
    iput-object v0, p1, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->mParentCol:Ljava/lang/String;

    .line 27
    .line 28
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 29
    .line 30
    .line 31
    return-void
.end method
