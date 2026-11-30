.class public Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;
.super Lcom/mediatek/internal/telephony/MtkRadioExServiceProxy;
.source "MtkRadioExSmsProxy.java"


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "MtkRadioExSmsProxy"


# instance fields
.field private volatile blacklist mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 51
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkRadioExServiceProxy;-><init>()V

    .line 54
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    return-void
.end method


# virtual methods
.method public blacklist clear()V
    .registers 2

    .line 97
    sget-object v0, Lcom/mediatek/internal/telephony/SmsRIL;->RADIO_HAL_VERSION_MTK_UNKNOWN:Lcom/android/internal/telephony/HalVersion;

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    .line 98
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    .line 99
    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    .line 100
    return-void
.end method

.method protected blacklist convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    .param p1, "string"    # Ljava/lang/String;

    .line 180
    if-eqz p1, :cond_4

    move-object v0, p1

    goto :goto_6

    :cond_4
    const-string v0, ""

    :goto_6
    return-object v0
.end method

.method public blacklist getAidl()Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;
    .registers 2

    .line 89
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    return-object v0
.end method

.method public blacklist isEmpty()Z
    .registers 2

    .line 108
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    if-nez v0, :cond_a

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    if-nez v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method public blacklist responseAcknowledgementMtk()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 118
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 119
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 120
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    invoke-interface {v0}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->responseAcknowledgementMtk()V

    goto :goto_18

    .line 122
    :cond_13
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->responseAcknowledgementMtk()V

    .line 124
    :goto_18
    return-void
.end method

.method public blacklist setAidl(Lcom/android/internal/telephony/HalVersion;Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;)V
    .registers 8
    .param p1, "halVersion"    # Lcom/android/internal/telephony/HalVersion;
    .param p2, "ims"    # Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    .line 64
    const-string v0, "MtkRadioExSmsProxy"

    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    .line 65
    iput-object p2, p0, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    .line 66
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->mIsAidl:Z

    .line 69
    :try_start_9
    invoke-interface {p2}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->getInterfaceVersion()I

    move-result v1

    .line 70
    .local v1, "version":I
    nop

    .line 72
    sget-object v2, Lcom/mediatek/internal/telephony/SmsRIL;->RADIO_HAL_VERSION_MTK_4_0:Lcom/android/internal/telephony/HalVersion;

    .line 75
    .local v2, "newHalVersion":Lcom/android/internal/telephony/HalVersion;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "AIDL version="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", halVersion="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 76
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v3, v2}, Lcom/android/internal/telephony/HalVersion;->less(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v3

    if-eqz v3, :cond_3a

    .line 77
    iput-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;
    :try_end_3a
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_3a} :catch_3b

    .line 81
    .end local v1    # "version":I
    .end local v2    # "newHalVersion":Lcom/android/internal/telephony/HalVersion;
    :cond_3a
    goto :goto_52

    .line 79
    :catch_3b
    move-exception v1

    .line 80
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setAidl: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_52
    return-void
.end method

