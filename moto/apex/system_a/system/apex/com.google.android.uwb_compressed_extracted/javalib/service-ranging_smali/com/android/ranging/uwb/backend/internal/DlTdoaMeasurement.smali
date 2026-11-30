.class public Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;
.super Ljava/lang/Object;
.source "DlTdoaMeasurement.java"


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

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput p1, p0, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->mMessageType:I

    .line 44
    iput p2, p0, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->mMessageControl:I

    .line 45
    iput p3, p0, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->mBlockIndex:I

    .line 46
    iput p4, p0, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->mRoundIndex:I

    .line 47
    iput p5, p0, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->mNLoS:I

    .line 48
    iput-wide p6, p0, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->mTxTimestamp:J

    .line 49
    iput-wide p8, p0, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->mRxTimestamp:J

    .line 50
    iput p10, p0, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->mAnchorCfo:F

    .line 51
    iput p11, p0, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->mCfo:F

    .line 52
    iput-wide p12, p0, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->mInitiatorReplyTime:J

    .line 53
    iput-wide p14, p0, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->mResponderReplyTime:J

    move/from16 p1, p16

    .line 54
    iput p1, p0, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->mInitiatorResponderTof:I

    move-object/from16 p1, p17

    .line 55
    iput-object p1, p0, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->mAnchorLocation:[B

    move-object/from16 p1, p18

    .line 56
    iput-object p1, p0, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->mActiveRangingRounds:[B

    return-void
.end method


# virtual methods
.method public getActiveRangingRounds()[B
    .registers 1

    .line 112
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->mActiveRangingRounds:[B

    return-object p0
.end method

.method public getAnchorCfo()F
    .registers 1

    .line 88
    iget p0, p0, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->mAnchorCfo:F

    return p0
.end method

.method public getAnchorLocation()[B
    .registers 1

    .line 108
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->mAnchorLocation:[B

    return-object p0
.end method

.method public getBlockIndex()I
    .registers 1

    .line 68
    iget p0, p0, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->mBlockIndex:I

    return p0
.end method

.method public getCfo()F
    .registers 1

    .line 92
    iget p0, p0, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->mCfo:F

    return p0
.end method

.method public getInitiatorReplyTime()J
    .registers 3

    .line 96
    iget-wide v0, p0, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->mInitiatorReplyTime:J

    return-wide v0
.end method

.method public getInitiatorResponderTof()I
    .registers 1

    .line 104
    iget p0, p0, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->mInitiatorResponderTof:I

    return p0
.end method

.method public getMessageControl()I
    .registers 1

    .line 64
    iget p0, p0, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->mMessageControl:I

    return p0
.end method

.method public getMessageType()I
    .registers 1

    .line 60
    iget p0, p0, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->mMessageType:I

    return p0
.end method

.method public getResponderReplyTime()J
    .registers 3

    .line 100
    iget-wide v0, p0, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->mResponderReplyTime:J

    return-wide v0
.end method

.method public getRoundIndex()I
    .registers 1

    .line 72
    iget p0, p0, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->mRoundIndex:I

    return p0
.end method

.method public getRxTimestamp()J
    .registers 3

    .line 84
    iget-wide v0, p0, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->mRxTimestamp:J

    return-wide v0
.end method

.method public getTxTimestamp()J
    .registers 3

    .line 80
    iget-wide v0, p0, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->mTxTimestamp:J

    return-wide v0
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    .line 118
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget v2, p0, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->mMessageType:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, " | messageType : %d"

    invoke-static {v1, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->mMessageControl:I

    .line 119
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, " | messageControl : %d"

    invoke-static {v1, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->mBlockIndex:I

    .line 120
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, " | blockIndex : %d"

    invoke-static {v1, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->mRoundIndex:I

    .line 121
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, " | roundIndex : %d"

    invoke-static {v1, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->mNLoS:I

    .line 122
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, " | nLoS : %d"

    invoke-static {v1, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->mTxTimestamp:J

    .line 123
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, " | txTimestamp : %d"

    invoke-static {v1, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->mRxTimestamp:J

    .line 124
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, " | rxTimestamp : %d"

    invoke-static {v1, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->mAnchorCfo:F

    .line 125
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, " | anchorCfo : %f"

    invoke-static {v1, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->mCfo:F

    .line 126
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, " | cfo : %f"

    invoke-static {v1, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->mInitiatorReplyTime:J

    .line 127
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, " | initiatorReplyTime : %d"

    invoke-static {v1, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->mResponderReplyTime:J

    .line 128
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, " | responderReplyTime : %d"

    invoke-static {v1, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->mInitiatorResponderTof:I

    .line 130
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 129
    const-string v3, " | initiatorResponderTof : %d"

    invoke-static {v1, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->mAnchorLocation:[B

    .line 132
    invoke-static {v2}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 131
    const-string v3, " | anchorLocation : %s"

    invoke-static {v1, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;->mActiveRangingRounds:[B

    .line 135
    invoke-static {p0}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 133
    const-string v2, " | activeRangingRounds : %s"

    invoke-static {v1, v2, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
