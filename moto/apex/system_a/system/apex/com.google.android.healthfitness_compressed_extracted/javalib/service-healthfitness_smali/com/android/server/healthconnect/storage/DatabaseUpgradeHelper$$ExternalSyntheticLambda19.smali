.class public final synthetic Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda19;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/Predicate;


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 1
    check-cast p1, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 2
    .line 3
    iget p0, p1, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->mRecordIdentifier:I

    .line 4
    .line 5
    if-lez p0, :cond_c

    .line 6
    .line 7
    const/16 p1, 0x27

    .line 8
    .line 9
    if-ge p0, p1, :cond_c

    .line 10
    .line 11
    const/4 p0, 0x1

    .line 12
    return p0

    .line 13
    :cond_c
    const/4 p0, 0x0

    .line 14
    return p0
.end method
