.class public Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;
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
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mMessageType:I

    .line 72
    iput p2, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mMessageControl:I

    .line 73
    iput p3, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mBlockIndex:I

    .line 74
    iput p4, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mRoundIndex:I

    .line 75
    iput p5, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mNLoS:I

    .line 76
    iput-wide p6, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mTxTimestamp:J

    .line 77
    iput-wide p8, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mRxTimestamp:J

    .line 78
    iput p10, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mAnchorCfo:F

    .line 79
    iput p11, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mCfo:F

    .line 80
    iput-wide p12, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mInitiatorReplyTime:J

    .line 81
    iput-wide p14, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mResponderReplyTime:J

    move/from16 p1, p16

    .line 82
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mInitiatorResponderTof:I

    move-object/from16 p1, p17

    .line 83
    iput-object p1, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mAnchorLocation:[B

    move-object/from16 p1, p18

    .line 84
    iput-object p1, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mActiveRangingRounds:[B

    return-void
.end method

.method public static fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;
    .registers 3

    .line 196
    const-string v0, "bundle_version"

    invoke-virtual {p0, v0}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_e

    .line 198
    invoke-static {p0}, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->parseVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;

    move-result-object p0

    return-object p0

    .line 200
    :cond_e
    const-string p0, "Invalid bundle version"

    invoke-static {p0}, Landroid/ranging/RangingData$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method private static intArrayToByteArray([I)[B
    .registers 4

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 164
    :cond_4
    array-length v0, p0

    new-array v0, v0, [B

    const/4 v1, 0x0

    .line 165
    :goto_8
    array-length v2, p0

    if-ge v1, v2, :cond_13

    .line 166
    aget v2, p0, v1

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_13
    return-object v0
.end method

.method public static isDlTDoAMeasurement(Landroid/os/PersistableBundle;)Z
    .registers 2

    .line 172
    const-string v0, "anchor_location"

    invoke-virtual {p0, v0}, Landroid/os/PersistableBundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12

    const-string v0, "active_ranging_rounds"

    invoke-virtual {p0, v0}, Landroid/os/PersistableBundle;->containsKey(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_12

    const/4 p0, 0x1

    return p0

    :cond_12
    const/4 p0, 0x0

    return p0
.end method

.method private static parseVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;
    .registers 4

    .line 205
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;

    invoke-direct {v0}, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;-><init>()V

    const-string v1, "message_type"

    .line 206
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->setMessageType(I)Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;

    move-result-object v0

    const-string v1, "message_control"

    .line 207
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->setMessageControl(I)Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;

    move-result-object v0

    const-string v1, "block_index"

    .line 208
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->setBlockIndex(I)Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;

    move-result-object v0

    const-string v1, "round_index"

    .line 209
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->setRoundIndex(I)Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;

    move-result-object v0

    const-string v1, "nlos"

    .line 210
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->setNLoS(I)Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;

    move-result-object v0

    const-string v1, "tx_timestamp"

    .line 211
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->setTxTimestamp(J)Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;

    move-result-object v0

    const-string v1, "rx_timestamp"

    .line 212
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->setRxTimestamp(J)Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;

    move-result-object v0

    const-string v1, "anchor_cfo"

    .line 213
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v1

    double-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->setAnchorCfo(F)Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;

    move-result-object v0

    const-string v1, "cfo"

    .line 214
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v1

    double-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->setCfo(F)Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;

    move-result-object v0

    const-string v1, "initiator_reply_time"

    .line 215
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->setInitiatorReplyTime(J)Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;

    move-result-object v0

    const-string v1, "responder_reply_time"

    .line 216
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->setResponderReplyTime(J)Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;

    move-result-object v0

    const-string v1, "initiator_responder_time"

    .line 217
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->setInitiatorResponderTof(I)Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;

    move-result-object v0

    const-string v1, "anchor_location"

    .line 218
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v1

    invoke-static {v1}, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->intArrayToByteArray([I)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->setAnchorLocation([B)Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;

    move-result-object v0

    const-string v1, "active_ranging_rounds"

    .line 220
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object p0

    invoke-static {p0}, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->intArrayToByteArray([I)[B

    move-result-object p0

    .line 219
    invoke-virtual {v0, p0}, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->setActiveRangingRounds([B)Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;

    move-result-object p0

    .line 221
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->build()Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getActiveRangingRounds()[B
    .registers 1

    .line 144
    iget-object p0, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mActiveRangingRounds:[B

    return-object p0
.end method

.method public getAnchorCfo()F
    .registers 1

    .line 120
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mAnchorCfo:F

    return p0
.end method

.method public getAnchorLocation()[B
    .registers 1

    .line 140
    iget-object p0, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mAnchorLocation:[B

    return-object p0
.end method

.method public getBlockIndex()I
    .registers 1

    .line 100
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mBlockIndex:I

    return p0
.end method

.method public getCfo()F
    .registers 1

    .line 124
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mCfo:F

    return p0
.end method

.method public getInitiatorReplyTime()J
    .registers 3

    .line 128
    iget-wide v0, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mInitiatorReplyTime:J

    return-wide v0
.end method

.method public getInitiatorResponderTof()I
    .registers 1

    .line 136
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mInitiatorResponderTof:I

    return p0
.end method

.method public getMessageControl()I
    .registers 1

    .line 96
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mMessageControl:I

    return p0
.end method

.method public getMessageType()I
    .registers 1

    .line 92
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mMessageType:I

    return p0
.end method

.method public getNLoS()I
    .registers 1

    .line 108
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mNLoS:I

    return p0
.end method

.method public getResponderReplyTime()J
    .registers 3

    .line 132
    iget-wide v0, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mResponderReplyTime:J

    return-wide v0
.end method

.method public getRoundIndex()I
    .registers 1

    .line 104
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mRoundIndex:I

    return p0
.end method

.method public getRxTimestamp()J
    .registers 3

    .line 116
    iget-wide v0, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mRxTimestamp:J

    return-wide v0
.end method

.method public getTxTimestamp()J
    .registers 3

    .line 112
    iget-wide v0, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->mTxTimestamp:J

    return-wide v0
.end method
