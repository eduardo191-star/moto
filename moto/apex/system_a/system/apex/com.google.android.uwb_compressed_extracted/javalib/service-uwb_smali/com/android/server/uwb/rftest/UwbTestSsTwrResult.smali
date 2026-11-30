.class public Lcom/android/server/uwb/rftest/UwbTestSsTwrResult;
.super Ljava/lang/Object;
.source "UwbTestSsTwrResult.java"

# interfaces
.implements Lcom/android/server/uwb/rftest/RfNotificationEvent;


# instance fields
.field private mMeasurement:J

.field private mRawNotificationData:[B

.field private mStatus:I


# direct methods
.method public constructor <init>(IJ[B)V
    .registers 5

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput p1, p0, Lcom/android/server/uwb/rftest/UwbTestSsTwrResult;->mStatus:I

    .line 36
    iput-wide p2, p0, Lcom/android/server/uwb/rftest/UwbTestSsTwrResult;->mMeasurement:J

    .line 37
    iput-object p4, p0, Lcom/android/server/uwb/rftest/UwbTestSsTwrResult;->mRawNotificationData:[B

    return-void
.end method


# virtual methods
.method public getOperationType()I
    .registers 1

    .line 0
    const/4 p0, 0x4

    return p0
.end method

.method public getRawNotificationData()[B
    .registers 1

    .line 47
    iget-object p0, p0, Lcom/android/server/uwb/rftest/UwbTestSsTwrResult;->mRawNotificationData:[B

    return-object p0
.end method

.method public getStatus()I
    .registers 1

    .line 42
    iget p0, p0, Lcom/android/server/uwb/rftest/UwbTestSsTwrResult;->mStatus:I

    return p0
.end method

.method public toBundle()Landroid/os/PersistableBundle;
    .registers 7

    .line 57
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult$Builder;

    invoke-virtual {p0}, Lcom/android/server/uwb/rftest/UwbTestSsTwrResult;->getOperationType()I

    move-result v1

    iget v2, p0, Lcom/android/server/uwb/rftest/UwbTestSsTwrResult;->mStatus:I

    iget-wide v3, p0, Lcom/android/server/uwb/rftest/UwbTestSsTwrResult;->mMeasurement:J

    iget-object v5, p0, Lcom/android/server/uwb/rftest/UwbTestSsTwrResult;->mRawNotificationData:[B

    invoke-direct/range {v0 .. v5}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult$Builder;-><init>(IIJ[B)V

    .line 59
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult;->toBundle()Landroid/os/PersistableBundle;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 64
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UwbTestSsTwrResult {  Status = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/uwb/rftest/UwbTestSsTwrResult;->mStatus:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " measurement = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/uwb/rftest/UwbTestSsTwrResult;->mMeasurement:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", RawNotificationData = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/uwb/rftest/UwbTestSsTwrResult;->mRawNotificationData:[B

    .line 67
    invoke-static {p0}, Lcom/android/server/uwb/util/UwbUtil;->toHexString([B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " }"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
