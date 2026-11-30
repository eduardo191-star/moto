.class public Lcom/android/server/uwb/rftest/UwbTestPeriodicTxResult;
.super Ljava/lang/Object;
.source "UwbTestPeriodicTxResult.java"

# interfaces
.implements Lcom/android/server/uwb/rftest/RfNotificationEvent;


# instance fields
.field private mRawNotificationData:[B

.field private mStatus:I


# direct methods
.method public constructor <init>(I[B)V
    .registers 3

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput p1, p0, Lcom/android/server/uwb/rftest/UwbTestPeriodicTxResult;->mStatus:I

    .line 32
    iput-object p2, p0, Lcom/android/server/uwb/rftest/UwbTestPeriodicTxResult;->mRawNotificationData:[B

    return-void
.end method


# virtual methods
.method public getOperationType()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public getRawNotificationData()[B
    .registers 1

    .line 42
    iget-object p0, p0, Lcom/android/server/uwb/rftest/UwbTestPeriodicTxResult;->mRawNotificationData:[B

    return-object p0
.end method

.method public getStatus()I
    .registers 1

    .line 37
    iget p0, p0, Lcom/android/server/uwb/rftest/UwbTestPeriodicTxResult;->mStatus:I

    return p0
.end method

.method public toBundle()Landroid/os/PersistableBundle;
    .registers 3

    .line 52
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPeriodicTxResult$Builder;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPeriodicTxResult$Builder;-><init>()V

    .line 53
    invoke-virtual {p0}, Lcom/android/server/uwb/rftest/UwbTestPeriodicTxResult;->getOperationType()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPeriodicTxResult$Builder;->setOperationType(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPeriodicTxResult$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/uwb/rftest/UwbTestPeriodicTxResult;->mRawNotificationData:[B

    .line 54
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPeriodicTxResult$Builder;->setRawNtfData([B)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPeriodicTxResult$Builder;

    move-result-object v0

    iget p0, p0, Lcom/android/server/uwb/rftest/UwbTestPeriodicTxResult;->mStatus:I

    .line 55
    invoke-virtual {v0, p0}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPeriodicTxResult$Builder;->setStatus(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPeriodicTxResult$Builder;

    move-result-object p0

    .line 57
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPeriodicTxResult$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPeriodicTxResult;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPeriodicTxResult;->toBundle()Landroid/os/PersistableBundle;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 62
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UwbTestPeriodicTxResult {  Status = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/uwb/rftest/UwbTestPeriodicTxResult;->mStatus:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", RfOperationType = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 64
    invoke-virtual {p0}, Lcom/android/server/uwb/rftest/UwbTestPeriodicTxResult;->getOperationType()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", RawNotificationData = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/uwb/rftest/UwbTestPeriodicTxResult;->mRawNotificationData:[B

    .line 65
    invoke-static {p0}, Lcom/android/server/uwb/util/UwbUtil;->toHexString([B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
