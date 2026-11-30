.class public Lcom/mediatek/internal/telephony/MtkRadioExResponse;
.super Lcom/mediatek/internal/telephony/MtkRadioExResponseBase;
.source "MtkRadioExResponse.java"


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "MtkRadioRespEx"

.field private static final blacklist isUserLoad:Z


# instance fields
.field blacklist mMtkMessageBoost:Lcom/mediatek/internal/telephony/MtkMessageBoost;

.field blacklist mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 124
    const-string v0, "ro.build.type"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "user"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->isUserLoad:Z

    return-void
.end method

.method public constructor blacklist <init>(Lcom/android/internal/telephony/RIL;)V
    .registers 3
    .param p1, "ril"    # Lcom/android/internal/telephony/RIL;

    .line 130
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkRadioExResponseBase;-><init>(Lcom/android/internal/telephony/RIL;)V

    .line 131
    move-object v0, p1

    check-cast v0, Lcom/mediatek/internal/telephony/MtkRIL;

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 132
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0}, Lcom/mediatek/internal/telephony/MtkMessageBoost;->init(Lcom/mediatek/internal/telephony/MtkRIL;)Lcom/mediatek/internal/telephony/MtkMessageBoost;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkMessageBoost:Lcom/mediatek/internal/telephony/MtkMessageBoost;

    .line 133
    return-void
.end method

.method private static blacklist convertOpertatorInfoToString(I)Ljava/lang/String;
    .registers 2
    .param p0, "status"    # I

    .line 432
    if-nez p0, :cond_5

    .line 433
    const-string v0, "unknown"

    return-object v0

    .line 434
    :cond_5
    const/4 v0, 0x1

    if-ne p0, v0, :cond_b

    .line 435
    const-string v0, "available"

    return-object v0

    .line 436
    :cond_b
    const/4 v0, 0x2

    if-ne p0, v0, :cond_11

    .line 437
    const-string v0, "current"

    return-object v0

    .line 438
    :cond_11
    const/4 v0, 0x3

    if-ne p0, v0, :cond_17

    .line 439
    const-string v0, "forbidden"

    return-object v0

    .line 441
    :cond_17
    const-string v0, ""

    return-object v0
.end method

