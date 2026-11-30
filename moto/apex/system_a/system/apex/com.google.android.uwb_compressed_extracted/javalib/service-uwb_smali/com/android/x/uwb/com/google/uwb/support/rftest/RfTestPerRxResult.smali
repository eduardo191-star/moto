.class public final Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult;
.super Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestParams;
.source "RfTestPerRxResult.java"


# instance fields
.field private final mAcqDetect:J

.field private final mAcqReject:J

.field private final mAttempts:J

.field private final mEof:J

.field private final mPhrBitError:J

.field private final mPhrDecError:J

.field private final mPsduBitError:J

.field private final mPsduDecError:J

.field private final mRawNtfData:[B

.field private final mRfTestOperationType:I

.field private final mRxFail:J

.field private final mSfdFail:J

.field private final mSfdFound:J

.field private final mStatus:I

.field private final mStsFound:J

.field private final mSyncCirReady:J


# direct methods
.method private constructor <init>(IJJJJJJJJJJJJJ[BI)V
    .registers 30

    .line 63
    invoke-direct {p0}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestParams;-><init>()V

    .line 64
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult;->mStatus:I

    .line 65
    iput-wide p2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult;->mAttempts:J

    .line 66
    iput-wide p4, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult;->mAcqDetect:J

    .line 67
    iput-wide p6, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult;->mAcqReject:J

    .line 68
    iput-wide p8, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult;->mRxFail:J

    .line 69
    iput-wide p10, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult;->mSyncCirReady:J

    .line 70
    iput-wide p12, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult;->mSfdFail:J

    .line 71
    iput-wide p14, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult;->mSfdFound:J

    move-wide/from16 p1, p16

    .line 72
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult;->mPhrDecError:J

    move-wide/from16 p1, p18

    .line 73
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult;->mPhrBitError:J

    move-wide/from16 p1, p20

    .line 74
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult;->mPsduDecError:J

    move-wide/from16 p1, p22

    .line 75
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult;->mPsduBitError:J

    move-wide/from16 p1, p24

    .line 76
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult;->mStsFound:J

    move-wide/from16 p1, p26

    .line 77
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult;->mEof:J

    move-object/from16 p1, p28

    .line 78
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult;->mRawNtfData:[B

    move/from16 p1, p29

    .line 79
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult;->mRfTestOperationType:I

    return-void
.end method

.method synthetic constructor <init>(IJJJJJJJJJJJJJ[BILcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$1;)V
    .registers 31

    .line 23
    invoke-direct/range {p0 .. p29}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult;-><init>(IJJJJJJJJJJJJJ[BI)V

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

    .line 89
    invoke-super {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 90
    const-string v1, "status_code"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult;->mStatus:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 91
    const-string v1, "attempts"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult;->mAttempts:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 92
    const-string v1, "acq_detect"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult;->mAcqDetect:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 93
    const-string v1, "acq_reject"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult;->mAcqReject:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 94
    const-string v1, "rx_fail"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult;->mRxFail:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 95
    const-string v1, "sync_cir_ready"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult;->mSyncCirReady:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 96
    const-string v1, "sfd_fail"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult;->mSfdFail:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 97
    const-string v1, "sfd_found"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult;->mSfdFound:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 98
    const-string v1, "phr_dec_error"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult;->mPhrDecError:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 99
    const-string v1, "phr_bit_error"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult;->mPhrBitError:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 100
    const-string v1, "psdu_dec_error"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult;->mPsduDecError:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 101
    const-string v1, "psdu_bit_error"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult;->mPsduBitError:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 102
    const-string v1, "sts_found"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult;->mStsFound:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 103
    const-string v1, "eof"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult;->mEof:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 104
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult;->mRawNtfData:[B

    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestParams;->byteArrayToIntArray([B)[I

    move-result-object v1

    const-string v2, "raw_ntf_data"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    .line 105
    const-string v1, "rf_operation_type"

    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult;->mRfTestOperationType:I

    invoke-virtual {v0, v1, p0}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    return-object v0
.end method
