.class public Lcom/android/server/wifi/ScanDetail;
.super Ljava/lang/Object;
.source "ScanDetail.java"


# static fields
.field private static final sBuilder:Landroid/net/wifi/ScanResult$Builder;


# instance fields
.field private mInformationElementRawData:[B

.field private volatile mNetworkDetail:Lcom/android/server/wifi/hotspot2/NetworkDetail;

.field private final mScanResult:Landroid/net/wifi/ScanResult;

.field private mSeen:J


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 46
    new-instance v0, Landroid/net/wifi/ScanResult$Builder;

    invoke-direct {v0}, Landroid/net/wifi/ScanResult$Builder;-><init>()V

    sput-object v0, Lcom/android/server/wifi/ScanDetail;->sBuilder:Landroid/net/wifi/ScanResult$Builder;

    return-void
.end method

.method public constructor <init>(Landroid/net/wifi/ScanResult;)V
    .registers 9

    .line 132
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 44
    iput-wide v0, p0, Lcom/android/server/wifi/ScanDetail;->mSeen:J

    .line 133
    iput-object p1, p0, Lcom/android/server/wifi/ScanDetail;->mScanResult:Landroid/net/wifi/ScanResult;

    .line 134
    new-instance v2, Lcom/android/server/wifi/hotspot2/NetworkDetail;

    iget-object v3, p1, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    iget-object v4, p1, Landroid/net/wifi/ScanResult;->informationElements:[Landroid/net/wifi/ScanResult$InformationElement;

    iget-object v5, p1, Landroid/net/wifi/ScanResult;->anqpLines:Ljava/util/List;

    iget v6, p1, Landroid/net/wifi/ScanResult;->frequency:I

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/android/server/wifi/hotspot2/NetworkDetail;-><init>(Ljava/lang/String;[Landroid/net/wifi/ScanResult$InformationElement;Ljava/util/List;I)V

    iput-object v2, p0, Lcom/android/server/wifi/ScanDetail;->mNetworkDetail:Lcom/android/server/wifi/hotspot2/NetworkDetail;

    .line 141
    iget-wide v2, p1, Landroid/net/wifi/ScanResult;->seen:J

    cmp-long v0, v2, v0

    if-nez v0, :cond_23

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    goto :goto_25

    :cond_23
    iget-wide v0, p1, Landroid/net/wifi/ScanResult;->seen:J

    :goto_25
    iput-wide v0, p0, Lcom/android/server/wifi/ScanDetail;->mSeen:J

    return-void
.end method

.method public constructor <init>(Landroid/net/wifi/WifiSsid;Ljava/lang/String;Ljava/lang/String;IIJJ)V
    .registers 24

    move-wide/from16 v0, p8

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v3, 0x0

    const/4 v11, 0x0

    move-object v2, p0

    move-object v4, p1

    move-object/from16 v5, p2

    move-object/from16 v6, p3

    move/from16 v7, p4

    move/from16 v8, p5

    move-wide/from16 v9, p6

    .line 124
    invoke-direct/range {v2 .. v13}, Lcom/android/server/wifi/ScanDetail;-><init>(Lcom/android/server/wifi/hotspot2/NetworkDetail;Landroid/net/wifi/WifiSsid;Ljava/lang/String;Ljava/lang/String;IIJ[Landroid/net/wifi/ScanResult$InformationElement;Ljava/util/List;[B)V

    .line 125
    iput-wide v0, p0, Lcom/android/server/wifi/ScanDetail;->mSeen:J

    .line 126
    iget-object p0, p0, Lcom/android/server/wifi/ScanDetail;->mScanResult:Landroid/net/wifi/ScanResult;

    iput-wide v0, p0, Landroid/net/wifi/ScanResult;->seen:J

    return-void
.end method

.method public constructor <init>(Lcom/android/server/wifi/ScanDetail;)V
    .registers 4

    .line 147
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 44
    iput-wide v0, p0, Lcom/android/server/wifi/ScanDetail;->mSeen:J

    .line 148
    new-instance v0, Landroid/net/wifi/ScanResult;

    iget-object v1, p1, Lcom/android/server/wifi/ScanDetail;->mScanResult:Landroid/net/wifi/ScanResult;

    invoke-direct {v0, v1}, Landroid/net/wifi/ScanResult;-><init>(Landroid/net/wifi/ScanResult;)V

    iput-object v0, p0, Lcom/android/server/wifi/ScanDetail;->mScanResult:Landroid/net/wifi/ScanResult;

    .line 149
    new-instance v0, Lcom/android/server/wifi/hotspot2/NetworkDetail;

    iget-object v1, p1, Lcom/android/server/wifi/ScanDetail;->mNetworkDetail:Lcom/android/server/wifi/hotspot2/NetworkDetail;

    invoke-direct {v0, v1}, Lcom/android/server/wifi/hotspot2/NetworkDetail;-><init>(Lcom/android/server/wifi/hotspot2/NetworkDetail;)V

    iput-object v0, p0, Lcom/android/server/wifi/ScanDetail;->mNetworkDetail:Lcom/android/server/wifi/hotspot2/NetworkDetail;

    .line 150
    iget-wide v0, p1, Lcom/android/server/wifi/ScanDetail;->mSeen:J

    iput-wide v0, p0, Lcom/android/server/wifi/ScanDetail;->mSeen:J

    .line 151
    iget-object p1, p1, Lcom/android/server/wifi/ScanDetail;->mInformationElementRawData:[B

    iput-object p1, p0, Lcom/android/server/wifi/ScanDetail;->mInformationElementRawData:[B

    return-void
.end method

.method public constructor <init>(Lcom/android/server/wifi/hotspot2/NetworkDetail;Landroid/net/wifi/WifiSsid;Ljava/lang/String;Ljava/lang/String;IIJ[Landroid/net/wifi/ScanResult$InformationElement;Ljava/util/List;[B)V
    .registers 29

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p4

    .line 54
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v3, 0x0

    .line 44
    iput-wide v3, v0, Lcom/android/server/wifi/ScanDetail;->mSeen:J

    .line 55
    iput-object v1, v0, Lcom/android/server/wifi/ScanDetail;->mNetworkDetail:Lcom/android/server/wifi/hotspot2/NetworkDetail;

    const/4 v5, 0x0

    if-eqz v1, :cond_66

    .line 69
    invoke-virtual {v1}, Lcom/android/server/wifi/hotspot2/NetworkDetail;->getHESSID()J

    move-result-wide v3

    .line 70
    invoke-virtual {v1}, Lcom/android/server/wifi/hotspot2/NetworkDetail;->getAnqpDomainID()I

    move-result v6

    .line 71
    invoke-virtual {v1}, Lcom/android/server/wifi/hotspot2/NetworkDetail;->getOsuProviders()[B

    move-result-object v7

    .line 72
    invoke-virtual {v1}, Lcom/android/server/wifi/hotspot2/NetworkDetail;->getChannelWidth()I

    move-result v8

    .line 73
    invoke-virtual {v1}, Lcom/android/server/wifi/hotspot2/NetworkDetail;->getCenterfreq0()I

    move-result v9

    .line 74
    invoke-virtual {v1}, Lcom/android/server/wifi/hotspot2/NetworkDetail;->getCenterfreq1()I

    move-result v10

    .line 75
    const-string v11, "EAP"

    .line 76
    invoke-virtual {v2, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_47

    const-string v11, "SUITE_B_192"

    .line 77
    invoke-virtual {v2, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_47

    .line 78
    invoke-virtual {v1}, Lcom/android/server/wifi/hotspot2/NetworkDetail;->isInterworking()Z

    move-result v11

    if-eqz v11, :cond_47

    .line 79
    invoke-virtual {v1}, Lcom/android/server/wifi/hotspot2/NetworkDetail;->getHSRelease()Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

    move-result-object v11

    if-eqz v11, :cond_47

    const/4 v5, 0x1

    .line 80
    :cond_47
    invoke-virtual {v1}, Lcom/android/server/wifi/hotspot2/NetworkDetail;->is80211McResponderSupport()Z

    move-result v11

    .line 81
    invoke-virtual {v1}, Lcom/android/server/wifi/hotspot2/NetworkDetail;->isIndividualTwtSupported()Z

    move-result v12

    .line 82
    invoke-virtual {v1}, Lcom/android/server/wifi/hotspot2/NetworkDetail;->is80211azNtbResponder()Z

    move-result v13

    .line 83
    invoke-virtual {v1}, Lcom/android/server/wifi/hotspot2/NetworkDetail;->isSecureHeLtfSupported()Z

    move-result v14

    .line 84
    invoke-virtual {v1}, Lcom/android/server/wifi/hotspot2/NetworkDetail;->isRangingFrameProtectionRequired()Z

    move-result v1

    move/from16 v16, v6

    move v6, v5

    move v5, v12

    move v12, v10

    move v10, v9

    move v9, v8

    move-object v8, v7

    move/from16 v7, v16

    goto :goto_72

    :cond_66
    const/4 v6, -0x1

    const/4 v7, 0x0

    move v1, v5

    move v11, v1

    move v13, v11

    move v14, v13

    move v9, v6

    move v10, v9

    move v12, v10

    move-object v8, v7

    move v6, v14

    move v7, v12

    .line 86
    :goto_72
    sget-object v15, Lcom/android/server/wifi/ScanDetail;->sBuilder:Landroid/net/wifi/ScanResult$Builder;

    invoke-virtual {v15}, Landroid/net/wifi/ScanResult$Builder;->clear()V

    move/from16 p1, v6

    move-object/from16 v6, p2

    .line 88
    invoke-virtual {v15, v6}, Landroid/net/wifi/ScanResult$Builder;->setWifiSsid(Landroid/net/wifi/WifiSsid;)Landroid/net/wifi/ScanResult$Builder;

    move-result-object v6

    move-object/from16 v15, p3

    .line 89
    invoke-virtual {v6, v15}, Landroid/net/wifi/ScanResult$Builder;->setBssid(Ljava/lang/String;)Landroid/net/wifi/ScanResult$Builder;

    move-result-object v6

    .line 90
    invoke-virtual {v6, v3, v4}, Landroid/net/wifi/ScanResult$Builder;->setHessid(J)Landroid/net/wifi/ScanResult$Builder;

    move-result-object v3

    .line 91
    invoke-virtual {v3, v7}, Landroid/net/wifi/ScanResult$Builder;->setAnqpDomainId(I)Landroid/net/wifi/ScanResult$Builder;

    move-result-object v3

    .line 92
    invoke-virtual {v3, v8}, Landroid/net/wifi/ScanResult$Builder;->setOsuProviders([B)Landroid/net/wifi/ScanResult$Builder;

    move-result-object v3

    .line 93
    invoke-virtual {v3, v2}, Landroid/net/wifi/ScanResult$Builder;->setCaps(Ljava/lang/String;)Landroid/net/wifi/ScanResult$Builder;

    move-result-object v2

    move/from16 v3, p5

    .line 94
    invoke-virtual {v2, v3}, Landroid/net/wifi/ScanResult$Builder;->setRssi(I)Landroid/net/wifi/ScanResult$Builder;

    move-result-object v2

    move/from16 v3, p6

    .line 95
    invoke-virtual {v2, v3}, Landroid/net/wifi/ScanResult$Builder;->setFrequency(I)Landroid/net/wifi/ScanResult$Builder;

    move-result-object v2

    move-wide/from16 v3, p7

    .line 96
    invoke-virtual {v2, v3, v4}, Landroid/net/wifi/ScanResult$Builder;->setTsf(J)Landroid/net/wifi/ScanResult$Builder;

    move-result-object v2

    .line 97
    invoke-virtual {v2, v5}, Landroid/net/wifi/ScanResult$Builder;->setIsTwtResponder(Z)Landroid/net/wifi/ScanResult$Builder;

    move-result-object v2

    .line 98
    invoke-virtual {v2, v13}, Landroid/net/wifi/ScanResult$Builder;->setIs80211azNtbRTTResponder(Z)Landroid/net/wifi/ScanResult$Builder;

    move-result-object v2

    .line 99
    invoke-virtual {v2, v14}, Landroid/net/wifi/ScanResult$Builder;->setSecureHeLtfSupported(Z)Landroid/net/wifi/ScanResult$Builder;

    move-result-object v2

    .line 100
    invoke-virtual {v2, v1}, Landroid/net/wifi/ScanResult$Builder;->setRangingFrameProtectionRequired(Z)Landroid/net/wifi/ScanResult$Builder;

    move-result-object v1

    .line 101
    invoke-virtual {v1}, Landroid/net/wifi/ScanResult$Builder;->build()Landroid/net/wifi/ScanResult;

    move-result-object v1

    iput-object v1, v0, Lcom/android/server/wifi/ScanDetail;->mScanResult:Landroid/net/wifi/ScanResult;

    .line 102
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, v0, Lcom/android/server/wifi/ScanDetail;->mSeen:J

    .line 103
    iput-wide v2, v1, Landroid/net/wifi/ScanResult;->seen:J

    .line 104
    iput v9, v1, Landroid/net/wifi/ScanResult;->channelWidth:I

    .line 105
    iput v10, v1, Landroid/net/wifi/ScanResult;->centerFreq0:I

    .line 106
    iput v12, v1, Landroid/net/wifi/ScanResult;->centerFreq1:I

    move-object/from16 v2, p9

    .line 107
    iput-object v2, v1, Landroid/net/wifi/ScanResult;->informationElements:[Landroid/net/wifi/ScanResult$InformationElement;

    move-object/from16 v2, p10

    .line 108
    iput-object v2, v1, Landroid/net/wifi/ScanResult;->anqpLines:Ljava/util/List;

    if-eqz v11, :cond_da

    const-wide/16 v2, 0x2

    .line 110
    invoke-virtual {v1, v2, v3}, Landroid/net/wifi/ScanResult;->setFlag(J)V

    :cond_da
    if-eqz p1, :cond_e1

    const-wide/16 v2, 0x1

    .line 113
    invoke-virtual {v1, v2, v3}, Landroid/net/wifi/ScanResult;->setFlag(J)V

    :cond_e1
    move-object/from16 v1, p11

    .line 115
    iput-object v1, v0, Lcom/android/server/wifi/ScanDetail;->mInformationElementRawData:[B

    return-void
.end method


# virtual methods
.method public getBSSIDString()Ljava/lang/String;
    .registers 2

    .line 201
    iget-object v0, p0, Lcom/android/server/wifi/ScanDetail;->mNetworkDetail:Lcom/android/server/wifi/hotspot2/NetworkDetail;

    if-nez v0, :cond_9

    iget-object p0, p0, Lcom/android/server/wifi/ScanDetail;->mScanResult:Landroid/net/wifi/ScanResult;

    iget-object p0, p0, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    return-object p0

    :cond_9
    iget-object p0, p0, Lcom/android/server/wifi/ScanDetail;->mNetworkDetail:Lcom/android/server/wifi/hotspot2/NetworkDetail;

    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/NetworkDetail;->getBSSIDString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getInformationElementRawData()[B
    .registers 1

    .line 236
    iget-object p0, p0, Lcom/android/server/wifi/ScanDetail;->mInformationElementRawData:[B

    return-object p0
.end method

.method public getNetworkDetail()Lcom/android/server/wifi/hotspot2/NetworkDetail;
    .registers 1

    .line 193
    iget-object p0, p0, Lcom/android/server/wifi/ScanDetail;->mNetworkDetail:Lcom/android/server/wifi/hotspot2/NetworkDetail;

    return-object p0
.end method

.method public getSSID()Ljava/lang/String;
    .registers 2

    .line 197
    iget-object v0, p0, Lcom/android/server/wifi/ScanDetail;->mNetworkDetail:Lcom/android/server/wifi/hotspot2/NetworkDetail;

    if-nez v0, :cond_9

    iget-object p0, p0, Lcom/android/server/wifi/ScanDetail;->mScanResult:Landroid/net/wifi/ScanResult;

    iget-object p0, p0, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    return-object p0

    :cond_9
    iget-object p0, p0, Lcom/android/server/wifi/ScanDetail;->mNetworkDetail:Lcom/android/server/wifi/hotspot2/NetworkDetail;

    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/NetworkDetail;->getSSID()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getScanResult()Landroid/net/wifi/ScanResult;
    .registers 1

    .line 189
    iget-object p0, p0, Lcom/android/server/wifi/ScanDetail;->mScanResult:Landroid/net/wifi/ScanResult;

    return-object p0
.end method

.method public getSeen()J
    .registers 3

    .line 220
    iget-wide v0, p0, Lcom/android/server/wifi/ScanDetail;->mSeen:J

    return-wide v0
.end method

.method public setSeen()J
    .registers 4

    .line 227
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/wifi/ScanDetail;->mSeen:J

    .line 228
    iget-object v2, p0, Lcom/android/server/wifi/ScanDetail;->mScanResult:Landroid/net/wifi/ScanResult;

    iput-wide v0, v2, Landroid/net/wifi/ScanResult;->seen:J

    .line 229
    iget-wide v0, p0, Lcom/android/server/wifi/ScanDetail;->mSeen:J

    return-wide v0
.end method

.method public toKeyString()Ljava/lang/String;
    .registers 3

    .line 208
    iget-object v0, p0, Lcom/android/server/wifi/ScanDetail;->mNetworkDetail:Lcom/android/server/wifi/hotspot2/NetworkDetail;

    if-eqz v0, :cond_9

    .line 210
    invoke-virtual {v0}, Lcom/android/server/wifi/hotspot2/NetworkDetail;->toKeyString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 212
    :cond_9
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/ScanDetail;->mScanResult:Landroid/net/wifi/ScanResult;

    iget-object v1, v1, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\':"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/ScanDetail;->mScanResult:Landroid/net/wifi/ScanResult;

    iget-object p0, p0, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 241
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/ScanDetail;->mScanResult:Landroid/net/wifi/ScanResult;

    iget-object v1, v1, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\'/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/ScanDetail;->mScanResult:Landroid/net/wifi/ScanResult;

    iget-object p0, p0, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
