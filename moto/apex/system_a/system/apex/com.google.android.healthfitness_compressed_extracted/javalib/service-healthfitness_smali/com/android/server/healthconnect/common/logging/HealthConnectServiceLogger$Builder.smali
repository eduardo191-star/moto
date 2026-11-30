.class public final Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public mCallerForegroundState:I

.field public mDuration:J

.field public mErrorCode:I

.field public final mHealthDataServiceApiMethod:I

.field public mHealthDataServiceApiStatus:I

.field public final mHoldsDataManagementPermission:Z

.field public mMedicalResourceTypes:Ljava/util/Set;

.field public mNumberOfRecords:I

.field public mPackageName:Ljava/lang/String;

.field public mRateLimit:I

.field public final mRecordTypes:[I

.field public final mStartTime:J

.field public mStatsLog:Landroid/health/HealthFitnessStatsLog;


# direct methods
.method public constructor <init>(IZ)V
    .registers 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Landroid/health/HealthFitnessStatsLog;

    .line 5
    .line 6
    invoke-direct {v0}, Landroid/health/HealthFitnessStatsLog;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 10
    .line 11
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 12
    .line 13
    .line 14
    move-result-wide v0

    .line 15
    iput-wide v0, p0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mStartTime:J

    .line 16
    .line 17
    iput p1, p0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mHealthDataServiceApiMethod:I

    .line 18
    .line 19
    const/4 p1, 0x0

    .line 20
    iput p1, p0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mHealthDataServiceApiStatus:I

    .line 21
    .line 22
    iput p1, p0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mErrorCode:I

    .line 23
    .line 24
    iput-boolean p2, p0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mHoldsDataManagementPermission:Z

    .line 25
    .line 26
    const/4 p2, 0x1

    .line 27
    iput p2, p0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mRateLimit:I

    .line 28
    .line 29
    iput p1, p0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mNumberOfRecords:I

    .line 30
    .line 31
    const/4 p2, 0x6

    .line 32
    new-array p2, p2, [I

    .line 33
    .line 34
    iput-object p2, p0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mRecordTypes:[I

    .line 35
    .line 36
    const/4 v0, -0x1

    .line 37
    invoke-static {p2, v0}, Ljava/util/Arrays;->fill([II)V

    .line 38
    .line 39
    .line 40
    new-instance p2, Ljava/util/HashSet;

    .line 41
    .line 42
    invoke-direct {p2}, Ljava/util/HashSet;-><init>()V

    .line 43
    .line 44
    .line 45
    iput-object p2, p0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mMedicalResourceTypes:Ljava/util/Set;

    .line 46
    .line 47
    const-string p2, "UNKNOWN"

    .line 48
    .line 49
    iput-object p2, p0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mPackageName:Ljava/lang/String;

    .line 50
    .line 51
    iput p1, p0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mCallerForegroundState:I

    .line 52
    .line 53
    return-void
.end method


# virtual methods
.method public final build()Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;
    .registers 5

    .line 1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    iget-wide v2, p0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mStartTime:J

    .line 6
    .line 7
    sub-long/2addr v0, v2

    .line 8
    iput-wide v0, p0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mDuration:J

    .line 9
    .line 10
    new-instance v0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;

    .line 11
    .line 12
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 13
    .line 14
    .line 15
    iget v1, p0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mHealthDataServiceApiMethod:I

    .line 16
    .line 17
    iput v1, v0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;->mHealthDataServiceApiMethod:I

    .line 18
    .line 19
    iget v1, p0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mHealthDataServiceApiStatus:I

    .line 20
    .line 21
    iput v1, v0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;->mHealthDataServiceApiStatus:I

    .line 22
    .line 23
    iget v1, p0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mErrorCode:I

    .line 24
    .line 25
    iput v1, v0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;->mErrorCode:I

    .line 26
    .line 27
    iget-wide v1, p0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mDuration:J

    .line 28
    .line 29
    iput-wide v1, v0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;->mDuration:J

    .line 30
    .line 31
    iget-boolean v1, p0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mHoldsDataManagementPermission:Z

    .line 32
    .line 33
    iput-boolean v1, v0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;->mHoldsDataManagementPermission:Z

    .line 34
    .line 35
    iget v1, p0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mRateLimit:I

    .line 36
    .line 37
    iput v1, v0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;->mRateLimit:I

    .line 38
    .line 39
    iget v1, p0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mNumberOfRecords:I

    .line 40
    .line 41
    iput v1, v0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;->mNumberOfRecords:I

    .line 42
    .line 43
    iget-object v1, p0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mRecordTypes:[I

    .line 44
    .line 45
    iput-object v1, v0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;->mRecordTypes:[I

    .line 46
    .line 47
    iget-object v1, p0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mMedicalResourceTypes:Ljava/util/Set;

    .line 48
    .line 49
    iput-object v1, v0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;->mMedicalResourceTypes:Ljava/util/Set;

    .line 50
    .line 51
    iget-object v1, p0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mPackageName:Ljava/lang/String;

    .line 52
    .line 53
    iput-object v1, v0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;->mPackageName:Ljava/lang/String;

    .line 54
    .line 55
    iget v1, p0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mCallerForegroundState:I

    .line 56
    .line 57
    iput v1, v0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;->mCallerForegroundState:I

    .line 58
    .line 59
    iget-object p0, p0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 60
    .line 61
    iput-object p0, v0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 62
    .line 63
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 64
    .line 65
    .line 66
    return-object v0
.end method

.method public final setCallerForegroundState(Z)V
    .registers 2

    .line 1
    if-eqz p1, :cond_4

    .line 2
    .line 3
    const/4 p1, 0x1

    .line 4
    goto :goto_5

    .line 5
    :cond_4
    const/4 p1, 0x2

    .line 6
    :goto_5
    iput p1, p0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mCallerForegroundState:I

    .line 7
    .line 8
    return-void
.end method

.method public final setDataTypesFromRecordInternals(Ljava/util/List;)V
    .registers 6

    .line 1
    new-instance v0, Ljava/util/HashMap;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    :goto_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 11
    .line 12
    .line 13
    move-result v1

    .line 14
    const/4 v2, 0x0

    .line 15
    if-eqz v1, :cond_44

    .line 16
    .line 17
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    check-cast v1, Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 22
    .line 23
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getInstance()Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 24
    .line 25
    .line 26
    move-result-object v3

    .line 27
    invoke-virtual {v1}, Landroid/health/connect/internal/datatypes/RecordInternal;->getRecordType()I

    .line 28
    .line 29
    .line 30
    move-result v1

    .line 31
    invoke-virtual {v3, v1}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getDescriptorFor(I)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 32
    .line 33
    .line 34
    move-result-object v1

    .line 35
    iget v1, v1, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->mLoggingEnum:I

    .line 36
    .line 37
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 38
    .line 39
    .line 40
    move-result-object v3

    .line 41
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 42
    .line 43
    .line 44
    move-result-object v2

    .line 45
    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    move-result-object v2

    .line 49
    check-cast v2, Ljava/lang/Integer;

    .line 50
    .line 51
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 52
    .line 53
    .line 54
    move-result v2

    .line 55
    add-int/lit8 v2, v2, 0x1

    .line 56
    .line 57
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 58
    .line 59
    .line 60
    move-result-object v1

    .line 61
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 62
    .line 63
    .line 64
    move-result-object v2

    .line 65
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    goto :goto_9

    .line 69
    :cond_44
    new-instance p1, Ljava/util/ArrayList;

    .line 70
    .line 71
    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    .line 72
    .line 73
    .line 74
    move-result-object v0

    .line 75
    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 76
    .line 77
    .line 78
    invoke-static {}, Ljava/util/Map$Entry;->comparingByValue()Ljava/util/Comparator;

    .line 79
    .line 80
    .line 81
    move-result-object v0

    .line 82
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->sort(Ljava/util/Comparator;)V

    .line 83
    .line 84
    .line 85
    :goto_54
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 86
    .line 87
    .line 88
    move-result v0

    .line 89
    const/4 v1, 0x6

    .line 90
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    .line 91
    .line 92
    .line 93
    move-result v0

    .line 94
    if-ge v2, v0, :cond_76

    .line 95
    .line 96
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 97
    .line 98
    .line 99
    move-result-object v0

    .line 100
    check-cast v0, Ljava/util/Map$Entry;

    .line 101
    .line 102
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 103
    .line 104
    .line 105
    move-result-object v0

    .line 106
    check-cast v0, Ljava/lang/Integer;

    .line 107
    .line 108
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 109
    .line 110
    .line 111
    move-result v0

    .line 112
    iget-object v1, p0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mRecordTypes:[I

    .line 113
    .line 114
    aput v0, v1, v2

    .line 115
    .line 116
    add-int/lit8 v2, v2, 0x1

    .line 117
    .line 118
    goto :goto_54

    .line 119
    :cond_76
    return-void
.end method

.method public final setDataTypesFromRecordTypes(Ljava/util/List;)V
    .registers 6

    .line 1
    if-eqz p1, :cond_55

    .line 2
    .line 3
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_9

    .line 8
    .line 9
    goto :goto_55

    .line 10
    :cond_9
    new-instance v0, Ljava/util/HashSet;

    .line 11
    .line 12
    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 13
    .line 14
    .line 15
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    :goto_12
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 20
    .line 21
    .line 22
    move-result v1

    .line 23
    if-eqz v1, :cond_34

    .line 24
    .line 25
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-result-object v1

    .line 29
    check-cast v1, Ljava/lang/Integer;

    .line 30
    .line 31
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getInstance()Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 32
    .line 33
    .line 34
    move-result-object v2

    .line 35
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 36
    .line 37
    .line 38
    move-result v1

    .line 39
    invoke-virtual {v2, v1}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getDescriptorFor(I)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 40
    .line 41
    .line 42
    move-result-object v1

    .line 43
    iget v1, v1, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->mLoggingEnum:I

    .line 44
    .line 45
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 46
    .line 47
    .line 48
    move-result-object v1

    .line 49
    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 50
    .line 51
    .line 52
    goto :goto_12

    .line 53
    :cond_34
    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 54
    .line 55
    .line 56
    move-result-object p1

    .line 57
    const/4 v0, 0x0

    .line 58
    :goto_39
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 59
    .line 60
    .line 61
    move-result v1

    .line 62
    if-eqz v1, :cond_55

    .line 63
    .line 64
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 65
    .line 66
    .line 67
    move-result-object v1

    .line 68
    check-cast v1, Ljava/lang/Integer;

    .line 69
    .line 70
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 71
    .line 72
    .line 73
    move-result v1

    .line 74
    add-int/lit8 v2, v0, 0x1

    .line 75
    .line 76
    iget-object v3, p0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mRecordTypes:[I

    .line 77
    .line 78
    aput v1, v3, v0

    .line 79
    .line 80
    const/4 v0, 0x6

    .line 81
    if-ne v2, v0, :cond_53

    .line 82
    .line 83
    goto :goto_55

    .line 84
    :cond_53
    move v0, v2

    .line 85
    goto :goto_39

    .line 86
    :cond_55
    :goto_55
    return-void
.end method

.method public final setHealthDataServiceApiStatusError(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mErrorCode:I

    .line 2
    .line 3
    const/4 p1, 0x2

    .line 4
    iput p1, p0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mHealthDataServiceApiStatus:I

    .line 5
    .line 6
    return-void
.end method

.method public final setPackageName(Ljava/lang/String;)V
    .registers 3

    .line 1
    if-eqz p1, :cond_b

    .line 2
    .line 3
    invoke-virtual {p1}, Ljava/lang/String;->isBlank()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_9

    .line 8
    .line 9
    goto :goto_b

    .line 10
    :cond_9
    iput-object p1, p0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mPackageName:Ljava/lang/String;

    .line 11
    .line 12
    :cond_b
    :goto_b
    return-void
.end method

.method public final setRateLimit(IF)V
    .registers 4

    .line 1
    const/high16 v0, 0x447a0000    # 1000.0f

    .line 2
    .line 3
    div-float v0, p2, v0

    .line 4
    .line 5
    float-to-int v0, v0

    .line 6
    packed-switch p1, :pswitch_data_70

    .line 7
    .line 8
    .line 9
    const/4 p1, 0x0

    .line 10
    goto :goto_6c

    .line 11
    :pswitch_a
    sget-object p1, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$RateLimitingRanges;->sBackground24Hour:Ljava/util/Map;

    .line 12
    .line 13
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 14
    .line 15
    .line 16
    move-result-object p2

    .line 17
    const/16 v0, 0x17

    .line 18
    .line 19
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    invoke-interface {p1, p2, v0}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object p1

    .line 27
    check-cast p1, Ljava/lang/Integer;

    .line 28
    .line 29
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 30
    .line 31
    .line 32
    move-result p1

    .line 33
    goto :goto_6c

    .line 34
    :pswitch_21
    const/high16 p1, 0x43fa0000    # 500.0f

    .line 35
    .line 36
    cmpg-float p1, p2, p1

    .line 37
    .line 38
    if-gez p1, :cond_29

    .line 39
    .line 40
    const/4 p1, 0x7

    .line 41
    goto :goto_6c

    .line 42
    :cond_29
    sget-object p1, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$RateLimitingRanges;->sBackground15Min:Ljava/util/Map;

    .line 43
    .line 44
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 45
    .line 46
    .line 47
    move-result-object p2

    .line 48
    const/16 v0, 0xb

    .line 49
    .line 50
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 51
    .line 52
    .line 53
    move-result-object v0

    .line 54
    invoke-interface {p1, p2, v0}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    move-result-object p1

    .line 58
    check-cast p1, Ljava/lang/Integer;

    .line 59
    .line 60
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 61
    .line 62
    .line 63
    move-result p1

    .line 64
    goto :goto_6c

    .line 65
    :pswitch_40
    sget-object p1, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$RateLimitingRanges;->sForeground24hour:Ljava/util/Map;

    .line 66
    .line 67
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 68
    .line 69
    .line 70
    move-result-object p2

    .line 71
    const/16 v0, 0x11

    .line 72
    .line 73
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 74
    .line 75
    .line 76
    move-result-object v0

    .line 77
    invoke-interface {p1, p2, v0}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 78
    .line 79
    .line 80
    move-result-object p1

    .line 81
    check-cast p1, Ljava/lang/Integer;

    .line 82
    .line 83
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 84
    .line 85
    .line 86
    move-result p1

    .line 87
    goto :goto_6c

    .line 88
    :pswitch_57
    sget-object p1, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$RateLimitingRanges;->sForeground15min:Ljava/util/Map;

    .line 89
    .line 90
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 91
    .line 92
    .line 93
    move-result-object p2

    .line 94
    const/4 v0, 0x6

    .line 95
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 96
    .line 97
    .line 98
    move-result-object v0

    .line 99
    invoke-interface {p1, p2, v0}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    .line 101
    .line 102
    move-result-object p1

    .line 103
    check-cast p1, Ljava/lang/Integer;

    .line 104
    .line 105
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 106
    .line 107
    .line 108
    move-result p1

    .line 109
    :goto_6c
    iput p1, p0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mRateLimit:I

    .line 110
    .line 111
    return-void

    .line 112
    nop

    .line 113
    :pswitch_data_70
    .packed-switch 0x1
        :pswitch_57
        :pswitch_40
        :pswitch_21
        :pswitch_a
        :pswitch_57
        :pswitch_40
        :pswitch_21
        :pswitch_a
    .end packed-switch
.end method
