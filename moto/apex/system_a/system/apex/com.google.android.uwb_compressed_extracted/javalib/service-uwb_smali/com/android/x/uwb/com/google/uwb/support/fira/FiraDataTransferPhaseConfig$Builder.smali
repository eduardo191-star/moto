.class public Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$Builder;
.super Ljava/lang/Object;
.source "FiraDataTransferPhaseConfig.java"


# instance fields
.field private mDataTransferPhaseManagementList:Ljava/util/List;

.field private mDtpcmRepetition:B

.field private mMacAddressMode:B

.field private mSlotBitMapSize:B


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 246
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 250
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$Builder;->mDataTransferPhaseManagementList:Ljava/util/List;

    return-void
.end method

.method private checkSlotBitMap(BLjava/util/List;)V
    .registers 8

    const/4 p0, 0x1

    shl-int p1, p0, p1

    .line 278
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_7
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3f

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$FiraDataTransferPhaseManagementList;

    .line 279
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$FiraDataTransferPhaseManagementList;->getSlotBitMap()[B

    move-result-object v1

    array-length v1, v1

    if-ne v1, p1, :cond_1c

    move v2, p0

    goto :goto_1d

    :cond_1c
    const/4 v2, 0x0

    .line 280
    :goto_1d
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Invalid slot bitmap length: expected "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", but got "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " for phase list: "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    goto :goto_7

    :cond_3f
    return-void
.end method


# virtual methods
.method public build()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig;
    .registers 5

    .line 287
    iget-byte v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$Builder;->mSlotBitMapSize:B

    # invokes: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig;->isSlotBitmapDisabled(B)Z
    invoke-static {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig;->access$000(B)Z

    move-result v0

    if-nez v0, :cond_f

    .line 288
    iget-byte v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$Builder;->mSlotBitMapSize:B

    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$Builder;->mDataTransferPhaseManagementList:Ljava/util/List;

    invoke-direct {p0, v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$Builder;->checkSlotBitMap(BLjava/util/List;)V

    .line 290
    :cond_f
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig;

    iget-byte v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$Builder;->mDtpcmRepetition:B

    iget-byte v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$Builder;->mSlotBitMapSize:B

    shl-int/lit8 v2, v2, 0x1

    iget-byte v3, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$Builder;->mMacAddressMode:B

    and-int/lit8 v3, v3, 0x1

    or-int/2addr v2, v3

    int-to-byte v2, v2

    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$Builder;->mDataTransferPhaseManagementList:Ljava/util/List;

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, p0, v3}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig;-><init>(BBLjava/util/List;Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$1;)V

    return-object v0
.end method

.method public setDataTransferPhaseManagementList(Ljava/util/List;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$Builder;
    .registers 2

    .line 270
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$Builder;->mDataTransferPhaseManagementList:Ljava/util/List;

    return-object p0
.end method

.method public setDtpcmRepetition(B)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$Builder;
    .registers 2

    .line 254
    iput-byte p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$Builder;->mDtpcmRepetition:B

    return-object p0
.end method

.method public setMacAddressMode(B)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$Builder;
    .registers 2

    .line 259
    iput-byte p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$Builder;->mMacAddressMode:B

    return-object p0
.end method

.method public setSlotBitmapSize(B)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$Builder;
    .registers 2

    .line 264
    iput-byte p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$Builder;->mSlotBitMapSize:B

    return-object p0
.end method
