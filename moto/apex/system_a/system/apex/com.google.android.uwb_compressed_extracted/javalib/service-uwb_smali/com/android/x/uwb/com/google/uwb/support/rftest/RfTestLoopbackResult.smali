.class public final Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult;
.super Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestParams;
.source "RfTestLoopbackResult.java"


# instance fields
.field private final mAoaAzimuth:I

.field private final mAoaElevation:I

.field private final mPhr:I

.field private final mPsduData:[B

.field private final mRawNtfData:[B

.field private final mRfTestOperationType:I

.field private final mRxTsFrac:I

.field private final mRxTsInt:J

.field private final mStatus:I

.field private final mTxTsFrac:I

.field private final mTxTsInt:J


# direct methods
.method public constructor <init>(IJIJIIII[B[BI)V
    .registers 14

    .line 51
    invoke-direct {p0}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestParams;-><init>()V

    .line 52
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult;->mStatus:I

    .line 53
    iput-wide p2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult;->mTxTsInt:J

    .line 54
    iput p4, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult;->mTxTsFrac:I

    .line 55
    iput-wide p5, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult;->mRxTsInt:J

    .line 56
    iput p7, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult;->mRxTsFrac:I

    .line 57
    iput p8, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult;->mAoaAzimuth:I

    .line 58
    iput p9, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult;->mAoaElevation:I

    .line 59
    iput p10, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult;->mPhr:I

    .line 60
    iput-object p11, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult;->mPsduData:[B

    .line 61
    iput-object p12, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult;->mRawNtfData:[B

    .line 62
    iput p13, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult;->mRfTestOperationType:I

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

    .line 72
    invoke-super {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 73
    const-string v1, "status_code"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult;->mStatus:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 74
    const-string v1, "tx_ts_int"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult;->mTxTsInt:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 75
    const-string v1, "tx_ts_frac"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult;->mTxTsFrac:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 76
    const-string v1, "rx_ts_int"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult;->mRxTsInt:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 77
    const-string v1, "rx_ts_frac"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult;->mRxTsFrac:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 78
    const-string v1, "aoa_azimuth"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult;->mAoaAzimuth:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 79
    const-string v1, "aoa_elevation"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult;->mAoaElevation:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 80
    const-string v1, "phr"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult;->mPhr:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 81
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult;->mPsduData:[B

    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestParams;->byteArrayToIntArray([B)[I

    move-result-object v1

    const-string v2, "psdu_data"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    .line 82
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult;->mRawNtfData:[B

    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestParams;->byteArrayToIntArray([B)[I

    move-result-object v1

    const-string v2, "raw_ntf_data"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    .line 83
    const-string v1, "rf_operation_type"

    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult;->mRfTestOperationType:I

    invoke-virtual {v0, v1, p0}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    return-object v0
.end method
