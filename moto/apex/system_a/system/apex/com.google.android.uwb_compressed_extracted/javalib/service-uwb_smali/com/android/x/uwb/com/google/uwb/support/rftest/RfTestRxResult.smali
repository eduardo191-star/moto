.class public final Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult;
.super Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestParams;
.source "RfTestRxResult.java"


# instance fields
.field private final mAoaAzimuth:D

.field private final mAoaElevation:D

.field private final mPhr:I

.field private final mPsduData:[B

.field private final mRawNotificationData:[B

.field private final mRfTestOperationType:I

.field private final mRxDoneTimestampFrac:I

.field private final mRxDoneTimestampInt:J

.field private final mStatus:I

.field private final mToaGap:I


# direct methods
.method private constructor <init>(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;)V
    .registers 4

    .line 56
    invoke-direct {p0}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestParams;-><init>()V

    .line 57
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;->mStatus:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;->access$000(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult;->mStatus:I

    .line 58
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;->mRxDoneTimestampInt:J
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;->access$100(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult;->mRxDoneTimestampInt:J

    .line 59
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;->mRxDoneTimestampFrac:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;->access$200(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult;->mRxDoneTimestampFrac:I

    .line 60
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;->mAoaAzimuth:D
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;->access$300(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult;->mAoaAzimuth:D

    .line 61
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;->mAoaElevation:D
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;->access$400(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult;->mAoaElevation:D

    .line 62
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;->mToaGap:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;->access$500(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult;->mToaGap:I

    .line 63
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;->mPhr:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;->access$600(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult;->mPhr:I

    .line 64
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;->mPsduData:[B
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;->access$700(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;)[B

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult;->mPsduData:[B

    .line 65
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;->mRawNotificationData:[B
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;->access$800(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;)[B

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult;->mRawNotificationData:[B

    .line 66
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;->mRfTestOperationType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;->access$900(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;)Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult;->mRfTestOperationType:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$1;)V
    .registers 3

    .line 30
    invoke-direct {p0, p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult;-><init>(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;)V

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

    .line 76
    invoke-super {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 77
    const-string v1, "rf_operation_type"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult;->mRfTestOperationType:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 78
    const-string v1, "status_code"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult;->mStatus:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 79
    const-string v1, "rx_done_timestamp_int"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult;->mRxDoneTimestampInt:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 80
    const-string v1, "rx_done_timestamp_frac"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult;->mRxDoneTimestampFrac:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 81
    const-string v1, "aoa_azimuth"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult;->mAoaAzimuth:D

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putDouble(Ljava/lang/String;D)V

    .line 82
    const-string v1, "aoa_elevation"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult;->mAoaElevation:D

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putDouble(Ljava/lang/String;D)V

    .line 83
    const-string v1, "toa_gap"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult;->mToaGap:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 84
    const-string v1, "phr"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult;->mPhr:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 85
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult;->mPsduData:[B

    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestParams;->byteArrayToIntArray([B)[I

    move-result-object v1

    const-string v2, "psdu_data"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    .line 86
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult;->mRawNotificationData:[B

    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestParams;->byteArrayToIntArray([B)[I

    move-result-object p0

    const-string v1, "raw_notification_data"

    invoke-virtual {v0, v1, p0}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    return-object v0
.end method