.method public blacklist setLocationInfo(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 37
    .param p1, "serial"    # I
    .param p2, "accountId"    # Ljava/lang/String;
    .param p3, "broadcastFlag"    # Ljava/lang/String;
    .param p4, "latitude"    # Ljava/lang/String;
    .param p5, "longitude"    # Ljava/lang/String;
    .param p6, "accuracy"    # Ljava/lang/String;
    .param p7, "method"    # Ljava/lang/String;
    .param p8, "city"    # Ljava/lang/String;
    .param p9, "state"    # Ljava/lang/String;
    .param p10, "zip"    # Ljava/lang/String;
    .param p11, "countryCode"    # Ljava/lang/String;
    .param p12, "ueWlanMac"    # Ljava/lang/String;
    .param p13, "confidence"    # Ljava/lang/String;
    .param p14, "altitude"    # Ljava/lang/String;
    .param p15, "majorAxisAccuracy"    # Ljava/lang/String;
    .param p16, "minorAxisAccuracy"    # Ljava/lang/String;
    .param p17, "vericalAxisAccuracy"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 132
    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    move-object/from16 v10, p10

    move-object/from16 v11, p11

    move-object/from16 v12, p12

    move-object/from16 v13, p13

    move-object/from16 v14, p14

    move-object/from16 v15, p15

    move-object/from16 v1, p16

    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->isEmpty()Z

    move-result v16

    if-eqz v16, :cond_29

    return-void

    .line 133
    :cond_29
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->isAidl()Z

    move-result v16

    if-eqz v16, :cond_c7

    .line 134
    const/16 v1, 0x10

    new-array v1, v1, [Ljava/lang/String;

    .line 135
    .local v1, "list":[Ljava/lang/String;
    invoke-virtual {v0, v2}, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    const/4 v2, 0x0

    aput-object v16, v1, v2

    .line 136
    const/16 v16, 0x1

    invoke-virtual {v0, v3}, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    aput-object v17, v1, v16

    .line 137
    const/16 v16, 0x2

    invoke-virtual {v0, v4}, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    aput-object v17, v1, v16

    .line 138
    const/16 v16, 0x3

    invoke-virtual {v0, v5}, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    aput-object v17, v1, v16

    .line 139
    const/16 v16, 0x4

    invoke-virtual {v0, v6}, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    aput-object v17, v1, v16

    .line 140
    const/16 v16, 0x5

    invoke-virtual {v0, v7}, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    aput-object v17, v1, v16

    .line 141
    const/16 v16, 0x6

    invoke-virtual {v0, v8}, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    aput-object v17, v1, v16

    .line 142
    const/16 v16, 0x7

    invoke-virtual {v0, v9}, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    aput-object v17, v1, v16

    .line 143
    const/16 v16, 0x8

    invoke-virtual {v0, v10}, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    aput-object v17, v1, v16

    .line 144
    const/16 v16, 0x9

    invoke-virtual {v0, v11}, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    aput-object v17, v1, v16

    .line 145
    const/16 v16, 0xa

    invoke-virtual {v0, v12}, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    aput-object v17, v1, v16

    .line 146
    const/16 v16, 0xb

    invoke-virtual {v0, v13}, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    aput-object v17, v1, v16

    .line 147
    const/16 v16, 0xc

    invoke-virtual {v0, v14}, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    aput-object v17, v1, v16

    .line 148
    const/16 v16, 0xd

    invoke-virtual {v0, v15}, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    aput-object v17, v1, v16

    .line 149
    const/16 v16, 0xe

    move-object/from16 v2, p16

    invoke-virtual {v0, v2}, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    aput-object v18, v1, v16

    .line 150
    const/16 v16, 0xf

    move-object/from16 v2, p17

    invoke-virtual {v0, v2}, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    aput-object v18, v1, v16

    .line 151
    iget-object v2, v0, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->mImsProxyMtk:Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;

    move/from16 v15, p1

    const/4 v14, 0x0

    invoke-interface {v2, v15, v1, v14}, Lvendor/mediatek/hardware/mtkradioex/ims/IMtkRadioExIms;->setLocationInfo(I[Ljava/lang/String;I)V

    .line 152
    .end local v1    # "list":[Ljava/lang/String;
    move-object/from16 v14, p14

    move-object/from16 v4, p17

    move v2, v15

    move-object/from16 v15, p15

    goto/16 :goto_14e

    .line 153
    :cond_c7
    move/from16 v15, p1

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 154
    .local v1, "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    move-object/from16 v2, p2

    invoke-virtual {v0, v2}, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v1, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 155
    invoke-virtual {v0, v3}, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v1, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 156
    invoke-virtual {v0, v4}, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v1, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 157
    invoke-virtual {v0, v5}, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v1, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 158
    invoke-virtual {v0, v6}, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v1, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 159
    invoke-virtual {v0, v7}, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v1, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 160
    invoke-virtual {v0, v8}, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v1, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 161
    invoke-virtual {v0, v9}, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v1, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 162
    invoke-virtual {v0, v10}, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v1, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 163
    invoke-virtual {v0, v11}, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v1, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 164
    invoke-virtual {v0, v12}, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v1, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 165
    invoke-virtual {v0, v13}, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v1, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 166
    move-object/from16 v14, p14

    invoke-virtual {v0, v14}, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 167
    move v2, v15

    move-object/from16 v15, p15

    invoke-virtual {v0, v15}, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 168
    move-object/from16 v3, p16

    invoke-virtual {v0, v3}, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 169
    move-object/from16 v4, p17

    invoke-virtual {v0, v4}, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 170
    iget-object v3, v0, Lcom/mediatek/internal/telephony/MtkRadioExSmsProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v3, v2, v1}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->setLocationInfo(ILjava/util/ArrayList;)V

    .line 172
    .end local v1    # "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    :goto_14e
    return-void
.end method
