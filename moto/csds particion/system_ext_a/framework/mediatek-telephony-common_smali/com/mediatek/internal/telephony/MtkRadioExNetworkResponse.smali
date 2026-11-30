.class public Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;
.super Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;
.source "MtkRadioExNetworkResponse.java"


# instance fields
.field blacklist mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;


# direct methods
.method public constructor blacklist <init>(Lcom/mediatek/internal/telephony/MtkRIL;)V
    .registers 2
    .param p1, "ril"    # Lcom/mediatek/internal/telephony/MtkRIL;

    .line 48
    invoke-direct {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkResponse$Stub;-><init>()V

    .line 49
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 50
    return-void
.end method

.method private static blacklist convertOpertatorInfoToString(I)Ljava/lang/String;
    .registers 2
    .param p0, "status"    # I

    .line 159
    if-nez p0, :cond_5

    .line 160
    const-string v0, "unknown"

    return-object v0

    .line 161
    :cond_5
    const/4 v0, 0x1

    if-ne p0, v0, :cond_b

    .line 162
    const-string v0, "available"

    return-object v0

    .line 163
    :cond_b
    const/4 v0, 0x2

    if-ne p0, v0, :cond_11

    .line 164
    const-string v0, "current"

    return-object v0

    .line 165
    :cond_11
    const/4 v0, 0x3

    if-ne p0, v0, :cond_17

    .line 166
    const-string v0, "forbidden"

    return-object v0

    .line 168
    :cond_17
    const-string v0, ""

    return-object v0
.end method

.method private blacklist getSubId(I)I
    .registers 5
    .param p1, "phoneId"    # I

    .line 150
    const/4 v0, -0x1

    .line 151
    .local v0, "subId":I
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->getSubId(I)[I

    move-result-object v1

    .line 152
    .local v1, "subIds":[I
    if-eqz v1, :cond_d

    array-length v2, v1

    if-lez v2, :cond_d

    .line 153
    const/4 v2, 0x0

    aget v0, v1, v2

    .line 155
    :cond_d
    return v0
.end method

.method private blacklist responseFemtoCellInfos(Landroid/hardware/radio/RadioResponseInfo;[Ljava/lang/String;)V
    .registers 32
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "info"    # [Ljava/lang/String;

    .line 353
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    iget-object v0, v1, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v4, 0x4

    invoke-virtual {v0, v4, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(ILandroid/hardware/radio/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v5

    .line 354
    .local v5, "rr":Lcom/android/internal/telephony/RILRequest;
    const/4 v0, 0x0

    .line 355
    .local v0, "femtoInfos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/internal/telephony/FemtoCellInfo;>;"
    const/4 v6, 0x7

    .line 357
    .local v6, "size_femto":I
    const/4 v7, 0x0

    .line 358
    .local v7, "fPlmn":Ljava/lang/String;
    const/4 v8, 0x0

    .line 359
    .local v8, "fAct":Ljava/lang/String;
    const/4 v9, 0x0

    .line 360
    .local v9, "fCsgId":Ljava/lang/String;
    iget-object v10, v1, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v10, v10, Lcom/mediatek/internal/telephony/MtkRIL;->mInstanceId:Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    invoke-static {v10}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v10

    .line 361
    .local v10, "phone":Lcom/android/internal/telephony/Phone;
    if-eqz v10, :cond_3b

    .line 362
    invoke-virtual {v10}, Lcom/android/internal/telephony/Phone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object v11

    .line 363
    .local v11, "sst":Lcom/android/internal/telephony/ServiceStateTracker;
    iget-object v12, v11, Lcom/android/internal/telephony/ServiceStateTracker;->mSS:Landroid/telephony/ServiceState;

    .line 364
    .local v12, "ss":Landroid/telephony/ServiceState;
    move-object v13, v11

    check-cast v13, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    invoke-virtual {v13}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->getFemtoPlmn()Ljava/lang/String;

    move-result-object v7

    .line 365
    move-object v13, v11

    check-cast v13, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    invoke-virtual {v13}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->getFemtoAct()Ljava/lang/String;

    move-result-object v8

    .line 366
    move-object v13, v11

    check-cast v13, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    invoke-virtual {v13}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->getFemtoCsgId()Ljava/lang/String;

    move-result-object v9

    .line 369
    .end local v11    # "sst":Lcom/android/internal/telephony/ServiceStateTracker;
    .end local v12    # "ss":Landroid/telephony/ServiceState;
    :cond_3b
    if-eqz v5, :cond_27c

    iget v11, v2, Landroid/hardware/radio/RadioResponseInfo;->error:I

    if-nez v11, :cond_27c

    .line 370
    array-length v11, v3

    rem-int/2addr v11, v6

    if-nez v11, :cond_256

    .line 375
    new-instance v11, Ljava/util/ArrayList;

    array-length v12, v3

    div-int/2addr v12, v6

    invoke-direct {v11, v12}, Ljava/util/ArrayList;-><init>(I)V

    .line 378
    .end local v0    # "femtoInfos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/internal/telephony/FemtoCellInfo;>;"
    .local v11, "femtoInfos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/internal/telephony/FemtoCellInfo;>;"
    const/4 v0, 0x0

    move v12, v0

    .local v12, "i":I
    :goto_4e
    array-length v0, v3

    if-ge v12, v0, :cond_246

    .line 382
    const/4 v13, 0x0

    .line 383
    .local v13, "sig":I
    const/4 v14, 0x0

    .line 386
    .local v14, "con":Z
    add-int/lit8 v0, v12, 0x1

    aget-object v0, v3, v0

    const/4 v15, 0x1

    if-eqz v0, :cond_95

    add-int/lit8 v0, v12, 0x1

    aget-object v0, v3, v0

    const-string v4, "uCs2"

    invoke-virtual {v0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-ne v0, v15, :cond_95

    .line 388
    iget-object v0, v1, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const-string v4, "responseFemtoCellInfos handling UCS2 format name"

    invoke-virtual {v0, v4}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 391
    add-int/lit8 v0, v12, 0x0

    :try_start_6f
    new-instance v4, Ljava/lang/String;

    add-int/lit8 v16, v12, 0x1

    aget-object v15, v3, v16
    :try_end_75
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_6f .. :try_end_75} :catch_8a

    .line 392
    move-object/from16 v16, v10

    const/4 v10, 0x4

    .end local v10    # "phone":Lcom/android/internal/telephony/Phone;
    .local v16, "phone":Lcom/android/internal/telephony/Phone;
    :try_start_78
    invoke-virtual {v15, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v15

    invoke-static {v15}, Lcom/android/internal/telephony/uicc/IccUtils;->hexStringToBytes(Ljava/lang/String;)[B

    move-result-object v15

    const-string v10, "UTF-16"

    invoke-direct {v4, v15, v10}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    aput-object v4, v3, v0
    :try_end_87
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_78 .. :try_end_87} :catch_88

    .line 395
    goto :goto_97

    .line 393
    :catch_88
    move-exception v0

    goto :goto_8d

    .end local v16    # "phone":Lcom/android/internal/telephony/Phone;
    .restart local v10    # "phone":Lcom/android/internal/telephony/Phone;
    :catch_8a
    move-exception v0

    move-object/from16 v16, v10

    .line 394
    .end local v10    # "phone":Lcom/android/internal/telephony/Phone;
    .local v0, "ex":Ljava/io/UnsupportedEncodingException;
    .restart local v16    # "phone":Lcom/android/internal/telephony/Phone;
    :goto_8d
    iget-object v4, v1, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const-string v10, "responseFemtoCellInfos UnsupportedEncodingException"

    invoke-virtual {v4, v10}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    goto :goto_97

    .line 386
    .end local v0    # "ex":Ljava/io/UnsupportedEncodingException;
    .end local v16    # "phone":Lcom/android/internal/telephony/Phone;
    .restart local v10    # "phone":Lcom/android/internal/telephony/Phone;
    :cond_95
    move-object/from16 v16, v10

    .line 398
    .end local v10    # "phone":Lcom/android/internal/telephony/Phone;
    .restart local v16    # "phone":Lcom/android/internal/telephony/Phone;
    :goto_97
    add-int/lit8 v0, v12, 0x1

    aget-object v0, v3, v0

    if-eqz v0, :cond_fa

    add-int/lit8 v0, v12, 0x1

    aget-object v0, v3, v0

    .line 399
    const-string v4, ""

    invoke-virtual {v0, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_bd

    add-int/lit8 v0, v12, 0x1

    aget-object v0, v3, v0

    add-int/lit8 v4, v12, 0x0

    aget-object v4, v3, v4

    invoke-virtual {v0, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b8

    goto :goto_bd

    :cond_b8
    move/from16 v18, v13

    move/from16 v19, v14

    goto :goto_fe

    .line 400
    :cond_bd
    :goto_bd
    iget-object v0, v1, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "lookup RIL responseFemtoCellInfos() for plmn id= "

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    add-int/lit8 v10, v12, 0x0

    aget-object v10, v3, v10

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 402
    add-int/lit8 v0, v12, 0x1

    iget-object v4, v1, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v10, v1, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v10, v10, Lcom/mediatek/internal/telephony/MtkRIL;->mInstanceId:Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    invoke-direct {v1, v10}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->getSubId(I)I

    move-result v10

    add-int/lit8 v15, v12, 0x0

    aget-object v15, v3, v15

    move/from16 v18, v13

    .end local v13    # "sig":I
    .local v18, "sig":I
    const/4 v13, -0x1

    move/from16 v19, v14

    const/4 v14, 0x1

    .end local v14    # "con":Z
    .local v19, "con":Z
    invoke-virtual {v4, v10, v15, v14, v13}, Lcom/mediatek/internal/telephony/MtkRIL;->lookupOperatorName(ILjava/lang/String;ZI)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v0

    goto :goto_fe

    .line 398
    .end local v18    # "sig":I
    .end local v19    # "con":Z
    .restart local v13    # "sig":I
    .restart local v14    # "con":Z
    :cond_fa
    move/from16 v18, v13

    move/from16 v19, v14

    .line 406
    .end local v13    # "sig":I
    .end local v14    # "con":Z
    .restart local v18    # "sig":I
    .restart local v19    # "con":Z
    :goto_fe
    add-int/lit8 v0, v12, 0x6

    aget-object v0, v3, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 408
    .end local v18    # "sig":I
    .local v0, "sig":I
    add-int/lit8 v4, v12, 0x2

    aget-object v4, v3, v4

    if-eqz v4, :cond_121

    add-int/lit8 v4, v12, 0x2

    aget-object v4, v3, v4

    const-string v10, "7"

    invoke-virtual {v4, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_121

    .line 409
    const-string v4, "4G"

    .line 410
    .local v4, "actStr":Ljava/lang/String;
    const/16 v10, 0xe

    .local v10, "rat":I
    goto :goto_13a

    .line 411
    .end local v4    # "actStr":Ljava/lang/String;
    .end local v10    # "rat":I
    :cond_121
    add-int/lit8 v4, v12, 0x2

    aget-object v4, v3, v4

    if-eqz v4, :cond_137

    add-int/lit8 v4, v12, 0x2

    aget-object v4, v3, v4

    const-string v10, "2"

    invoke-virtual {v4, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_137

    .line 412
    const-string v4, "3G"

    .line 413
    .restart local v4    # "actStr":Ljava/lang/String;
    const/4 v10, 0x3

    .restart local v10    # "rat":I
    goto :goto_13a

    .line 415
    .end local v4    # "actStr":Ljava/lang/String;
    .end local v10    # "rat":I
    :cond_137
    const-string v4, "2G"

    .line 416
    .restart local v4    # "actStr":Ljava/lang/String;
    const/4 v10, 0x1

    .line 418
    .restart local v10    # "rat":I
    :goto_13a
    add-int/lit8 v13, v12, 0x1

    add-int/lit8 v14, v12, 0x1

    aget-object v14, v3, v14

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " "

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v3, v13

    .line 420
    new-instance v2, Ljava/lang/String;

    add-int/lit8 v13, v12, 0x5

    aget-object v13, v3, v13

    invoke-static {v13}, Lcom/android/internal/telephony/uicc/IccUtils;->hexStringToBytes(Ljava/lang/String;)[B

    move-result-object v13

    invoke-direct {v2, v13}, Ljava/lang/String;-><init>([B)V

    .line 422
    .local v2, "hnbName":Ljava/lang/String;
    add-int/lit8 v13, v12, 0x0

    aget-object v13, v3, v13

    if-eqz v13, :cond_198

    add-int/lit8 v13, v12, 0x0

    aget-object v13, v3, v13

    invoke-virtual {v13, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_198

    add-int/lit8 v13, v12, 0x2

    aget-object v13, v3, v13

    if-eqz v13, :cond_198

    add-int/lit8 v13, v12, 0x2

    aget-object v13, v3, v13

    .line 423
    invoke-virtual {v13, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_198

    add-int/lit8 v13, v12, 0x3

    aget-object v13, v3, v13

    if-eqz v13, :cond_198

    add-int/lit8 v13, v12, 0x3

    aget-object v13, v3, v13

    .line 424
    invoke-virtual {v13, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_198

    .line 425
    const/4 v14, 0x1

    .end local v19    # "con":Z
    .restart local v14    # "con":Z
    goto :goto_19a

    .line 427
    .end local v14    # "con":Z
    .restart local v19    # "con":Z
    :cond_198
    move/from16 v14, v19

    .end local v19    # "con":Z
    .restart local v14    # "con":Z
    :goto_19a
    iget-object v13, v1, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v17, v4

    .end local v4    # "actStr":Ljava/lang/String;
    .local v17, "actStr":Ljava/lang/String;
    const-string v4, "FemtoCellInfo("

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    add-int/lit8 v15, v12, 0x3

    aget-object v15, v3, v15

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v15, ","

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    add-int/lit8 v18, v12, 0x4

    move-object/from16 v19, v7

    .end local v7    # "fPlmn":Ljava/lang/String;
    .local v19, "fPlmn":Ljava/lang/String;
    aget-object v7, v3, v18

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    add-int/lit8 v7, v12, 0x5

    aget-object v7, v3, v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    add-int/lit8 v7, v12, 0x0

    aget-object v7, v3, v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    add-int/lit8 v7, v12, 0x1

    aget-object v7, v3, v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, ") hnbName="

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, ",sig="

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, ",con="

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v13, v4}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 431
    new-instance v4, Lcom/mediatek/internal/telephony/FemtoCellInfo;

    add-int/lit8 v7, v12, 0x3

    aget-object v7, v3, v7

    .line 433
    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v21

    add-int/lit8 v7, v12, 0x4

    aget-object v7, v3, v7

    .line 434
    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v22

    add-int/lit8 v7, v12, 0x0

    aget-object v24, v3, v7

    add-int/lit8 v7, v12, 0x1

    aget-object v25, v3, v7

    move-object/from16 v20, v4

    move-object/from16 v23, v2

    move/from16 v26, v10

    move/from16 v27, v14

    move/from16 v28, v0

    invoke-direct/range {v20 .. v28}, Lcom/mediatek/internal/telephony/FemtoCellInfo;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IZI)V

    .line 431
    invoke-virtual {v11, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 378
    .end local v0    # "sig":I
    .end local v2    # "hnbName":Ljava/lang/String;
    .end local v10    # "rat":I
    .end local v14    # "con":Z
    .end local v17    # "actStr":Ljava/lang/String;
    add-int/2addr v12, v6

    move-object/from16 v2, p1

    move-object/from16 v10, v16

    move-object/from16 v7, v19

    const/4 v4, 0x4

    goto/16 :goto_4e

    .end local v16    # "phone":Lcom/android/internal/telephony/Phone;
    .end local v19    # "fPlmn":Ljava/lang/String;
    .restart local v7    # "fPlmn":Ljava/lang/String;
    .local v10, "phone":Lcom/android/internal/telephony/Phone;
    :cond_246
    move-object/from16 v19, v7

    move-object/from16 v16, v10

    .line 442
    .end local v7    # "fPlmn":Ljava/lang/String;
    .end local v10    # "phone":Lcom/android/internal/telephony/Phone;
    .end local v12    # "i":I
    .restart local v16    # "phone":Lcom/android/internal/telephony/Phone;
    .restart local v19    # "fPlmn":Ljava/lang/String;
    iget-object v0, v1, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v0, v5, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v0, v11}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    move-object v0, v11

    goto :goto_280

    .line 371
    .end local v11    # "femtoInfos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/internal/telephony/FemtoCellInfo;>;"
    .end local v16    # "phone":Lcom/android/internal/telephony/Phone;
    .end local v19    # "fPlmn":Ljava/lang/String;
    .local v0, "femtoInfos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/internal/telephony/FemtoCellInfo;>;"
    .restart local v7    # "fPlmn":Ljava/lang/String;
    .restart local v10    # "phone":Lcom/android/internal/telephony/Phone;
    :cond_256
    move-object/from16 v19, v7

    .end local v7    # "fPlmn":Ljava/lang/String;
    .restart local v19    # "fPlmn":Ljava/lang/String;
    new-instance v2, Ljava/lang/RuntimeException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "responseFemtoCellInfos: invalid response. Got "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    array-length v7, v3

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, " strings, expected multible of "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v4}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 369
    .end local v19    # "fPlmn":Ljava/lang/String;
    .restart local v7    # "fPlmn":Ljava/lang/String;
    :cond_27c
    move-object/from16 v19, v7

    move-object/from16 v16, v10

    .line 444
    .end local v7    # "fPlmn":Ljava/lang/String;
    .end local v10    # "phone":Lcom/android/internal/telephony/Phone;
    .restart local v16    # "phone":Lcom/android/internal/telephony/Phone;
    .restart local v19    # "fPlmn":Ljava/lang/String;
    :goto_280
    if-eqz v5, :cond_28a

    iget-object v2, v1, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    move-object/from16 v4, p1

    invoke-virtual {v2, v5, v4, v0}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/RadioResponseInfo;Ljava/lang/Object;)V

    goto :goto_28c

    :cond_28a
    move-object/from16 v4, p1

    .line 445
    :goto_28c
    return-void
.end method

.method private blacklist responseGetSignalStrengthWithWcdmaEcio(Landroid/hardware/radio/RadioResponseInfo;Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;)V
    .registers 5
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "signalStrength"    # Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;

    .line 541
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x4

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(ILandroid/hardware/radio/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 543
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    if-eqz v0, :cond_1c

    .line 546
    iget v1, p1, Landroid/hardware/radio/RadioResponseInfo;->error:I

    if-nez v1, :cond_17

    .line 547
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v1, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v1, p2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 549
    :cond_17
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1, v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/RadioResponseInfo;Ljava/lang/Object;)V

    .line 551
    :cond_1c
    return-void
.end method

.method private blacklist responseLteData(Landroid/hardware/radio/RadioResponseInfo;Lvendor/mediatek/hardware/mtkradioex/network/LteData;)V
    .registers 9
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "data"    # Lvendor/mediatek/hardware/mtkradioex/network/LteData;

    .line 480
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x4

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(ILandroid/hardware/radio/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 482
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    if-eqz v0, :cond_38

    .line 483
    const/4 v1, 0x0

    .line 484
    .local v1, "ret":Ljava/lang/Object;
    iget v2, p1, Landroid/hardware/radio/RadioResponseInfo;->error:I

    if-nez v2, :cond_33

    .line 486
    iget v2, p2, Lvendor/mediatek/hardware/mtkradioex/network/LteData;->state:I

    .line 487
    .local v2, "regState":I
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "responseLteData: from AIDL: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 489
    move-object v1, p2

    .line 490
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v3}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v3, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v3, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 492
    .end local v2    # "regState":I
    :cond_33
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/RadioResponseInfo;Ljava/lang/Object;)V

    .line 494
    .end local v1    # "ret":Ljava/lang/Object;
    :cond_38
    return-void
.end method

.method private blacklist responseOperatorInfosWithAct(Landroid/hardware/radio/RadioResponseInfo;[Lvendor/mediatek/hardware/mtkradioex/network/OperatorInfoWithAct;)V
    .registers 15
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "networkInfos"    # [Lvendor/mediatek/hardware/mtkradioex/network/OperatorInfoWithAct;

    .line 174
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x4

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(ILandroid/hardware/radio/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 176
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    if-eqz v0, :cond_119

    .line 177
    const/4 v1, 0x0

    .line 178
    .local v1, "ret":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/internal/telephony/OperatorInfo;>;"
    iget v2, p1, Landroid/hardware/radio/RadioResponseInfo;->error:I

    if-nez v2, :cond_114

    .line 179
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    move-object v1, v2

    .line 180
    array-length v2, p2

    const/4 v3, 0x0

    move v4, v3

    :goto_17
    if-ge v4, v2, :cond_10a

    aget-object v5, p2, v4

    .line 181
    .local v5, "info":Lvendor/mediatek/hardware/mtkradioex/network/OperatorInfoWithAct;
    const/4 v6, -0x1

    .line 182
    .local v6, "nLac":I
    iget-object v7, v5, Lvendor/mediatek/hardware/mtkradioex/network/OperatorInfoWithAct;->lac:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_2c

    .line 183
    iget-object v7, v5, Lvendor/mediatek/hardware/mtkradioex/network/OperatorInfoWithAct;->lac:Ljava/lang/String;

    const/16 v8, 0x10

    invoke-static {v7, v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v6

    .line 185
    :cond_2c
    iget-object v7, v5, Lvendor/mediatek/hardware/mtkradioex/network/OperatorInfoWithAct;->base:Landroid/hardware/radio/network/OperatorInfo;

    iget-object v8, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v9, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v9, v9, Lcom/mediatek/internal/telephony/MtkRIL;->mInstanceId:Ljava/lang/Integer;

    .line 186
    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    invoke-direct {p0, v9}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->getSubId(I)I

    move-result v9

    iget-object v10, v5, Lvendor/mediatek/hardware/mtkradioex/network/OperatorInfoWithAct;->base:Landroid/hardware/radio/network/OperatorInfo;

    iget-object v10, v10, Landroid/hardware/radio/network/OperatorInfo;->operatorNumeric:Ljava/lang/String;

    .line 185
    const/4 v11, 0x1

    invoke-virtual {v8, v9, v10, v11, v6}, Lcom/mediatek/internal/telephony/MtkRIL;->lookupOperatorNameForPlmnList(ILjava/lang/String;ZI)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v7, Landroid/hardware/radio/network/OperatorInfo;->alphaLong:Ljava/lang/String;

    .line 188
    iget-object v7, v5, Lvendor/mediatek/hardware/mtkradioex/network/OperatorInfoWithAct;->base:Landroid/hardware/radio/network/OperatorInfo;

    iget-object v8, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v9, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v9, v9, Lcom/mediatek/internal/telephony/MtkRIL;->mInstanceId:Ljava/lang/Integer;

    .line 189
    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    invoke-direct {p0, v9}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->getSubId(I)I

    move-result v9

    iget-object v10, v5, Lvendor/mediatek/hardware/mtkradioex/network/OperatorInfoWithAct;->base:Landroid/hardware/radio/network/OperatorInfo;

    iget-object v10, v10, Landroid/hardware/radio/network/OperatorInfo;->operatorNumeric:Ljava/lang/String;

    .line 188
    invoke-virtual {v8, v9, v10, v3, v6}, Lcom/mediatek/internal/telephony/MtkRIL;->lookupOperatorNameForPlmnList(ILjava/lang/String;ZI)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v7, Landroid/hardware/radio/network/OperatorInfo;->alphaShort:Ljava/lang/String;

    .line 191
    iget-object v7, v5, Lvendor/mediatek/hardware/mtkradioex/network/OperatorInfoWithAct;->base:Landroid/hardware/radio/network/OperatorInfo;

    iget-object v7, v7, Landroid/hardware/radio/network/OperatorInfo;->alphaLong:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v7

    iget-object v8, v5, Lvendor/mediatek/hardware/mtkradioex/network/OperatorInfoWithAct;->act:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    const-string v8, " "

    if-nez v7, :cond_92

    .line 192
    iget-object v7, v5, Lvendor/mediatek/hardware/mtkradioex/network/OperatorInfoWithAct;->base:Landroid/hardware/radio/network/OperatorInfo;

    iget-object v9, v5, Lvendor/mediatek/hardware/mtkradioex/network/OperatorInfoWithAct;->base:Landroid/hardware/radio/network/OperatorInfo;

    iget-object v9, v9, Landroid/hardware/radio/network/OperatorInfo;->alphaLong:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    iget-object v11, v5, Lvendor/mediatek/hardware/mtkradioex/network/OperatorInfoWithAct;->act:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 193
    invoke-virtual {v9, v10}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, v7, Landroid/hardware/radio/network/OperatorInfo;->alphaLong:Ljava/lang/String;

    .line 195
    :cond_92
    iget-object v7, v5, Lvendor/mediatek/hardware/mtkradioex/network/OperatorInfoWithAct;->base:Landroid/hardware/radio/network/OperatorInfo;

    iget-object v7, v7, Landroid/hardware/radio/network/OperatorInfo;->alphaShort:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v7

    iget-object v9, v5, Lvendor/mediatek/hardware/mtkradioex/network/OperatorInfoWithAct;->act:Ljava/lang/String;

    invoke-virtual {v7, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_c1

    .line 196
    iget-object v7, v5, Lvendor/mediatek/hardware/mtkradioex/network/OperatorInfoWithAct;->base:Landroid/hardware/radio/network/OperatorInfo;

    iget-object v9, v5, Lvendor/mediatek/hardware/mtkradioex/network/OperatorInfoWithAct;->base:Landroid/hardware/radio/network/OperatorInfo;

    iget-object v9, v9, Landroid/hardware/radio/network/OperatorInfo;->alphaShort:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v10, v5, Lvendor/mediatek/hardware/mtkradioex/network/OperatorInfoWithAct;->act:Ljava/lang/String;

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 197
    invoke-virtual {v9, v8}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v7, Landroid/hardware/radio/network/OperatorInfo;->alphaShort:Ljava/lang/String;

    .line 200
    :cond_c1
    iget-object v7, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v8, v5, Lvendor/mediatek/hardware/mtkradioex/network/OperatorInfoWithAct;->base:Landroid/hardware/radio/network/OperatorInfo;

    iget-object v8, v8, Landroid/hardware/radio/network/OperatorInfo;->operatorNumeric:Ljava/lang/String;

    invoke-virtual {v7, v8}, Lcom/mediatek/internal/telephony/MtkRIL;->hidePLMN(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_ea

    .line 201
    new-instance v7, Lcom/android/internal/telephony/OperatorInfo;

    iget-object v8, v5, Lvendor/mediatek/hardware/mtkradioex/network/OperatorInfoWithAct;->base:Landroid/hardware/radio/network/OperatorInfo;

    iget-object v8, v8, Landroid/hardware/radio/network/OperatorInfo;->alphaLong:Ljava/lang/String;

    iget-object v9, v5, Lvendor/mediatek/hardware/mtkradioex/network/OperatorInfoWithAct;->base:Landroid/hardware/radio/network/OperatorInfo;

    iget-object v9, v9, Landroid/hardware/radio/network/OperatorInfo;->alphaShort:Ljava/lang/String;

    iget-object v10, v5, Lvendor/mediatek/hardware/mtkradioex/network/OperatorInfoWithAct;->base:Landroid/hardware/radio/network/OperatorInfo;

    iget-object v10, v10, Landroid/hardware/radio/network/OperatorInfo;->operatorNumeric:Ljava/lang/String;

    iget-object v11, v5, Lvendor/mediatek/hardware/mtkradioex/network/OperatorInfoWithAct;->base:Landroid/hardware/radio/network/OperatorInfo;

    iget v11, v11, Landroid/hardware/radio/network/OperatorInfo;->status:I

    .line 204
    invoke-static {v11}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->convertOpertatorInfoToString(I)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v7, v8, v9, v10, v11}, Lcom/android/internal/telephony/OperatorInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 201
    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_106

    .line 206
    :cond_ea
    iget-object v7, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "remove this one "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v9, v5, Lvendor/mediatek/hardware/mtkradioex/network/OperatorInfoWithAct;->base:Landroid/hardware/radio/network/OperatorInfo;

    iget-object v9, v9, Landroid/hardware/radio/network/OperatorInfo;->operatorNumeric:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 180
    .end local v5    # "info":Lvendor/mediatek/hardware/mtkradioex/network/OperatorInfoWithAct;
    .end local v6    # "nLac":I
    :goto_106
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_17

    .line 210
    :cond_10a
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v2, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v2, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 212
    :cond_114
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/RadioResponseInfo;Ljava/lang/Object;)V

    .line 214
    .end local v1    # "ret":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/internal/telephony/OperatorInfo;>;"
    :cond_119
    return-void
.end method


# virtual methods
.method public blacklist abortFemtocellListResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 67
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x4

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 68
    return-void
.end method

.method public blacklist acknowledgeRequest(I)V
    .registers 3
    .param p1, "serial"    # I

    .line 59
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processRequestAck(I)V

    .line 60
    return-void
.end method

.method public blacklist cancelAvailableNetworksResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 74
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x4

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 75
    return-void
.end method

.method public blacklist cfgA2offsetResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 81
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x4

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 82
    return-void
.end method

.method public blacklist cfgB1offsetResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 88
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x4

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 89
    return-void
.end method

.method public blacklist clearLteAvailableFileResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 92
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x4

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 93
    return-void
.end method

.method public blacklist deactivateNrScgCommunicationResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 99
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x4

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 100
    return-void
.end method

.method public blacklist enableCAPlusBandWidthFilterResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 2
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 106
    return-void
.end method

.method public blacklist enableSCGfailureResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 112
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x4

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 113
    return-void
.end method

.method public blacklist get4x4MimoEnabledResponse(Landroid/hardware/radio/RadioResponseInfo;I)V
    .registers 6
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "enabled_bitmask"    # I

    .line 117
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    filled-new-array {p2}, [I

    move-result-object v1

    const/4 v2, 0x4

    invoke-static {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseInts(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;[I)V

    .line 118
    return-void
.end method

.method public blacklist getAllBandModeResponse(Landroid/hardware/radio/RadioResponseInfo;Lvendor/mediatek/hardware/mtkradioex/network/BandModeInfo;)V
    .registers 6
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "data"    # Lvendor/mediatek/hardware/mtkradioex/network/BandModeInfo;

    .line 122
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getAllBandModeResponse, gsm =  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p2, Lvendor/mediatek/hardware/mtkradioex/network/BandModeInfo;->gsm:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", umts = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p2, Lvendor/mediatek/hardware/mtkradioex/network/BandModeInfo;->umts:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", lte="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p2, Lvendor/mediatek/hardware/mtkradioex/network/BandModeInfo;->lte:[I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", sa = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p2, Lvendor/mediatek/hardware/mtkradioex/network/BandModeInfo;->sa:[I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", nsa = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p2, Lvendor/mediatek/hardware/mtkradioex/network/BandModeInfo;->nsa:[I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 126
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x4

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(ILandroid/hardware/radio/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 127
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    if-eqz v0, :cond_67

    .line 128
    iget v1, p1, Landroid/hardware/radio/RadioResponseInfo;->error:I

    if-nez v1, :cond_61

    .line 129
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v1, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v1, p2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 131
    :cond_61
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1, v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/RadioResponseInfo;Ljava/lang/Object;)V

    goto :goto_6e

    .line 133
    :cond_67
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const-string v2, "getAllBandModeResponse, rr is null"

    invoke-virtual {v1, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 135
    :goto_6e
    return-void
.end method

.method public blacklist getApcInfoResponse(Landroid/hardware/radio/RadioResponseInfo;[I)V
    .registers 5
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "cellInfo"    # [I

    .line 139
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x4

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(ILandroid/hardware/radio/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 141
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    if-eqz v0, :cond_1c

    .line 142
    iget v1, p1, Landroid/hardware/radio/RadioResponseInfo;->error:I

    if-nez v1, :cond_17

    .line 143
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v1, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v1, p2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 145
    :cond_17
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1, v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/RadioResponseInfo;Ljava/lang/Object;)V

    .line 147
    :cond_1c
    return-void
.end method

.method public blacklist getAvailableNetworksWithActResponse(Landroid/hardware/radio/RadioResponseInfo;[Lvendor/mediatek/hardware/mtkradioex/network/OperatorInfoWithAct;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "networkInfos"    # [Lvendor/mediatek/hardware/mtkradioex/network/OperatorInfoWithAct;

    .line 223
    invoke-direct {p0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->responseOperatorInfosWithAct(Landroid/hardware/radio/RadioResponseInfo;[Lvendor/mediatek/hardware/mtkradioex/network/OperatorInfoWithAct;)V

    .line 224
    return-void
.end method

.method public blacklist getBandModeResponse(Landroid/hardware/radio/RadioResponseInfo;[I)V
    .registers 6
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "data"    # [I

    .line 238
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 239
    invoke-static {p2}, Lcom/android/internal/telephony/RILUtils;->primitiveArrayToArrayList([I)Ljava/util/ArrayList;

    move-result-object v1

    .line 238
    const/4 v2, 0x4

    invoke-static {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseIntArrayList(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;Ljava/util/ArrayList;)V

    .line 240
    return-void
.end method

.method public blacklist getBandPriorityListResponse(Landroid/hardware/radio/RadioResponseInfo;[I)V
    .registers 6
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "bandPriList"    # [I

    .line 243
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 244
    invoke-static {p2}, Lcom/android/internal/telephony/RILUtils;->primitiveArrayToArrayList([I)Ljava/util/ArrayList;

    move-result-object v1

    .line 243
    const/4 v2, 0x4

    invoke-static {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseIntArrayList(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;Ljava/util/ArrayList;)V

    .line 245
    return-void
.end method

.method public blacklist getCALinkCapabilityListResponse(Landroid/hardware/radio/RadioResponseInfo;[Ljava/lang/String;)V
    .registers 6
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "linkCapabilityList"    # [Ljava/lang/String;

    .line 248
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 249
    invoke-static {p2}, Lcom/android/internal/telephony/RILUtils;->primitiveArrayToArrayList([Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    .line 248
    const/4 v2, 0x4

    invoke-static {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseStringArrayList(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;Ljava/util/ArrayList;)V

    .line 250
    return-void
.end method

.method public blacklist getCALinkEnableStatusResponse(Landroid/hardware/radio/RadioResponseInfo;Z)V
    .registers 6
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "status"    # Z

    .line 253
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    filled-new-array {p2}, [I

    move-result-object v1

    const/4 v2, 0x4

    invoke-static {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseInts(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;[I)V

    .line 254
    return-void
.end method

.method public blacklist getCaBandModeResponse(Landroid/hardware/radio/RadioResponseInfo;[I)V
    .registers 6
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "data"    # [I

    .line 267
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 268
    invoke-static {p2}, Lcom/android/internal/telephony/RILUtils;->primitiveArrayToArrayList([I)Ljava/util/ArrayList;

    move-result-object v1

    .line 267
    const/4 v2, 0x4

    invoke-static {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseIntArrayList(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;Ljava/util/ArrayList;)V

    .line 269
    return-void
.end method

.method public blacklist getCampedFemtoCellInfoResponse(Landroid/hardware/radio/RadioResponseInfo;[Ljava/lang/String;)V
    .registers 6
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "data"    # [Ljava/lang/String;

    .line 272
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 273
    invoke-static {p2}, Lcom/android/internal/telephony/RILUtils;->primitiveArrayToArrayList([Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    .line 272
    const/4 v2, 0x4

    invoke-static {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseStringArrayList(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;Ljava/util/ArrayList;)V

    .line 274
    return-void
.end method

.method public blacklist getCurrentPOLListResponse(Landroid/hardware/radio/RadioResponseInfo;[Ljava/lang/String;)V
    .registers 15
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "polList"    # [Ljava/lang/String;

    .line 281
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x4

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(ILandroid/hardware/radio/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 282
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    const/4 v2, 0x0

    .line 283
    .local v2, "NetworkInfos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/internal/telephony/NetworkInfoWithAcT;>;"
    if-eqz v0, :cond_ba

    .line 284
    iget v3, p1, Landroid/hardware/radio/RadioResponseInfo;->error:I

    if-nez v3, :cond_b5

    .line 285
    array-length v3, p2

    rem-int/2addr v3, v1

    if-eqz v3, :cond_33

    .line 286
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "RIL_REQUEST_GET_POL_LIST: invalid response. Got "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    array-length v4, p2

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " strings, expected multible of 4"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    goto/16 :goto_b5

    .line 289
    :cond_33
    new-instance v3, Ljava/util/ArrayList;

    array-length v4, p2

    div-int/2addr v4, v1

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    move-object v1, v3

    .line 290
    .end local v2    # "NetworkInfos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/internal/telephony/NetworkInfoWithAcT;>;"
    .local v1, "NetworkInfos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/internal/telephony/NetworkInfoWithAcT;>;"
    const/4 v2, 0x0

    .line 291
    .local v2, "strOperName":Ljava/lang/String;
    const/4 v3, 0x0

    .line 292
    .local v3, "strOperNumeric":Ljava/lang/String;
    const/4 v4, 0x0

    .line 293
    .local v4, "nAct":I
    const/4 v5, 0x0

    .line 294
    .local v5, "nIndex":I
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_40
    array-length v7, p2

    if-ge v6, v7, :cond_aa

    .line 295
    const/4 v2, 0x0

    .line 296
    const/4 v3, 0x0

    .line 297
    const/4 v4, 0x0

    .line 298
    const/4 v5, 0x0

    .line 299
    aget-object v7, p2, v6

    if-eqz v7, :cond_51

    aget-object v7, p2, v6

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    .line 300
    :cond_51
    add-int/lit8 v7, v6, 0x1

    aget-object v7, p2, v7

    if-eqz v7, :cond_87

    .line 301
    add-int/lit8 v7, v6, 0x1

    aget-object v7, p2, v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    .line 302
    .local v7, "format":I
    packed-switch v7, :pswitch_data_bc

    goto :goto_87

    .line 308
    :pswitch_63
    add-int/lit8 v8, v6, 0x2

    aget-object v8, p2, v8

    if-eqz v8, :cond_87

    .line 309
    add-int/lit8 v8, v6, 0x2

    aget-object v3, p2, v8

    .line 310
    iget-object v8, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v9, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v9, v9, Lcom/mediatek/internal/telephony/MtkRIL;->mInstanceId:Ljava/lang/Integer;

    .line 311
    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    invoke-direct {p0, v9}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->getSubId(I)I

    move-result v9

    .line 310
    const/4 v10, 0x1

    const/4 v11, -0x1

    invoke-virtual {v8, v9, v3, v10, v11}, Lcom/mediatek/internal/telephony/MtkRIL;->lookupOperatorName(ILjava/lang/String;ZI)Ljava/lang/String;

    move-result-object v2

    goto :goto_87

    .line 305
    :pswitch_82
    add-int/lit8 v8, v6, 0x2

    aget-object v2, p2, v8

    .line 306
    nop

    .line 319
    .end local v7    # "format":I
    :cond_87
    :goto_87
    add-int/lit8 v7, v6, 0x3

    aget-object v7, p2, v7

    if-eqz v7, :cond_95

    add-int/lit8 v7, v6, 0x3

    aget-object v7, p2, v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 320
    :cond_95
    if-eqz v3, :cond_a7

    const-string v7, "?????"

    invoke-virtual {v3, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_a7

    .line 321
    new-instance v7, Lcom/mediatek/internal/telephony/NetworkInfoWithAcT;

    invoke-direct {v7, v2, v3, v4, v5}, Lcom/mediatek/internal/telephony/NetworkInfoWithAcT;-><init>(Ljava/lang/String;Ljava/lang/String;II)V

    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 294
    :cond_a7
    add-int/lit8 v6, v6, 0x4

    goto :goto_40

    .line 329
    .end local v6    # "i":I
    :cond_aa
    iget-object v6, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v6}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v6, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v6, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    move-object v2, v1

    .line 332
    .end local v1    # "NetworkInfos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/internal/telephony/NetworkInfoWithAcT;>;"
    .end local v3    # "strOperNumeric":Ljava/lang/String;
    .end local v4    # "nAct":I
    .end local v5    # "nIndex":I
    .local v2, "NetworkInfos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/internal/telephony/NetworkInfoWithAcT;>;"
    :cond_b5
    :goto_b5
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1, v0, p1, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/RadioResponseInfo;Ljava/lang/Object;)V

    .line 334
    :cond_ba
    return-void

    nop

    :pswitch_data_bc
    .packed-switch 0x0
        :pswitch_82
        :pswitch_82
        :pswitch_63
    .end packed-switch
.end method

.method public blacklist getDeactivateNrScgCommunicationResponse(Landroid/hardware/radio/RadioResponseInfo;II)V
    .registers 7
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "deactivate"    # I
    .param p3, "allowSCGAdd"    # I

    .line 344
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    filled-new-array {p2, p3}, [I

    move-result-object v1

    const/4 v2, 0x4

    invoke-static {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseInts(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;[I)V

    .line 345
    return-void
.end method

.method public blacklist getDisable2GResponse(Landroid/hardware/radio/RadioResponseInfo;I)V
    .registers 6
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "mode"    # I

    .line 348
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    filled-new-array {p2}, [I

    move-result-object v1

    const/4 v2, 0x4

    invoke-static {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseInts(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;[I)V

    .line 349
    return-void
.end method

.method public blacklist getFemtocellListResponse(Landroid/hardware/radio/RadioResponseInfo;[Ljava/lang/String;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "femtoList"    # [Ljava/lang/String;

    .line 453
    invoke-direct {p0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->responseFemtoCellInfos(Landroid/hardware/radio/RadioResponseInfo;[Ljava/lang/String;)V

    .line 454
    return-void
.end method

.method public blacklist getIWlanRegistrationStateResponse(Landroid/hardware/radio/RadioResponseInfo;I)V
    .registers 6
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "state"    # I

    .line 457
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    filled-new-array {p2}, [I

    move-result-object v1

    const/4 v2, 0x4

    invoke-static {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseInts(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;[I)V

    .line 458
    return-void
.end method

.method public blacklist getInterfaceHash()Ljava/lang/String;
    .registers 2

    .line 665
    const-string v0, "583aefd4764eb70d99325928242c9ced29a9c0ee"

    return-object v0
.end method

.method public blacklist getInterfaceVersion()I
    .registers 2

    .line 670
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist getLte1xRttCellListResponse(Landroid/hardware/radio/RadioResponseInfo;[Lvendor/mediatek/hardware/mtkradioex/network/Lte1xRttCellInfo;)V
    .registers 6
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "list"    # [Lvendor/mediatek/hardware/mtkradioex/network/Lte1xRttCellInfo;

    .line 461
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getLte1xRttCellListResponse, list.size= "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    array-length v2, p2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 463
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x4

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(ILandroid/hardware/radio/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 464
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    if-eqz v0, :cond_36

    .line 465
    iget v1, p1, Landroid/hardware/radio/RadioResponseInfo;->error:I

    if-nez v1, :cond_30

    .line 466
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v1, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v1, p2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 468
    :cond_30
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1, v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/RadioResponseInfo;Ljava/lang/Object;)V

    goto :goto_3d

    .line 470
    :cond_36
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const-string v2, "sendRsuRequestResponse, rr is null"

    invoke-virtual {v1, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 472
    :goto_3d
    return-void
.end method

.method public blacklist getLteBsrTimerResponse(Landroid/hardware/radio/RadioResponseInfo;I)V
    .registers 6
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "timer"    # I

    .line 475
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getLteBsrTimerResponse, timer = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 476
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    filled-new-array {p2}, [I

    move-result-object v1

    const/4 v2, 0x4

    invoke-static {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseInts(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;[I)V

    .line 477
    return-void
.end method

.method public blacklist getLteDataResponse(Landroid/hardware/radio/RadioResponseInfo;Lvendor/mediatek/hardware/mtkradioex/network/LteData;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "data"    # Lvendor/mediatek/hardware/mtkradioex/network/LteData;

    .line 497
    invoke-direct {p0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->responseLteData(Landroid/hardware/radio/RadioResponseInfo;Lvendor/mediatek/hardware/mtkradioex/network/LteData;)V

    .line 498
    return-void
.end method

.method public blacklist getLteRRCStateResponse(Landroid/hardware/radio/RadioResponseInfo;I)V
    .registers 6
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "state"    # I

    .line 501
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    filled-new-array {p2}, [I

    move-result-object v1

    const/4 v2, 0x4

    invoke-static {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseInts(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;[I)V

    .line 502
    return-void
.end method

.method public blacklist getLteReleaseVersionResponse(Landroid/hardware/radio/RadioResponseInfo;I)V
    .registers 6
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "mode"    # I

    .line 509
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    filled-new-array {p2}, [I

    move-result-object v1

    const/4 v2, 0x4

    invoke-static {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseInts(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;[I)V

    .line 510
    return-void
.end method

.method public blacklist getLteScanDurationResponse(Landroid/hardware/radio/RadioResponseInfo;I)V
    .registers 6
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "duration"    # I

    .line 513
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    filled-new-array {p2}, [I

    move-result-object v1

    const/4 v2, 0x4

    invoke-static {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseInts(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;[I)V

    .line 514
    return-void
.end method

.method public blacklist getPOLCapabilityResponse(Landroid/hardware/radio/RadioResponseInfo;[I)V
    .registers 6
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "polCapability"    # [I

    .line 521
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 522
    invoke-static {p2}, Lcom/android/internal/telephony/RILUtils;->primitiveArrayToArrayList([I)Ljava/util/ArrayList;

    move-result-object v1

    .line 521
    const/4 v2, 0x4

    invoke-static {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseIntArrayList(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;Ljava/util/ArrayList;)V

    .line 523
    return-void
.end method

.method public blacklist getPlmnNameFromSE13TableResponse(Landroid/hardware/radio/RadioResponseInfo;Ljava/lang/String;)V
    .registers 6
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "name"    # Ljava/lang/String;

    .line 526
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x4

    invoke-static {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseStrings(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;[Ljava/lang/String;)V

    .line 527
    return-void
.end method

.method public blacklist getQamEnabledResponse(Landroid/hardware/radio/RadioResponseInfo;ZZ)V
    .registers 7
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "ulOrDl"    # Z
    .param p3, "enabled"    # Z

    .line 530
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    filled-new-array {p2, p3}, [I

    move-result-object v1

    const/4 v2, 0x4

    invoke-static {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseInts(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;[I)V

    .line 531
    return-void
.end method

.method public blacklist getRoamingEnableResponse(Landroid/hardware/radio/RadioResponseInfo;[I)V
    .registers 6
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "data"    # [I

    .line 534
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 535
    invoke-static {p2}, Lcom/android/internal/telephony/RILUtils;->primitiveArrayToArrayList([I)Ljava/util/ArrayList;

    move-result-object v1

    .line 534
    const/4 v2, 0x4

    invoke-static {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseIntArrayList(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;Ljava/util/ArrayList;)V

    .line 536
    return-void
.end method

.method public blacklist getSignalStrengthWithWcdmaEcioResponse(Landroid/hardware/radio/RadioResponseInfo;Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "signalStrength"    # Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;

    .line 558
    invoke-direct {p0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->responseGetSignalStrengthWithWcdmaEcio(Landroid/hardware/radio/RadioResponseInfo;Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;)V

    .line 559
    return-void
.end method

.method public blacklist getSuggestedPlmnListResponse(Landroid/hardware/radio/RadioResponseInfo;[Ljava/lang/String;)V
    .registers 6
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "plmnList"    # [Ljava/lang/String;

    .line 562
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 563
    invoke-static {p2}, Lcom/android/internal/telephony/RILUtils;->primitiveArrayToArrayList([Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    .line 562
    const/4 v2, 0x4

    invoke-static {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseStringArrayList(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;Ljava/util/ArrayList;)V

    .line 564
    return-void
.end method

.method public blacklist getTOEInfoResponse(Landroid/hardware/radio/RadioResponseInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "longName"    # Ljava/lang/String;
    .param p3, "shortName"    # Ljava/lang/String;
    .param p4, "numeric"    # Ljava/lang/String;

    .line 567
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    filled-new-array {p2, p3, p4}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x4

    invoke-static {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseStrings(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;[Ljava/lang/String;)V

    .line 568
    return-void
.end method

.method public blacklist getTm9EnabledResponse(Landroid/hardware/radio/RadioResponseInfo;ZZ)V
    .registers 7
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "fddOrTdd"    # Z
    .param p3, "enabled"    # Z

    .line 571
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    filled-new-array {p2, p3}, [I

    move-result-object v1

    const/4 v2, 0x4

    invoke-static {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseInts(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;[I)V

    .line 572
    return-void
.end method

.method public blacklist queryFemtoCellSystemSelectionModeResponse(Landroid/hardware/radio/RadioResponseInfo;I)V
    .registers 6
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "mode"    # I

    .line 575
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    filled-new-array {p2}, [I

    move-result-object v1

    const/4 v2, 0x4

    invoke-static {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseInts(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;[I)V

    .line 576
    return-void
.end method

.method public blacklist selectFemtocellResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 578
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x4

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 579
    return-void
.end method

.method public blacklist set4x4MimoEnabledResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 582
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x4

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 583
    return-void
.end method

.method public blacklist setApcModeResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 586
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x4

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 587
    return-void
.end method

.method public blacklist setBandPriorityListResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 590
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x4

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 591
    return-void
.end method

.method public blacklist setBgsrchDeltaSleepTimerResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 593
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x4

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 594
    return-void
.end method

.method public blacklist setCALinkEnableStatusResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 597
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x4

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 598
    return-void
.end method

.method public blacklist setCarrierAggregationModeResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 103
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x4

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 104
    return-void
.end method

.method public blacklist setDisable2GResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 601
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x4

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 602
    return-void
.end method

.method public blacklist setFemtoCellSystemSelectionModeResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 605
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x4

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 606
    return-void
.end method

.method public blacklist setLteBandEnableStatusResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 609
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x4

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 610
    return-void
.end method

.method public blacklist setLteBsrTimerResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 613
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x4

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 614
    return-void
.end method

.method public blacklist setLteReleaseVersionResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 617
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x4

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 618
    return-void
.end method

.method public blacklist setLteScanDurationResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 621
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x4

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 622
    return-void
.end method

.method public blacklist setNROptionResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 625
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x4

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 626
    return-void
.end method

.method public blacklist setNetworkSelectionModeManualWithActResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 629
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x4

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 630
    return-void
.end method

.method public blacklist setNrBandModeResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 633
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x4

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 634
    return-void
.end method

.method public blacklist setPOLEntryResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 637
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x4

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 638
    return-void
.end method

.method public blacklist setQamEnabledResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 641
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x4

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 642
    return-void
.end method

.method public blacklist setRoamingEnableResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 660
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x4

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 661
    return-void
.end method

.method public blacklist setSearchRatResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 645
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x4

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 646
    return-void
.end method

.method public blacklist setSearchStoredFreqInfoResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 648
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x4

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 649
    return-void
.end method

.method public blacklist setServiceStateToModemResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 652
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x4

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 653
    return-void
.end method

.method public blacklist setTm9EnabledResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 656
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x4

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 657
    return-void
.end method
