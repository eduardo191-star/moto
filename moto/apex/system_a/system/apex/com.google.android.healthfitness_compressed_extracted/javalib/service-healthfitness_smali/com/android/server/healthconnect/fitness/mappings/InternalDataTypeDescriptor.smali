.class public final Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public mIsDerived:Z

.field public mLoggingEnum:I

.field public mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

.field public mRecordTypeIdForUuid:I

.field public mRecordTypeIdentifier:I

.field public mSupportGranularityLogging:Z


# direct methods
.method public static builder()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    iput v1, v0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordTypeIdentifier:I

    .line 8
    .line 9
    iput v1, v0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordTypeIdForUuid:I

    .line 10
    .line 11
    iput v1, v0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mLoggingEnum:I

    .line 12
    .line 13
    iput-boolean v1, v0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mIsDerived:Z

    .line 14
    .line 15
    iput-boolean v1, v0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mSupportGranularityLogging:Z

    .line 16
    .line 17
    return-object v0
.end method
