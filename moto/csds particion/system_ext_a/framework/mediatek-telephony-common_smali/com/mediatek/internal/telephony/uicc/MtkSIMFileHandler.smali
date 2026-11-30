.class public final Lcom/mediatek/internal/telephony/uicc/MtkSIMFileHandler;
.super Lcom/android/internal/telephony/uicc/SIMFileHandler;
.source "MtkSIMFileHandler.java"


# static fields
.field static final blacklist LOG_TAG_EX:Ljava/lang/String; = "MtkSIMFH"

.field static final blacklist MIN_COUNT:I = 0x3

.field static final blacklist VALID_OPL_LENGTH:I = 0x8


# instance fields
.field blacklist mMtkIccFh:Lcom/mediatek/internal/telephony/uicc/MtkIccFileHandler;


# direct methods
.method public constructor blacklist <init>(Lcom/android/internal/telephony/uicc/UiccCardApplication;Ljava/lang/String;Lcom/android/internal/telephony/CommandsInterface;)V
    .registers 5
    .param p1, "app"    # Lcom/android/internal/telephony/uicc/UiccCardApplication;
    .param p2, "aid"    # Ljava/lang/String;
    .param p3, "ci"    # Lcom/android/internal/telephony/CommandsInterface;

    .line 62
    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/telephony/uicc/SIMFileHandler;-><init>(Lcom/android/internal/telephony/uicc/UiccCardApplication;Ljava/lang/String;Lcom/android/internal/telephony/CommandsInterface;)V

    .line 57
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMFileHandler;->mMtkIccFh:Lcom/mediatek/internal/telephony/uicc/MtkIccFileHandler;

    .line 63
    new-instance v0, Lcom/mediatek/internal/telephony/uicc/MtkIccFileHandler;

    invoke-direct {v0, p1, p2, p3}, Lcom/mediatek/internal/telephony/uicc/MtkIccFileHandler;-><init>(Lcom/android/internal/telephony/uicc/UiccCardApplication;Ljava/lang/String;Lcom/android/internal/telephony/CommandsInterface;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMFileHandler;->mMtkIccFh:Lcom/mediatek/internal/telephony/uicc/MtkIccFileHandler;

    .line 64
    return-void
.end method

.method private blacklist isPayloadValid([B)Z
    .registers 6
    .param p1, "byteArray"    # [B

    .line 67
    const/4 v0, 0x0

    .line 68
    .local v0, "isValid":Z
    if-nez p1, :cond_4

    .line 69
    return v0

    .line 72
    :cond_4
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_5
    array-length v2, p1

    if-ge v1, v2, :cond_36

    .line 73
    aget-byte v2, p1, v1

    const/16 v3, 0xff

    and-int/2addr v2, v3

    if-eq v2, v3, :cond_33

    .line 74
    const/4 v0, 0x1

    .line 75
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isPayloadValid, byteArray = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    aget-byte v3, p1, v1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " , with id: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkSIMFileHandler;->logd(Ljava/lang/String;)V

    .line 76
    goto :goto_36

    .line 72
    :cond_33
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 79
    .end local v1    # "i":I
    :cond_36
    :goto_36
    return v0
.end method


# virtual methods
.method public blacklist addIccIoResult(Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;Lcom/android/internal/telephony/uicc/IccIoResult;)V
    .registers 7
    .param p1, "lc"    # Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;
    .param p2, "result"    # Lcom/android/internal/telephony/uicc/IccIoResult;

    .line 164
    iget v0, p1, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;->mEfid:I

    const/16 v1, 0x6fc6

    if-ne v0, v1, :cond_24

    iget-object v0, p2, Lcom/android/internal/telephony/uicc/IccIoResult;->payload:[B

    if-eqz v0, :cond_24

    iget-object v0, p2, Lcom/android/internal/telephony/uicc/IccIoResult;->payload:[B

    array-length v0, v0

    const/16 v1, 0x8

    if-le v0, v1, :cond_24

    .line 166
    const-string v0, "addResult, normalize OPL result for valid length"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMFileHandler;->logd(Ljava/lang/String;)V

    .line 167
    new-array v0, v1, [B

    .line 168
    .local v0, "copyByte":[B
    iget-object v2, p2, Lcom/android/internal/telephony/uicc/IccIoResult;->payload:[B

    const/4 v3, 0x0

    invoke-static {v2, v3, v0, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 169
    iget-object v1, p1, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;->results:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 170
    .end local v0    # "copyByte":[B
    goto :goto_2b

    .line 171
    :cond_24
    iget-object v0, p1, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;->results:Ljava/util/ArrayList;

    iget-object v1, p2, Lcom/android/internal/telephony/uicc/IccIoResult;->payload:[B

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 173
    :goto_2b
    iget v0, p1, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;->mRecordNum:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p1, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;->mRecordNum:I

    .line 174
    return-void
.end method

.method public blacklist continueIoRequest(Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;)Z
    .registers 6
    .param p1, "lc"    # Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;

    .line 129
    iget v0, p1, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;->mEfid:I

    const/16 v1, 0x6fc5

    const/4 v2, 0x1

    if-eq v0, v1, :cond_e

    iget v0, p1, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;->mEfid:I

    const/16 v1, 0x6fc6

    if-eq v0, v1, :cond_e

    .line 130
    return v2

    .line 132
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "continueIoRequest to check, lc.mEfid: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;->mEfid:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMFileHandler;->logd(Ljava/lang/String;)V

    .line 133
    const/4 v0, 0x0

    .line 134
    .local v0, "continueIo":Z
    iget-object v1, p1, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;->results:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v3, 0x3

    if-ge v1, v3, :cond_31

    .line 135
    return v2

    .line 138
    :cond_31
    iget-object v1, p1, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;->results:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    sub-int/2addr v1, v2

    .local v1, "i":I
    :goto_38
    if-ltz v1, :cond_57

    .line 139
    iget-object v2, p1, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;->results:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkSIMFileHandler;->isPayloadValid([B)Z

    move-result v2

    if-eqz v2, :cond_4a

    .line 140
    const/4 v0, 0x1

    .line 141
    goto :goto_57

    .line 143
    :cond_4a
    iget-object v2, p1, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;->results:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    sub-int/2addr v2, v3

    if-gt v1, v2, :cond_54

    .line 144
    goto :goto_57

    .line 138
    :cond_54
    add-int/lit8 v1, v1, -0x1

    goto :goto_38

    .line 147
    .end local v1    # "i":I
    :cond_57
    :goto_57
    return v0
.end method

.method public blacklist createDummyRecordsAndSendResult(Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;Lcom/android/internal/telephony/uicc/IccIoResult;Landroid/os/Message;)V
    .registers 7
    .param p1, "lc"    # Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;
    .param p2, "result"    # Lcom/android/internal/telephony/uicc/IccIoResult;
    .param p3, "response"    # Landroid/os/Message;

    .line 153
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "EVENT_READ_RECORD_DONE, create invalid record from index: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;->mRecordNum:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " , total count: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;->mCountRecords:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMFileHandler;->logd(Ljava/lang/String;)V

    .line 155
    iget v0, p1, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;->mRecordNum:I

    .local v0, "i":I
    :goto_26
    iget v1, p1, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;->mCountRecords:I

    if-gt v0, v1, :cond_3a

    .line 156
    iget-object v1, p1, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;->results:Ljava/util/ArrayList;

    iget-object v2, p2, Lcom/android/internal/telephony/uicc/IccIoResult;->payload:[B

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 157
    iget v1, p1, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;->mRecordNum:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p1, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;->mRecordNum:I

    .line 155
    add-int/lit8 v0, v0, 0x1

    goto :goto_26

    .line 159
    .end local v0    # "i":I
    :cond_3a
    iget-object v0, p1, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;->results:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {p0, p3, v0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkSIMFileHandler;->sendResult(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 160
    return-void
.end method

.method protected blacklist getEFPath(I)Ljava/lang/String;
    .registers 4
    .param p1, "efid"    # I

    .line 84
    sparse-switch p1, :sswitch_data_1c

    .line 96
    const-string v0, "MtkSIMFH"

    const-string v1, "SIM aosp default getEFPath."

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 97
    invoke-super {p0, p1}, Lcom/android/internal/telephony/uicc/SIMFileHandler;->getEFPath(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 90
    :sswitch_f
    const-string v0, "3F007F20"

    return-object v0

    .line 86
    :sswitch_12
    const-string v0, "3F007F10"

    return-object v0

    .line 94
    :sswitch_15
    const-string v0, "3F007F25"

    return-object v0

    .line 92
    :sswitch_18
    const-string v0, "7FFF7F665F30"

    return-object v0

    nop

    :sswitch_data_1c
    .sparse-switch
        0x4f36 -> :sswitch_18
        0x6f22 -> :sswitch_15
        0x6f42 -> :sswitch_12
        0x6f7b -> :sswitch_f
        0x6fb7 -> :sswitch_f
        0x6fc6 -> :sswitch_f
    .end sparse-switch
.end method

.method public blacklist loadEFLinearFixedAll(IILandroid/os/Message;)V
    .registers 5
    .param p1, "fileid"    # I
    .param p2, "mode"    # I
    .param p3, "onLoaded"    # Landroid/os/Message;

    .line 106
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMFileHandler;->mMtkIccFh:Lcom/mediatek/internal/telephony/uicc/MtkIccFileHandler;

    invoke-virtual {v0, p1, p2, p3}, Lcom/mediatek/internal/telephony/uicc/MtkIccFileHandler;->loadEFLinearFixedAllByMode(IILandroid/os/Message;)V

    .line 107
    return-void
.end method

.method public blacklist loadEFLinearFixedAll(ILandroid/os/Message;Z)V
    .registers 5
    .param p1, "fileid"    # I
    .param p2, "onLoaded"    # Landroid/os/Message;
    .param p3, "is7FFF"    # Z

    .line 102
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMFileHandler;->mMtkIccFh:Lcom/mediatek/internal/telephony/uicc/MtkIccFileHandler;

    invoke-virtual {v0, p1, p2, p3}, Lcom/mediatek/internal/telephony/uicc/MtkIccFileHandler;->loadEFLinearFixedAllByPath(ILandroid/os/Message;Z)V

    .line 103
    return-void
.end method

.method public blacklist loadEFTransparent(ILjava/lang/String;Landroid/os/Message;)V
    .registers 5
    .param p1, "fileid"    # I
    .param p2, "path"    # Ljava/lang/String;
    .param p3, "onLoaded"    # Landroid/os/Message;

    .line 110
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMFileHandler;->mMtkIccFh:Lcom/mediatek/internal/telephony/uicc/MtkIccFileHandler;

    invoke-virtual {v0, p1, p2, p3}, Lcom/mediatek/internal/telephony/uicc/MtkIccFileHandler;->loadEFTransparent(ILjava/lang/String;Landroid/os/Message;)V

    .line 111
    return-void
.end method

.method public blacklist readEFLinearFixed(IIILandroid/os/Message;)V
    .registers 6
    .param p1, "fileid"    # I
    .param p2, "recordNum"    # I
    .param p3, "recordSize"    # I
    .param p4, "onLoaded"    # Landroid/os/Message;

    .line 119
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMFileHandler;->mMtkIccFh:Lcom/mediatek/internal/telephony/uicc/MtkIccFileHandler;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/mediatek/internal/telephony/uicc/MtkIccFileHandler;->readEFLinearFixed(IIILandroid/os/Message;)V

    .line 120
    return-void
.end method

.method public blacklist selectEFFile(ILandroid/os/Message;)V
    .registers 4
    .param p1, "fileid"    # I
    .param p2, "onLoaded"    # Landroid/os/Message;

    .line 123
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMFileHandler;->mMtkIccFh:Lcom/mediatek/internal/telephony/uicc/MtkIccFileHandler;

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/internal/telephony/uicc/MtkIccFileHandler;->selectEFFile(ILandroid/os/Message;)V

    .line 124
    return-void
.end method

.method public blacklist updateEFTransparent(ILjava/lang/String;[BLandroid/os/Message;)V
    .registers 6
    .param p1, "fileid"    # I
    .param p2, "path"    # Ljava/lang/String;
    .param p3, "data"    # [B
    .param p4, "onComplete"    # Landroid/os/Message;

    .line 114
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMFileHandler;->mMtkIccFh:Lcom/mediatek/internal/telephony/uicc/MtkIccFileHandler;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/mediatek/internal/telephony/uicc/MtkIccFileHandler;->updateEFTransparent(ILjava/lang/String;[BLandroid/os/Message;)V

    .line 115
    return-void
.end method
