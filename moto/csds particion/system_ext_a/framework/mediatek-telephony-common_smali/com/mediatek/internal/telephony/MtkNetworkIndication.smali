.class public Lcom/mediatek/internal/telephony/MtkNetworkIndication;
.super Lcom/android/internal/telephony/NetworkIndication;
.source "MtkNetworkIndication.java"


# instance fields
.field private blacklist mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;


# direct methods
.method public constructor blacklist <init>(Lcom/mediatek/internal/telephony/MtkRIL;)V
    .registers 2
    .param p1, "ril"    # Lcom/mediatek/internal/telephony/MtkRIL;

    .line 59
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/NetworkIndication;-><init>(Lcom/android/internal/telephony/RIL;)V

    .line 60
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 61
    return-void
.end method

.method private blacklist getSubId(I)I
    .registers 5
    .param p1, "phoneId"    # I

    .line 64
    const/4 v0, -0x1

    .line 65
    .local v0, "subId":I
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->getSubId(I)[I

    move-result-object v1

    .line 66
    .local v1, "subIds":[I
    if-eqz v1, :cond_d

    array-length v2, v1

    if-lez v2, :cond_d

    .line 67
    const/4 v2, 0x0

    aget v0, v1, v2

    .line 69
    :cond_d
    return v0
.end method


# virtual methods
.method public blacklist networkScanResult(ILandroid/hardware/radio/network/NetworkScanResult;)V
    .registers 16
    .param p1, "indicationType"    # I
    .param p2, "result"    # Landroid/hardware/radio/network/NetworkScanResult;

    .line 75
    const/4 v0, 0x0

    .line 79
    .local v0, "showRat":Z
    iget-object v1, p2, Landroid/hardware/radio/network/NetworkScanResult;->networkInfos:[Landroid/hardware/radio/network/CellInfo;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_6
    if-ge v4, v2, :cond_23b

    aget-object v5, v1, v4

    .line 80
    .local v5, "record":Landroid/hardware/radio/network/CellInfo;
    const/4 v6, 0x0

    .line 81
    .local v6, "mccmnc":Ljava/lang/String;
    iget-object v7, v5, Landroid/hardware/radio/network/CellInfo;->ratSpecificInfo:Landroid/hardware/radio/network/CellInfoRatSpecificInfo;

    invoke-virtual {v7}, Landroid/hardware/radio/network/CellInfoRatSpecificInfo;->getTag()I

    move-result v7

    const/4 v8, 0x1

    packed-switch v7, :pswitch_data_240

    .line 167
    :pswitch_15
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "unexpected cellinfotype: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v5, Landroid/hardware/radio/network/CellInfo;->ratSpecificInfo:Landroid/hardware/radio/network/CellInfoRatSpecificInfo;

    .line 168
    invoke-virtual {v3}, Landroid/hardware/radio/network/CellInfoRatSpecificInfo;->getTag()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 103
    :pswitch_34
    goto/16 :goto_217

    .line 147
    :pswitch_36
    iget-object v7, v5, Landroid/hardware/radio/network/CellInfo;->ratSpecificInfo:Landroid/hardware/radio/network/CellInfoRatSpecificInfo;

    invoke-virtual {v7}, Landroid/hardware/radio/network/CellInfoRatSpecificInfo;->getNr()Landroid/hardware/radio/network/CellInfoNr;

    move-result-object v7

    .line 148
    .local v7, "cellInfoNr":Landroid/hardware/radio/network/CellInfoNr;
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, v7, Landroid/hardware/radio/network/CellInfoNr;->cellIdentityNr:Landroid/hardware/radio/network/CellIdentityNr;

    iget-object v10, v10, Landroid/hardware/radio/network/CellIdentityNr;->mcc:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-object v10, v7, Landroid/hardware/radio/network/CellInfoNr;->cellIdentityNr:Landroid/hardware/radio/network/CellIdentityNr;

    iget-object v10, v10, Landroid/hardware/radio/network/CellIdentityNr;->mnc:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 150
    iget-object v9, v7, Landroid/hardware/radio/network/CellInfoNr;->cellIdentityNr:Landroid/hardware/radio/network/CellIdentityNr;

    iget v9, v9, Landroid/hardware/radio/network/CellIdentityNr;->tac:I

    .line 151
    .local v9, "nTac":I
    iget-object v10, v7, Landroid/hardware/radio/network/CellInfoNr;->cellIdentityNr:Landroid/hardware/radio/network/CellIdentityNr;

    iget-object v10, v10, Landroid/hardware/radio/network/CellIdentityNr;->operatorNames:Landroid/hardware/radio/network/OperatorInfo;

    iget-object v11, p0, Lcom/mediatek/internal/telephony/MtkNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v12, p0, Lcom/mediatek/internal/telephony/MtkNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v12, v12, Lcom/mediatek/internal/telephony/MtkRIL;->mInstanceId:Ljava/lang/Integer;

    .line 153
    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    invoke-direct {p0, v12}, Lcom/mediatek/internal/telephony/MtkNetworkIndication;->getSubId(I)I

    move-result v12

    .line 152
    invoke-virtual {v11, v12, v6, v8, v9}, Lcom/mediatek/internal/telephony/MtkRIL;->lookupOperatorNameForPlmnList(ILjava/lang/String;ZI)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v10, Landroid/hardware/radio/network/OperatorInfo;->alphaLong:Ljava/lang/String;

    .line 154
    iget-object v8, v7, Landroid/hardware/radio/network/CellInfoNr;->cellIdentityNr:Landroid/hardware/radio/network/CellIdentityNr;

    iget-object v8, v8, Landroid/hardware/radio/network/CellIdentityNr;->operatorNames:Landroid/hardware/radio/network/OperatorInfo;

    iget-object v10, p0, Lcom/mediatek/internal/telephony/MtkNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v11, p0, Lcom/mediatek/internal/telephony/MtkNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v11, v11, Lcom/mediatek/internal/telephony/MtkRIL;->mInstanceId:Ljava/lang/Integer;

    .line 156
    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    invoke-direct {p0, v11}, Lcom/mediatek/internal/telephony/MtkNetworkIndication;->getSubId(I)I

    move-result v11

    .line 155
    invoke-virtual {v10, v11, v6, v3, v9}, Lcom/mediatek/internal/telephony/MtkRIL;->lookupOperatorNameForPlmnList(ILjava/lang/String;ZI)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v8, Landroid/hardware/radio/network/OperatorInfo;->alphaShort:Ljava/lang/String;

    .line 157
    if-eqz v0, :cond_217

    .line 158
    iget-object v8, v7, Landroid/hardware/radio/network/CellInfoNr;->cellIdentityNr:Landroid/hardware/radio/network/CellIdentityNr;

    iget-object v8, v8, Landroid/hardware/radio/network/CellIdentityNr;->operatorNames:Landroid/hardware/radio/network/OperatorInfo;

    iget-object v10, v7, Landroid/hardware/radio/network/CellInfoNr;->cellIdentityNr:Landroid/hardware/radio/network/CellIdentityNr;

    iget-object v10, v10, Landroid/hardware/radio/network/CellIdentityNr;->operatorNames:Landroid/hardware/radio/network/OperatorInfo;

    iget-object v10, v10, Landroid/hardware/radio/network/OperatorInfo;->alphaLong:Ljava/lang/String;

    .line 159
    const-string v11, " 5G"

    invoke-virtual {v10, v11}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v8, Landroid/hardware/radio/network/OperatorInfo;->alphaLong:Ljava/lang/String;

    .line 160
    iget-object v8, v7, Landroid/hardware/radio/network/CellInfoNr;->cellIdentityNr:Landroid/hardware/radio/network/CellIdentityNr;

    iget-object v8, v8, Landroid/hardware/radio/network/CellIdentityNr;->operatorNames:Landroid/hardware/radio/network/OperatorInfo;

    iget-object v10, v7, Landroid/hardware/radio/network/CellInfoNr;->cellIdentityNr:Landroid/hardware/radio/network/CellIdentityNr;

    iget-object v10, v10, Landroid/hardware/radio/network/CellIdentityNr;->operatorNames:Landroid/hardware/radio/network/OperatorInfo;

    iget-object v10, v10, Landroid/hardware/radio/network/OperatorInfo;->alphaShort:Ljava/lang/String;

    .line 161
    invoke-virtual {v10, v11}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v8, Landroid/hardware/radio/network/OperatorInfo;->alphaShort:Ljava/lang/String;

    goto/16 :goto_217

    .line 107
    .end local v7    # "cellInfoNr":Landroid/hardware/radio/network/CellInfoNr;
    .end local v9    # "nTac":I
    :pswitch_af
    iget-object v7, v5, Landroid/hardware/radio/network/CellInfo;->ratSpecificInfo:Landroid/hardware/radio/network/CellInfoRatSpecificInfo;

    invoke-virtual {v7}, Landroid/hardware/radio/network/CellInfoRatSpecificInfo;->getLte()Landroid/hardware/radio/network/CellInfoLte;

    move-result-object v7

    .line 108
    .local v7, "cellInfoLte":Landroid/hardware/radio/network/CellInfoLte;
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, v7, Landroid/hardware/radio/network/CellInfoLte;->cellIdentityLte:Landroid/hardware/radio/network/CellIdentityLte;

    iget-object v10, v10, Landroid/hardware/radio/network/CellIdentityLte;->mcc:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-object v10, v7, Landroid/hardware/radio/network/CellInfoLte;->cellIdentityLte:Landroid/hardware/radio/network/CellIdentityLte;

    iget-object v10, v10, Landroid/hardware/radio/network/CellIdentityLte;->mnc:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 110
    iget-object v9, v7, Landroid/hardware/radio/network/CellInfoLte;->cellIdentityLte:Landroid/hardware/radio/network/CellIdentityLte;

    iget v9, v9, Landroid/hardware/radio/network/CellIdentityLte;->tac:I

    .line 111
    .local v9, "nLac":I
    iget-object v10, v7, Landroid/hardware/radio/network/CellInfoLte;->cellIdentityLte:Landroid/hardware/radio/network/CellIdentityLte;

    iget-object v10, v10, Landroid/hardware/radio/network/CellIdentityLte;->operatorNames:Landroid/hardware/radio/network/OperatorInfo;

    iget-object v11, p0, Lcom/mediatek/internal/telephony/MtkNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v12, p0, Lcom/mediatek/internal/telephony/MtkNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v12, v12, Lcom/mediatek/internal/telephony/MtkRIL;->mInstanceId:Ljava/lang/Integer;

    .line 113
    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    invoke-direct {p0, v12}, Lcom/mediatek/internal/telephony/MtkNetworkIndication;->getSubId(I)I

    move-result v12

    .line 112
    invoke-virtual {v11, v12, v6, v8, v9}, Lcom/mediatek/internal/telephony/MtkRIL;->lookupOperatorNameForPlmnList(ILjava/lang/String;ZI)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v10, Landroid/hardware/radio/network/OperatorInfo;->alphaLong:Ljava/lang/String;

    .line 114
    iget-object v8, v7, Landroid/hardware/radio/network/CellInfoLte;->cellIdentityLte:Landroid/hardware/radio/network/CellIdentityLte;

    iget-object v8, v8, Landroid/hardware/radio/network/CellIdentityLte;->operatorNames:Landroid/hardware/radio/network/OperatorInfo;

    iget-object v10, p0, Lcom/mediatek/internal/telephony/MtkNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v11, p0, Lcom/mediatek/internal/telephony/MtkNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v11, v11, Lcom/mediatek/internal/telephony/MtkRIL;->mInstanceId:Ljava/lang/Integer;

    .line 116
    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    invoke-direct {p0, v11}, Lcom/mediatek/internal/telephony/MtkNetworkIndication;->getSubId(I)I

    move-result v11

    .line 115
    invoke-virtual {v10, v11, v6, v3, v9}, Lcom/mediatek/internal/telephony/MtkRIL;->lookupOperatorNameForPlmnList(ILjava/lang/String;ZI)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v8, Landroid/hardware/radio/network/OperatorInfo;->alphaShort:Ljava/lang/String;

    .line 117
    if-eqz v0, :cond_217

    .line 118
    iget-object v8, v7, Landroid/hardware/radio/network/CellInfoLte;->cellIdentityLte:Landroid/hardware/radio/network/CellIdentityLte;

    iget-object v8, v8, Landroid/hardware/radio/network/CellIdentityLte;->operatorNames:Landroid/hardware/radio/network/OperatorInfo;

    iget-object v10, v7, Landroid/hardware/radio/network/CellInfoLte;->cellIdentityLte:Landroid/hardware/radio/network/CellIdentityLte;

    iget-object v10, v10, Landroid/hardware/radio/network/CellIdentityLte;->operatorNames:Landroid/hardware/radio/network/OperatorInfo;

    iget-object v10, v10, Landroid/hardware/radio/network/OperatorInfo;->alphaLong:Ljava/lang/String;

    .line 119
    const-string v11, " 4G"

    invoke-virtual {v10, v11}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v8, Landroid/hardware/radio/network/OperatorInfo;->alphaLong:Ljava/lang/String;

    .line 120
    iget-object v8, v7, Landroid/hardware/radio/network/CellInfoLte;->cellIdentityLte:Landroid/hardware/radio/network/CellIdentityLte;

    iget-object v8, v8, Landroid/hardware/radio/network/CellIdentityLte;->operatorNames:Landroid/hardware/radio/network/OperatorInfo;

    iget-object v10, v7, Landroid/hardware/radio/network/CellInfoLte;->cellIdentityLte:Landroid/hardware/radio/network/CellIdentityLte;

    iget-object v10, v10, Landroid/hardware/radio/network/CellIdentityLte;->operatorNames:Landroid/hardware/radio/network/OperatorInfo;

    iget-object v10, v10, Landroid/hardware/radio/network/OperatorInfo;->alphaShort:Ljava/lang/String;

    .line 121
    invoke-virtual {v10, v11}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v8, Landroid/hardware/radio/network/OperatorInfo;->alphaShort:Ljava/lang/String;

    goto/16 :goto_217

    .line 127
    .end local v7    # "cellInfoLte":Landroid/hardware/radio/network/CellInfoLte;
    .end local v9    # "nLac":I
    :pswitch_128
    iget-object v7, v5, Landroid/hardware/radio/network/CellInfo;->ratSpecificInfo:Landroid/hardware/radio/network/CellInfoRatSpecificInfo;

    invoke-virtual {v7}, Landroid/hardware/radio/network/CellInfoRatSpecificInfo;->getWcdma()Landroid/hardware/radio/network/CellInfoWcdma;

    move-result-object v7

    .line 128
    .local v7, "cellInfoWcdma":Landroid/hardware/radio/network/CellInfoWcdma;
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, v7, Landroid/hardware/radio/network/CellInfoWcdma;->cellIdentityWcdma:Landroid/hardware/radio/network/CellIdentityWcdma;

    iget-object v10, v10, Landroid/hardware/radio/network/CellIdentityWcdma;->mcc:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-object v10, v7, Landroid/hardware/radio/network/CellInfoWcdma;->cellIdentityWcdma:Landroid/hardware/radio/network/CellIdentityWcdma;

    iget-object v10, v10, Landroid/hardware/radio/network/CellIdentityWcdma;->mnc:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 130
    iget-object v9, v7, Landroid/hardware/radio/network/CellInfoWcdma;->cellIdentityWcdma:Landroid/hardware/radio/network/CellIdentityWcdma;

    iget v9, v9, Landroid/hardware/radio/network/CellIdentityWcdma;->lac:I

    .line 131
    .restart local v9    # "nLac":I
    iget-object v10, v7, Landroid/hardware/radio/network/CellInfoWcdma;->cellIdentityWcdma:Landroid/hardware/radio/network/CellIdentityWcdma;

    iget-object v10, v10, Landroid/hardware/radio/network/CellIdentityWcdma;->operatorNames:Landroid/hardware/radio/network/OperatorInfo;

    iget-object v11, p0, Lcom/mediatek/internal/telephony/MtkNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v12, p0, Lcom/mediatek/internal/telephony/MtkNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v12, v12, Lcom/mediatek/internal/telephony/MtkRIL;->mInstanceId:Ljava/lang/Integer;

    .line 133
    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    invoke-direct {p0, v12}, Lcom/mediatek/internal/telephony/MtkNetworkIndication;->getSubId(I)I

    move-result v12

    .line 132
    invoke-virtual {v11, v12, v6, v8, v9}, Lcom/mediatek/internal/telephony/MtkRIL;->lookupOperatorNameForPlmnList(ILjava/lang/String;ZI)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v10, Landroid/hardware/radio/network/OperatorInfo;->alphaLong:Ljava/lang/String;

    .line 134
    iget-object v8, v7, Landroid/hardware/radio/network/CellInfoWcdma;->cellIdentityWcdma:Landroid/hardware/radio/network/CellIdentityWcdma;

    iget-object v8, v8, Landroid/hardware/radio/network/CellIdentityWcdma;->operatorNames:Landroid/hardware/radio/network/OperatorInfo;

    iget-object v10, p0, Lcom/mediatek/internal/telephony/MtkNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v11, p0, Lcom/mediatek/internal/telephony/MtkNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v11, v11, Lcom/mediatek/internal/telephony/MtkRIL;->mInstanceId:Ljava/lang/Integer;

    .line 136
    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    invoke-direct {p0, v11}, Lcom/mediatek/internal/telephony/MtkNetworkIndication;->getSubId(I)I

    move-result v11

    .line 135
    invoke-virtual {v10, v11, v6, v3, v9}, Lcom/mediatek/internal/telephony/MtkRIL;->lookupOperatorNameForPlmnList(ILjava/lang/String;ZI)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v8, Landroid/hardware/radio/network/OperatorInfo;->alphaShort:Ljava/lang/String;

    .line 137
    if-eqz v0, :cond_217

    .line 138
    iget-object v8, v7, Landroid/hardware/radio/network/CellInfoWcdma;->cellIdentityWcdma:Landroid/hardware/radio/network/CellIdentityWcdma;

    iget-object v8, v8, Landroid/hardware/radio/network/CellIdentityWcdma;->operatorNames:Landroid/hardware/radio/network/OperatorInfo;

    iget-object v10, v7, Landroid/hardware/radio/network/CellInfoWcdma;->cellIdentityWcdma:Landroid/hardware/radio/network/CellIdentityWcdma;

    iget-object v10, v10, Landroid/hardware/radio/network/CellIdentityWcdma;->operatorNames:Landroid/hardware/radio/network/OperatorInfo;

    iget-object v10, v10, Landroid/hardware/radio/network/OperatorInfo;->alphaLong:Ljava/lang/String;

    .line 139
    const-string v11, " 3G"

    invoke-virtual {v10, v11}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v8, Landroid/hardware/radio/network/OperatorInfo;->alphaLong:Ljava/lang/String;

    .line 140
    iget-object v8, v7, Landroid/hardware/radio/network/CellInfoWcdma;->cellIdentityWcdma:Landroid/hardware/radio/network/CellIdentityWcdma;

    iget-object v8, v8, Landroid/hardware/radio/network/CellIdentityWcdma;->operatorNames:Landroid/hardware/radio/network/OperatorInfo;

    iget-object v10, v7, Landroid/hardware/radio/network/CellInfoWcdma;->cellIdentityWcdma:Landroid/hardware/radio/network/CellIdentityWcdma;

    iget-object v10, v10, Landroid/hardware/radio/network/CellIdentityWcdma;->operatorNames:Landroid/hardware/radio/network/OperatorInfo;

    iget-object v10, v10, Landroid/hardware/radio/network/OperatorInfo;->alphaShort:Ljava/lang/String;

    .line 141
    invoke-virtual {v10, v11}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v8, Landroid/hardware/radio/network/OperatorInfo;->alphaShort:Ljava/lang/String;

    goto :goto_217

    .line 83
    .end local v7    # "cellInfoWcdma":Landroid/hardware/radio/network/CellInfoWcdma;
    .end local v9    # "nLac":I
    :pswitch_1a0
    iget-object v7, v5, Landroid/hardware/radio/network/CellInfo;->ratSpecificInfo:Landroid/hardware/radio/network/CellInfoRatSpecificInfo;

    invoke-virtual {v7}, Landroid/hardware/radio/network/CellInfoRatSpecificInfo;->getGsm()Landroid/hardware/radio/network/CellInfoGsm;

    move-result-object v7

    .line 84
    .local v7, "cellInfoGsm":Landroid/hardware/radio/network/CellInfoGsm;
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, v7, Landroid/hardware/radio/network/CellInfoGsm;->cellIdentityGsm:Landroid/hardware/radio/network/CellIdentityGsm;

    iget-object v10, v10, Landroid/hardware/radio/network/CellIdentityGsm;->mcc:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-object v10, v7, Landroid/hardware/radio/network/CellInfoGsm;->cellIdentityGsm:Landroid/hardware/radio/network/CellIdentityGsm;

    iget-object v10, v10, Landroid/hardware/radio/network/CellIdentityGsm;->mnc:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 86
    iget-object v9, v7, Landroid/hardware/radio/network/CellInfoGsm;->cellIdentityGsm:Landroid/hardware/radio/network/CellIdentityGsm;

    iget v9, v9, Landroid/hardware/radio/network/CellIdentityGsm;->lac:I

    .line 87
    .restart local v9    # "nLac":I
    iget-object v10, v7, Landroid/hardware/radio/network/CellInfoGsm;->cellIdentityGsm:Landroid/hardware/radio/network/CellIdentityGsm;

    iget-object v10, v10, Landroid/hardware/radio/network/CellIdentityGsm;->operatorNames:Landroid/hardware/radio/network/OperatorInfo;

    iget-object v11, p0, Lcom/mediatek/internal/telephony/MtkNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v12, p0, Lcom/mediatek/internal/telephony/MtkNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v12, v12, Lcom/mediatek/internal/telephony/MtkRIL;->mInstanceId:Ljava/lang/Integer;

    .line 89
    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    invoke-direct {p0, v12}, Lcom/mediatek/internal/telephony/MtkNetworkIndication;->getSubId(I)I

    move-result v12

    .line 88
    invoke-virtual {v11, v12, v6, v8, v9}, Lcom/mediatek/internal/telephony/MtkRIL;->lookupOperatorNameForPlmnList(ILjava/lang/String;ZI)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v10, Landroid/hardware/radio/network/OperatorInfo;->alphaLong:Ljava/lang/String;

    .line 90
    iget-object v8, v7, Landroid/hardware/radio/network/CellInfoGsm;->cellIdentityGsm:Landroid/hardware/radio/network/CellIdentityGsm;

    iget-object v8, v8, Landroid/hardware/radio/network/CellIdentityGsm;->operatorNames:Landroid/hardware/radio/network/OperatorInfo;

    iget-object v10, p0, Lcom/mediatek/internal/telephony/MtkNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v11, p0, Lcom/mediatek/internal/telephony/MtkNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v11, v11, Lcom/mediatek/internal/telephony/MtkRIL;->mInstanceId:Ljava/lang/Integer;

    .line 92
    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    invoke-direct {p0, v11}, Lcom/mediatek/internal/telephony/MtkNetworkIndication;->getSubId(I)I

    move-result v11

    .line 91
    invoke-virtual {v10, v11, v6, v3, v9}, Lcom/mediatek/internal/telephony/MtkRIL;->lookupOperatorNameForPlmnList(ILjava/lang/String;ZI)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v8, Landroid/hardware/radio/network/OperatorInfo;->alphaShort:Ljava/lang/String;

    .line 93
    if-eqz v0, :cond_217

    .line 94
    iget-object v8, v7, Landroid/hardware/radio/network/CellInfoGsm;->cellIdentityGsm:Landroid/hardware/radio/network/CellIdentityGsm;

    iget-object v8, v8, Landroid/hardware/radio/network/CellIdentityGsm;->operatorNames:Landroid/hardware/radio/network/OperatorInfo;

    iget-object v10, v7, Landroid/hardware/radio/network/CellInfoGsm;->cellIdentityGsm:Landroid/hardware/radio/network/CellIdentityGsm;

    iget-object v10, v10, Landroid/hardware/radio/network/CellIdentityGsm;->operatorNames:Landroid/hardware/radio/network/OperatorInfo;

    iget-object v10, v10, Landroid/hardware/radio/network/OperatorInfo;->alphaLong:Ljava/lang/String;

    .line 95
    const-string v11, " 2G"

    invoke-virtual {v10, v11}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v8, Landroid/hardware/radio/network/OperatorInfo;->alphaLong:Ljava/lang/String;

    .line 96
    iget-object v8, v7, Landroid/hardware/radio/network/CellInfoGsm;->cellIdentityGsm:Landroid/hardware/radio/network/CellIdentityGsm;

    iget-object v8, v8, Landroid/hardware/radio/network/CellIdentityGsm;->operatorNames:Landroid/hardware/radio/network/OperatorInfo;

    iget-object v10, v7, Landroid/hardware/radio/network/CellInfoGsm;->cellIdentityGsm:Landroid/hardware/radio/network/CellIdentityGsm;

    iget-object v10, v10, Landroid/hardware/radio/network/CellIdentityGsm;->operatorNames:Landroid/hardware/radio/network/OperatorInfo;

    iget-object v10, v10, Landroid/hardware/radio/network/OperatorInfo;->alphaShort:Ljava/lang/String;

    .line 97
    invoke-virtual {v10, v11}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v8, Landroid/hardware/radio/network/OperatorInfo;->alphaShort:Ljava/lang/String;

    .line 170
    .end local v7    # "cellInfoGsm":Landroid/hardware/radio/network/CellInfoGsm;
    .end local v9    # "nLac":I
    :cond_217
    :goto_217
    iget-object v7, p0, Lcom/mediatek/internal/telephony/MtkNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v7, v6}, Lcom/mediatek/internal/telephony/MtkRIL;->hidePLMN(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_237

    .line 171
    iget-object v7, p0, Lcom/mediatek/internal/telephony/MtkNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "remove this one "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/mediatek/internal/telephony/MtkRIL;->mtkRiljLog(Ljava/lang/String;)V

    .line 79
    .end local v5    # "record":Landroid/hardware/radio/network/CellInfo;
    :cond_237
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_6

    .line 175
    .end local v6    # "mccmnc":Ljava/lang/String;
    :cond_23b
    invoke-super {p0, p1, p2}, Lcom/android/internal/telephony/NetworkIndication;->networkScanResult(ILandroid/hardware/radio/network/NetworkScanResult;)V

    .line 176
    return-void

    nop

    :pswitch_data_240
    .packed-switch 0x0
        :pswitch_1a0
        :pswitch_128
        :pswitch_15
        :pswitch_af
        :pswitch_36
        :pswitch_34
    .end packed-switch
.end method
