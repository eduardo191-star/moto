.class public final synthetic Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public synthetic f$0:Ljava/util/List;

.field public synthetic f$1:Ljava/util/Set;

.field public synthetic f$2:Ljava/util/Set;


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 8

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper$$ExternalSyntheticLambda4;->f$0:Ljava/util/List;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper$$ExternalSyntheticLambda4;->f$1:Ljava/util/Set;

    .line 4
    .line 5
    iget-object p0, p0, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper$$ExternalSyntheticLambda4;->f$2:Ljava/util/Set;

    .line 6
    .line 7
    check-cast p1, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 8
    .line 9
    check-cast p2, Ljava/util/List;

    .line 10
    .line 11
    new-instance v2, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;

    .line 12
    .line 13
    invoke-virtual {p1}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getMainTableName()Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v3

    .line 17
    iget v4, p1, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->mRecordIdentifier:I

    .line 18
    .line 19
    invoke-direct {v2, v3}, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;-><init>(Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    const-string v3, "app_info_id"

    .line 23
    .line 24
    iput-object v3, v2, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->mPackageColumnName:Ljava/lang/String;

    .line 25
    .line 26
    const-string v3, "uuid"

    .line 27
    .line 28
    invoke-static {p2}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getListOfHexStrings(Ljava/util/List;)Ljava/util/List;

    .line 29
    .line 30
    .line 31
    move-result-object p2

    .line 32
    invoke-virtual {v2, v3, p2}, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->setIds(Ljava/lang/String;Ljava/util/List;)V

    .line 33
    .line 34
    .line 35
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isSymptomsEnabled()Z

    .line 36
    .line 37
    .line 38
    move-result p2

    .line 39
    if-eqz p2, :cond_2b

    .line 40
    .line 41
    invoke-virtual {p1, v2, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->addAdditionalDeletionFilters(Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;Ljava/util/Set;)V

    .line 42
    .line 43
    .line 44
    :cond_2b
    new-instance p1, Lcom/android/server/healthconnect/fitness/RecordDeleteTableRequest;

    .line 45
    .line 46
    invoke-direct {p1, v2, v4}, Lcom/android/server/healthconnect/fitness/RecordDeleteTableRequest;-><init>(Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;I)V

    .line 47
    .line 48
    .line 49
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 50
    .line 51
    .line 52
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 53
    .line 54
    .line 55
    move-result-object p1

    .line 56
    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 57
    .line 58
    .line 59
    return-void
.end method
