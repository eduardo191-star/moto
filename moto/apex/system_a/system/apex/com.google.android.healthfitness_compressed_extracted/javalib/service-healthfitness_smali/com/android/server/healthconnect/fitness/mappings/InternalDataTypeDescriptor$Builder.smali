.class public final Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public mIsDerived:Z

.field public mLoggingEnum:I

.field public mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

.field public mRecordTypeIdForUuid:I

.field public mRecordTypeIdentifier:I

.field public mSupportGranularityLogging:Z


# virtual methods
.method public final build()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;
    .registers 5

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    iget v1, p0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordTypeIdentifier:I

    .line 7
    .line 8
    const/4 v2, 0x0

    .line 9
    const/4 v3, 0x1

    .line 10
    if-eqz v1, :cond_d

    .line 11
    .line 12
    move v1, v3

    .line 13
    goto :goto_e

    .line 14
    :cond_d
    move v1, v2

    .line 15
    :goto_e
    invoke-static {v1}, Lcom/android/internal/util/Preconditions;->checkArgument(Z)V

    .line 16
    .line 17
    .line 18
    iget v1, p0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordTypeIdForUuid:I

    .line 19
    .line 20
    if-eqz v1, :cond_17

    .line 21
    .line 22
    move v1, v3

    .line 23
    goto :goto_18

    .line 24
    :cond_17
    move v1, v2

    .line 25
    :goto_18
    invoke-static {v1}, Lcom/android/internal/util/Preconditions;->checkArgument(Z)V

    .line 26
    .line 27
    .line 28
    iget v1, p0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mLoggingEnum:I

    .line 29
    .line 30
    if-eqz v1, :cond_20

    .line 31
    .line 32
    move v2, v3

    .line 33
    :cond_20
    invoke-static {v2}, Lcom/android/internal/util/Preconditions;->checkArgument(Z)V

    .line 34
    .line 35
    .line 36
    iget v1, p0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordTypeIdentifier:I

    .line 37
    .line 38
    iput v1, v0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->mRecordTypeIdentifier:I

    .line 39
    .line 40
    iget-object v1, p0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 41
    .line 42
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 43
    .line 44
    .line 45
    iput-object v1, v0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 46
    .line 47
    iget v1, p0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordTypeIdForUuid:I

    .line 48
    .line 49
    iput v1, v0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->mRecordTypeIdForUuid:I

    .line 50
    .line 51
    iget v1, p0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mLoggingEnum:I

    .line 52
    .line 53
    iput v1, v0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->mLoggingEnum:I

    .line 54
    .line 55
    iget-boolean v1, p0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mIsDerived:Z

    .line 56
    .line 57
    iput-boolean v1, v0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->mIsDerived:Z

    .line 58
    .line 59
    iget-boolean p0, p0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mSupportGranularityLogging:Z

    .line 60
    .line 61
    iput-boolean p0, v0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->mSupportGranularityLogging:Z

    .line 62
    .line 63
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 64
    .line 65
    .line 66
    return-object v0
.end method

.method public final setLoggingEnum$1(I)V
    .registers 3

    .line 1
    if-eqz p1, :cond_4

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    goto :goto_5

    .line 5
    :cond_4
    const/4 v0, 0x0

    .line 6
    :goto_5
    invoke-static {v0}, Lcom/android/internal/util/Preconditions;->checkArgument(Z)V

    .line 7
    .line 8
    .line 9
    iput p1, p0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mLoggingEnum:I

    .line 10
    .line 11
    return-void
.end method

.method public final setRecordTypeIdForUuid$1(I)V
    .registers 3

    .line 1
    if-eqz p1, :cond_4

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    goto :goto_5

    .line 5
    :cond_4
    const/4 v0, 0x0

    .line 6
    :goto_5
    invoke-static {v0}, Lcom/android/internal/util/Preconditions;->checkArgument(Z)V

    .line 7
    .line 8
    .line 9
    iput p1, p0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordTypeIdForUuid:I

    .line 10
    .line 11
    return-void
.end method

.method public final setRecordTypeIdentifier$1(I)V
    .registers 3

    .line 1
    if-eqz p1, :cond_4

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    goto :goto_5

    .line 5
    :cond_4
    const/4 v0, 0x0

    .line 6
    :goto_5
    invoke-static {v0}, Lcom/android/internal/util/Preconditions;->checkArgument(Z)V

    .line 7
    .line 8
    .line 9
    iput p1, p0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordTypeIdentifier:I

    .line 10
    .line 11
    return-void
.end method
