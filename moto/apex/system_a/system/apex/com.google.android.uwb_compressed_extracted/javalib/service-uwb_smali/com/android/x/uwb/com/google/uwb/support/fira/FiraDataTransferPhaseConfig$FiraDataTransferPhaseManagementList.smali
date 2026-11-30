.class public Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$FiraDataTransferPhaseManagementList;
.super Ljava/lang/Object;
.source "FiraDataTransferPhaseConfig.java"


# instance fields
.field private final mSlotBitMap:[B

.field private final mStopDataTransfer:B

.field private final mUwbAddress:Landroid/uwb/UwbAddress;


# direct methods
.method public constructor <init>(Landroid/uwb/UwbAddress;[BB)V
    .registers 4

    .line 217
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 218
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$FiraDataTransferPhaseManagementList;->mUwbAddress:Landroid/uwb/UwbAddress;

    .line 219
    iput-object p2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$FiraDataTransferPhaseManagementList;->mSlotBitMap:[B

    .line 220
    iput-byte p3, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$FiraDataTransferPhaseManagementList;->mStopDataTransfer:B

    return-void
.end method


# virtual methods
.method public getSlotBitMap()[B
    .registers 1

    .line 228
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$FiraDataTransferPhaseManagementList;->mSlotBitMap:[B

    return-object p0
.end method

.method public getStopDataTransfer()B
    .registers 1

    .line 232
    iget-byte p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$FiraDataTransferPhaseManagementList;->mStopDataTransfer:B

    return p0
.end method

.method public getUwbAddress()Landroid/uwb/UwbAddress;
    .registers 1

    .line 224
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$FiraDataTransferPhaseManagementList;->mUwbAddress:Landroid/uwb/UwbAddress;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 237
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "FiraDataTransferPhaseManagementList{mUwbAddress="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 238
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$FiraDataTransferPhaseManagementList;->mUwbAddress:Landroid/uwb/UwbAddress;

    if-eqz v1, :cond_10

    invoke-virtual {v1}, Landroid/uwb/UwbAddress;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_12

    :cond_10
    const-string v1, "null"

    :goto_12
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mSlotBitMap="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$FiraDataTransferPhaseManagementList;->mSlotBitMap:[B

    .line 239
    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mStopDataTransfer="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-byte p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$FiraDataTransferPhaseManagementList;->mStopDataTransfer:B

    .line 240
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "0x%02X"

    invoke-static {v1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
