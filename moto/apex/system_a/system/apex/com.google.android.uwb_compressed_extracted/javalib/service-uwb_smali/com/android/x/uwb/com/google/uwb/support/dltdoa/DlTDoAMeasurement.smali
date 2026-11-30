.class public Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement;
.super Ljava/lang/Object;
.source "DlTDoAMeasurement.java"


# instance fields
.field private final mActiveRangingRounds:[B

.field private final mAnchorCfo:F

.field private final mAnchorLocation:[B

.field private final mBlockIndex:I

.field private final mCfo:F

.field private final mInitiatorReplyTime:J

.field private final mInitiatorResponderTof:I

.field private final mMessageControl:I

.field private final mMessageType:I

.field private final mNLoS:I

.field private final mResponderReplyTime:J

.field private final mRoundIndex:I

.field private final mRxTimestamp:J

.field private final mTxTimestamp:J


# direct methods
.method public constructor <init>(IIIIIJJFFJJI[B[B)V
    .registers 19

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mMessageType:I

    .line 72
    iput p2, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mMessageControl:I

    .line 73
    iput p3, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mBlockIndex:I

    .line 74
    iput p4, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mRoundIndex:I

    .line 75
    iput p5, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mNLoS:I

    .line 76
    iput-wide p6, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mTxTimestamp:J

    .line 77
    iput-wide p8, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mRxTimestamp:J

    .line 78
    iput p10, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mAnchorCfo:F

    .line 79
    iput p11, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mCfo:F

    .line 80
    iput-wide p12, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mInitiatorReplyTime:J

    .line 81
    iput-wide p14, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mResponderReplyTime:J

    move/from16 p1, p16

    .line 82
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mInitiatorResponderTof:I

    move-object/from16 p1, p17

    .line 83
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mAnchorLocation:[B

    move-object/from16 p1, p18

    .line 84
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mActiveRangingRounds:[B

    return-void
.end method

.method private static byteArrayToIntArray([B)[I
    .registers 5

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 152
    :cond_4
    array-length v0, p0

    new-array v1, v0, [I

    const/4 v2, 0x0

    :goto_8
    if-ge v2, v0, :cond_11

    .line 154
    aget-byte v3, p0, v2

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_11
    return-object v1
.end method


# virtual methods
.method public toBundle()Landroid/os/PersistableBundle;
    .registers 5

    .line 176
    new-instance v0, Landroid/os/PersistableBundle;

    invoke-direct {v0}, Landroid/os/PersistableBundle;-><init>()V

    .line 177
    const-string v1, "bundle_version"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 178
    const-string v1, "message_type"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mMessageType:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 179
    const-string v1, "message_control"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mMessageControl:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 180
    const-string v1, "block_index"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mBlockIndex:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 181
    const-string v1, "round_index"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mRoundIndex:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 182
    const-string v1, "nlos"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mNLoS:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 183
    const-string v1, "tx_timestamp"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mTxTimestamp:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 184
    const-string v1, "rx_timestamp"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mRxTimestamp:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 185
    iget v1, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mAnchorCfo:F

    float-to-double v1, v1

    const-string v3, "anchor_cfo"

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/PersistableBundle;->putDouble(Ljava/lang/String;D)V

    .line 186
    iget v1, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mCfo:F

    float-to-double v1, v1

    const-string v3, "cfo"

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/PersistableBundle;->putDouble(Ljava/lang/String;D)V

    .line 187
    const-string v1, "initiator_reply_time"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mInitiatorReplyTime:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 188
    const-string v1, "responder_reply_time"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mResponderReplyTime:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 189
    const-string v1, "initiator_responder_time"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mInitiatorResponderTof:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 190
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mAnchorLocation:[B

    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->byteArrayToIntArray([B)[I

    move-result-object v1

    const-string v2, "anchor_location"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    .line 191
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mActiveRangingRounds:[B

    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->byteArrayToIntArray([B)[I

    move-result-object p0

    const-string v1, "active_ranging_rounds"

    invoke-virtual {v0, v1, p0}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    return-object v0
.end method