.method private blacklist getSubId(I)I
    .registers 5
    .param p1, "phoneId"    # I

    .line 423
    const/4 v0, -0x1

    .line 424
    .local v0, "subId":I
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->getSubId(I)[I

    move-result-object v1

    .line 425
    .local v1, "subIds":[I
    if-eqz v1, :cond_d

    array-length v2, v1

    if-lez v2, :cond_d

    .line 426
    const/4 v2, 0x0

    aget v0, v1, v2

    .line 428
    :cond_d
    return v0
.end method

.method private blacklist responseCallForwardInfoEx(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V
    .registers 14
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/radio/V1_0/RadioResponseInfo;",
            "Ljava/util/ArrayList<",
            "Lvendor/mediatek/hardware/mtkradioex/V3_0/CallForwardInfoEx;",
            ">;)V"
        }
    .end annotation

    .line 834
    .local p2, "callForwardInfoExs":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lvendor/mediatek/hardware/mtkradioex/V3_0/CallForwardInfoEx;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 835
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    if-eqz v0, :cond_d2

    .line 836
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [Lcom/mediatek/internal/telephony/MtkCallForwardInfo;

    .line 837
    .local v1, "ret":[Lcom/mediatek/internal/telephony/MtkCallForwardInfo;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_f
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_bf

    .line 838
    const/4 v3, 0x2

    new-array v4, v3, [J

    .line 839
    .local v4, "timeSlot":[J
    new-array v5, v3, [Ljava/lang/String;

    .line 841
    .local v5, "timeSlotStr":[Ljava/lang/String;
    new-instance v6, Lcom/mediatek/internal/telephony/MtkCallForwardInfo;

    invoke-direct {v6}, Lcom/mediatek/internal/telephony/MtkCallForwardInfo;-><init>()V

    aput-object v6, v1, v2

    .line 842
    aget-object v6, v1, v2

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lvendor/mediatek/hardware/mtkradioex/V3_0/CallForwardInfoEx;

    iget v7, v7, Lvendor/mediatek/hardware/mtkradioex/V3_0/CallForwardInfoEx;->status:I

    iput v7, v6, Lcom/mediatek/internal/telephony/MtkCallForwardInfo;->status:I

    .line 843
    aget-object v6, v1, v2

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lvendor/mediatek/hardware/mtkradioex/V3_0/CallForwardInfoEx;

    iget v7, v7, Lvendor/mediatek/hardware/mtkradioex/V3_0/CallForwardInfoEx;->reason:I

    iput v7, v6, Lcom/mediatek/internal/telephony/MtkCallForwardInfo;->reason:I

    .line 844
    aget-object v6, v1, v2

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lvendor/mediatek/hardware/mtkradioex/V3_0/CallForwardInfoEx;

    iget v7, v7, Lvendor/mediatek/hardware/mtkradioex/V3_0/CallForwardInfoEx;->serviceClass:I

    iput v7, v6, Lcom/mediatek/internal/telephony/MtkCallForwardInfo;->serviceClass:I

    .line 845
    aget-object v6, v1, v2

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lvendor/mediatek/hardware/mtkradioex/V3_0/CallForwardInfoEx;

    iget v7, v7, Lvendor/mediatek/hardware/mtkradioex/V3_0/CallForwardInfoEx;->toa:I

    iput v7, v6, Lcom/mediatek/internal/telephony/MtkCallForwardInfo;->toa:I

    .line 846
    aget-object v6, v1, v2

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lvendor/mediatek/hardware/mtkradioex/V3_0/CallForwardInfoEx;

    iget-object v7, v7, Lvendor/mediatek/hardware/mtkradioex/V3_0/CallForwardInfoEx;->number:Ljava/lang/String;

    iput-object v7, v6, Lcom/mediatek/internal/telephony/MtkCallForwardInfo;->number:Ljava/lang/String;

    .line 847
    aget-object v6, v1, v2

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lvendor/mediatek/hardware/mtkradioex/V3_0/CallForwardInfoEx;

    iget v7, v7, Lvendor/mediatek/hardware/mtkradioex/V3_0/CallForwardInfoEx;->timeSeconds:I

    iput v7, v6, Lcom/mediatek/internal/telephony/MtkCallForwardInfo;->timeSeconds:I

    .line 848
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lvendor/mediatek/hardware/mtkradioex/V3_0/CallForwardInfoEx;

    iget-object v6, v6, Lvendor/mediatek/hardware/mtkradioex/V3_0/CallForwardInfoEx;->timeSlotBegin:Ljava/lang/String;

    const/4 v7, 0x0

    aput-object v6, v5, v7

    .line 849
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lvendor/mediatek/hardware/mtkradioex/V3_0/CallForwardInfoEx;

    iget-object v6, v6, Lvendor/mediatek/hardware/mtkradioex/V3_0/CallForwardInfoEx;->timeSlotEnd:Ljava/lang/String;

    const/4 v8, 0x1

    aput-object v6, v5, v8

    .line 851
    aget-object v6, v5, v7

    if-eqz v6, :cond_b6

    aget-object v6, v5, v8

    if-nez v6, :cond_88

    goto :goto_b6

    .line 855
    :cond_88
    const/4 v6, 0x0

    .local v6, "j":I
    :goto_89
    if-ge v6, v3, :cond_b1

    .line 856
    new-instance v7, Ljava/text/SimpleDateFormat;

    const-string v8, "HH:mm"

    invoke-direct {v7, v8}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 857
    .local v7, "dateFormat":Ljava/text/SimpleDateFormat;
    const-string v8, "GMT+8"

    invoke-static {v8}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 859
    :try_start_9b
    aget-object v8, v5, v6

    invoke-virtual {v7, v8}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v8

    .line 860
    .local v8, "date":Ljava/util/Date;
    invoke-virtual {v8}, Ljava/util/Date;->getTime()J

    move-result-wide v9

    aput-wide v9, v4, v6
    :try_end_a7
    .catch Ljava/text/ParseException; {:try_start_9b .. :try_end_a7} :catch_ab

    .line 865
    .end local v8    # "date":Ljava/util/Date;
    nop

    .line 855
    .end local v7    # "dateFormat":Ljava/text/SimpleDateFormat;
    add-int/lit8 v6, v6, 0x1

    goto :goto_89

    .line 861
    .restart local v7    # "dateFormat":Ljava/text/SimpleDateFormat;
    :catch_ab
    move-exception v3

    .line 862
    .local v3, "e":Ljava/text/ParseException;
    invoke-virtual {v3}, Ljava/text/ParseException;->printStackTrace()V

    .line 863
    const/4 v4, 0x0

    .line 864
    nop

    .line 867
    .end local v3    # "e":Ljava/text/ParseException;
    .end local v6    # "j":I
    .end local v7    # "dateFormat":Ljava/text/SimpleDateFormat;
    :cond_b1
    aget-object v3, v1, v2

    iput-object v4, v3, Lcom/mediatek/internal/telephony/MtkCallForwardInfo;->timeSlot:[J

    goto :goto_bb

    .line 852
    :cond_b6
    :goto_b6
    aget-object v3, v1, v2

    const/4 v6, 0x0

    iput-object v6, v3, Lcom/mediatek/internal/telephony/MtkCallForwardInfo;->timeSlot:[J

    .line 837
    :goto_bb
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_f

    .line 870
    .end local v2    # "i":I
    .end local v4    # "timeSlot":[J
    .end local v5    # "timeSlotStr":[Ljava/lang/String;
    :cond_bf
    iget v2, p1, Landroid/hardware/radio/V1_0/RadioResponseInfo;->error:I

    if-nez v2, :cond_cd

    .line 871
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v2, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v2, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 873
    :cond_cd
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/lang/Object;)V

    .line 875
    .end local v1    # "ret":[Lcom/mediatek/internal/telephony/MtkCallForwardInfo;
    :cond_d2
    return-void
.end method

.method private blacklist responseFemtoCellInfos(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V
    .registers 32
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/radio/V1_0/RadioResponseInfo;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1026
    .local p2, "info":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    iget-object v0, v1, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRadioResponse;->mRil:Lcom/android/internal/telephony/RIL;

    invoke-virtual {v0, v2}, Lcom/android/internal/telephony/RIL;->processResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v3

    .line 1027
    .local v3, "rr":Lcom/android/internal/telephony/RILRequest;
    const/4 v0, 0x0

    .line 1028
    .local v0, "femtoInfos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/internal/telephony/FemtoCellInfo;>;"
    const/4 v4, 0x7

    .line 1030
    .local v4, "size_femto":I
    const/4 v5, 0x0

    .line 1031
    .local v5, "fPlmn":Ljava/lang/String;
    const/4 v6, 0x0

    .line 1032
    .local v6, "fAct":Ljava/lang/String;
    const/4 v7, 0x0

    .line 1033
    .local v7, "fCsgId":Ljava/lang/String;
    iget-object v8, v1, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v8, v8, Lcom/mediatek/internal/telephony/MtkRIL;->mInstanceId:Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-static {v8}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v8

    .line 1034
    .local v8, "phone":Lcom/android/internal/telephony/Phone;
    if-eqz v8, :cond_3e

    .line 1035
    invoke-virtual {v8}, Lcom/android/internal/telephony/Phone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object v9

    .line 1036
    .local v9, "sst":Lcom/android/internal/telephony/ServiceStateTracker;
    iget-object v10, v9, Lcom/android/internal/telephony/ServiceStateTracker;->mSS:Landroid/telephony/ServiceState;

    .line 1037
    .local v10, "ss":Landroid/telephony/ServiceState;
    move-object v11, v9

    check-cast v11, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    invoke-virtual {v11}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->getFemtoPlmn()Ljava/lang/String;

    move-result-object v5

    .line 1038
    move-object v11, v9

    check-cast v11, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    invoke-virtual {v11}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->getFemtoAct()Ljava/lang/String;

    move-result-object v6

    .line 1039
    move-object v11, v9

    check-cast v11, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    invoke-virtual {v11}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->getFemtoCsgId()Ljava/lang/String;

    move-result-object v7

    .line 1042
    .end local v9    # "sst":Lcom/android/internal/telephony/ServiceStateTracker;
    .end local v10    # "ss":Landroid/telephony/ServiceState;
    :cond_3e
    if-eqz v3, :cond_29f

    iget v9, v2, Landroid/hardware/radio/V1_0/RadioResponseInfo;->error:I

    if-nez v9, :cond_29f

    .line 1043
    const/4 v9, 0x0

    .line 1045
    .local v9, "strings":[Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Ljava/util/ArrayList;->size()I

    move-result v10

    new-array v9, v10, [Ljava/lang/String;

    .line 1046
    const/4 v10, 0x0

    .local v10, "i":I
    :goto_4c
    invoke-virtual/range {p2 .. p2}, Ljava/util/ArrayList;->size()I

    move-result v11

    if-ge v10, v11, :cond_5f

    .line 1047
    move-object/from16 v11, p2

    invoke-virtual {v11, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    aput-object v12, v9, v10

    .line 1046
    add-int/lit8 v10, v10, 0x1

    goto :goto_4c

    :cond_5f
    move-object/from16 v11, p2

    .line 1050
    .end local v10    # "i":I
    array-length v10, v9

    rem-int/2addr v10, v4

    if-nez v10, :cond_277

    .line 1055
    new-instance v10, Ljava/util/ArrayList;

    array-length v12, v9

    div-int/2addr v12, v4

    invoke-direct {v10, v12}, Ljava/util/ArrayList;-><init>(I)V

    .line 1058
    .end local v0    # "femtoInfos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/internal/telephony/FemtoCellInfo;>;"
    .local v10, "femtoInfos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/internal/telephony/FemtoCellInfo;>;"
    const/4 v0, 0x0

    move v12, v0

    .local v12, "i":I
    :goto_6e
    array-length v0, v9

    if-ge v12, v0, :cond_265

    .line 1062
    const/4 v13, 0x0

    .line 1063
    .local v13, "sig":I
    const/4 v14, 0x0

    .line 1066
    .local v14, "con":Z
    add-int/lit8 v0, v12, 0x1

    aget-object v0, v9, v0

    const/4 v15, 0x1

    if-eqz v0, :cond_b1

    add-int/lit8 v0, v12, 0x1

    aget-object v0, v9, v0

    move-object/from16 v16, v8

    .end local v8    # "phone":Lcom/android/internal/telephony/Phone;
    .local v16, "phone":Lcom/android/internal/telephony/Phone;
    const-string v8, "uCs2"

    invoke-virtual {v0, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-ne v0, v15, :cond_b3

    .line 1068
    iget-object v0, v1, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const-string v8, "responseFemtoCellInfos handling UCS2 format name"

    invoke-virtual {v0, v8}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 1071
    add-int/lit8 v0, v12, 0x0

    :try_start_91
    new-instance v8, Ljava/lang/String;

    add-int/lit8 v17, v12, 0x1

    aget-object v15, v9, v17

    .line 1072
    const/4 v11, 0x4

    invoke-virtual {v15, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lcom/android/internal/telephony/uicc/IccUtils;->hexStringToBytes(Ljava/lang/String;)[B

    move-result-object v11

    const-string v15, "UTF-16"

    invoke-direct {v8, v11, v15}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    aput-object v8, v9, v0
    :try_end_a7
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_91 .. :try_end_a7} :catch_a8

    .line 1075
    goto :goto_b3

    .line 1073
    :catch_a8
    move-exception v0

    .line 1074
    .local v0, "ex":Ljava/io/UnsupportedEncodingException;
    iget-object v8, v1, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const-string v11, "responseFemtoCellInfos UnsupportedEncodingException"

    invoke-virtual {v8, v11}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    goto :goto_b3

    .line 1066
    .end local v0    # "ex":Ljava/io/UnsupportedEncodingException;
    .end local v16    # "phone":Lcom/android/internal/telephony/Phone;
    .restart local v8    # "phone":Lcom/android/internal/telephony/Phone;
    :cond_b1
    move-object/from16 v16, v8

    .line 1078
    .end local v8    # "phone":Lcom/android/internal/telephony/Phone;
    .restart local v16    # "phone":Lcom/android/internal/telephony/Phone;
    :cond_b3
    :goto_b3
    add-int/lit8 v0, v12, 0x1

    aget-object v0, v9, v0

    if-eqz v0, :cond_116

    add-int/lit8 v0, v12, 0x1

    aget-object v0, v9, v0

    .line 1079
    const-string v8, ""

    invoke-virtual {v0, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d9

    add-int/lit8 v0, v12, 0x1

    aget-object v0, v9, v0

    add-int/lit8 v8, v12, 0x0

    aget-object v8, v9, v8

    invoke-virtual {v0, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d4

    goto :goto_d9

    :cond_d4
    move/from16 v17, v13

    move/from16 v19, v14

    goto :goto_11a

    .line 1080
    :cond_d9
    :goto_d9
    iget-object v0, v1, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "lookup RIL responseFemtoCellInfos() for plmn id= "

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    add-int/lit8 v11, v12, 0x0

    aget-object v11, v9, v11

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 1082
    add-int/lit8 v0, v12, 0x1

    iget-object v8, v1, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v11, v1, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v11, v11, Lcom/mediatek/internal/telephony/MtkRIL;->mInstanceId:Ljava/lang/Integer;

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    invoke-direct {v1, v11}, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->getSubId(I)I

    move-result v11

    add-int/lit8 v15, v12, 0x0

    aget-object v15, v9, v15

    move/from16 v17, v13

    .end local v13    # "sig":I
    .local v17, "sig":I
    const/4 v13, -0x1

    move/from16 v19, v14

    const/4 v14, 0x1

    .end local v14    # "con":Z
    .local v19, "con":Z
    invoke-virtual {v8, v11, v15, v14, v13}, Lcom/mediatek/internal/telephony/MtkRIL;->lookupOperatorName(ILjava/lang/String;ZI)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v9, v0

    goto :goto_11a

    .line 1078
    .end local v17    # "sig":I
    .end local v19    # "con":Z
    .restart local v13    # "sig":I
    .restart local v14    # "con":Z
    :cond_116
    move/from16 v17, v13

    move/from16 v19, v14

    .line 1086
    .end local v13    # "sig":I
    .end local v14    # "con":Z
    .restart local v17    # "sig":I
    .restart local v19    # "con":Z
    :goto_11a
    add-int/lit8 v0, v12, 0x6

    aget-object v0, v9, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 1088
    .end local v17    # "sig":I
    .local v0, "sig":I
    add-int/lit8 v8, v12, 0x2

    aget-object v8, v9, v8

    if-eqz v8, :cond_13d

    add-int/lit8 v8, v12, 0x2

    aget-object v8, v9, v8

    const-string v11, "7"

    invoke-virtual {v8, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_13d

    .line 1089
    const-string v8, "4G"

    .line 1090
    .local v8, "actStr":Ljava/lang/String;
    const/16 v11, 0xe

    .local v11, "rat":I
    goto :goto_156

    .line 1091
    .end local v8    # "actStr":Ljava/lang/String;
    .end local v11    # "rat":I
    :cond_13d
    add-int/lit8 v8, v12, 0x2

    aget-object v8, v9, v8

    if-eqz v8, :cond_153

    add-int/lit8 v8, v12, 0x2

    aget-object v8, v9, v8

    const-string v11, "2"

    invoke-virtual {v8, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_153

    .line 1092
    const-string v8, "3G"

    .line 1093
    .restart local v8    # "actStr":Ljava/lang/String;
    const/4 v11, 0x3

    .restart local v11    # "rat":I
    goto :goto_156

    .line 1095
    .end local v8    # "actStr":Ljava/lang/String;
    .end local v11    # "rat":I
    :cond_153
    const-string v8, "2G"

    .line 1096
    .restart local v8    # "actStr":Ljava/lang/String;
    const/4 v11, 0x1

    .line 1098
    .restart local v11    # "rat":I
    :goto_156
    add-int/lit8 v13, v12, 0x1

    add-int/lit8 v14, v12, 0x1

    aget-object v14, v9, v14

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " "

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v9, v13

    .line 1100
    new-instance v2, Ljava/lang/String;

    add-int/lit8 v13, v12, 0x5

    aget-object v13, v9, v13

    invoke-static {v13}, Lcom/android/internal/telephony/uicc/IccUtils;->hexStringToBytes(Ljava/lang/String;)[B

    move-result-object v13

    invoke-direct {v2, v13}, Ljava/lang/String;-><init>([B)V

    .line 1102
    .local v2, "hnbName":Ljava/lang/String;
    add-int/lit8 v13, v12, 0x0

    aget-object v13, v9, v13

    if-eqz v13, :cond_1b4

    add-int/lit8 v13, v12, 0x0

    aget-object v13, v9, v13

    invoke-virtual {v13, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_1b4

    add-int/lit8 v13, v12, 0x2

    aget-object v13, v9, v13

    if-eqz v13, :cond_1b4

    add-int/lit8 v13, v12, 0x2

    aget-object v13, v9, v13

    .line 1103
    invoke-virtual {v13, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_1b4

    add-int/lit8 v13, v12, 0x3

    aget-object v13, v9, v13

    if-eqz v13, :cond_1b4

    add-int/lit8 v13, v12, 0x3

    aget-object v13, v9, v13

    .line 1104
    invoke-virtual {v13, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_1b4

    .line 1105
    const/4 v14, 0x1

    .end local v19    # "con":Z
    .restart local v14    # "con":Z
    goto :goto_1b6

    .line 1107
    .end local v14    # "con":Z
    .restart local v19    # "con":Z
    :cond_1b4
    move/from16 v14, v19

    .end local v19    # "con":Z
    .restart local v14    # "con":Z
    :goto_1b6
    iget-object v13, v1, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v17, v5

    .end local v5    # "fPlmn":Ljava/lang/String;
    .local v17, "fPlmn":Ljava/lang/String;
    const-string v5, "FemtoCellInfo("

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    add-int/lit8 v15, v12, 0x3

    aget-object v15, v9, v15

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v15, ","

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    add-int/lit8 v18, v12, 0x4

    move-object/from16 v19, v6

    .end local v6    # "fAct":Ljava/lang/String;
    .local v19, "fAct":Ljava/lang/String;
    aget-object v6, v9, v18

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    add-int/lit8 v6, v12, 0x5

    aget-object v6, v9, v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    add-int/lit8 v6, v12, 0x0

    aget-object v6, v9, v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    add-int/lit8 v6, v12, 0x1

    aget-object v6, v9, v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ") hnbName="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ",sig="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ",con="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v13, v5}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 1111
    new-instance v5, Lcom/mediatek/internal/telephony/FemtoCellInfo;

    add-int/lit8 v6, v12, 0x3

    aget-object v6, v9, v6

    .line 1113
    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v21

    add-int/lit8 v6, v12, 0x4

    aget-object v6, v9, v6

    .line 1114
    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v22

    add-int/lit8 v6, v12, 0x0

    aget-object v24, v9, v6

    add-int/lit8 v6, v12, 0x1

    aget-object v25, v9, v6

    move-object/from16 v20, v5

    move-object/from16 v23, v2

    move/from16 v26, v11

    move/from16 v27, v14

    move/from16 v28, v0

    invoke-direct/range {v20 .. v28}, Lcom/mediatek/internal/telephony/FemtoCellInfo;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IZI)V

    .line 1111
    invoke-virtual {v10, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1058
    .end local v0    # "sig":I
    .end local v2    # "hnbName":Ljava/lang/String;
    .end local v8    # "actStr":Ljava/lang/String;
    .end local v11    # "rat":I
    .end local v14    # "con":Z
    add-int/2addr v12, v4

    move-object/from16 v2, p1

    move-object/from16 v11, p2

    move-object/from16 v8, v16

    move-object/from16 v5, v17

    move-object/from16 v6, v19

    goto/16 :goto_6e

    .end local v16    # "phone":Lcom/android/internal/telephony/Phone;
    .end local v17    # "fPlmn":Ljava/lang/String;
    .end local v19    # "fAct":Ljava/lang/String;
    .restart local v5    # "fPlmn":Ljava/lang/String;
    .restart local v6    # "fAct":Ljava/lang/String;
    .local v8, "phone":Lcom/android/internal/telephony/Phone;
    :cond_265
    move-object/from16 v17, v5

    move-object/from16 v19, v6

    move-object/from16 v16, v8

    .line 1122
    .end local v5    # "fPlmn":Ljava/lang/String;
    .end local v6    # "fAct":Ljava/lang/String;
    .end local v8    # "phone":Lcom/android/internal/telephony/Phone;
    .end local v12    # "i":I
    .restart local v16    # "phone":Lcom/android/internal/telephony/Phone;
    .restart local v17    # "fPlmn":Ljava/lang/String;
    .restart local v19    # "fAct":Ljava/lang/String;
    iget-object v0, v1, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v0, v3, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v0, v10}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    move-object v0, v10

    goto :goto_2a5

    .line 1051
    .end local v10    # "femtoInfos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/internal/telephony/FemtoCellInfo;>;"
    .end local v16    # "phone":Lcom/android/internal/telephony/Phone;
    .end local v17    # "fPlmn":Ljava/lang/String;
    .end local v19    # "fAct":Ljava/lang/String;
    .local v0, "femtoInfos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/internal/telephony/FemtoCellInfo;>;"
    .restart local v5    # "fPlmn":Ljava/lang/String;
    .restart local v6    # "fAct":Ljava/lang/String;
    .restart local v8    # "phone":Lcom/android/internal/telephony/Phone;
    :cond_277
    move-object/from16 v17, v5

    move-object/from16 v19, v6

    .end local v5    # "fPlmn":Ljava/lang/String;
    .end local v6    # "fAct":Ljava/lang/String;
    .restart local v17    # "fPlmn":Ljava/lang/String;
    .restart local v19    # "fAct":Ljava/lang/String;
    new-instance v2, Ljava/lang/RuntimeException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "responseFemtoCellInfos: invalid response. Got "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    array-length v6, v9

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " strings, expected multible of "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v2, v5}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1042
    .end local v9    # "strings":[Ljava/lang/String;
    .end local v17    # "fPlmn":Ljava/lang/String;
    .end local v19    # "fAct":Ljava/lang/String;
    .restart local v5    # "fPlmn":Ljava/lang/String;
    .restart local v6    # "fAct":Ljava/lang/String;
    :cond_29f
    move-object/from16 v17, v5

    move-object/from16 v19, v6

    move-object/from16 v16, v8

    .line 1124
    .end local v5    # "fPlmn":Ljava/lang/String;
    .end local v6    # "fAct":Ljava/lang/String;
    .end local v8    # "phone":Lcom/android/internal/telephony/Phone;
    .restart local v16    # "phone":Lcom/android/internal/telephony/Phone;
    .restart local v17    # "fPlmn":Ljava/lang/String;
    .restart local v19    # "fAct":Ljava/lang/String;
    :goto_2a5
    if-eqz v3, :cond_2af

    iget-object v2, v1, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    move-object/from16 v5, p1

    invoke-virtual {v2, v3, v5, v0}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/lang/Object;)V

    goto :goto_2b1

    :cond_2af
    move-object/from16 v5, p1

    .line 1125
    :goto_2b1
    return-void
.end method

.method private blacklist responseGetPhbMemStorage(Landroid/hardware/radio/V1_0/RadioResponseInfo;Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbMemStorageResponse;)V
    .registers 6
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .param p2, "phbMemStorage"    # Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbMemStorageResponse;

    .line 807
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 809
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    if-eqz v0, :cond_2f

    .line 810
    new-instance v1, Lcom/mediatek/internal/telephony/phb/PBMemStorage;

    invoke-direct {v1}, Lcom/mediatek/internal/telephony/phb/PBMemStorage;-><init>()V

    .line 811
    .local v1, "ret":Lcom/mediatek/internal/telephony/phb/PBMemStorage;
    iget v2, p1, Landroid/hardware/radio/V1_0/RadioResponseInfo;->error:I

    if-nez v2, :cond_2a

    .line 812
    iget-object v2, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbMemStorageResponse;->storage:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/mediatek/internal/telephony/phb/PBMemStorage;->setStorage(Ljava/lang/String;)V

    .line 813
    iget v2, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbMemStorageResponse;->used:I

    invoke-virtual {v1, v2}, Lcom/mediatek/internal/telephony/phb/PBMemStorage;->setUsed(I)V

    .line 814
    iget v2, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbMemStorageResponse;->total:I

    invoke-virtual {v1, v2}, Lcom/mediatek/internal/telephony/phb/PBMemStorage;->setTotal(I)V

    .line 815
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v2, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v2, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 817
    :cond_2a
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/lang/Object;)V

    .line 819
    .end local v1    # "ret":Lcom/mediatek/internal/telephony/phb/PBMemStorage;
    :cond_2f
    return-void
.end method

.method private blacklist responseGetSignalStrengthWithWcdmaEcio(Landroid/hardware/radio/V1_0/RadioResponseInfo;Lvendor/mediatek/hardware/mtkradioex/V3_0/SignalStrengthWithWcdmaEcio;)V
    .registers 5
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .param p2, "signalStrength"    # Lvendor/mediatek/hardware/mtkradioex/V3_0/SignalStrengthWithWcdmaEcio;

    .line 493
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRadioResponse;->mRil:Lcom/android/internal/telephony/RIL;

    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/RIL;->processResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 495
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    if-eqz v0, :cond_21

    .line 498
    iget v1, p1, Landroid/hardware/radio/V1_0/RadioResponseInfo;->error:I

    if-nez v1, :cond_1c

    .line 499
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v1, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v1, p2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 501
    :cond_1c
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1, v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/lang/Object;)V

    .line 503
    :cond_21
    return-void
.end method

.method private blacklist responseLteData(Landroid/hardware/radio/V1_0/RadioResponseInfo;Lvendor/mediatek/hardware/mtkradioex/V3_0/LteData;)V
    .registers 9
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .param p2, "data"    # Lvendor/mediatek/hardware/mtkradioex/V3_0/LteData;

    .line 1546
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 1548
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    if-eqz v0, :cond_37

    .line 1549
    const/4 v1, 0x0

    .line 1550
    .local v1, "ret":Ljava/lang/Object;
    iget v2, p1, Landroid/hardware/radio/V1_0/RadioResponseInfo;->error:I

    if-nez v2, :cond_32

    .line 1552
    iget v2, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/LteData;->state:I

    .line 1553
    .local v2, "regState":I
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "responseLteData: from HIDL: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 1555
    move-object v1, p2

    .line 1556
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v3}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v3, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v3, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 1558
    .end local v2    # "regState":I
    :cond_32
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/lang/Object;)V

    .line 1560
    .end local v1    # "ret":Ljava/lang/Object;
    :cond_37
    return-void
.end method

.method private blacklist responseOperatorInfosWithAct(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V
    .registers 12
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/radio/V1_0/RadioResponseInfo;",
            "Ljava/util/ArrayList<",
            "Lvendor/mediatek/hardware/mtkradioex/V3_0/OperatorInfoWithAct;",
            ">;)V"
        }
    .end annotation

    .line 448
    .local p2, "networkInfos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lvendor/mediatek/hardware/mtkradioex/V3_0/OperatorInfoWithAct;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRadioResponse;->mRil:Lcom/android/internal/telephony/RIL;

    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/RIL;->processResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 450
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    if-eqz v0, :cond_1a9

    .line 451
    const/4 v1, 0x0

    .line 452
    .local v1, "ret":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/internal/telephony/OperatorInfo;>;"
    iget v2, p1, Landroid/hardware/radio/V1_0/RadioResponseInfo;->error:I

    if-nez v2, :cond_19e

    .line 453
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    move-object v1, v2

    .line 454
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1a
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_194

    .line 455
    const/4 v3, -0x1

    .line 456
    .local v3, "nLac":I
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lvendor/mediatek/hardware/mtkradioex/V3_0/OperatorInfoWithAct;

    iget-object v4, v4, Lvendor/mediatek/hardware/mtkradioex/V3_0/OperatorInfoWithAct;->lac:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_3d

    .line 457
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lvendor/mediatek/hardware/mtkradioex/V3_0/OperatorInfoWithAct;

    iget-object v4, v4, Lvendor/mediatek/hardware/mtkradioex/V3_0/OperatorInfoWithAct;->lac:Ljava/lang/String;

    const/16 v5, 0x10

    invoke-static {v4, v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v3

    .line 459
    :cond_3d
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lvendor/mediatek/hardware/mtkradioex/V3_0/OperatorInfoWithAct;

    iget-object v4, v4, Lvendor/mediatek/hardware/mtkradioex/V3_0/OperatorInfoWithAct;->base:Landroid/hardware/radio/V1_0/OperatorInfo;

    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v6, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v6, v6, Lcom/mediatek/internal/telephony/MtkRIL;->mInstanceId:Ljava/lang/Integer;

    .line 460
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-direct {p0, v6}, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->getSubId(I)I

    move-result v6

    .line 461
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lvendor/mediatek/hardware/mtkradioex/V3_0/OperatorInfoWithAct;

    iget-object v7, v7, Lvendor/mediatek/hardware/mtkradioex/V3_0/OperatorInfoWithAct;->base:Landroid/hardware/radio/V1_0/OperatorInfo;

    iget-object v7, v7, Landroid/hardware/radio/V1_0/OperatorInfo;->operatorNumeric:Ljava/lang/String;

    .line 459
    const/4 v8, 0x1

    invoke-virtual {v5, v6, v7, v8, v3}, Lcom/mediatek/internal/telephony/MtkRIL;->lookupOperatorNameForPlmnList(ILjava/lang/String;ZI)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Landroid/hardware/radio/V1_0/OperatorInfo;->alphaLong:Ljava/lang/String;

    .line 462
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lvendor/mediatek/hardware/mtkradioex/V3_0/OperatorInfoWithAct;

    iget-object v4, v4, Lvendor/mediatek/hardware/mtkradioex/V3_0/OperatorInfoWithAct;->base:Landroid/hardware/radio/V1_0/OperatorInfo;

    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v6, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v6, v6, Lcom/mediatek/internal/telephony/MtkRIL;->mInstanceId:Ljava/lang/Integer;

    .line 463
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-direct {p0, v6}, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->getSubId(I)I

    move-result v6

    .line 464
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lvendor/mediatek/hardware/mtkradioex/V3_0/OperatorInfoWithAct;

    iget-object v7, v7, Lvendor/mediatek/hardware/mtkradioex/V3_0/OperatorInfoWithAct;->base:Landroid/hardware/radio/V1_0/OperatorInfo;

    iget-object v7, v7, Landroid/hardware/radio/V1_0/OperatorInfo;->operatorNumeric:Ljava/lang/String;

    .line 462
    const/4 v8, 0x0

    invoke-virtual {v5, v6, v7, v8, v3}, Lcom/mediatek/internal/telephony/MtkRIL;->lookupOperatorNameForPlmnList(ILjava/lang/String;ZI)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Landroid/hardware/radio/V1_0/OperatorInfo;->alphaShort:Ljava/lang/String;

    .line 465
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lvendor/mediatek/hardware/mtkradioex/V3_0/OperatorInfoWithAct;

    iget-object v4, v4, Lvendor/mediatek/hardware/mtkradioex/V3_0/OperatorInfoWithAct;->base:Landroid/hardware/radio/V1_0/OperatorInfo;

    iget-object v4, v4, Landroid/hardware/radio/V1_0/OperatorInfo;->alphaLong:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lvendor/mediatek/hardware/mtkradioex/V3_0/OperatorInfoWithAct;

    iget-object v5, v5, Lvendor/mediatek/hardware/mtkradioex/V3_0/OperatorInfoWithAct;->act:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    const-string v5, " "

    if-nez v4, :cond_da

    .line 466
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lvendor/mediatek/hardware/mtkradioex/V3_0/OperatorInfoWithAct;

    iget-object v4, v4, Lvendor/mediatek/hardware/mtkradioex/V3_0/OperatorInfoWithAct;->base:Landroid/hardware/radio/V1_0/OperatorInfo;

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lvendor/mediatek/hardware/mtkradioex/V3_0/OperatorInfoWithAct;

    iget-object v6, v6, Lvendor/mediatek/hardware/mtkradioex/V3_0/OperatorInfoWithAct;->base:Landroid/hardware/radio/V1_0/OperatorInfo;

    iget-object v6, v6, Landroid/hardware/radio/V1_0/OperatorInfo;->alphaLong:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 467
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lvendor/mediatek/hardware/mtkradioex/V3_0/OperatorInfoWithAct;

    iget-object v8, v8, Lvendor/mediatek/hardware/mtkradioex/V3_0/OperatorInfoWithAct;->act:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v4, Landroid/hardware/radio/V1_0/OperatorInfo;->alphaLong:Ljava/lang/String;

    .line 469
    :cond_da
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lvendor/mediatek/hardware/mtkradioex/V3_0/OperatorInfoWithAct;

    iget-object v4, v4, Lvendor/mediatek/hardware/mtkradioex/V3_0/OperatorInfoWithAct;->base:Landroid/hardware/radio/V1_0/OperatorInfo;

    iget-object v4, v4, Landroid/hardware/radio/V1_0/OperatorInfo;->alphaShort:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lvendor/mediatek/hardware/mtkradioex/V3_0/OperatorInfoWithAct;

    iget-object v6, v6, Lvendor/mediatek/hardware/mtkradioex/V3_0/OperatorInfoWithAct;->act:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_127

    .line 470
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lvendor/mediatek/hardware/mtkradioex/V3_0/OperatorInfoWithAct;

    iget-object v4, v4, Lvendor/mediatek/hardware/mtkradioex/V3_0/OperatorInfoWithAct;->base:Landroid/hardware/radio/V1_0/OperatorInfo;

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lvendor/mediatek/hardware/mtkradioex/V3_0/OperatorInfoWithAct;

    iget-object v6, v6, Lvendor/mediatek/hardware/mtkradioex/V3_0/OperatorInfoWithAct;->base:Landroid/hardware/radio/V1_0/OperatorInfo;

    iget-object v6, v6, Landroid/hardware/radio/V1_0/OperatorInfo;->alphaShort:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 471
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lvendor/mediatek/hardware/mtkradioex/V3_0/OperatorInfoWithAct;

    iget-object v7, v7, Lvendor/mediatek/hardware/mtkradioex/V3_0/OperatorInfoWithAct;->act:Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Landroid/hardware/radio/V1_0/OperatorInfo;->alphaShort:Ljava/lang/String;

    .line 474
    :cond_127
    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lvendor/mediatek/hardware/mtkradioex/V3_0/OperatorInfoWithAct;

    iget-object v5, v5, Lvendor/mediatek/hardware/mtkradioex/V3_0/OperatorInfoWithAct;->base:Landroid/hardware/radio/V1_0/OperatorInfo;

    iget-object v5, v5, Landroid/hardware/radio/V1_0/OperatorInfo;->operatorNumeric:Ljava/lang/String;

    invoke-virtual {v4, v5}, Lcom/mediatek/internal/telephony/MtkRIL;->hidePLMN(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_16e

    .line 475
    new-instance v4, Lcom/android/internal/telephony/OperatorInfo;

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lvendor/mediatek/hardware/mtkradioex/V3_0/OperatorInfoWithAct;

    iget-object v5, v5, Lvendor/mediatek/hardware/mtkradioex/V3_0/OperatorInfoWithAct;->base:Landroid/hardware/radio/V1_0/OperatorInfo;

    iget-object v5, v5, Landroid/hardware/radio/V1_0/OperatorInfo;->alphaLong:Ljava/lang/String;

    .line 476
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lvendor/mediatek/hardware/mtkradioex/V3_0/OperatorInfoWithAct;

    iget-object v6, v6, Lvendor/mediatek/hardware/mtkradioex/V3_0/OperatorInfoWithAct;->base:Landroid/hardware/radio/V1_0/OperatorInfo;

    iget-object v6, v6, Landroid/hardware/radio/V1_0/OperatorInfo;->alphaShort:Ljava/lang/String;

    .line 477
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lvendor/mediatek/hardware/mtkradioex/V3_0/OperatorInfoWithAct;

    iget-object v7, v7, Lvendor/mediatek/hardware/mtkradioex/V3_0/OperatorInfoWithAct;->base:Landroid/hardware/radio/V1_0/OperatorInfo;

    iget-object v7, v7, Landroid/hardware/radio/V1_0/OperatorInfo;->operatorNumeric:Ljava/lang/String;

    .line 478
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lvendor/mediatek/hardware/mtkradioex/V3_0/OperatorInfoWithAct;

    iget-object v8, v8, Lvendor/mediatek/hardware/mtkradioex/V3_0/OperatorInfoWithAct;->base:Landroid/hardware/radio/V1_0/OperatorInfo;

    iget v8, v8, Landroid/hardware/radio/V1_0/OperatorInfo;->status:I

    invoke-static {v8}, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->convertOpertatorInfoToString(I)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v4, v5, v6, v7, v8}, Lcom/android/internal/telephony/OperatorInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 475
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_190

    .line 480
    :cond_16e
    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "remove this one "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 481
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lvendor/mediatek/hardware/mtkradioex/V3_0/OperatorInfoWithAct;

    iget-object v6, v6, Lvendor/mediatek/hardware/mtkradioex/V3_0/OperatorInfoWithAct;->base:Landroid/hardware/radio/V1_0/OperatorInfo;

    iget-object v6, v6, Landroid/hardware/radio/V1_0/OperatorInfo;->operatorNumeric:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 480
    invoke-virtual {v4, v5}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 454
    .end local v3    # "nLac":I
    :goto_190
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_1a

    .line 484
    .end local v2    # "i":I
    :cond_194
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v2, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v2, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 486
    :cond_19e
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v2

    iget-object v2, v2, Lcom/mediatek/internal/telephony/MtkRadioResponse;->mRil:Lcom/android/internal/telephony/RIL;

    invoke-virtual {v2, v0, p1, v1}, Lcom/android/internal/telephony/RIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/lang/Object;)V

    .line 488
    .end local v1    # "ret":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/internal/telephony/OperatorInfo;>;"
    :cond_1a9
    return-void
.end method

.method private blacklist responsePhbEntries(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V
    .registers 8
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/radio/V1_0/RadioResponseInfo;",
            "Ljava/util/ArrayList<",
            "Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryStructure;",
            ">;)V"
        }
    .end annotation

    .line 748
    .local p2, "phbEntry":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryStructure;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 750
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    if-eqz v0, :cond_6f

    .line 751
    const/4 v1, 0x0

    .line 752
    .local v1, "ret":[Lcom/mediatek/internal/telephony/phb/PhbEntry;
    iget v2, p1, Landroid/hardware/radio/V1_0/RadioResponseInfo;->error:I

    if-nez v2, :cond_6a

    .line 753
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-array v1, v2, [Lcom/mediatek/internal/telephony/phb/PhbEntry;

    .line 754
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_14
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_60

    .line 755
    new-instance v3, Lcom/mediatek/internal/telephony/phb/PhbEntry;

    invoke-direct {v3}, Lcom/mediatek/internal/telephony/phb/PhbEntry;-><init>()V

    aput-object v3, v1, v2

    .line 756
    aget-object v3, v1, v2

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryStructure;

    iget v4, v4, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryStructure;->type:I

    iput v4, v3, Lcom/mediatek/internal/telephony/phb/PhbEntry;->type:I

    .line 757
    aget-object v3, v1, v2

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryStructure;

    iget v4, v4, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryStructure;->index:I

    iput v4, v3, Lcom/mediatek/internal/telephony/phb/PhbEntry;->index:I

    .line 758
    aget-object v3, v1, v2

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryStructure;

    iget-object v4, v4, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryStructure;->number:Ljava/lang/String;

    iput-object v4, v3, Lcom/mediatek/internal/telephony/phb/PhbEntry;->number:Ljava/lang/String;

    .line 759
    aget-object v3, v1, v2

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryStructure;

    iget v4, v4, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryStructure;->ton:I

    iput v4, v3, Lcom/mediatek/internal/telephony/phb/PhbEntry;->ton:I

    .line 760
    aget-object v3, v1, v2

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryStructure;

    iget-object v4, v4, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryStructure;->alphaId:Ljava/lang/String;

    iput-object v4, v3, Lcom/mediatek/internal/telephony/phb/PhbEntry;->alphaId:Ljava/lang/String;

    .line 754
    add-int/lit8 v2, v2, 0x1

    goto :goto_14

    .line 762
    .end local v2    # "i":I
    :cond_60
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v2, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v2, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 764
    :cond_6a
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/lang/Object;)V

    .line 766
    .end local v1    # "ret":[Lcom/mediatek/internal/telephony/phb/PhbEntry;
    :cond_6f
    return-void
.end method

.method private blacklist responseReadPhbEntryExt(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V
    .registers 8
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/radio/V1_0/RadioResponseInfo;",
            "Ljava/util/ArrayList<",
            "Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryExt;",
            ">;)V"
        }
    .end annotation

    .line 879
    .local p2, "phbEntryExts":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryExt;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 881
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    if-eqz v0, :cond_b6

    .line 882
    const/4 v1, 0x0

    .line 883
    .local v1, "ret":[Lcom/mediatek/internal/telephony/phb/PBEntry;
    iget v2, p1, Landroid/hardware/radio/V1_0/RadioResponseInfo;->error:I

    if-nez v2, :cond_b1

    .line 884
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-array v1, v2, [Lcom/mediatek/internal/telephony/phb/PBEntry;

    .line 885
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_14
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_a7

    .line 886
    new-instance v3, Lcom/mediatek/internal/telephony/phb/PBEntry;

    invoke-direct {v3}, Lcom/mediatek/internal/telephony/phb/PBEntry;-><init>()V

    aput-object v3, v1, v2

    .line 887
    aget-object v3, v1, v2

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryExt;

    iget v4, v4, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryExt;->type:I

    invoke-virtual {v3, v4}, Lcom/mediatek/internal/telephony/phb/PBEntry;->setIndex1(I)V

    .line 888
    aget-object v3, v1, v2

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryExt;

    iget-object v4, v4, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryExt;->number:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/mediatek/internal/telephony/phb/PBEntry;->setNumber(Ljava/lang/String;)V

    .line 889
    aget-object v3, v1, v2

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryExt;

    iget v4, v4, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryExt;->type:I

    invoke-virtual {v3, v4}, Lcom/mediatek/internal/telephony/phb/PBEntry;->setType(I)V

    .line 890
    aget-object v3, v1, v2

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryExt;

    iget-object v4, v4, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryExt;->text:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/mediatek/internal/telephony/phb/PBEntry;->setText(Ljava/lang/String;)V

    .line 891
    aget-object v3, v1, v2

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryExt;

    iget v4, v4, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryExt;->hidden:I

    invoke-virtual {v3, v4}, Lcom/mediatek/internal/telephony/phb/PBEntry;->setHidden(I)V

    .line 892
    aget-object v3, v1, v2

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryExt;

    iget-object v4, v4, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryExt;->group:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/mediatek/internal/telephony/phb/PBEntry;->setGroup(Ljava/lang/String;)V

    .line 893
    aget-object v3, v1, v2

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryExt;

    iget-object v4, v4, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryExt;->adnumber:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/mediatek/internal/telephony/phb/PBEntry;->setAdnumber(Ljava/lang/String;)V

    .line 894
    aget-object v3, v1, v2

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryExt;

    iget v4, v4, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryExt;->adtype:I

    invoke-virtual {v3, v4}, Lcom/mediatek/internal/telephony/phb/PBEntry;->setAdtype(I)V

    .line 895
    aget-object v3, v1, v2

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryExt;

    iget-object v4, v4, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryExt;->secondtext:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/mediatek/internal/telephony/phb/PBEntry;->setSecondtext(Ljava/lang/String;)V

    .line 896
    aget-object v3, v1, v2

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryExt;

    iget-object v4, v4, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryExt;->email:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/mediatek/internal/telephony/phb/PBEntry;->setEmail(Ljava/lang/String;)V

    .line 885
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_14

    .line 898
    .end local v2    # "i":I
    :cond_a7
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v2, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v2, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 900
    :cond_b1
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/lang/Object;)V

    .line 902
    .end local v1    # "ret":[Lcom/mediatek/internal/telephony/phb/PBEntry;
    :cond_b6
    return-void
.end method

.method private blacklist responseSmsMemStatus(Landroid/hardware/radio/V1_0/RadioResponseInfo;Lvendor/mediatek/hardware/mtkradioex/V3_0/SmsMemStatus;)V
    .registers 9
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .param p2, "params"    # Lvendor/mediatek/hardware/mtkradioex/V3_0/SmsMemStatus;

    .line 557
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 559
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    if-eqz v0, :cond_3e

    .line 560
    const/4 v1, 0x0

    .line 561
    .local v1, "ret":Ljava/lang/Object;
    iget v2, p1, Landroid/hardware/radio/V1_0/RadioResponseInfo;->error:I

    if-nez v2, :cond_39

    .line 562
    new-instance v2, Lcom/mediatek/internal/telephony/MtkIccSmsStorageStatus;

    iget v3, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/SmsMemStatus;->used:I

    iget v4, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/SmsMemStatus;->total:I

    invoke-direct {v2, v3, v4}, Lcom/mediatek/internal/telephony/MtkIccSmsStorageStatus;-><init>(II)V

    .line 564
    .local v2, "status":Lcom/mediatek/internal/telephony/MtkIccSmsStorageStatus;
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "responseSmsMemStatus: from HIDL: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 565
    move-object v1, v2

    .line 566
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v3}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v3, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v3, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 568
    .end local v2    # "status":Lcom/mediatek/internal/telephony/MtkIccSmsStorageStatus;
    :cond_39
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/lang/Object;)V

    .line 570
    .end local v1    # "ret":Ljava/lang/Object;
    :cond_3e
    return-void
.end method

.method private blacklist responseSmsParams(Landroid/hardware/radio/V1_0/RadioResponseInfo;Lvendor/mediatek/hardware/mtkradioex/V3_0/SmsParams;)V
    .registers 10
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .param p2, "params"    # Lvendor/mediatek/hardware/mtkradioex/V3_0/SmsParams;

    .line 521
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 523
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    if-eqz v0, :cond_42

    .line 524
    const/4 v1, 0x0

    .line 525
    .local v1, "ret":Ljava/lang/Object;
    iget v2, p1, Landroid/hardware/radio/V1_0/RadioResponseInfo;->error:I

    if-nez v2, :cond_3d

    .line 526
    new-instance v2, Lmediatek/telephony/MtkSmsParameters;

    iget v3, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/SmsParams;->format:I

    iget v4, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/SmsParams;->vp:I

    iget v5, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/SmsParams;->pid:I

    iget v6, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/SmsParams;->dcs:I

    invoke-direct {v2, v3, v4, v5, v6}, Lmediatek/telephony/MtkSmsParameters;-><init>(IIII)V

    .line 528
    .local v2, "smsp":Lmediatek/telephony/MtkSmsParameters;
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "responseSmsParams: from HIDL: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 529
    move-object v1, v2

    .line 530
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v3}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v3, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v3, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 532
    .end local v2    # "smsp":Lmediatek/telephony/MtkSmsParameters;
    :cond_3d
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/lang/Object;)V

    .line 534
    .end local v1    # "ret":Ljava/lang/Object;
    :cond_42
    return-void
.end method

.method static blacklist sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V
    .registers 3
    .param p0, "msg"    # Landroid/os/Message;
    .param p1, "ret"    # Ljava/lang/Object;

    .line 141
    if-eqz p0, :cond_9

    .line 142
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 143
    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    .line 145
    :cond_9
    return-void
.end method


# virtual methods
.method public blacklist abortFemtocellListResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 966
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 967
    return-void
.end method

.method public blacklist acknowledgeRequest(I)V
    .registers 3
    .param p1, "serial"    # I

    .line 155
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processRequestAck(I)V

    .line 156
    return-void
.end method

.method public blacklist activateUiccCardRsp(Landroid/hardware/radio/V1_0/RadioResponseInfo;I)V
    .registers 5
    .param p1, "info"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .param p2, "simPowerOnOffResponse"    # I

    .line 292
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    filled-new-array {p2}, [I

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseInts(Landroid/hardware/radio/V1_0/RadioResponseInfo;[I)V

    .line 293
    return-void
.end method

.method public blacklist cancelAvailableNetworksResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 345
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 346
    return-void
.end method

.method public blacklist cfgA2offsetResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 352
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 353
    return-void
.end method

.method public blacklist cfgB1offsetResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 359
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 360
    return-void
.end method

.method public blacklist clearLteAvailableFileResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 1641
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 1642
    return-void
.end method

.method public blacklist dataConnectionAttachResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 1406
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 1407
    return-void
.end method

.method public blacklist dataConnectionDetachResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 1410
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 1411
    return-void
.end method

.method public blacklist deactivateNrScgCommunicationResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 373
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 374
    return-void
.end method

.method public blacklist deactivateUiccCardRsp(Landroid/hardware/radio/V1_0/RadioResponseInfo;I)V
    .registers 5
    .param p1, "info"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .param p2, "simPowerOnOffResponse"    # I

    .line 300
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    filled-new-array {p2}, [I

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseInts(Landroid/hardware/radio/V1_0/RadioResponseInfo;[I)V

    .line 301
    return-void
.end method

.method public blacklist deleteUPBEntryResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 778
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 779
    return-void
.end method

.method public blacklist disableAllCALinksResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 1530
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 1531
    return-void
.end method

.method public blacklist eccPreferredRatResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 640
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 641
    return-void
.end method

.method public blacklist editUPBEntryResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 774
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 775
    return-void
.end method

.method public blacklist enableSCGfailureResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 366
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 367
    return-void
.end method

.method public blacklist get4x4MimoEnabledResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;I)V
    .registers 5
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .param p2, "enabled_bitmask"    # I

    .line 1613
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    filled-new-array {p2}, [I

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseInts(Landroid/hardware/radio/V1_0/RadioResponseInfo;[I)V

    .line 1614
    return-void
.end method

.method public blacklist getATRResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/lang/String;)V
    .registers 4
    .param p1, "info"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .param p2, "response"    # Ljava/lang/String;

    .line 269
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseString(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/lang/String;)V

    .line 270
    return-void
.end method

.method public blacklist getAllBandModeResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;Lvendor/mediatek/hardware/mtkradioex/V3_0/BandModeInfo;)V
    .registers 6
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .param p2, "data"    # Lvendor/mediatek/hardware/mtkradioex/V3_0/BandModeInfo;

    .line 1701
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getAllBandModeResponse, gsm =  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/BandModeInfo;->gsm:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", umts = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/BandModeInfo;->umts:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", lte="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/BandModeInfo;->lte:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", sa = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/BandModeInfo;->sa:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", nsa = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/BandModeInfo;->nsa:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 1705
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 1706
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    if-eqz v0, :cond_66

    .line 1707
    iget v1, p1, Landroid/hardware/radio/V1_0/RadioResponseInfo;->error:I

    if-nez v1, :cond_60

    .line 1708
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v1, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v1, p2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 1710
    :cond_60
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1, v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/lang/Object;)V

    goto :goto_6d

    .line 1712
    :cond_66
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const-string v2, "getAllBandModeResponse, rr is null"

    invoke-virtual {v1, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 1714
    :goto_6d
    return-void
.end method

.method public blacklist getApcInfoResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V
    .registers 7
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/radio/V1_0/RadioResponseInfo;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 662
    .local p2, "cellInfo":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 664
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    if-eqz v0, :cond_37

    .line 665
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [I

    .line 666
    .local v1, "response":[I
    iget v2, p1, Landroid/hardware/radio/V1_0/RadioResponseInfo;->error:I

    if-nez v2, :cond_32

    .line 667
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_13
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_28

    .line 668
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aput v3, v1, v2

    .line 667
    add-int/lit8 v2, v2, 0x1

    goto :goto_13

    .line 670
    .end local v2    # "i":I
    :cond_28
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v2, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v2, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 672
    :cond_32
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/lang/Object;)V

    .line 674
    .end local v1    # "response":[I
    :cond_37
    return-void
.end method

.method public blacklist getAvailableNetworksWithActResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/radio/V1_0/RadioResponseInfo;",
            "Ljava/util/ArrayList<",
            "Lvendor/mediatek/hardware/mtkradioex/V3_0/OperatorInfoWithAct;",
            ">;)V"
        }
    .end annotation

    .line 329
    .local p2, "networkInfos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lvendor/mediatek/hardware/mtkradioex/V3_0/OperatorInfoWithAct;>;"
    invoke-direct {p0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->responseOperatorInfosWithAct(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V

    .line 330
    return-void
.end method

.method public blacklist getBandModeResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/radio/V1_0/RadioResponseInfo;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 1657
    .local p2, "data":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseIntArrayList(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V

    .line 1658
    return-void
.end method

.method public blacklist getBandPriorityListResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/radio/V1_0/RadioResponseInfo;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 1600
    .local p2, "bandPriList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseIntArrayList(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V

    .line 1601
    return-void
.end method

.method public blacklist getCALinkCapabilityListResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/radio/V1_0/RadioResponseInfo;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1542
    .local p2, "linkCapabilityList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseStringArrayList(Lcom/android/internal/telephony/RIL;Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V

    .line 1543
    return-void
.end method

.method public blacklist getCALinkEnableStatusResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;Z)V
    .registers 5
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .param p2, "status"    # Z

    .line 1534
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    filled-new-array {p2}, [I

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseInts(Landroid/hardware/radio/V1_0/RadioResponseInfo;[I)V

    .line 1535
    return-void
.end method

.method public blacklist getCaBandModeResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/radio/V1_0/RadioResponseInfo;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 1672
    .local p2, "data":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseIntArrayList(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V

    .line 1673
    return-void
.end method

.method public blacklist getCallSubAddressResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;I)V
    .registers 5
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .param p2, "enabled"    # I

    .line 650
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    filled-new-array {p2}, [I

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseInts(Landroid/hardware/radio/V1_0/RadioResponseInfo;[I)V

    .line 651
    return-void
.end method

.method public blacklist getCampedFemtoCellInfoResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/radio/V1_0/RadioResponseInfo;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1677
    .local p2, "data":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseStringArrayList(Lcom/android/internal/telephony/RIL;Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V

    .line 1678
    return-void
.end method

.method public blacklist getColpResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;II)V
    .registers 6
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .param p2, "n"    # I
    .param p3, "m"    # I

    .line 181
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    filled-new-array {p2, p3}, [I

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseInts(Landroid/hardware/radio/V1_0/RadioResponseInfo;[I)V

    .line 182
    return-void
.end method

.method public blacklist getColrResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;I)V
    .registers 5
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .param p2, "status"    # I

    .line 190
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    filled-new-array {p2}, [I

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseInts(Landroid/hardware/radio/V1_0/RadioResponseInfo;[I)V

    .line 191
    return-void
.end method

.method public blacklist getCurrentPOLListResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V
    .registers 15
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/radio/V1_0/RadioResponseInfo;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1161
    .local p2, "polList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 1162
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    const/4 v1, 0x0

    .line 1163
    .local v1, "NetworkInfos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/internal/telephony/NetworkInfoWithAcT;>;"
    if-eqz v0, :cond_e5

    .line 1164
    iget v2, p1, Landroid/hardware/radio/V1_0/RadioResponseInfo;->error:I

    if-nez v2, :cond_e0

    .line 1165
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v2

    rem-int/lit8 v2, v2, 0x4

    if-eqz v2, :cond_39

    .line 1166
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "RIL_REQUEST_GET_POL_LIST: invalid response. Got "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1167
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " strings, expected multible of 4"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1166
    invoke-virtual {v2, v3}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    goto/16 :goto_e0

    .line 1169
    :cond_39
    new-instance v2, Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v3

    div-int/lit8 v3, v3, 0x4

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    move-object v1, v2

    .line 1170
    const/4 v2, 0x0

    .line 1171
    .local v2, "strOperName":Ljava/lang/String;
    const/4 v3, 0x0

    .line 1172
    .local v3, "strOperNumeric":Ljava/lang/String;
    const/4 v4, 0x0

    .line 1173
    .local v4, "nAct":I
    const/4 v5, 0x0

    .line 1174
    .local v5, "nIndex":I
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_4a
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v6, v7, :cond_d6

    .line 1175
    const/4 v2, 0x0

    .line 1176
    const/4 v3, 0x0

    .line 1177
    const/4 v4, 0x0

    .line 1178
    const/4 v5, 0x0

    .line 1179
    invoke-virtual {p2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    if-eqz v7, :cond_64

    invoke-virtual {p2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    .line 1180
    :cond_64
    add-int/lit8 v7, v6, 0x1

    invoke-virtual {p2, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    if-eqz v7, :cond_ac

    .line 1181
    add-int/lit8 v7, v6, 0x1

    invoke-virtual {p2, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    .line 1182
    .local v7, "format":I
    packed-switch v7, :pswitch_data_e6

    goto :goto_ac

    .line 1188
    :pswitch_7c
    add-int/lit8 v8, v6, 0x2

    invoke-virtual {p2, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    if-eqz v8, :cond_ac

    .line 1189
    add-int/lit8 v8, v6, 0x2

    invoke-virtual {p2, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    move-object v3, v8

    check-cast v3, Ljava/lang/String;

    .line 1190
    iget-object v8, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v9, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v9, v9, Lcom/mediatek/internal/telephony/MtkRIL;->mInstanceId:Ljava/lang/Integer;

    .line 1191
    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    invoke-direct {p0, v9}, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->getSubId(I)I

    move-result v9

    .line 1190
    const/4 v10, 0x1

    const/4 v11, -0x1

    invoke-virtual {v8, v9, v3, v10, v11}, Lcom/mediatek/internal/telephony/MtkRIL;->lookupOperatorName(ILjava/lang/String;ZI)Ljava/lang/String;

    move-result-object v2

    goto :goto_ac

    .line 1185
    :pswitch_a2
    add-int/lit8 v8, v6, 0x2

    invoke-virtual {p2, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    move-object v2, v8

    check-cast v2, Ljava/lang/String;

    .line 1186
    nop

    .line 1199
    .end local v7    # "format":I
    :cond_ac
    :goto_ac
    add-int/lit8 v7, v6, 0x3

    invoke-virtual {p2, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    if-eqz v7, :cond_c0

    add-int/lit8 v7, v6, 0x3

    invoke-virtual {p2, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 1200
    :cond_c0
    if-eqz v3, :cond_d2

    const-string v7, "?????"

    invoke-virtual {v3, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_d2

    .line 1201
    new-instance v7, Lcom/mediatek/internal/telephony/NetworkInfoWithAcT;

    invoke-direct {v7, v2, v3, v4, v5}, Lcom/mediatek/internal/telephony/NetworkInfoWithAcT;-><init>(Ljava/lang/String;Ljava/lang/String;II)V

    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1174
    :cond_d2
    add-int/lit8 v6, v6, 0x4

    goto/16 :goto_4a

    .line 1209
    .end local v6    # "i":I
    :cond_d6
    iget-object v6, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v6}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v6, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v6, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 1212
    .end local v2    # "strOperName":Ljava/lang/String;
    .end local v3    # "strOperNumeric":Ljava/lang/String;
    .end local v4    # "nAct":I
    .end local v5    # "nIndex":I
    :cond_e0
    :goto_e0
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/lang/Object;)V

    .line 1214
    :cond_e5
    return-void

    :pswitch_data_e6
    .packed-switch 0x0
        :pswitch_a2
        :pswitch_a2
        :pswitch_7c
    .end packed-switch
.end method

.method public blacklist getCurrentUiccCardProvisioningStatusRsp(Landroid/hardware/radio/V1_0/RadioResponseInfo;I)V
    .registers 5
    .param p1, "info"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .param p2, "simPowerOnOffStatus"    # I

    .line 309
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    filled-new-array {p2}, [I

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseInts(Landroid/hardware/radio/V1_0/RadioResponseInfo;[I)V

    .line 310
    return-void
.end method

.method public blacklist getDeactivateNrScgCommunicationResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;II)V
    .registers 6
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .param p2, "deactivate"    # I
    .param p3, "allowSCGAdd"    # I

    .line 384
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    filled-new-array {p2, p3}, [I

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseInts(Landroid/hardware/radio/V1_0/RadioResponseInfo;[I)V

    .line 385
    return-void
.end method

.method public blacklist getDisable2GResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;I)V
    .registers 5
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .param p2, "mode"    # I

    .line 1685
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    filled-new-array {p2}, [I

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseInts(Landroid/hardware/radio/V1_0/RadioResponseInfo;[I)V

    .line 1686
    return-void
.end method

.method public blacklist getEccNumResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 622
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 623
    return-void
.end method

.method public blacklist getEngineeringModeInfoResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/radio/V1_0/RadioResponseInfo;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1691
    .local p2, "data":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseStringArrayList(Lcom/android/internal/telephony/RIL;Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V

    .line 1692
    return-void
.end method

.method public blacklist getFemtocellListResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/radio/V1_0/RadioResponseInfo;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 958
    .local p2, "femtoList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    invoke-direct {p0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->responseFemtoCellInfos(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V

    .line 959
    return-void
.end method

.method public blacklist getGsmBroadcastActivationRsp(Landroid/hardware/radio/V1_0/RadioResponseInfo;I)V
    .registers 5
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .param p2, "activation"    # I

    .line 584
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    filled-new-array {p2}, [I

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseInts(Landroid/hardware/radio/V1_0/RadioResponseInfo;[I)V

    .line 585
    return-void
.end method

.method public blacklist getGsmBroadcastLangsResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/lang/String;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .param p2, "langs"    # Ljava/lang/String;

    .line 579
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseString(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/lang/String;)V

    .line 580
    return-void
.end method

.method public blacklist getIWlanRegistrationStateResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;I)V
    .registers 5
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .param p2, "state"    # I

    .line 1696
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    filled-new-array {p2}, [I

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseInts(Landroid/hardware/radio/V1_0/RadioResponseInfo;[I)V

    .line 1697
    return-void
.end method

.method public blacklist getIccidResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/lang/String;)V
    .registers 4
    .param p1, "info"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .param p2, "response"    # Ljava/lang/String;

    .line 277
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseString(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/lang/String;)V

    .line 278
    return-void
.end method

.method public blacklist getLte1xRttCellListResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V
    .registers 6
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/radio/V1_0/RadioResponseInfo;",
            "Ljava/util/ArrayList<",
            "Lvendor/mediatek/hardware/mtkradioex/V3_0/Lte1xRttCellInfo;",
            ">;)V"
        }
    .end annotation

    .line 1627
    .local p2, "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lvendor/mediatek/hardware/mtkradioex/V3_0/Lte1xRttCellInfo;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getLte1xRttCellListResponse, list.size= "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 1629
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 1630
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    if-eqz v0, :cond_38

    .line 1631
    iget v1, p1, Landroid/hardware/radio/V1_0/RadioResponseInfo;->error:I

    if-nez v1, :cond_32

    .line 1632
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v1, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v1, p2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 1634
    :cond_32
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1, v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/lang/Object;)V

    goto :goto_3f

    .line 1636
    :cond_38
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const-string v2, "sendRsuRequestResponse, rr is null"

    invoke-virtual {v1, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 1638
    :goto_3f
    return-void
.end method

.method public blacklist getLteBsrTimerResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;I)V
    .registers 6
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .param p2, "timer"    # I

    .line 1617
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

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

    .line 1618
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    filled-new-array {p2}, [I

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseInts(Landroid/hardware/radio/V1_0/RadioResponseInfo;[I)V

    .line 1619
    return-void
.end method

.method public blacklist getLteDataResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;Lvendor/mediatek/hardware/mtkradioex/V3_0/LteData;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .param p2, "data"    # Lvendor/mediatek/hardware/mtkradioex/V3_0/LteData;

    .line 1563
    invoke-direct {p0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->responseLteData(Landroid/hardware/radio/V1_0/RadioResponseInfo;Lvendor/mediatek/hardware/mtkradioex/V3_0/LteData;)V

    .line 1564
    return-void
.end method

.method public blacklist getLteRRCStateResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;I)V
    .registers 5
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .param p2, "state"    # I

    .line 1592
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    filled-new-array {p2}, [I

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseInts(Landroid/hardware/radio/V1_0/RadioResponseInfo;[I)V

    .line 1593
    return-void
.end method

.method public blacklist getLteReleaseVersionResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;I)V
    .registers 5
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .param p2, "mode"    # I

    .line 1259
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    filled-new-array {p2}, [I

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseInts(Landroid/hardware/radio/V1_0/RadioResponseInfo;[I)V

    .line 1260
    return-void
.end method

.method public blacklist getLteScanDurationResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;I)V
    .registers 5
    .param p1, "info"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .param p2, "duration"    # I

    .line 1588
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    filled-new-array {p2}, [I

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseInts(Landroid/hardware/radio/V1_0/RadioResponseInfo;[I)V

    .line 1589
    return-void
.end method

.method public blacklist getPOLCapabilityResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/radio/V1_0/RadioResponseInfo;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 1152
    .local p2, "polCapability":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseIntArrayList(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V

    .line 1153
    return-void
.end method

.method public blacklist getPhoneBookMemStorageResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbMemStorageResponse;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .param p2, "phbMemStorage"    # Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbMemStorageResponse;

    .line 802
    invoke-direct {p0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->responseGetPhbMemStorage(Landroid/hardware/radio/V1_0/RadioResponseInfo;Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbMemStorageResponse;)V

    .line 803
    return-void
.end method

.method public blacklist getPhoneBookStringsLengthResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/radio/V1_0/RadioResponseInfo;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 797
    .local p2, "stringLength":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseIntArrayList(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V

    .line 798
    return-void
.end method

.method public blacklist getQamEnabledResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;ZZ)V
    .registers 6
    .param p1, "info"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .param p2, "ulOrDl"    # Z
    .param p3, "enabled"    # Z

    .line 1572
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    filled-new-array {p2, p3}, [I

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseInts(Landroid/hardware/radio/V1_0/RadioResponseInfo;[I)V

    .line 1573
    return-void
.end method

.method public blacklist getRoamingEnableResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/radio/V1_0/RadioResponseInfo;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 1243
    .local p2, "data":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseIntArrayList(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V

    .line 1244
    return-void
.end method

.method public blacklist getRxTestResultResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/radio/V1_0/RadioResponseInfo;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 1143
    .local p2, "respAntInfo":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseIntArrayList(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V

    .line 1144
    return-void
.end method

.method public blacklist getSignalStrengthWithWcdmaEcioResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;Lvendor/mediatek/hardware/mtkradioex/V3_0/SignalStrengthWithWcdmaEcio;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .param p2, "signalStrength"    # Lvendor/mediatek/hardware/mtkradioex/V3_0/SignalStrengthWithWcdmaEcio;

    .line 338
    invoke-direct {p0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->responseGetSignalStrengthWithWcdmaEcio(Landroid/hardware/radio/V1_0/RadioResponseInfo;Lvendor/mediatek/hardware/mtkradioex/V3_0/SignalStrengthWithWcdmaEcio;)V

    .line 339
    return-void
.end method

.method public blacklist getSmsMemStatusResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;Lvendor/mediatek/hardware/mtkradioex/V3_0/SmsMemStatus;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .param p2, "params"    # Lvendor/mediatek/hardware/mtkradioex/V3_0/SmsMemStatus;

    .line 553
    invoke-direct {p0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->responseSmsMemStatus(Landroid/hardware/radio/V1_0/RadioResponseInfo;Lvendor/mediatek/hardware/mtkradioex/V3_0/SmsMemStatus;)V

    .line 554
    return-void
.end method

.method public blacklist getSmsParametersResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;Lvendor/mediatek/hardware/mtkradioex/V3_0/SmsParams;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .param p2, "params"    # Lvendor/mediatek/hardware/mtkradioex/V3_0/SmsParams;

    .line 517
    invoke-direct {p0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->responseSmsParams(Landroid/hardware/radio/V1_0/RadioResponseInfo;Lvendor/mediatek/hardware/mtkradioex/V3_0/SmsParams;)V

    .line 518
    return-void
.end method

.method public blacklist getSmsRuimMemoryStatusResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;Lvendor/mediatek/hardware/mtkradioex/V3_0/SmsMemStatus;)V
    .registers 8
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .param p2, "memStatus"    # Lvendor/mediatek/hardware/mtkradioex/V3_0/SmsMemStatus;

    .line 690
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 692
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    if-eqz v0, :cond_26

    .line 693
    const/4 v1, 0x0

    .line 694
    .local v1, "ret":Lcom/mediatek/internal/telephony/MtkIccSmsStorageStatus;
    iget v2, p1, Landroid/hardware/radio/V1_0/RadioResponseInfo;->error:I

    if-nez v2, :cond_21

    .line 695
    new-instance v2, Lcom/mediatek/internal/telephony/MtkIccSmsStorageStatus;

    iget v3, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/SmsMemStatus;->used:I

    iget v4, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/SmsMemStatus;->total:I

    invoke-direct {v2, v3, v4}, Lcom/mediatek/internal/telephony/MtkIccSmsStorageStatus;-><init>(II)V

    move-object v1, v2

    .line 696
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v2, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v2, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 698
    :cond_21
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/lang/Object;)V

    .line 700
    .end local v1    # "ret":Lcom/mediatek/internal/telephony/MtkIccSmsStorageStatus;
    :cond_26
    return-void
.end method

.method public blacklist getSuggestedPlmnListResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/radio/V1_0/RadioResponseInfo;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1469
    .local p2, "data":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseStringArrayList(Lcom/android/internal/telephony/RIL;Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V

    .line 1470
    return-void
.end method

.method public blacklist getTOEInfoResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .param p2, "longName"    # Ljava/lang/String;
    .param p3, "shortName"    # Ljava/lang/String;
    .param p4, "numeric"    # Ljava/lang/String;

    .line 1526
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    filled-new-array {p2, p3, p4}, [Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseStrings(Landroid/hardware/radio/V1_0/RadioResponseInfo;[Ljava/lang/String;)V

    .line 1527
    return-void
.end method

.method public blacklist getTm9EnabledResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;ZZ)V
    .registers 6
    .param p1, "info"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .param p2, "fddOrTdd"    # Z
    .param p3, "enabled"    # Z

    .line 1580
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    filled-new-array {p2, p3}, [I

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseInts(Landroid/hardware/radio/V1_0/RadioResponseInfo;[I)V

    .line 1581
    return-void
.end method

.method public blacklist handleStkCallSetupRequestFromSimWithResCodeResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 728
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 729
    return-void
.end method

.method public blacklist hangupAllResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 594
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 595
    return-void
.end method

.method public blacklist hangupWithReasonResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 1451
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 1452
    return-void
.end method

.method public blacklist modifyModemTypeResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;I)V
    .registers 5
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .param p2, "applyType"    # I

    .line 723
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    filled-new-array {p2}, [I

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseInts(Landroid/hardware/radio/V1_0/RadioResponseInfo;[I)V

    .line 724
    return-void
.end method

.method public blacklist notifyEPDGScreenStateResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 5
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 1355
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 1357
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    const/4 v1, 0x0

    if-eqz v0, :cond_13

    .line 1358
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v2, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v2, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 1360
    :cond_13
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/lang/Object;)V

    .line 1361
    return-void
.end method

.method public blacklist queryCallForwardInTimeSlotStatusResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/radio/V1_0/RadioResponseInfo;",
            "Ljava/util/ArrayList<",
            "Lvendor/mediatek/hardware/mtkradioex/V3_0/CallForwardInfoEx;",
            ">;)V"
        }
    .end annotation

    .line 226
    .local p2, "callForwardInfoExs":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lvendor/mediatek/hardware/mtkradioex/V3_0/CallForwardInfoEx;>;"
    invoke-direct {p0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->responseCallForwardInfoEx(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V

    .line 227
    return-void
.end method

.method public blacklist queryFemtoCellSystemSelectionModeResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;I)V
    .registers 5
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .param p2, "mode"    # I

    .line 984
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    filled-new-array {p2}, [I

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseInts(Landroid/hardware/radio/V1_0/RadioResponseInfo;[I)V

    .line 985
    return-void
.end method

.method public blacklist queryNetworkLockResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;IIIIIII)V
    .registers 11
    .param p1, "info"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .param p2, "catagory"    # I
    .param p3, "state"    # I
    .param p4, "retry_cnt"    # I
    .param p5, "autolock_cnt"    # I
    .param p6, "num_set"    # I
    .param p7, "total_set"    # I
    .param p8, "key_state"    # I

    .line 994
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    filled-new-array/range {p2 .. p8}, [I

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseInts(Landroid/hardware/radio/V1_0/RadioResponseInfo;[I)V

    .line 996
    return-void
.end method

.method public blacklist queryPhbStorageInfoResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/radio/V1_0/RadioResponseInfo;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 734
    .local p2, "storageInfo":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseIntArrayList(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V

    .line 735
    return-void
.end method

.method public blacklist queryUPBAvailableResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/radio/V1_0/RadioResponseInfo;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 910
    .local p2, "upbAvailable":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseIntArrayList(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V

    .line 911
    return-void
.end method

.method public blacklist queryUPBCapabilityResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/radio/V1_0/RadioResponseInfo;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 770
    .local p2, "upbCapability":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseIntArrayList(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V

    .line 771
    return-void
.end method

.method public blacklist readPhbEntryResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/radio/V1_0/RadioResponseInfo;",
            "Ljava/util/ArrayList<",
            "Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryStructure;",
            ">;)V"
        }
    .end annotation

    .line 743
    .local p2, "phbEntry":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryStructure;>;"
    invoke-direct {p0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->responsePhbEntries(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V

    .line 744
    return-void
.end method

.method public blacklist readPhoneBookEntryExtResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/radio/V1_0/RadioResponseInfo;",
            "Ljava/util/ArrayList<",
            "Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryExt;",
            ">;)V"
        }
    .end annotation

    .line 827
    .local p2, "phbEntryExts":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryExt;>;"
    invoke-direct {p0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->responseReadPhbEntryExt(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V

    .line 828
    return-void
.end method

.method public blacklist readUPBAasListResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/radio/V1_0/RadioResponseInfo;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 934
    .local p2, "aasList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRadioResponse;->mRil:Lcom/android/internal/telephony/RIL;

    invoke-static {v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseStringArrayList(Lcom/android/internal/telephony/RIL;Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V

    .line 936
    return-void
.end method

.method public blacklist readUPBAnrEntryResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/radio/V1_0/RadioResponseInfo;",
            "Ljava/util/ArrayList<",
            "Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryStructure;",
            ">;)V"
        }
    .end annotation

    .line 930
    .local p2, "anrs":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryStructure;>;"
    invoke-direct {p0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->responsePhbEntries(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V

    .line 931
    return-void
.end method

.method public blacklist readUPBEmailEntryResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/lang/String;)V
    .registers 6
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .param p2, "email"    # Ljava/lang/String;

    .line 914
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 915
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    if-eqz v0, :cond_1d

    .line 916
    iget v1, p1, Landroid/hardware/radio/V1_0/RadioResponseInfo;->error:I

    if-nez v1, :cond_16

    .line 917
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v1, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v1, p2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 919
    :cond_16
    const-string v1, "xxx@email.com"

    .line 920
    .local v1, "str":Ljava/lang/String;
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/lang/Object;)V

    .line 922
    .end local v1    # "str":Ljava/lang/String;
    :cond_1d
    return-void
.end method

.method public blacklist readUPBGasListResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/radio/V1_0/RadioResponseInfo;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 782
    .local p2, "gasList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRadioResponse;->mRil:Lcom/android/internal/telephony/RIL;

    invoke-static {v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseStringArrayList(Lcom/android/internal/telephony/RIL;Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V

    .line 784
    return-void
.end method

.method public blacklist readUPBGrpEntryResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/radio/V1_0/RadioResponseInfo;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 788
    .local p2, "grpEntries":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseIntArrayList(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V

    .line 789
    return-void
.end method

.method public blacklist readUPBSneEntryResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/lang/String;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .param p2, "sne"    # Ljava/lang/String;

    .line 925
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseString(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/lang/String;)V

    .line 926
    return-void
.end method

.method public blacklist registerCellQltyReportResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 5
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 1459
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 1461
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    const/4 v1, 0x0

    if-eqz v0, :cond_13

    .line 1462
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v2, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v2, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 1464
    :cond_13
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/lang/Object;)V

    .line 1465
    return-void
.end method

.method public blacklist removeCbMsgResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 547
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 548
    return-void
.end method

.method public blacklist resetAllConnectionsResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 1414
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 1415
    return-void
.end method

.method public blacklist resetMdDataRetryCountResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 1230
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 1231
    return-void
.end method

.method public blacklist restartRILDResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 947
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 948
    return-void
.end method

.method public blacklist runGbaAuthenticationResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/radio/V1_0/RadioResponseInfo;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 245
    .local p2, "resList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRadioResponse;->mRil:Lcom/android/internal/telephony/RIL;

    invoke-static {v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseStringArrayList(Lcom/android/internal/telephony/RIL;Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V

    .line 247
    return-void
.end method

.method public blacklist selectFemtocellResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 974
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 975
    return-void
.end method

.method public blacklist sendCnapResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;II)V
    .registers 6
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .param p2, "n"    # I
    .param p3, "m"    # I

    .line 199
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    filled-new-array {p2, p3}, [I

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseInts(Landroid/hardware/radio/V1_0/RadioResponseInfo;[I)V

    .line 200
    return-void
.end method

.method public blacklist sendOemRilRequestRawResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/radio/V1_0/RadioResponseInfo;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Byte;",
            ">;)V"
        }
    .end annotation

    .line 251
    .local p2, "var2":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Byte;>;"
    return-void
.end method

.method public blacklist sendRequestRawResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V
    .registers 6
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/radio/V1_0/RadioResponseInfo;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Byte;",
            ">;)V"
        }
    .end annotation

    .line 1372
    .local p2, "data":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Byte;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 1374
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    if-eqz v0, :cond_20

    .line 1375
    const/4 v1, 0x0

    .line 1376
    .local v1, "ret":[B
    iget v2, p1, Landroid/hardware/radio/V1_0/RadioResponseInfo;->error:I

    if-nez v2, :cond_1b

    .line 1377
    invoke-static {p2}, Lcom/android/internal/telephony/RILUtils;->arrayListToPrimitiveArray(Ljava/util/ArrayList;)[B

    move-result-object v1

    .line 1378
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v2, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v2, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 1380
    :cond_1b
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/lang/Object;)V

    .line 1382
    .end local v1    # "ret":[B
    :cond_20
    return-void
.end method

.method public blacklist sendRequestStringsResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/radio/V1_0/RadioResponseInfo;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1402
    .local p2, "data":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseStringArrayList(Lcom/android/internal/telephony/RIL;Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V

    .line 1403
    return-void
.end method

.method public blacklist sendRsuRequestResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;Lvendor/mediatek/hardware/mtkradioex/V3_0/RsuResponseInfo;)V
    .registers 7
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .param p2, "rsuInfo"    # Lvendor/mediatek/hardware/mtkradioex/V3_0/RsuResponseInfo;

    .line 1486
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const-string v1, "default sendRsuRequestResponse"

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->mtkRiljLog(Ljava/lang/String;)V

    .line 1487
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 1488
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    if-eqz v0, :cond_5e

    .line 1489
    new-instance v1, Lcom/mediatek/internal/telephony/rsu/RsuResponseData;

    invoke-direct {v1}, Lcom/mediatek/internal/telephony/rsu/RsuResponseData;-><init>()V

    .line 1490
    .local v1, "rrs":Lcom/mediatek/internal/telephony/rsu/RsuResponseData;
    iget v2, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/RsuResponseInfo;->opId:I

    iput v2, v1, Lcom/mediatek/internal/telephony/rsu/RsuResponseData;->opId:I

    .line 1491
    iget v2, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/RsuResponseInfo;->requestId:I

    iput v2, v1, Lcom/mediatek/internal/telephony/rsu/RsuResponseData;->requestId:I

    .line 1492
    iget v2, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/RsuResponseInfo;->errCode:I

    iput v2, v1, Lcom/mediatek/internal/telephony/rsu/RsuResponseData;->errCode:I

    .line 1493
    iget-wide v2, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/RsuResponseInfo;->time:J

    iput-wide v2, v1, Lcom/mediatek/internal/telephony/rsu/RsuResponseData;->time:J

    .line 1494
    iget v2, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/RsuResponseInfo;->version:I

    iput v2, v1, Lcom/mediatek/internal/telephony/rsu/RsuResponseData;->version:I

    .line 1495
    iget v2, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/RsuResponseInfo;->status:I

    iput v2, v1, Lcom/mediatek/internal/telephony/rsu/RsuResponseData;->status:I

    .line 1496
    iget v2, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/RsuResponseInfo;->reserveInt1:I

    iput v2, v1, Lcom/mediatek/internal/telephony/rsu/RsuResponseData;->reserveInt1:I

    .line 1497
    iget v2, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/RsuResponseInfo;->reserveInt2:I

    iput v2, v1, Lcom/mediatek/internal/telephony/rsu/RsuResponseData;->reserveInt2:I

    .line 1498
    iget-object v2, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/RsuResponseInfo;->data:Ljava/lang/String;

    const-string v3, ""

    if-nez v2, :cond_3c

    move-object v2, v3

    goto :goto_3e

    :cond_3c
    iget-object v2, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/RsuResponseInfo;->data:Ljava/lang/String;

    :goto_3e
    iput-object v2, v1, Lcom/mediatek/internal/telephony/rsu/RsuResponseData;->data:Ljava/lang/String;

    .line 1499
    iget-object v2, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/RsuResponseInfo;->reserveString1:Ljava/lang/String;

    if-nez v2, :cond_45

    goto :goto_47

    :cond_45
    iget-object v3, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/RsuResponseInfo;->reserveString1:Ljava/lang/String;

    :goto_47
    iput-object v3, v1, Lcom/mediatek/internal/telephony/rsu/RsuResponseData;->reserveString1:Ljava/lang/String;

    .line 1501
    iget v2, p1, Landroid/hardware/radio/V1_0/RadioResponseInfo;->error:I

    if-nez v2, :cond_58

    .line 1502
    iget-object v2, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    const/4 v3, 0x0

    invoke-static {v2, v1, v3}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 1503
    iget-object v2, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-virtual {v2}, Landroid/os/Message;->sendToTarget()V

    .line 1505
    :cond_58
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2, v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/lang/Object;)V

    .line 1506
    .end local v1    # "rrs":Lcom/mediatek/internal/telephony/rsu/RsuResponseData;
    goto :goto_65

    .line 1507
    :cond_5e
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const-string v2, "sendRsuRequestResponse, rr is null"

    invoke-virtual {v1, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 1509
    :goto_65
    return-void
.end method

.method public blacklist sendSarIndicatorResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 5
    .param p1, "info"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 1473
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 1474
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    if-eqz v0, :cond_1d

    .line 1475
    iget v1, p1, Landroid/hardware/radio/V1_0/RadioResponseInfo;->error:I

    const/4 v2, 0x0

    if-nez v1, :cond_17

    .line 1476
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v1, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v1, v2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 1478
    :cond_17
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1, v0, p1, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/lang/Object;)V

    goto :goto_24

    .line 1480
    :cond_1d
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const-string v2, "sendSarIndicatorResponse, rr is null"

    invoke-virtual {v1, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 1482
    :goto_24
    return-void
.end method

.method public blacklist sendWifiAssociatedResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 1517
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 1518
    return-void
.end method

.method public blacklist sendWifiEnabledResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 1513
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 1514
    return-void
.end method

.method public blacklist sendWifiIpAddressResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 1521
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 1522
    return-void
.end method

.method public blacklist set4x4MimoEnabledResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 1608
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 1609
    return-void
.end method

.method public blacklist setApcModeResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 657
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 658
    return-void
.end method

.method public blacklist setBandPriorityListResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 1604
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 1605
    return-void
.end method

.method public blacklist setBgsrchDeltaSleepTimerResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 419
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 420
    return-void
.end method

.method public blacklist setCALinkEnableStatusResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 1538
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 1539
    return-void
.end method

.method public blacklist setCallForwardInTimeSlotResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 235
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 236
    return-void
.end method

.method public blacklist setCallIndicationResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 601
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 602
    return-void
.end method

.method public blacklist setCallSubAddressResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 646
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 647
    return-void
.end method

.method public blacklist setCallValidTimerResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 1431
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 1432
    return-void
.end method

.method public blacklist setClipResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 172
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 173
    return-void
.end method

.method public blacklist setColpResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 207
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 208
    return-void
.end method

.method public blacklist setColrResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 215
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 216
    return-void
.end method

.method public blacklist setDisable2GResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 1681
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 1682
    return-void
.end method

.method public blacklist setEccModeResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 631
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 632
    return-void
.end method

.method public blacklist setEccNumResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 615
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 616
    return-void
.end method

.method public blacklist setEmergencyAddressIdResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 5
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 1327
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 1329
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    const/4 v1, 0x0

    if-eqz v0, :cond_13

    .line 1330
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v2, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v2, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 1332
    :cond_13
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/lang/Object;)V

    .line 1333
    return-void
.end method

.method public blacklist setEtwsResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 542
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 543
    return-void
.end method

.method public blacklist setFdModeResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 704
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 705
    return-void
.end method

.method public blacklist setFemtoCellSystemSelectionModeResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 1020
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 1021
    return-void
.end method

.method public blacklist setGsmBroadcastLangsResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 574
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 575
    return-void
.end method

.method public blacklist setGwsdModeResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 1427
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 1428
    return-void
.end method

.method public blacklist setIgnoreSameNumberIntervalResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 1436
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 1437
    return-void
.end method

.method public blacklist setKeepAliveByIpDataResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 1446
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 1447
    return-void
.end method

.method public blacklist setKeepAliveByPDCPCtrlPDUResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 1441
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 1442
    return-void
.end method

.method public blacklist setLocationInfoResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 5
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 1318
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 1320
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    const/4 v1, 0x0

    if-eqz v0, :cond_13

    .line 1321
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v2, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v2, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 1323
    :cond_13
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/lang/Object;)V

    .line 1324
    return-void
.end method

.method public blacklist setLteBandEnableStatusResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 1596
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 1597
    return-void
.end method

.method public blacklist setLteBsrTimerResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 1622
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 1623
    return-void
.end method

.method public blacklist setLteReleaseVersionResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 1251
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 1252
    return-void
.end method

.method public blacklist setLteScanDurationResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "info"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 1584
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 1585
    return-void
.end method

.method public blacklist setModemPowerResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 511
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 512
    return-void
.end method

.method public blacklist setNROptionResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 391
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 392
    return-void
.end method

.method public blacklist setNattKeepAliveStatusResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 5
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 1336
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 1338
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    const/4 v1, 0x0

    if-eqz v0, :cond_13

    .line 1339
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v2, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v2, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 1341
    :cond_13
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/lang/Object;)V

    .line 1342
    return-void
.end method

.method public blacklist setNetworkLockResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "info"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 1002
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 1003
    return-void
.end method

.method public blacklist setNetworkSelectionModeManualWithActResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 318
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->setNetworkSelectionModeManualResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 319
    return-void
.end method

.method public blacklist setNrBandModeResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "info"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 1717
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 1718
    return-void
.end method

.method public blacklist setPOLEntryResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 1220
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 1221
    return-void
.end method

.method public blacklist setPhoneBookMemStorageResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 822
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 823
    return-void
.end method

.method public blacklist setPhonebookReadyResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 939
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 940
    return-void
.end method

.method public blacklist setQamEnabledResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "info"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 1568
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 1569
    return-void
.end method

.method public blacklist setRemoveRestrictEutranModeResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 1234
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 1235
    return-void
.end method

.method public blacklist setResumeRegistrationResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 5
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 711
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 712
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    const/4 v1, 0x0

    if-eqz v0, :cond_13

    .line 713
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v2, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v2, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 715
    :cond_13
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/lang/Object;)V

    .line 716
    return-void
.end method

.method public blacklist setRoamingEnableResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 1239
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 1240
    return-void
.end method

.method public blacklist setRxTestConfigResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/radio/V1_0/RadioResponseInfo;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 1134
    .local p2, "respAntConf":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseIntArrayList(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V

    .line 1135
    return-void
.end method

.method public blacklist setSearchRatResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 412
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 413
    return-void
.end method

.method public blacklist setSearchStoredFreqInfoResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 405
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 406
    return-void
.end method

.method public blacklist setServiceStateToModemResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 1364
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 1365
    return-void
.end method

.method public blacklist setSimPowerResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "info"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 284
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 285
    return-void
.end method

.method public blacklist setSmsParametersResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 538
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 539
    return-void
.end method

.method public blacklist setSuppServPropertyResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 1418
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 1419
    return-void
.end method

.method public blacklist setTm9EnabledResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "info"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 1576
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 1577
    return-void
.end method

.method public blacklist setTrmResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 5
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 254
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 255
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    if-eqz v0, :cond_1c

    .line 256
    iget v1, p1, Landroid/hardware/radio/V1_0/RadioResponseInfo;->error:I

    const/4 v2, 0x0

    if-nez v1, :cond_17

    .line 257
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v1, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v1, v2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 259
    :cond_17
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1, v0, p1, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/lang/Object;)V

    .line 261
    :cond_1c
    return-void
.end method

.method public blacklist setTxPowerResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 398
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 399
    return-void
.end method

.method public blacklist setTxPowerStatusResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V
    .registers 6
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/radio/V1_0/RadioResponseInfo;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Byte;",
            ">;)V"
        }
    .end annotation

    .line 1386
    .local p2, "data":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Byte;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 1387
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    if-eqz v0, :cond_1d

    .line 1388
    iget v1, p1, Landroid/hardware/radio/V1_0/RadioResponseInfo;->error:I

    const/4 v2, 0x0

    if-nez v1, :cond_17

    .line 1389
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v1, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v1, v2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 1391
    :cond_17
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1, v0, p1, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/lang/Object;)V

    goto :goto_24

    .line 1393
    :cond_1d
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const-string v2, "setTxPowerStatusResponse, rr is null"

    invoke-virtual {v1, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 1395
    :goto_24
    return-void
.end method

.method public blacklist setVendorSettingResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 1422
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 1423
    return-void
.end method

.method public blacklist setVoicePreferStatusResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 608
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 609
    return-void
.end method

.method public blacklist setWifiAssociatedResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 5
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 1291
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 1293
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    const/4 v1, 0x0

    if-eqz v0, :cond_13

    .line 1294
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v2, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v2, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 1296
    :cond_13
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/lang/Object;)V

    .line 1297
    return-void
.end method

.method public blacklist setWifiEnabledResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 5
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 1282
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 1284
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    const/4 v1, 0x0

    if-eqz v0, :cond_13

    .line 1285
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v2, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v2, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 1287
    :cond_13
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/lang/Object;)V

    .line 1288
    return-void
.end method

.method public blacklist setWifiIpAddressResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 5
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 1309
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 1311
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    const/4 v1, 0x0

    if-eqz v0, :cond_13

    .line 1312
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v2, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v2, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 1314
    :cond_13
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/lang/Object;)V

    .line 1315
    return-void
.end method

.method public blacklist setWifiPingResultResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 5
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 1345
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 1347
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    const/4 v1, 0x0

    if-eqz v0, :cond_13

    .line 1348
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v2, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v2, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 1350
    :cond_13
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/lang/Object;)V

    .line 1351
    return-void
.end method

.method public blacklist setWifiSignalLevelResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 5
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 1300
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 1302
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    const/4 v1, 0x0

    if-eqz v0, :cond_13

    .line 1303
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v2, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v2, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 1305
    :cond_13
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/lang/Object;)V

    .line 1306
    return-void
.end method

.method public blacklist supplyDepersonalizationResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;I)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .param p2, "retriesRemaining"    # I

    .line 164
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->supplyNetworkDepersonalizationResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;I)V

    .line 165
    return-void
.end method

.method public blacklist supplyDeviceNetworkDepersonalizationResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;I)V
    .registers 5
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .param p2, "retriesRemaining"    # I

    .line 1011
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    filled-new-array {p2}, [I

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseInts(Landroid/hardware/radio/V1_0/RadioResponseInfo;[I)V

    .line 1012
    return-void
.end method

.method public blacklist syncDataSettingsToMdResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 1225
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 1226
    return-void
.end method

.method public blacklist triggerModeSwitchByEccResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 5
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 678
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 679
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    if-eqz v0, :cond_1c

    .line 680
    iget v1, p1, Landroid/hardware/radio/V1_0/RadioResponseInfo;->error:I

    const/4 v2, 0x0

    if-nez v1, :cond_17

    .line 681
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v1, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v1, v2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 683
    :cond_17
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1, v0, p1, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/lang/Object;)V

    .line 685
    :cond_1c
    return-void
.end method

.method public blacklist vsimNotificationResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;Lvendor/mediatek/hardware/mtkradioex/V3_0/VsimEvent;)V
    .registers 6
    .param p1, "info"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .param p2, "event"    # Lvendor/mediatek/hardware/mtkradioex/V3_0/VsimEvent;

    .line 1264
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 1266
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    if-eqz v0, :cond_22

    .line 1267
    const/4 v1, 0x0

    .line 1268
    .local v1, "ret":Ljava/lang/Object;
    iget v2, p1, Landroid/hardware/radio/V1_0/RadioResponseInfo;->error:I

    if-nez v2, :cond_1d

    .line 1269
    iget v2, p2, Lvendor/mediatek/hardware/mtkradioex/V3_0/VsimEvent;->transactionId:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 1270
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v2, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v2, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 1272
    :cond_1d
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/lang/Object;)V

    .line 1274
    .end local v1    # "ret":Ljava/lang/Object;
    :cond_22
    return-void
.end method

.method public blacklist vsimOperationResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "info"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 1277
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 1278
    return-void
.end method

.method public blacklist writePhbEntryResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 738
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 739
    return-void
.end method

.method public blacklist writePhoneBookEntryExtResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 905
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 906
    return-void
.end method

.method public blacklist writeUPBGrpEntryResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 792
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 793
    return-void
.end method
