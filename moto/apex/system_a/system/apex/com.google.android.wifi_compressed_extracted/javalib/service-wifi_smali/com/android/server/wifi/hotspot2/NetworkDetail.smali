.class public Lcom/android/server/wifi/hotspot2/NetworkDetail;
.super Ljava/lang/Object;
.source "NetworkDetail.java"


# instance fields
.field private final mANQPElements:Ljava/util/Map;

.field private mAffiliatedMloLinks:Ljava/util/List;

.field private final mAnqpDomainID:I

.field private final mAnqpOICount:I

.field private final mAnt:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

.field private final mApType6GHz:Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;

.field private final mBSSID:J

.field private final mBroadcastTwtSupported:Z

.field private final mBssColorEnabled:Z

.field private final mCapacity:I

.field private final mCenterfreq0:I

.field private final mCenterfreq1:I

.field private final mChannelUtilization:I

.field private final mChannelWidth:I

.field private mCountryCode:Ljava/lang/String;

.field private mDisabledSubchannelBitmap:[B

.field private mDtimInterval:I

.field private final mEpcsPriorityAccessSupported:Z

.field private final mExtendedCapabilities:Lcom/android/server/wifi/util/InformationElementUtil$ExtendedCapabilities;

.field private final mFilsCapable:Z

.field private final mHESSID:J

.field private final mHSRelease:Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

.field private final mIndividualTwtSupported:Z

.field private final mInternet:Z

.field private final mIs11azNtbResponder:Z

.field private final mIs11azTbResponder:Z

.field private final mIsHiddenSsid:Z

.field private final mIsRangingFrameProtectionRequired:Z

.field private final mIsSecureHeLtfSupported:Z

.field private final mMaxNumberSpatialStreams:I

.field private final mMaxRate:I

.field private final mMboAssociationDisallowedReasonCode:I

.field private final mMboCellularDataAware:Z

.field private final mMboSupported:Z

.field private mMldMacAddress:Landroid/net/MacAddress;

.field private mMloLinkId:I

.field private final mOceSupported:Z

.field private final mPrimaryFreq:I

.field private final mRestrictedTwtSupported:Z

.field private final mRoamingConsortiums:[J

.field private final mSSID:Ljava/lang/String;

.field private final mStationCount:I

.field private final mTwtRequired:Z

.field private final mWifiMode:I


# direct methods
.method public constructor <init>(Lcom/android/server/wifi/hotspot2/NetworkDetail;)V
    .registers 3

    .line 549
    iget-object v0, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mANQPElements:Ljava/util/Map;

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/hotspot2/NetworkDetail;-><init>(Lcom/android/server/wifi/hotspot2/NetworkDetail;Ljava/util/Map;)V

    return-void
.end method

.method private constructor <init>(Lcom/android/server/wifi/hotspot2/NetworkDetail;Ljava/util/Map;)V
    .registers 5

    .line 559
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 119
    iput v0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mDtimInterval:I

    const/4 v1, 0x0

    .line 175
    iput-object v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMldMacAddress:Landroid/net/MacAddress;

    .line 176
    iput v0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMloLinkId:I

    .line 177
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    iput-object v0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mAffiliatedMloLinks:Ljava/util/List;

    .line 560
    iget-object v0, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mSSID:Ljava/lang/String;

    iput-object v0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mSSID:Ljava/lang/String;

    .line 561
    iget-boolean v0, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mIsHiddenSsid:Z

    iput-boolean v0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mIsHiddenSsid:Z

    .line 562
    iget-wide v0, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mBSSID:J

    iput-wide v0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mBSSID:J

    .line 563
    iget-wide v0, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mHESSID:J

    iput-wide v0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mHESSID:J

    .line 564
    iget v0, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mStationCount:I

    iput v0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mStationCount:I

    .line 565
    iget v0, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mChannelUtilization:I

    iput v0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mChannelUtilization:I

    .line 566
    iget v0, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mCapacity:I

    iput v0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mCapacity:I

    .line 567
    iget-object v0, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mAnt:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    iput-object v0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mAnt:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    .line 568
    iget-boolean v0, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mInternet:Z

    iput-boolean v0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mInternet:Z

    .line 569
    iget-object v0, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mHSRelease:Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

    iput-object v0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mHSRelease:Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

    .line 570
    iget v0, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mAnqpDomainID:I

    iput v0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mAnqpDomainID:I

    .line 571
    iget v0, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mAnqpOICount:I

    iput v0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mAnqpOICount:I

    .line 572
    iget-object v0, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mRoamingConsortiums:[J

    iput-object v0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mRoamingConsortiums:[J

    .line 573
    new-instance v0, Lcom/android/server/wifi/util/InformationElementUtil$ExtendedCapabilities;

    iget-object v1, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mExtendedCapabilities:Lcom/android/server/wifi/util/InformationElementUtil$ExtendedCapabilities;

    invoke-direct {v0, v1}, Lcom/android/server/wifi/util/InformationElementUtil$ExtendedCapabilities;-><init>(Lcom/android/server/wifi/util/InformationElementUtil$ExtendedCapabilities;)V

    iput-object v0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mExtendedCapabilities:Lcom/android/server/wifi/util/InformationElementUtil$ExtendedCapabilities;

    .line 575
    iput-object p2, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mANQPElements:Ljava/util/Map;

    .line 576
    iget p2, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mChannelWidth:I

    iput p2, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mChannelWidth:I

    .line 577
    iget p2, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mPrimaryFreq:I

    iput p2, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mPrimaryFreq:I

    .line 578
    iget p2, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mCenterfreq0:I

    iput p2, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mCenterfreq0:I

    .line 579
    iget p2, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mCenterfreq1:I

    iput p2, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mCenterfreq1:I

    .line 580
    iget p2, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mDtimInterval:I

    iput p2, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mDtimInterval:I

    .line 581
    iget-object p2, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mCountryCode:Ljava/lang/String;

    iput-object p2, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mCountryCode:Ljava/lang/String;

    .line 582
    iget p2, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mWifiMode:I

    iput p2, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mWifiMode:I

    .line 583
    iget p2, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMaxRate:I

    iput p2, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMaxRate:I

    .line 584
    iget p2, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMaxNumberSpatialStreams:I

    iput p2, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMaxNumberSpatialStreams:I

    .line 585
    iget-boolean p2, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMboSupported:Z

    iput-boolean p2, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMboSupported:Z

    .line 586
    iget-boolean p2, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMboCellularDataAware:Z

    iput-boolean p2, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMboCellularDataAware:Z

    .line 587
    iget-boolean p2, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mOceSupported:Z

    iput-boolean p2, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mOceSupported:Z

    .line 588
    iget p2, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMboAssociationDisallowedReasonCode:I

    iput p2, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMboAssociationDisallowedReasonCode:I

    .line 589
    iget-boolean p2, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mTwtRequired:Z

    iput-boolean p2, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mTwtRequired:Z

    .line 590
    iget-boolean p2, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mIndividualTwtSupported:Z

    iput-boolean p2, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mIndividualTwtSupported:Z

    .line 591
    iget-boolean p2, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mBroadcastTwtSupported:Z

    iput-boolean p2, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mBroadcastTwtSupported:Z

    .line 592
    iget-boolean p2, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mRestrictedTwtSupported:Z

    iput-boolean p2, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mRestrictedTwtSupported:Z

    .line 593
    iget-boolean p2, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mEpcsPriorityAccessSupported:Z

    iput-boolean p2, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mEpcsPriorityAccessSupported:Z

    .line 594
    iget-boolean p2, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mFilsCapable:Z

    iput-boolean p2, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mFilsCapable:Z

    .line 595
    iget-object p2, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mApType6GHz:Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;

    iput-object p2, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mApType6GHz:Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;

    .line 596
    iget-boolean p2, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mIs11azNtbResponder:Z

    iput-boolean p2, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mIs11azNtbResponder:Z

    .line 597
    iget-boolean p2, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mIs11azTbResponder:Z

    iput-boolean p2, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mIs11azTbResponder:Z

    .line 598
    iget-boolean p2, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mIsSecureHeLtfSupported:Z

    iput-boolean p2, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mIsSecureHeLtfSupported:Z

    .line 599
    iget-boolean p2, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mIsRangingFrameProtectionRequired:Z

    iput-boolean p2, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mIsRangingFrameProtectionRequired:Z

    .line 600
    iget-boolean p1, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mBssColorEnabled:Z

    iput-boolean p1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mBssColorEnabled:Z

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;[Landroid/net/wifi/ScanResult$InformationElement;Ljava/util/List;I)V
    .registers 32

    move-object/from16 v1, p0

    .line 183
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    const/4 v3, -0x1

    .line 119
    iput v3, v1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mDtimInterval:I

    const/4 v4, 0x0

    .line 175
    iput-object v4, v1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMldMacAddress:Landroid/net/MacAddress;

    .line 176
    iput v3, v1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMloLinkId:I

    .line 177
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    iput-object v0, v1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mAffiliatedMloLinks:Ljava/util/List;

    const/4 v5, 0x0

    if-nez p2, :cond_17

    .line 185
    new-array v0, v5, [Landroid/net/wifi/ScanResult$InformationElement;

    goto :goto_19

    :cond_17
    move-object/from16 v0, p2

    .line 188
    :goto_19
    invoke-static/range {p1 .. p1}, Lcom/android/server/wifi/hotspot2/Utils;->parseMac(Ljava/lang/String;)J

    move-result-wide v6

    iput-wide v6, v1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mBSSID:J

    .line 194
    new-instance v6, Lcom/android/server/wifi/util/InformationElementUtil$BssLoad;

    invoke-direct {v6}, Lcom/android/server/wifi/util/InformationElementUtil$BssLoad;-><init>()V

    .line 196
    new-instance v7, Lcom/android/server/wifi/util/InformationElementUtil$Interworking;

    invoke-direct {v7}, Lcom/android/server/wifi/util/InformationElementUtil$Interworking;-><init>()V

    .line 199
    new-instance v8, Lcom/android/server/wifi/util/InformationElementUtil$RoamingConsortium;

    invoke-direct {v8}, Lcom/android/server/wifi/util/InformationElementUtil$RoamingConsortium;-><init>()V

    .line 202
    new-instance v9, Lcom/android/server/wifi/util/InformationElementUtil$Vsa;

    invoke-direct {v9}, Lcom/android/server/wifi/util/InformationElementUtil$Vsa;-><init>()V

    .line 204
    new-instance v10, Lcom/android/server/wifi/util/InformationElementUtil$HtOperation;

    invoke-direct {v10}, Lcom/android/server/wifi/util/InformationElementUtil$HtOperation;-><init>()V

    .line 205
    new-instance v11, Lcom/android/server/wifi/util/InformationElementUtil$VhtOperation;

    invoke-direct {v11}, Lcom/android/server/wifi/util/InformationElementUtil$VhtOperation;-><init>()V

    .line 207
    new-instance v12, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;

    invoke-direct {v12}, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;-><init>()V

    .line 208
    new-instance v13, Lcom/android/server/wifi/util/InformationElementUtil$EhtOperation;

    invoke-direct {v13}, Lcom/android/server/wifi/util/InformationElementUtil$EhtOperation;-><init>()V

    .line 211
    new-instance v14, Lcom/android/server/wifi/util/InformationElementUtil$HtCapabilities;

    invoke-direct {v14}, Lcom/android/server/wifi/util/InformationElementUtil$HtCapabilities;-><init>()V

    .line 213
    new-instance v15, Lcom/android/server/wifi/util/InformationElementUtil$VhtCapabilities;

    invoke-direct {v15}, Lcom/android/server/wifi/util/InformationElementUtil$VhtCapabilities;-><init>()V

    .line 215
    new-instance v5, Lcom/android/server/wifi/util/InformationElementUtil$HeCapabilities;

    invoke-direct {v5}, Lcom/android/server/wifi/util/InformationElementUtil$HeCapabilities;-><init>()V

    .line 217
    new-instance v3, Lcom/android/server/wifi/util/InformationElementUtil$EhtCapabilities;

    invoke-direct {v3}, Lcom/android/server/wifi/util/InformationElementUtil$EhtCapabilities;-><init>()V

    .line 219
    new-instance v4, Lcom/android/server/wifi/util/InformationElementUtil$Rnr;

    invoke-direct {v4}, Lcom/android/server/wifi/util/InformationElementUtil$Rnr;-><init>()V

    .line 221
    new-instance v2, Lcom/android/server/wifi/util/InformationElementUtil$MultiLink;

    invoke-direct {v2}, Lcom/android/server/wifi/util/InformationElementUtil$MultiLink;-><init>()V

    .line 223
    new-instance v1, Lcom/android/server/wifi/util/InformationElementUtil$ExtendedCapabilities;

    invoke-direct {v1}, Lcom/android/server/wifi/util/InformationElementUtil$ExtendedCapabilities;-><init>()V

    move-object/from16 p2, v6

    .line 226
    new-instance v6, Lcom/android/server/wifi/util/InformationElementUtil$Country;

    invoke-direct {v6}, Lcom/android/server/wifi/util/InformationElementUtil$Country;-><init>()V

    move-object/from16 v16, v6

    .line 229
    new-instance v6, Lcom/android/server/wifi/util/InformationElementUtil$TrafficIndicationMap;

    invoke-direct {v6}, Lcom/android/server/wifi/util/InformationElementUtil$TrafficIndicationMap;-><init>()V

    move-object/from16 v17, v6

    .line 232
    new-instance v6, Lcom/android/server/wifi/util/InformationElementUtil$SupportedRates;

    invoke-direct {v6}, Lcom/android/server/wifi/util/InformationElementUtil$SupportedRates;-><init>()V

    move-object/from16 v18, v6

    .line 234
    new-instance v6, Lcom/android/server/wifi/util/InformationElementUtil$SupportedRates;

    invoke-direct {v6}, Lcom/android/server/wifi/util/InformationElementUtil$SupportedRates;-><init>()V

    move-object/from16 v19, v14

    .line 237
    new-instance v14, Lcom/android/server/wifi/util/InformationElementUtil$Rsnxe;

    invoke-direct {v14}, Lcom/android/server/wifi/util/InformationElementUtil$Rsnxe;-><init>()V

    move-object/from16 v20, v6

    .line 241
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v21, v10

    .line 243
    :try_start_96
    array-length v10, v0
    :try_end_97
    .catch Ljava/lang/IllegalArgumentException; {:try_start_96 .. :try_end_97} :catch_208
    .catch Ljava/nio/BufferUnderflowException; {:try_start_96 .. :try_end_97} :catch_208
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_96 .. :try_end_97} :catch_208

    move-object/from16 v22, v0

    const/4 v0, 0x0

    const/16 v23, 0x0

    :goto_9c
    if-ge v0, v10, :cond_1ee

    move/from16 v24, v0

    :try_start_a0
    aget-object v0, v22, v24

    move/from16 v25, v10

    .line 244
    iget v10, v0, Landroid/net/wifi/ScanResult$InformationElement;->id:I

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 245
    iget v10, v0, Landroid/net/wifi/ScanResult$InformationElement;->id:I

    sparse-switch v10, :sswitch_data_4a6

    move-object/from16 v26, v6

    :goto_b4
    move-object/from16 v10, v20

    move-object/from16 v6, v21

    :goto_b8
    move-object/from16 v20, v2

    :goto_ba
    move-object/from16 v2, p2

    :goto_bc
    move-object/from16 p2, v3

    :goto_be
    move-object/from16 v3, v17

    :goto_c0
    move-object/from16 v17, v4

    move-object/from16 v4, v18

    goto/16 :goto_1d6

    .line 292
    :sswitch_c6
    iget v10, v0, Landroid/net/wifi/ScanResult$InformationElement;->idExt:I
    :try_end_c8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a0 .. :try_end_c8} :catch_ff
    .catch Ljava/nio/BufferUnderflowException; {:try_start_a0 .. :try_end_c8} :catch_ff
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_a0 .. :try_end_c8} :catch_ff

    move-object/from16 v26, v6

    const/16 v6, 0x23

    if-eq v10, v6, :cond_fb

    const/16 v6, 0x24

    if-eq v10, v6, :cond_f7

    packed-switch v10, :pswitch_data_4ec

    goto :goto_b4

    .line 303
    :pswitch_d6
    :try_start_d6
    invoke-virtual {v3, v0}, Lcom/android/server/wifi/util/InformationElementUtil$EhtCapabilities;->from(Landroid/net/wifi/ScanResult$InformationElement;)V

    goto :goto_b4

    :catch_da
    move-exception v0

    :goto_db
    move-object/from16 v10, v20

    move-object/from16 v6, v21

    :goto_df
    move-object/from16 v20, v2

    :goto_e1
    move-object/from16 v2, p2

    :goto_e3
    move-object/from16 p2, v3

    :goto_e5
    move-object/from16 v3, v17

    :goto_e7
    move-object/from16 v17, v4

    move-object/from16 v4, v18

    :goto_eb
    move-object/from16 v18, v5

    goto/16 :goto_21f

    .line 306
    :pswitch_ef
    invoke-virtual {v2, v0}, Lcom/android/server/wifi/util/InformationElementUtil$MultiLink;->from(Landroid/net/wifi/ScanResult$InformationElement;)V

    goto :goto_b4

    .line 300
    :pswitch_f3
    invoke-virtual {v13, v0}, Lcom/android/server/wifi/util/InformationElementUtil$EhtOperation;->from(Landroid/net/wifi/ScanResult$InformationElement;)V

    goto :goto_b4

    .line 294
    :cond_f7
    invoke-virtual {v12, v0}, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->from(Landroid/net/wifi/ScanResult$InformationElement;)V

    goto :goto_b4

    .line 297
    :cond_fb
    invoke-virtual {v5, v0}, Lcom/android/server/wifi/util/InformationElementUtil$HeCapabilities;->from(Landroid/net/wifi/ScanResult$InformationElement;)V

    goto :goto_b4

    :catch_ff
    move-exception v0

    move-object/from16 v26, v6

    goto :goto_db

    :sswitch_103
    move-object/from16 v26, v6

    .line 313
    invoke-virtual {v14, v0}, Lcom/android/server/wifi/util/InformationElementUtil$Rsnxe;->from(Landroid/net/wifi/ScanResult$InformationElement;)V

    goto :goto_b4

    :sswitch_109
    move-object/from16 v26, v6

    .line 271
    invoke-virtual {v9, v0}, Lcom/android/server/wifi/util/InformationElementUtil$Vsa;->from(Landroid/net/wifi/ScanResult$InformationElement;)V

    goto :goto_b4

    :sswitch_10f
    move-object/from16 v26, v6

    .line 289
    invoke-virtual {v4, v0}, Lcom/android/server/wifi/util/InformationElementUtil$Rnr;->from(Landroid/net/wifi/ScanResult$InformationElement;)V

    goto :goto_b4

    :sswitch_115
    move-object/from16 v26, v6

    .line 256
    invoke-virtual {v11, v0}, Lcom/android/server/wifi/util/InformationElementUtil$VhtOperation;->from(Landroid/net/wifi/ScanResult$InformationElement;)V

    goto :goto_b4

    :sswitch_11b
    move-object/from16 v26, v6

    .line 262
    invoke-virtual {v15, v0}, Lcom/android/server/wifi/util/InformationElementUtil$VhtCapabilities;->from(Landroid/net/wifi/ScanResult$InformationElement;)V

    goto :goto_b4

    :sswitch_121
    move-object/from16 v26, v6

    .line 274
    invoke-virtual {v1, v0}, Lcom/android/server/wifi/util/InformationElementUtil$ExtendedCapabilities;->from(Landroid/net/wifi/ScanResult$InformationElement;)V

    goto :goto_b4

    :sswitch_127
    move-object/from16 v26, v6

    .line 268
    invoke-virtual {v8, v0}, Lcom/android/server/wifi/util/InformationElementUtil$RoamingConsortium;->from(Landroid/net/wifi/ScanResult$InformationElement;)V

    goto :goto_b4

    :sswitch_12d
    move-object/from16 v26, v6

    .line 265
    invoke-virtual {v7, v0}, Lcom/android/server/wifi/util/InformationElementUtil$Interworking;->from(Landroid/net/wifi/ScanResult$InformationElement;)V
    :try_end_132
    .catch Ljava/lang/IllegalArgumentException; {:try_start_d6 .. :try_end_132} :catch_da
    .catch Ljava/nio/BufferUnderflowException; {:try_start_d6 .. :try_end_132} :catch_da
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_d6 .. :try_end_132} :catch_da

    goto :goto_b4

    :sswitch_133
    move-object/from16 v26, v6

    move-object/from16 v6, v21

    .line 253
    :try_start_137
    invoke-virtual {v6, v0}, Lcom/android/server/wifi/util/InformationElementUtil$HtOperation;->from(Landroid/net/wifi/ScanResult$InformationElement;)V
    :try_end_13a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_137 .. :try_end_13a} :catch_13e
    .catch Ljava/nio/BufferUnderflowException; {:try_start_137 .. :try_end_13a} :catch_13e
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_137 .. :try_end_13a} :catch_13e

    move-object/from16 v10, v20

    goto/16 :goto_b8

    :catch_13e
    move-exception v0

    move-object/from16 v10, v20

    goto :goto_df

    :sswitch_142
    move-object/from16 v26, v6

    move-object/from16 v10, v20

    move-object/from16 v6, v21

    .line 286
    :try_start_148
    invoke-virtual {v10, v0}, Lcom/android/server/wifi/util/InformationElementUtil$SupportedRates;->from(Landroid/net/wifi/ScanResult$InformationElement;)V
    :try_end_14b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_148 .. :try_end_14b} :catch_14d
    .catch Ljava/nio/BufferUnderflowException; {:try_start_148 .. :try_end_14b} :catch_14d
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_148 .. :try_end_14b} :catch_14d

    goto/16 :goto_b8

    :catch_14d
    move-exception v0

    goto :goto_df

    :sswitch_14f
    move-object/from16 v26, v6

    move-object/from16 v10, v20

    move-object/from16 v6, v21

    move-object/from16 v20, v2

    move-object/from16 v2, v19

    .line 259
    :try_start_159
    invoke-virtual {v2, v0}, Lcom/android/server/wifi/util/InformationElementUtil$HtCapabilities;->from(Landroid/net/wifi/ScanResult$InformationElement;)V
    :try_end_15c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_159 .. :try_end_15c} :catch_160
    .catch Ljava/nio/BufferUnderflowException; {:try_start_159 .. :try_end_15c} :catch_160
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_159 .. :try_end_15c} :catch_160

    move-object/from16 v19, v2

    goto/16 :goto_ba

    :catch_160
    move-exception v0

    move-object/from16 v19, v2

    goto/16 :goto_e1

    :sswitch_165
    move-object/from16 v26, v6

    move-object/from16 v10, v20

    move-object/from16 v6, v21

    move-object/from16 v20, v2

    move-object/from16 v2, p2

    .line 250
    :try_start_16f
    invoke-virtual {v2, v0}, Lcom/android/server/wifi/util/InformationElementUtil$BssLoad;->from(Landroid/net/wifi/ScanResult$InformationElement;)V
    :try_end_172
    .catch Ljava/lang/IllegalArgumentException; {:try_start_16f .. :try_end_172} :catch_174
    .catch Ljava/nio/BufferUnderflowException; {:try_start_16f .. :try_end_172} :catch_174
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_16f .. :try_end_172} :catch_174

    goto/16 :goto_bc

    :catch_174
    move-exception v0

    goto/16 :goto_e3

    :sswitch_177
    move-object/from16 v26, v6

    move-object/from16 v10, v20

    move-object/from16 v6, v21

    move-object/from16 v20, v2

    move-object/from16 v2, p2

    move-object/from16 p2, v3

    move-object/from16 v3, v16

    .line 277
    :try_start_185
    invoke-virtual {v3, v0}, Lcom/android/server/wifi/util/InformationElementUtil$Country;->from(Landroid/net/wifi/ScanResult$InformationElement;)V
    :try_end_188
    .catch Ljava/lang/IllegalArgumentException; {:try_start_185 .. :try_end_188} :catch_18c
    .catch Ljava/nio/BufferUnderflowException; {:try_start_185 .. :try_end_188} :catch_18c
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_185 .. :try_end_188} :catch_18c

    move-object/from16 v16, v3

    goto/16 :goto_be

    :catch_18c
    move-exception v0

    move-object/from16 v16, v3

    goto/16 :goto_e5

    :sswitch_191
    move-object/from16 v26, v6

    move-object/from16 v10, v20

    move-object/from16 v6, v21

    move-object/from16 v20, v2

    move-object/from16 v2, p2

    move-object/from16 p2, v3

    move-object/from16 v3, v17

    .line 280
    :try_start_19f
    invoke-virtual {v3, v0}, Lcom/android/server/wifi/util/InformationElementUtil$TrafficIndicationMap;->from(Landroid/net/wifi/ScanResult$InformationElement;)V
    :try_end_1a2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_19f .. :try_end_1a2} :catch_1a4
    .catch Ljava/nio/BufferUnderflowException; {:try_start_19f .. :try_end_1a2} :catch_1a4
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_19f .. :try_end_1a2} :catch_1a4

    goto/16 :goto_c0

    :catch_1a4
    move-exception v0

    goto/16 :goto_e7

    :sswitch_1a7
    move-object/from16 v26, v6

    move-object/from16 v10, v20

    move-object/from16 v6, v21

    move-object/from16 v20, v2

    move-object/from16 v2, p2

    move-object/from16 p2, v3

    move-object/from16 v3, v17

    move-object/from16 v17, v4

    move-object/from16 v4, v18

    .line 283
    :try_start_1b9
    invoke-virtual {v4, v0}, Lcom/android/server/wifi/util/InformationElementUtil$SupportedRates;->from(Landroid/net/wifi/ScanResult$InformationElement;)V

    goto :goto_1d6

    :catch_1bd
    move-exception v0

    goto/16 :goto_eb

    :sswitch_1c0
    move-object/from16 v26, v6

    move-object/from16 v10, v20

    move-object/from16 v6, v21

    move-object/from16 v20, v2

    move-object/from16 v2, p2

    move-object/from16 p2, v3

    move-object/from16 v3, v17

    move-object/from16 v17, v4

    move-object/from16 v4, v18

    .line 247
    iget-object v0, v0, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B
    :try_end_1d4
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1b9 .. :try_end_1d4} :catch_1bd
    .catch Ljava/nio/BufferUnderflowException; {:try_start_1b9 .. :try_end_1d4} :catch_1bd
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_1b9 .. :try_end_1d4} :catch_1bd

    move-object/from16 v23, v0

    :goto_1d6
    add-int/lit8 v0, v24, 0x1

    move-object/from16 v18, v4

    move-object/from16 v21, v6

    move-object/from16 v4, v17

    move-object/from16 v6, v26

    move-object/from16 v17, v3

    move-object/from16 v3, p2

    move-object/from16 p2, v2

    move-object/from16 v2, v20

    move-object/from16 v20, v10

    move/from16 v10, v25

    goto/16 :goto_9c

    :cond_1ee
    move-object/from16 v26, v6

    move-object/from16 v10, v20

    move-object/from16 v6, v21

    move-object/from16 v20, v2

    move-object/from16 v2, p2

    move-object/from16 p2, v3

    move-object/from16 v3, v17

    move-object/from16 v17, v4

    move-object/from16 v4, v18

    move-object/from16 v18, v5

    move-object/from16 v21, v12

    const/4 v0, 0x0

    :goto_205
    move-object/from16 v5, v23

    goto :goto_237

    :catch_208
    move-exception v0

    move-object/from16 v26, v6

    move-object/from16 v10, v20

    move-object/from16 v6, v21

    move-object/from16 v20, v2

    move-object/from16 v2, p2

    move-object/from16 p2, v3

    move-object/from16 v3, v17

    move-object/from16 v17, v4

    move-object/from16 v4, v18

    move-object/from16 v18, v5

    const/16 v23, 0x0

    .line 321
    :goto_21f
    new-instance v5, Ljava/lang/StringBuilder;

    move-object/from16 v21, v12

    const-string v12, "Caught "

    invoke-direct {v5, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v12, "NetworkDetail"

    invoke-static {v12, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v23, :cond_49e

    goto :goto_205

    :goto_237
    if-eqz v5, :cond_284

    .line 336
    sget-object v22, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    const/16 v23, 0x1

    invoke-virtual/range {v22 .. v22}, Ljava/nio/charset/Charset;->newDecoder()Ljava/nio/charset/CharsetDecoder;

    move-result-object v12

    move-object/from16 v22, v0

    .line 338
    :try_start_243
    invoke-static {v5}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v12, v0}, Ljava/nio/charset/CharsetDecoder;->decode(Ljava/nio/ByteBuffer;)Ljava/nio/CharBuffer;

    move-result-object v0

    .line 339
    invoke-virtual {v0}, Ljava/nio/CharBuffer;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_24f
    .catch Ljava/nio/charset/CharacterCodingException; {:try_start_243 .. :try_end_24f} :catch_250

    goto :goto_251

    :catch_250
    const/4 v0, 0x0

    :goto_251
    if-nez v0, :cond_26a

    .line 346
    invoke-virtual {v1}, Lcom/android/server/wifi/util/InformationElementUtil$ExtendedCapabilities;->isStrictUtf8()Z

    move-result v0

    if-eqz v0, :cond_263

    if-nez v22, :cond_25c

    goto :goto_263

    .line 347
    :cond_25c
    const-string v0, "Failed to decode SSID in dubious IE string"

    invoke-static {v0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    .line 350
    :cond_263
    :goto_263
    new-instance v0, Ljava/lang/String;

    sget-object v12, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;

    invoke-direct {v0, v5, v12}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 354
    :cond_26a
    array-length v12, v5

    move-object/from16 v22, v0

    const/4 v0, 0x0

    :goto_26e
    if-ge v0, v12, :cond_27d

    aget-byte v24, v5, v0

    if-eqz v24, :cond_27a

    const/4 v5, 0x0

    move-object/from16 v12, p0

    move-object/from16 v0, v22

    goto :goto_28a

    :cond_27a
    add-int/lit8 v0, v0, 0x1

    goto :goto_26e

    :cond_27d
    move-object/from16 v12, p0

    move-object/from16 v0, v22

    move/from16 v5, v23

    goto :goto_28a

    :cond_284
    const/16 v23, 0x1

    const/4 v0, 0x0

    const/4 v5, 0x0

    move-object/from16 v12, p0

    .line 362
    :goto_28a
    iput-object v0, v12, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mSSID:Ljava/lang/String;

    move-object/from16 v24, v14

    move-object/from16 v22, v15

    .line 363
    iget-wide v14, v7, Lcom/android/server/wifi/util/InformationElementUtil$Interworking;->hessid:J

    iput-wide v14, v12, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mHESSID:J

    .line 364
    iput-boolean v5, v12, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mIsHiddenSsid:Z

    .line 365
    iget v0, v2, Lcom/android/server/wifi/util/InformationElementUtil$BssLoad;->stationCount:I

    iput v0, v12, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mStationCount:I

    .line 366
    iget v0, v2, Lcom/android/server/wifi/util/InformationElementUtil$BssLoad;->channelUtilization:I

    iput v0, v12, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mChannelUtilization:I

    .line 367
    iget v0, v2, Lcom/android/server/wifi/util/InformationElementUtil$BssLoad;->capacity:I

    iput v0, v12, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mCapacity:I

    .line 368
    iget-object v0, v7, Lcom/android/server/wifi/util/InformationElementUtil$Interworking;->ant:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    iput-object v0, v12, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mAnt:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    .line 369
    iget-boolean v0, v7, Lcom/android/server/wifi/util/InformationElementUtil$Interworking;->internet:Z

    iput-boolean v0, v12, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mInternet:Z

    .line 370
    iget-object v0, v9, Lcom/android/server/wifi/util/InformationElementUtil$Vsa;->hsRelease:Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

    iput-object v0, v12, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mHSRelease:Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

    .line 371
    iget v0, v9, Lcom/android/server/wifi/util/InformationElementUtil$Vsa;->anqpDomainID:I

    iput v0, v12, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mAnqpDomainID:I

    .line 372
    iget-boolean v0, v9, Lcom/android/server/wifi/util/InformationElementUtil$Vsa;->IsMboCapable:Z

    iput-boolean v0, v12, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMboSupported:Z

    .line 373
    iget-boolean v0, v9, Lcom/android/server/wifi/util/InformationElementUtil$Vsa;->IsMboApCellularDataAware:Z

    iput-boolean v0, v12, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMboCellularDataAware:Z

    .line 374
    iget-boolean v0, v9, Lcom/android/server/wifi/util/InformationElementUtil$Vsa;->IsOceCapable:Z

    iput-boolean v0, v12, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mOceSupported:Z

    .line 375
    iget v0, v9, Lcom/android/server/wifi/util/InformationElementUtil$Vsa;->mboAssociationDisallowedReasonCode:I

    iput v0, v12, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMboAssociationDisallowedReasonCode:I

    .line 376
    iget v0, v8, Lcom/android/server/wifi/util/InformationElementUtil$RoamingConsortium;->anqpOICount:I

    iput v0, v12, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mAnqpOICount:I

    .line 377
    invoke-virtual {v8}, Lcom/android/server/wifi/util/InformationElementUtil$RoamingConsortium;->getRoamingConsortiums()[J

    move-result-object v0

    iput-object v0, v12, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mRoamingConsortiums:[J

    .line 378
    iput-object v1, v12, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mExtendedCapabilities:Lcom/android/server/wifi/util/InformationElementUtil$ExtendedCapabilities;

    const/4 v2, 0x0

    .line 379
    iput-object v2, v12, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mANQPElements:Ljava/util/Map;

    move/from16 v2, p4

    .line 381
    iput v2, v12, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mPrimaryFreq:I

    .line 382
    invoke-virtual/range {v21 .. v21}, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->isTwtRequired()Z

    move-result v0

    iput-boolean v0, v12, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mTwtRequired:Z

    .line 383
    invoke-virtual/range {v18 .. v18}, Lcom/android/server/wifi/util/InformationElementUtil$HeCapabilities;->isTwtResponderSupported()Z

    move-result v0

    iput-boolean v0, v12, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mIndividualTwtSupported:Z

    .line 384
    invoke-virtual/range {v18 .. v18}, Lcom/android/server/wifi/util/InformationElementUtil$HeCapabilities;->isBroadcastTwtSupported()Z

    move-result v0

    iput-boolean v0, v12, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mBroadcastTwtSupported:Z

    .line 385
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/wifi/util/InformationElementUtil$EhtCapabilities;->isRestrictedTwtSupported()Z

    move-result v0

    iput-boolean v0, v12, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mRestrictedTwtSupported:Z

    .line 386
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/wifi/util/InformationElementUtil$EhtCapabilities;->isEpcsPriorityAccessSupported()Z

    move-result v0

    iput-boolean v0, v12, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mEpcsPriorityAccessSupported:Z

    .line 387
    invoke-virtual {v1}, Lcom/android/server/wifi/util/InformationElementUtil$ExtendedCapabilities;->isFilsCapable()Z

    move-result v0

    iput-boolean v0, v12, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mFilsCapable:Z

    .line 388
    invoke-virtual/range {v21 .. v21}, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->getApType6GHz()Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;

    move-result-object v0

    iput-object v0, v12, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mApType6GHz:Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;

    .line 389
    invoke-virtual {v1}, Lcom/android/server/wifi/util/InformationElementUtil$ExtendedCapabilities;->is80211azNtbResponder()Z

    move-result v0

    iput-boolean v0, v12, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mIs11azNtbResponder:Z

    .line 390
    invoke-virtual {v1}, Lcom/android/server/wifi/util/InformationElementUtil$ExtendedCapabilities;->is80211azTbResponder()Z

    move-result v0

    iput-boolean v0, v12, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mIs11azTbResponder:Z

    .line 394
    invoke-virtual/range {v24 .. v24}, Lcom/android/server/wifi/util/InformationElementUtil$Rsnxe;->isSecureHeLtfSupported()Z

    move-result v0

    iput-boolean v0, v12, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mIsSecureHeLtfSupported:Z

    .line 395
    invoke-virtual/range {v24 .. v24}, Lcom/android/server/wifi/util/InformationElementUtil$Rsnxe;->isRangingFrameProtectionRequired()Z

    move-result v0

    iput-boolean v0, v12, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mIsRangingFrameProtectionRequired:Z

    .line 396
    invoke-virtual/range {v21 .. v21}, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->isBssColorEnabled()Z

    move-result v0

    iput-boolean v0, v12, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mBssColorEnabled:Z

    .line 399
    invoke-virtual {v13}, Lcom/android/server/wifi/util/InformationElementUtil$EhtOperation;->isEhtOperationInfoPresent()Z

    move-result v0

    if-eqz v0, :cond_33b

    .line 400
    invoke-static {v2}, Landroid/net/wifi/ScanResult;->toBand(I)I

    move-result v0

    .line 401
    invoke-virtual {v13}, Lcom/android/server/wifi/util/InformationElementUtil$EhtOperation;->getChannelWidth()I

    move-result v1

    .line 402
    invoke-virtual {v13, v0}, Lcom/android/server/wifi/util/InformationElementUtil$EhtOperation;->getCenterFreq0(I)I

    move-result v5

    .line 403
    invoke-virtual {v13, v0}, Lcom/android/server/wifi/util/InformationElementUtil$EhtOperation;->getCenterFreq1(I)I

    move-result v0

    .line 404
    invoke-virtual {v13}, Lcom/android/server/wifi/util/InformationElementUtil$EhtOperation;->getDisabledSubchannelBitmap()[B

    move-result-object v7

    iput-object v7, v12, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mDisabledSubchannelBitmap:[B

    :goto_339
    const/4 v7, -0x1

    goto :goto_33f

    :cond_33b
    move v5, v2

    const/4 v0, 0x0

    const/4 v1, -0x1

    goto :goto_339

    :goto_33f
    if-ne v1, v7, :cond_359

    .line 411
    invoke-virtual/range {v21 .. v21}, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->isPresent()Z

    move-result v7

    if-eqz v7, :cond_359

    .line 413
    invoke-virtual/range {v21 .. v21}, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->is6GhzInfoPresent()Z

    move-result v7

    if-eqz v7, :cond_35b

    .line 414
    invoke-virtual/range {v21 .. v21}, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->getChannelWidth()I

    move-result v1

    .line 415
    invoke-virtual/range {v21 .. v21}, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->getCenterFreq0()I

    move-result v5

    .line 416
    invoke-virtual/range {v21 .. v21}, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->getCenterFreq1()I

    move-result v0

    :cond_359
    :goto_359
    const/4 v7, -0x1

    goto :goto_369

    .line 417
    :cond_35b
    invoke-virtual/range {v21 .. v21}, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->isVhtInfoPresent()Z

    move-result v7

    if-eqz v7, :cond_359

    .line 419
    invoke-virtual/range {v21 .. v21}, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->getVhtInfoElement()Landroid/net/wifi/ScanResult$InformationElement;

    move-result-object v7

    invoke-virtual {v11, v7}, Lcom/android/server/wifi/util/InformationElementUtil$VhtOperation;->from(Landroid/net/wifi/ScanResult$InformationElement;)V

    goto :goto_359

    :goto_369
    if-ne v1, v7, :cond_37f

    .line 427
    invoke-virtual {v11}, Lcom/android/server/wifi/util/InformationElementUtil$VhtOperation;->isPresent()Z

    move-result v8

    if-eqz v8, :cond_37f

    .line 428
    invoke-virtual {v11}, Lcom/android/server/wifi/util/InformationElementUtil$VhtOperation;->getChannelWidth()I

    move-result v1

    if-eq v1, v7, :cond_37f

    .line 430
    invoke-virtual {v11}, Lcom/android/server/wifi/util/InformationElementUtil$VhtOperation;->getCenterFreq0()I

    move-result v5

    .line 431
    invoke-virtual {v11}, Lcom/android/server/wifi/util/InformationElementUtil$VhtOperation;->getCenterFreq1()I

    move-result v0

    :cond_37f
    if-ne v1, v7, :cond_38f

    .line 440
    invoke-virtual {v6}, Lcom/android/server/wifi/util/InformationElementUtil$HtOperation;->isPresent()Z

    move-result v8

    if-eqz v8, :cond_38f

    .line 441
    invoke-virtual {v6}, Lcom/android/server/wifi/util/InformationElementUtil$HtOperation;->getChannelWidth()I

    move-result v1

    .line 442
    invoke-virtual {v6, v2}, Lcom/android/server/wifi/util/InformationElementUtil$HtOperation;->getCenterFreq0(I)I

    move-result v5

    :cond_38f
    if-ne v1, v7, :cond_392

    const/4 v1, 0x0

    .line 451
    :cond_392
    iput v1, v12, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mChannelWidth:I

    .line 452
    iput v5, v12, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mCenterfreq0:I

    .line 453
    iput v0, v12, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mCenterfreq1:I

    .line 455
    invoke-virtual/range {v16 .. v16}, Lcom/android/server/wifi/util/InformationElementUtil$Country;->isValid()Z

    move-result v0

    if-eqz v0, :cond_3a4

    .line 456
    invoke-virtual/range {v16 .. v16}, Lcom/android/server/wifi/util/InformationElementUtil$Country;->getCountryCode()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v12, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mCountryCode:Ljava/lang/String;

    .line 460
    :cond_3a4
    invoke-virtual {v3}, Lcom/android/server/wifi/util/InformationElementUtil$TrafficIndicationMap;->isValid()Z

    move-result v0

    if-eqz v0, :cond_3ae

    .line 461
    iget v0, v3, Lcom/android/server/wifi/util/InformationElementUtil$TrafficIndicationMap;->mDtimPeriod:I

    iput v0, v12, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mDtimInterval:I

    .line 464
    :cond_3ae
    invoke-virtual/range {v18 .. v18}, Lcom/android/server/wifi/util/InformationElementUtil$HeCapabilities;->getMaxNumberSpatialStreams()I

    move-result v0

    .line 465
    invoke-virtual/range {v22 .. v22}, Lcom/android/server/wifi/util/InformationElementUtil$VhtCapabilities;->getMaxNumberSpatialStreams()I

    move-result v1

    .line 466
    invoke-virtual/range {v19 .. v19}, Lcom/android/server/wifi/util/InformationElementUtil$HtCapabilities;->getMaxNumberSpatialStreams()I

    move-result v3

    .line 465
    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 464
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v12, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMaxNumberSpatialStreams:I

    .line 471
    invoke-virtual {v10}, Lcom/android/server/wifi/util/InformationElementUtil$SupportedRates;->isValid()Z

    move-result v0

    if-eqz v0, :cond_3dd

    .line 473
    iget-object v0, v10, Lcom/android/server/wifi/util/InformationElementUtil$SupportedRates;->mRates:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_3de

    :cond_3dd
    const/4 v0, 0x0

    .line 476
    :goto_3de
    invoke-virtual {v4}, Lcom/android/server/wifi/util/InformationElementUtil$SupportedRates;->isValid()Z

    move-result v1

    if-eqz v1, :cond_421

    .line 477
    iget-object v1, v4, Lcom/android/server/wifi/util/InformationElementUtil$SupportedRates;->mRates:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-le v1, v0, :cond_3fa

    move v3, v1

    goto :goto_3fb

    :cond_3fa
    move v3, v0

    .line 478
    :goto_3fb
    iput v3, v12, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMaxRate:I

    .line 480
    invoke-virtual {v13}, Lcom/android/server/wifi/util/InformationElementUtil$EhtOperation;->isPresent()Z

    move-result v4

    invoke-virtual/range {v21 .. v21}, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->isPresent()Z

    move-result v5

    invoke-virtual {v11}, Lcom/android/server/wifi/util/InformationElementUtil$VhtOperation;->isPresent()Z

    move-result v0

    .line 481
    invoke-virtual {v6}, Lcom/android/server/wifi/util/InformationElementUtil$HtOperation;->isPresent()Z

    move-result v7

    const/16 v1, 0x2a

    .line 482
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    move-object/from16 v6, v26

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v8

    move v6, v0

    .line 479
    invoke-static/range {v2 .. v8}, Lcom/android/server/wifi/util/InformationElementUtil$WifiMode;->determineMode(IIZZZZZ)I

    move-result v0

    iput v0, v12, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mWifiMode:I

    goto :goto_426

    :cond_421
    const/4 v1, 0x0

    .line 484
    iput v1, v12, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mWifiMode:I

    .line 485
    iput v1, v12, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMaxRate:I

    .line 488
    :goto_426
    invoke-virtual/range {v20 .. v20}, Lcom/android/server/wifi/util/InformationElementUtil$MultiLink;->isPresent()Z

    move-result v0

    if-eqz v0, :cond_49d

    .line 489
    invoke-virtual/range {v20 .. v20}, Lcom/android/server/wifi/util/InformationElementUtil$MultiLink;->getMldMacAddress()Landroid/net/MacAddress;

    move-result-object v0

    iput-object v0, v12, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMldMacAddress:Landroid/net/MacAddress;

    .line 490
    invoke-virtual/range {v20 .. v20}, Lcom/android/server/wifi/util/InformationElementUtil$MultiLink;->getLinkId()I

    move-result v0

    iput v0, v12, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMloLinkId:I

    .line 491
    invoke-virtual/range {v17 .. v17}, Lcom/android/server/wifi/util/InformationElementUtil$Rnr;->isPresent()Z

    move-result v0

    if-eqz v0, :cond_469

    .line 492
    invoke-virtual/range {v17 .. v17}, Lcom/android/server/wifi/util/InformationElementUtil$Rnr;->getAffiliatedMloLinks()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_454

    .line 493
    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual/range {v17 .. v17}, Lcom/android/server/wifi/util/InformationElementUtil$Rnr;->getAffiliatedMloLinks()Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, v12, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mAffiliatedMloLinks:Ljava/util/List;

    goto :goto_469

    .line 494
    :cond_454
    invoke-virtual/range {v20 .. v20}, Lcom/android/server/wifi/util/InformationElementUtil$MultiLink;->getAffiliatedLinks()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_469

    .line 495
    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual/range {v20 .. v20}, Lcom/android/server/wifi/util/InformationElementUtil$MultiLink;->getAffiliatedLinks()Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, v12, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mAffiliatedMloLinks:Ljava/util/List;

    .line 500
    :cond_469
    :goto_469
    iget-object v0, v12, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mAffiliatedMloLinks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_49d

    .line 501
    iget v0, v12, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMloLinkId:I

    invoke-direct {v12, v0}, Lcom/android/server/wifi/hotspot2/NetworkDetail;->isLinkIdInAffiliatedLinks(I)Z

    move-result v0

    if-nez v0, :cond_49d

    .line 502
    new-instance v0, Landroid/net/wifi/MloLink;

    invoke-direct {v0}, Landroid/net/wifi/MloLink;-><init>()V

    .line 503
    invoke-static/range {p1 .. p1}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/MloLink;->setApMacAddress(Landroid/net/MacAddress;)V

    .line 505
    invoke-static/range {p4 .. p4}, Landroid/net/wifi/ScanResult;->convertFrequencyMhzToChannelIfSupported(I)I

    move-result v1

    .line 504
    invoke-virtual {v0, v1}, Landroid/net/wifi/MloLink;->setChannel(I)V

    .line 506
    invoke-static/range {p4 .. p4}, Landroid/net/wifi/ScanResult;->toBand(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/MloLink;->setBand(I)V

    .line 507
    iget v1, v12, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMloLinkId:I

    invoke-virtual {v0, v1}, Landroid/net/wifi/MloLink;->setLinkId(I)V

    .line 508
    iget-object v1, v12, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mAffiliatedMloLinks:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_49d
    return-void

    .line 323
    :cond_49e
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Malformed IE string (no SSID)"

    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :sswitch_data_4a6
    .sparse-switch
        0x0 -> :sswitch_1c0
        0x1 -> :sswitch_1a7
        0x5 -> :sswitch_191
        0x7 -> :sswitch_177
        0xb -> :sswitch_165
        0x2d -> :sswitch_14f
        0x32 -> :sswitch_142
        0x3d -> :sswitch_133
        0x6b -> :sswitch_12d
        0x6f -> :sswitch_127
        0x7f -> :sswitch_121
        0xbf -> :sswitch_11b
        0xc0 -> :sswitch_115
        0xc9 -> :sswitch_10f
        0xdd -> :sswitch_109
        0xf4 -> :sswitch_103
        0xff -> :sswitch_c6
    .end sparse-switch

    :pswitch_data_4ec
    .packed-switch 0x6a
        :pswitch_f3
        :pswitch_ef
        :pswitch_d6
    .end packed-switch
.end method

.method private isLinkIdInAffiliatedLinks(I)Z
    .registers 3

    .line 537
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mAffiliatedMloLinks:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/MloLink;

    .line 538
    invoke-virtual {v0}, Landroid/net/wifi/MloLink;->getLinkId()I

    move-result v0

    if-ne v0, p1, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_1a
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 9

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 751
    :cond_4
    instance-of v1, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;

    const/4 v2, 0x0

    if-eqz v1, :cond_138

    check-cast p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;

    .line 752
    iget-wide v3, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mHESSID:J

    iget-wide v5, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mHESSID:J

    cmp-long v1, v3, v5

    if-nez v1, :cond_138

    iget-wide v3, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mBSSID:J

    iget-wide v5, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mBSSID:J

    cmp-long v1, v3, v5

    if-nez v1, :cond_138

    iget-boolean v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mIsHiddenSsid:Z

    iget-boolean v3, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mIsHiddenSsid:Z

    if-ne v1, v3, :cond_138

    iget v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mStationCount:I

    iget v3, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mStationCount:I

    if-ne v1, v3, :cond_138

    iget v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mChannelUtilization:I

    iget v3, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mChannelUtilization:I

    if-ne v1, v3, :cond_138

    iget v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mCapacity:I

    iget v3, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mCapacity:I

    if-ne v1, v3, :cond_138

    iget v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mChannelWidth:I

    iget v3, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mChannelWidth:I

    if-ne v1, v3, :cond_138

    iget v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mPrimaryFreq:I

    iget v3, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mPrimaryFreq:I

    if-ne v1, v3, :cond_138

    iget v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mCenterfreq0:I

    iget v3, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mCenterfreq0:I

    if-ne v1, v3, :cond_138

    iget v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mCenterfreq1:I

    iget v3, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mCenterfreq1:I

    if-ne v1, v3, :cond_138

    iget v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mWifiMode:I

    iget v3, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mWifiMode:I

    if-ne v1, v3, :cond_138

    iget v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMaxRate:I

    iget v3, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMaxRate:I

    if-ne v1, v3, :cond_138

    iget v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMaxNumberSpatialStreams:I

    iget v3, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMaxNumberSpatialStreams:I

    if-ne v1, v3, :cond_138

    iget-boolean v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mInternet:Z

    iget-boolean v3, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mInternet:Z

    if-ne v1, v3, :cond_138

    iget v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mAnqpDomainID:I

    iget v3, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mAnqpDomainID:I

    if-ne v1, v3, :cond_138

    iget v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mAnqpOICount:I

    iget v3, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mAnqpOICount:I

    if-ne v1, v3, :cond_138

    iget v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mDtimInterval:I

    iget v3, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mDtimInterval:I

    if-ne v1, v3, :cond_138

    iget v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMboAssociationDisallowedReasonCode:I

    iget v3, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMboAssociationDisallowedReasonCode:I

    if-ne v1, v3, :cond_138

    iget-boolean v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMboSupported:Z

    iget-boolean v3, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMboSupported:Z

    if-ne v1, v3, :cond_138

    iget-boolean v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMboCellularDataAware:Z

    iget-boolean v3, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMboCellularDataAware:Z

    if-ne v1, v3, :cond_138

    iget-boolean v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mOceSupported:Z

    iget-boolean v3, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mOceSupported:Z

    if-ne v1, v3, :cond_138

    iget-boolean v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mTwtRequired:Z

    iget-boolean v3, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mTwtRequired:Z

    if-ne v1, v3, :cond_138

    iget-boolean v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mIndividualTwtSupported:Z

    iget-boolean v3, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mIndividualTwtSupported:Z

    if-ne v1, v3, :cond_138

    iget-boolean v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mBroadcastTwtSupported:Z

    iget-boolean v3, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mBroadcastTwtSupported:Z

    if-ne v1, v3, :cond_138

    iget-boolean v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mRestrictedTwtSupported:Z

    iget-boolean v3, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mRestrictedTwtSupported:Z

    if-ne v1, v3, :cond_138

    iget-boolean v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mEpcsPriorityAccessSupported:Z

    iget-boolean v3, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mEpcsPriorityAccessSupported:Z

    if-ne v1, v3, :cond_138

    iget-boolean v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mFilsCapable:Z

    iget-boolean v3, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mFilsCapable:Z

    if-ne v1, v3, :cond_138

    iget-boolean v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mIs11azNtbResponder:Z

    iget-boolean v3, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mIs11azNtbResponder:Z

    if-ne v1, v3, :cond_138

    iget-boolean v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mIs11azTbResponder:Z

    iget-boolean v3, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mIs11azTbResponder:Z

    if-ne v1, v3, :cond_138

    iget v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMloLinkId:I

    iget v3, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMloLinkId:I

    if-ne v1, v3, :cond_138

    iget-boolean v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mIsSecureHeLtfSupported:Z

    iget-boolean v3, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mIsSecureHeLtfSupported:Z

    if-ne v1, v3, :cond_138

    iget-boolean v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mIsRangingFrameProtectionRequired:Z

    iget-boolean v3, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mIsRangingFrameProtectionRequired:Z

    if-ne v1, v3, :cond_138

    iget-boolean v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mBssColorEnabled:Z

    iget-boolean v3, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mBssColorEnabled:Z

    if-ne v1, v3, :cond_138

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mSSID:Ljava/lang/String;

    iget-object v3, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mSSID:Ljava/lang/String;

    .line 776
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_138

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mAnt:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    iget-object v3, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mAnt:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    if-ne v1, v3, :cond_138

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mHSRelease:Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

    iget-object v3, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mHSRelease:Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

    if-ne v1, v3, :cond_138

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mRoamingConsortiums:[J

    iget-object v3, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mRoamingConsortiums:[J

    .line 777
    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([J[J)Z

    move-result v1

    if-eqz v1, :cond_138

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mCountryCode:Ljava/lang/String;

    iget-object v3, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mCountryCode:Ljava/lang/String;

    .line 778
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_138

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mExtendedCapabilities:Lcom/android/server/wifi/util/InformationElementUtil$ExtendedCapabilities;

    iget-object v3, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mExtendedCapabilities:Lcom/android/server/wifi/util/InformationElementUtil$ExtendedCapabilities;

    .line 779
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_138

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mANQPElements:Ljava/util/Map;

    iget-object v3, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mANQPElements:Ljava/util/Map;

    .line 780
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_138

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mApType6GHz:Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;

    iget-object v3, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mApType6GHz:Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;

    if-ne v1, v3, :cond_138

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMldMacAddress:Landroid/net/MacAddress;

    iget-object v3, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMldMacAddress:Landroid/net/MacAddress;

    .line 781
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_138

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mAffiliatedMloLinks:Ljava/util/List;

    iget-object v3, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mAffiliatedMloLinks:Ljava/util/List;

    .line 782
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_138

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mDisabledSubchannelBitmap:[B

    iget-object p1, p1, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mDisabledSubchannelBitmap:[B

    .line 783
    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    if-eqz p0, :cond_138

    return v0

    :cond_138
    return v2
.end method

.method public getAffiliatedMloLinks()Ljava/util/List;
    .registers 1

    .line 741
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mAffiliatedMloLinks:Ljava/util/List;

    return-object p0
.end method

.method public getAnqpDomainID()I
    .registers 1

    .line 673
    iget p0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mAnqpDomainID:I

    return p0
.end method

.method public getAnt()Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;
    .registers 1

    .line 661
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mAnt:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    return-object p0
.end method

.method public getApType6GHz()Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;
    .registers 1

    .line 944
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mApType6GHz:Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;

    return-object p0
.end method

.method public getBSSIDString()Ljava/lang/String;
    .registers 3

    .line 845
    iget-wide v0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mBSSID:J

    invoke-static {v0, v1}, Lcom/android/server/wifi/hotspot2/Utils;->macToString(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getCenterfreq0()I
    .registers 1

    .line 701
    iget p0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mCenterfreq0:I

    return p0
.end method

.method public getCenterfreq1()I
    .registers 1

    .line 705
    iget p0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mCenterfreq1:I

    return p0
.end method

.method public getChannelUtilization()I
    .registers 1

    .line 649
    iget p0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mChannelUtilization:I

    return p0
.end method

.method public getChannelWidth()I
    .registers 1

    .line 697
    iget p0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mChannelWidth:I

    return p0
.end method

.method public getCountryCode()Ljava/lang/String;
    .registers 1

    .line 721
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mCountryCode:Ljava/lang/String;

    return-object p0
.end method

.method public getDisabledSubchannelBitmap()[B
    .registers 1

    .line 745
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mDisabledSubchannelBitmap:[B

    return-object p0
.end method

.method public getDtimInterval()I
    .registers 1

    .line 717
    iget p0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mDtimInterval:I

    return p0
.end method

.method public getHESSID()J
    .registers 3

    .line 637
    iget-wide v0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mHESSID:J

    return-wide v0
.end method

.method public getHSRelease()Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;
    .registers 1

    .line 669
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mHSRelease:Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

    return-object p0
.end method

.method public getMaxNumberSpatialStreams()I
    .registers 1

    .line 713
    iget p0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMaxNumberSpatialStreams:I

    return p0
.end method

.method public getMboAssociationDisallowedReasonCode()I
    .registers 1

    .line 871
    iget p0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMboAssociationDisallowedReasonCode:I

    return p0
.end method

.method public getMldMacAddress()Landroid/net/MacAddress;
    .registers 1

    .line 733
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMldMacAddress:Landroid/net/MacAddress;

    return-object p0
.end method

.method public getMloLinkId()I
    .registers 1

    .line 737
    iget p0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMloLinkId:I

    return p0
.end method

.method public getOsuProviders()[B
    .registers 3

    .line 677
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mANQPElements:Ljava/util/Map;

    const/4 v0, 0x0

    if-nez p0, :cond_6

    return-object v0

    .line 680
    :cond_6
    sget-object v1, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->HSOSUProviders:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/hotspot2/anqp/ANQPElement;

    if-eqz p0, :cond_17

    .line 681
    check-cast p0, Lcom/android/server/wifi/hotspot2/anqp/RawByteElement;

    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/anqp/RawByteElement;->getPayload()[B

    move-result-object p0

    return-object p0

    :cond_17
    return-object v0
.end method

.method public getSSID()Ljava/lang/String;
    .registers 1

    .line 622
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mSSID:Ljava/lang/String;

    return-object p0
.end method

.method public getWifiMode()I
    .registers 1

    .line 709
    iget p0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mWifiMode:I

    return p0
.end method

.method public hashCode()I
    .registers 45

    move-object/from16 v0, p0

    .line 821
    iget-object v1, v0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mSSID:Ljava/lang/String;

    iget-wide v2, v0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mHESSID:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    iget-wide v3, v0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mBSSID:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    iget-boolean v4, v0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mIsHiddenSsid:Z

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    iget v5, v0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mStationCount:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget v6, v0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mChannelUtilization:I

    .line 822
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget v7, v0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mCapacity:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iget v8, v0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mChannelWidth:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    iget v9, v0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mPrimaryFreq:I

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    iget v10, v0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mCenterfreq0:I

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    iget v11, v0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mCenterfreq1:I

    .line 823
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    iget v12, v0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mWifiMode:I

    .line 824
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    iget v13, v0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMaxRate:I

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    iget v14, v0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMaxNumberSpatialStreams:I

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    iget-object v15, v0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mAnt:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    move-object/from16 v16, v1

    iget-boolean v1, v0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mInternet:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    move-object/from16 v17, v1

    iget-object v1, v0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mHSRelease:Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

    move-object/from16 v18, v1

    iget v1, v0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mAnqpDomainID:I

    .line 825
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    move-object/from16 v19, v1

    iget v1, v0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mAnqpOICount:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    move-object/from16 v20, v1

    iget v1, v0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mDtimInterval:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    move-object/from16 v21, v1

    iget-object v1, v0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mCountryCode:Ljava/lang/String;

    move-object/from16 v22, v1

    iget-object v1, v0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mExtendedCapabilities:Lcom/android/server/wifi/util/InformationElementUtil$ExtendedCapabilities;

    move-object/from16 v23, v1

    iget-object v1, v0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mANQPElements:Ljava/util/Map;

    move-object/from16 v24, v1

    iget v1, v0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMboAssociationDisallowedReasonCode:I

    .line 826
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    move-object/from16 v25, v1

    iget-boolean v1, v0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMboSupported:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    move-object/from16 v26, v1

    iget-boolean v1, v0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMboCellularDataAware:Z

    .line 827
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    move-object/from16 v27, v1

    iget-boolean v1, v0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mOceSupported:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    move-object/from16 v28, v1

    iget-boolean v1, v0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mTwtRequired:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    move-object/from16 v29, v1

    iget-boolean v1, v0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mIndividualTwtSupported:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    move-object/from16 v30, v1

    iget-boolean v1, v0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mBroadcastTwtSupported:Z

    .line 828
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    move-object/from16 v31, v1

    iget-boolean v1, v0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mRestrictedTwtSupported:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    move-object/from16 v32, v1

    iget-boolean v1, v0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mEpcsPriorityAccessSupported:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    move-object/from16 v33, v1

    iget-boolean v1, v0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mFilsCapable:Z

    .line 829
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    move-object/from16 v34, v1

    iget-object v1, v0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mApType6GHz:Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;

    move-object/from16 v35, v1

    iget-boolean v1, v0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mIs11azNtbResponder:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    move-object/from16 v36, v1

    iget-boolean v1, v0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mIs11azTbResponder:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    move-object/from16 v37, v1

    iget-object v1, v0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMldMacAddress:Landroid/net/MacAddress;

    move-object/from16 v38, v1

    iget v1, v0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMloLinkId:I

    .line 830
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    move-object/from16 v39, v1

    iget-object v1, v0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mAffiliatedMloLinks:Ljava/util/List;

    move-object/from16 v40, v1

    iget-boolean v1, v0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mIsSecureHeLtfSupported:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    move-object/from16 v41, v1

    iget-boolean v1, v0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mIsRangingFrameProtectionRequired:Z

    .line 831
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    move-object/from16 v42, v1

    iget-boolean v1, v0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mBssColorEnabled:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    move-object/from16 v43, v42

    move-object/from16 v42, v1

    move-object/from16 v1, v16

    move-object/from16 v16, v17

    move-object/from16 v17, v18

    move-object/from16 v18, v19

    move-object/from16 v19, v20

    move-object/from16 v20, v21

    move-object/from16 v21, v22

    move-object/from16 v22, v23

    move-object/from16 v23, v24

    move-object/from16 v24, v25

    move-object/from16 v25, v26

    move-object/from16 v26, v27

    move-object/from16 v27, v28

    move-object/from16 v28, v29

    move-object/from16 v29, v30

    move-object/from16 v30, v31

    move-object/from16 v31, v32

    move-object/from16 v32, v33

    move-object/from16 v33, v34

    move-object/from16 v34, v35

    move-object/from16 v35, v36

    move-object/from16 v36, v37

    move-object/from16 v37, v38

    move-object/from16 v38, v39

    move-object/from16 v39, v40

    move-object/from16 v40, v41

    move-object/from16 v41, v43

    filled-new-array/range {v1 .. v42}, [Ljava/lang/Object;

    move-result-object v1

    .line 821
    invoke-static {v1}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v1

    mul-int/lit8 v1, v1, 0x1f

    .line 832
    iget-object v2, v0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mRoamingConsortiums:[J

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([J)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x1f

    .line 833
    iget-object v0, v0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mDisabledSubchannelBitmap:[B

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([B)I

    move-result v0

    add-int/2addr v1, v0

    return v1
.end method

.method public is80211McResponderSupport()Z
    .registers 1

    .line 725
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mExtendedCapabilities:Lcom/android/server/wifi/util/InformationElementUtil$ExtendedCapabilities;

    invoke-virtual {p0}, Lcom/android/server/wifi/util/InformationElementUtil$ExtendedCapabilities;->is80211McRTTResponder()Z

    move-result p0

    return p0
.end method

.method public is80211azNtbResponder()Z
    .registers 1

    .line 888
    iget-boolean p0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mIs11azNtbResponder:Z

    return p0
.end method

.method public is80211azTbResponder()Z
    .registers 1

    .line 893
    iget-boolean p0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mIs11azTbResponder:Z

    return p0
.end method

.method public isBeaconFrame()Z
    .registers 1

    .line 856
    iget p0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mDtimInterval:I

    if-lez p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method public isBroadcastTwtSupported()Z
    .registers 1

    .line 911
    iget-boolean p0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mBroadcastTwtSupported:Z

    return p0
.end method

.method public isEpcsPriorityAccessSupported()Z
    .registers 1

    .line 930
    iget-boolean p0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mEpcsPriorityAccessSupported:Z

    return p0
.end method

.method public isFilsCapable()Z
    .registers 1

    .line 937
    iget-boolean p0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mFilsCapable:Z

    return p0
.end method

.method public isHiddenBeaconFrame()Z
    .registers 2

    .line 867
    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/NetworkDetail;->isBeaconFrame()Z

    move-result v0

    if-eqz v0, :cond_c

    iget-boolean p0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mIsHiddenSsid:Z

    if-eqz p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method public isIndividualTwtSupported()Z
    .registers 1

    .line 906
    iget-boolean p0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mIndividualTwtSupported:Z

    return p0
.end method

.method public isInternet()Z
    .registers 1

    .line 665
    iget-boolean p0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mInternet:Z

    return p0
.end method

.method public isInterworking()Z
    .registers 1

    .line 657
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mAnt:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    if-eqz p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method public isMboCellularDataAware()Z
    .registers 1

    .line 879
    iget-boolean p0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMboCellularDataAware:Z

    return p0
.end method

.method public isMboSupported()Z
    .registers 1

    .line 875
    iget-boolean p0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMboSupported:Z

    return p0
.end method

.method public isOceSupported()Z
    .registers 1

    .line 883
    iget-boolean p0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mOceSupported:Z

    return p0
.end method

.method public isRangingFrameProtectionRequired()Z
    .registers 1

    .line 954
    iget-boolean p0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mIsRangingFrameProtectionRequired:Z

    return p0
.end method

.method public isRestrictedTwtSupported()Z
    .registers 1

    .line 920
    iget-boolean p0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mRestrictedTwtSupported:Z

    return p0
.end method

.method public isSecureHeLtfSupported()Z
    .registers 1

    .line 949
    iget-boolean p0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mIsSecureHeLtfSupported:Z

    return p0
.end method

.method public isTwtRequired()Z
    .registers 1

    .line 901
    iget-boolean p0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mTwtRequired:Z

    return p0
.end method

.method public toKeyString()Ljava/lang/String;
    .registers 5

    .line 838
    iget-wide v0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mHESSID:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    .line 841
    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mSSID:Ljava/lang/String;

    .line 838
    const-string v2, "\':"

    const-string v3, "\'"

    if-eqz v0, :cond_3a

    .line 840
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mBSSID:J

    .line 839
    invoke-static {v1, v2}, Lcom/android/server/wifi/hotspot2/Utils;->macToString(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mHESSID:J

    .line 840
    invoke-static {v1, v2}, Lcom/android/server/wifi/hotspot2/Utils;->macToString(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 841
    :cond_3a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mBSSID:J

    invoke-static {v1, v2}, Lcom/android/server/wifi/hotspot2/Utils;->macToString(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 789
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "NetworkDetail{mSSID=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mSSID:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', mHESSID=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mHESSID:J

    invoke-static {v1, v2}, Lcom/android/server/wifi/hotspot2/Utils;->macToString(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', mBSSID=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mBSSID:J

    .line 790
    invoke-static {v1, v2}, Lcom/android/server/wifi/hotspot2/Utils;->macToString(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', mIsHiddenSsid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mIsHiddenSsid:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mStationCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mStationCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mChannelUtilization="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mChannelUtilization:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mCapacity="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mCapacity:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mChannelWidth="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mChannelWidth:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mPrimaryFreq="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mPrimaryFreq:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mCenterfreq0="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mCenterfreq0:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mCenterfreq1="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mCenterfreq1:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mWifiMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mWifiMode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mMaxRate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMaxRate:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mMaxNumberSpatialStreams="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMaxNumberSpatialStreams:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mAnt="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mAnt:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mInternet="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mInternet:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mHSRelease="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mHSRelease:Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mAnqpDomainID="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mAnqpDomainID:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mAnqpOICount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mAnqpOICount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mRoamingConsortiums="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mRoamingConsortiums:[J

    .line 799
    invoke-static {v1}, Lcom/android/server/wifi/hotspot2/Utils;->roamingConsortiumsToString([J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mDtimInterval="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mDtimInterval:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mCountryCode=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mCountryCode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', mExtendedCapabilities="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mExtendedCapabilities:Lcom/android/server/wifi/util/InformationElementUtil$ExtendedCapabilities;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mANQPElements="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mANQPElements:Ljava/util/Map;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mMboAssociationDisallowedReasonCode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMboAssociationDisallowedReasonCode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mMboSupported="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMboSupported:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mMboCellularDataAware="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMboCellularDataAware:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mOceSupported="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mOceSupported:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mTwtRequired="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mTwtRequired:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mIndividualTwtSupported="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mIndividualTwtSupported:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mBroadcastTwtSupported="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mBroadcastTwtSupported:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mRestrictedTwtSupported="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mRestrictedTwtSupported:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mEpcsPriorityAccessSupported="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mEpcsPriorityAccessSupported:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mFilsCapable="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mFilsCapable:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mApType6GHz="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mApType6GHz:Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mIs11azNtbResponder="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mIs11azNtbResponder:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mIs11azTbResponder="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mIs11azTbResponder:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mMldMacAddress="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMldMacAddress:Landroid/net/MacAddress;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mMloLinkId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mMloLinkId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mAffiliatedMloLinks="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mAffiliatedMloLinks:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mDisabledSubchannelBitmap="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mDisabledSubchannelBitmap:[B

    .line 813
    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mIsSecureHeLtfSupported="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mIsSecureHeLtfSupported:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mIsRangingFrameProtectionRequired="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mIsRangingFrameProtectionRequired:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mBssColorEnabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p0, p0, Lcom/android/server/wifi/hotspot2/NetworkDetail;->mBssColorEnabled:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
