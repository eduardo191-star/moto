.class public final Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult;
.super Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestParams;
.source "RfTestSrRxResult.java"


# instance fields
.field private final mAcqDetect:J

.field private final mAcqReject:J

.field private final mAttempts:J

.field private final mEof:J

.field private final mRawNtfData:[B

.field private final mRfTestOperationType:I

.field private final mRxFail:J

.field private final mSfdFail:J

.field private final mSfdFound:J

.field private final mStatus:I

.field private final mStsDetectBitmap:[B

.field private final mStsFound:J

.field private final mSyncCirReady:J


# direct methods
.method private constructor <init>(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;)V
    .registers 4

    .line 61
    invoke-direct {p0}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestParams;-><init>()V

    .line 62
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mStatus:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->access$000(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult;->mStatus:I

    .line 63
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mAttempts:J
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->access$100(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult;->mAttempts:J

    .line 64
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mAcqDetect:J
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->access$200(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult;->mAcqDetect:J

    .line 65
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mAcqReject:J
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->access$300(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult;->mAcqReject:J

    .line 66
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mRxFail:J
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->access$400(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult;->mRxFail:J

    .line 67
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mSyncCirReady:J
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->access$500(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult;->mSyncCirReady:J

    .line 68
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mSfdFail:J
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->access$600(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult;->mSfdFail:J

    .line 69
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mSfdFound:J
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->access$700(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult;->mSfdFound:J

    .line 70
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mStsFound:J
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->access$800(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult;->mStsFound:J

    .line 71
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mEof:J
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->access$900(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult;->mEof:J

    .line 72
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mStsDetectBitmap:[B
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->access$1000(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;)[B

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult;->mStsDetectBitmap:[B

    .line 73
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mRawNtfData:[B
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->access$1100(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;)[B

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult;->mRawNtfData:[B

    .line 74
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mRfTestOperationType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->access$1200(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;)Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult;->mRfTestOperationType:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$1;)V
    .registers 3

    .line 29
    invoke-direct {p0, p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult;-><init>(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;)V

    return-void
.end method


# virtual methods
.method protected getBundleVersion()I
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public toBundle()Landroid/os/PersistableBundle;
    .registers 5

    .line 84
    invoke-super {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 85
    const-string v1, "rf_operation_type"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult;->mRfTestOperationType:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 86
    const-string v1, "status_code"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult;->mStatus:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 87
    const-string v1, "attempts"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult;->mAttempts:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 88
    const-string v1, "acq_detect"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult;->mAcqDetect:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 89
    const-string v1, "acq_reject"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult;->mAcqReject:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 90
    const-string v1, "rx_fail"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult;->mRxFail:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 91
    const-string v1, "sync_cir_ready"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult;->mSyncCirReady:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 92
    const-string v1, "sfd_fail"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult;->mSfdFail:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 93
    const-string v1, "sfd_found"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult;->mSfdFound:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 94
    const-string v1, "sts_found"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult;->mStsFound:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 95
    const-string v1, "eof"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult;->mEof:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 96
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult;->mStsDetectBitmap:[B

    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestParams;->byteArrayToIntArray([B)[I

    move-result-object v1

    const-string v2, "sts_detect_bitmap_en"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    .line 97
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult;->mRawNtfData:[B

    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestParams;->byteArrayToIntArray([B)[I

    move-result-object p0

    const-string v1, "raw_ntf_data"

    invoke-virtual {v0, v1, p0}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    return-object v0
.end method
