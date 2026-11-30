.class public final synthetic Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper;

.field public synthetic f$1:Ljava/util/List;

.field public synthetic f$2:Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;

.field public synthetic f$3:J

.field public synthetic f$4:Ljava/util/Set;

.field public synthetic f$5:Ljava/util/Set;


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 16

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper$$ExternalSyntheticLambda0;->f$1:Ljava/util/List;

    .line 4
    .line 5
    iget-object v2, p0, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper$$ExternalSyntheticLambda0;->f$2:Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;

    .line 6
    .line 7
    iget-wide v10, p0, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper$$ExternalSyntheticLambda0;->f$3:J

    .line 8
    .line 9
    iget-object v12, p0, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper$$ExternalSyntheticLambda0;->f$4:Ljava/util/Set;

    .line 10
    .line 11
    iget-object p0, p0, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper$$ExternalSyntheticLambda0;->f$5:Ljava/util/Set;

    .line 12
    .line 13
    check-cast p1, Ljava/lang/Integer;

    .line 14
    .line 15
    iget-object v3, v0, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper;->mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 16
    .line 17
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 18
    .line 19
    .line 20
    move-result p1

    .line 21
    invoke-virtual {v3, p1}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getDescriptorFor(I)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 22
    .line 23
    .line 24
    move-result-object p1

    .line 25
    iget-object v3, p1, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 26
    .line 27
    invoke-virtual {v2}, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->getPackageNameFilters()Ljava/util/List;

    .line 28
    .line 29
    .line 30
    move-result-object v4

    .line 31
    invoke-virtual {v2}, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->getStartTime()J

    .line 32
    .line 33
    .line 34
    move-result-wide v5

    .line 35
    invoke-virtual {v2}, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->getEndTime()J

    .line 36
    .line 37
    .line 38
    move-result-wide v7

    .line 39
    invoke-virtual {v2}, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->isLocalTimeFilter()Z

    .line 40
    .line 41
    .line 42
    move-result v9

    .line 43
    iget-object v13, v0, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 44
    .line 45
    invoke-virtual/range {v3 .. v13}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getDeleteTableRequest(Ljava/util/List;JJZJLjava/util/Set;Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;)Lcom/android/server/healthconnect/fitness/RecordDeleteTableRequest;

    .line 46
    .line 47
    .line 48
    move-result-object p1

    .line 49
    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 50
    .line 51
    .line 52
    iget p1, v3, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->mRecordIdentifier:I

    .line 53
    .line 54
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 55
    .line 56
    .line 57
    move-result-object p1

    .line 58
    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 59
    .line 60
    .line 61
    return-void
.end method
