.class public Lcom/mediatek/internal/telephony/cat/MtkRilMessageDecoder;
.super Lcom/android/internal/telephony/cat/RilMessageDecoder;
.source "MtkRilMessageDecoder.java"


# instance fields
.field private blacklist mSlotId:I


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 74
    invoke-direct {p0}, Lcom/android/internal/telephony/cat/RilMessageDecoder;-><init>()V

    .line 75
    return-void
.end method

.method public constructor blacklist <init>(Landroid/os/Handler;Lcom/android/internal/telephony/uicc/IccFileHandler;Landroid/content/Context;I)V
    .registers 7
    .param p1, "caller"    # Landroid/os/Handler;
    .param p2, "fh"    # Lcom/android/internal/telephony/uicc/IccFileHandler;
    .param p3, "context"    # Landroid/content/Context;
    .param p4, "slotId"    # I

    .line 67
    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/telephony/cat/RilMessageDecoder;-><init>(Landroid/os/Handler;Lcom/android/internal/telephony/uicc/IccFileHandler;Landroid/content/Context;)V

    .line 69
    iput p4, p0, Lcom/mediatek/internal/telephony/cat/MtkRilMessageDecoder;->mSlotId:I

    .line 70
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mCaller is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/cat/MtkRilMessageDecoder;->mCaller:Landroid/os/Handler;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/mediatek/internal/telephony/cat/MtkCatLog;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 71
    return-void
.end method


# virtual methods
.method protected blacklist needResetAllInstance()Z
    .registers 5

    .line 85
    const/4 v0, 0x0

    .line 87
    .local v0, "needReset":Z
    sget-object v1, Lcom/mediatek/internal/telephony/cat/MtkRilMessageDecoder;->mInstance:[Lcom/android/internal/telephony/cat/RilMessageDecoder;

    if-eqz v1, :cond_2a

    .line 88
    sget-object v1, Lcom/mediatek/internal/telephony/cat/MtkRilMessageDecoder;->mInstance:[Lcom/android/internal/telephony/cat/RilMessageDecoder;

    iget v2, p0, Lcom/mediatek/internal/telephony/cat/MtkRilMessageDecoder;->mSlotId:I

    aget-object v1, v1, v2

    const/4 v2, 0x0

    if-eqz v1, :cond_14

    .line 89
    sget-object v1, Lcom/mediatek/internal/telephony/cat/MtkRilMessageDecoder;->mInstance:[Lcom/android/internal/telephony/cat/RilMessageDecoder;

    iget v3, p0, Lcom/mediatek/internal/telephony/cat/MtkRilMessageDecoder;->mSlotId:I

    aput-object v2, v1, v3

    .line 92
    :cond_14
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_15
    sget v3, Lcom/mediatek/internal/telephony/cat/MtkRilMessageDecoder;->mSimCount:I

    if-ge v1, v3, :cond_23

    .line 93
    sget-object v3, Lcom/mediatek/internal/telephony/cat/MtkRilMessageDecoder;->mInstance:[Lcom/android/internal/telephony/cat/RilMessageDecoder;

    aget-object v3, v3, v1

    if-eqz v3, :cond_20

    .line 94
    goto :goto_23

    .line 92
    :cond_20
    add-int/lit8 v1, v1, 0x1

    goto :goto_15

    .line 98
    :cond_23
    :goto_23
    sget v3, Lcom/mediatek/internal/telephony/cat/MtkRilMessageDecoder;->mSimCount:I

    if-ne v1, v3, :cond_2a

    .line 99
    sput-object v2, Lcom/mediatek/internal/telephony/cat/MtkRilMessageDecoder;->mInstance:[Lcom/android/internal/telephony/cat/RilMessageDecoder;

    .line 100
    const/4 v0, 0x1

    .line 103
    .end local v1    # "i":I
    :cond_2a
    return v0
.end method

.method protected blacklist sendSenssionEndWhenException(Lcom/android/internal/telephony/cat/RilMessage;)V
    .registers 3
    .param p1, "mCurrentRilMessage"    # Lcom/android/internal/telephony/cat/RilMessage;

    .line 79
    const/4 v0, 0x1

    iput v0, p1, Lcom/android/internal/telephony/cat/RilMessage;->mId:I

    .line 80
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/cat/MtkRilMessageDecoder;->sendCmdForExecution(Lcom/android/internal/telephony/cat/RilMessage;)V

    .line 81
    return-void
.end method
