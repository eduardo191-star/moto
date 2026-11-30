.class public Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;
.super Ljava/lang/Object;
.source "RadioCapabilitySwitchUtil.java"


# static fields
.field public static final blacklist CN_MCC:Ljava/lang/String; = "460"

.field public static final blacklist ENHANCEMENT_T_PLUS_C:I = 0x2

.field public static final blacklist ENHANCEMENT_T_PLUS_T:I = 0x0

.field public static final blacklist ENHANCEMENT_T_PLUS_W:I = 0x1

.field public static final blacklist ENHANCEMENT_W_PLUS_C:I = 0x3

.field public static final blacklist ENHANCEMENT_W_PLUS_NA:I = 0x5

.field public static final blacklist ENHANCEMENT_W_PLUS_W:I = 0x4

.field public static final blacklist ICCID_ERROR:I = 0x3

.field public static final blacklist IMSI_NOT_READY:Ljava/lang/String; = "0"

.field public static final blacklist IMSI_NOT_READY_OR_SIM_LOCKED:I = 0x2

.field public static final blacklist IMSI_READY:Ljava/lang/String; = "1"

.field private static final blacklist LOG_TAG:Ljava/lang/String; = "RadioCapabilitySwitchUtil"

.field public static final blacklist NOT_SHOW_DIALOG:I = 0x1

.field private static final blacklist NO_SIM_VALUE:Ljava/lang/String; = "N/A"

.field public static final blacklist OP01_6M_PRIORITY_OP01_SIM:I = 0x1

.field public static final blacklist OP01_6M_PRIORITY_OP01_USIM:I = 0x0

.field public static final blacklist OP01_6M_PRIORITY_OTHER:I = 0x2

.field private static final blacklist PLMN_TABLE_OP01:[Ljava/lang/String;

.field private static final blacklist PLMN_TABLE_OP02:[Ljava/lang/String;

.field private static final blacklist PLMN_TABLE_OP09:[Ljava/lang/String;

.field private static final blacklist PLMN_TABLE_OP09_3G:[Ljava/lang/String;

.field private static final blacklist PLMN_TABLE_OP18:[Ljava/lang/String;

.field private static final blacklist PROPERTY_CAPABILITY_SWITCH:Ljava/lang/String; = "persist.vendor.radio.simswitch"

.field private static final blacklist PROPERTY_RIL_CT3G:[Ljava/lang/String;

.field private static final blacklist PROPERTY_RIL_FULL_UICC_TYPE:[Ljava/lang/String;

.field private static final blacklist PROPERTY_SIM_IMSI_STATUS:[Ljava/lang/String;

.field public static final blacklist SHOW_DIALOG:I = 0x0

.field public static final blacklist SIM_OP_INFO_OP01:I = 0x2

.field public static final blacklist SIM_OP_INFO_OP02:I = 0x3

.field public static final blacklist SIM_OP_INFO_OP09:I = 0x4

.field public static final blacklist SIM_OP_INFO_OP18:I = 0x4

.field public static final blacklist SIM_OP_INFO_OVERSEA:I = 0x1

.field public static final blacklist SIM_OP_INFO_UNKNOWN:I = 0x0

.field public static final blacklist SIM_SWITCHING:I = 0x4

.field public static final blacklist SIM_SWITCH_MODE_DUAL_TALK:I = 0x3

.field public static final blacklist SIM_SWITCH_MODE_DUAL_TALK_SWAP:I = 0x4

.field public static final blacklist SIM_SWITCH_MODE_SINGLE_TALK_MDSYS:I = 0x1

.field public static final blacklist SIM_SWITCH_MODE_SINGLE_TALK_MDSYS_LITE:I = 0x2

.field public static final blacklist SIM_TYPE_OTHER:I = 0x2

.field public static final blacklist SIM_TYPE_SIM:I = 0x0

.field public static final blacklist SIM_TYPE_USIM:I = 0x1

.field public static final blacklist SUBSIDY_LOCK_SUPPORT:I = 0xa


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 23

    .line 101
    const-string v19, "46602"

    const-string v20, "50270"

    const-string v0, "46000"

    const-string v1, "46002"

    const-string v2, "46007"

    const-string v3, "46008"

    const-string v4, "45412"

    const-string v5, "45413"

    const-string v6, "00101"

    const-string v7, "00211"

    const-string v8, "00321"

    const-string v9, "00431"

    const-string v10, "00541"

    const-string v11, "00651"

    const-string v12, "00761"

    const-string v13, "00871"

    const-string v14, "00902"

    const-string v15, "01012"

    const-string v16, "01122"

    const-string v17, "01232"

    const-string v18, "46004"

    filled-new-array/range {v0 .. v20}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->PLMN_TABLE_OP01:[Ljava/lang/String;

    .line 110
    const-string v0, "46009"

    const-string v1, "45407"

    const-string v2, "46001"

    const-string v3, "46006"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->PLMN_TABLE_OP02:[Ljava/lang/String;

    .line 115
    const-string v0, "46003"

    const-string v1, "46011"

    const-string v2, "46005"

    const-string v3, "45502"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->PLMN_TABLE_OP09:[Ljava/lang/String;

    .line 120
    const-string v0, "20404"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->PLMN_TABLE_OP09_3G:[Ljava/lang/String;

    .line 125
    const-string v21, "405873"

    const-string v22, "405874"

    const-string v1, "405840"

    const-string v2, "405854"

    const-string v3, "405855"

    const-string v4, "405856"

    const-string v5, "405857"

    const-string v6, "405858"

    const-string v7, "405859"

    const-string v8, "405860"

    const-string v9, "405861"

    const-string v10, "405862"

    const-string v11, "405863"

    const-string v12, "405864"

    const-string v13, "405865"

    const-string v14, "405866"

    const-string v15, "405867"

    const-string v16, "405868"

    const-string v17, "405869"

    const-string v18, "405870"

    const-string v19, "405871"

    const-string v20, "405872"

    filled-new-array/range {v1 .. v22}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->PLMN_TABLE_OP18:[Ljava/lang/String;

    .line 148
    const-string v0, "vendor.ril.imsi.status.sim3"

    const-string v1, "vendor.ril.imsi.status.sim4"

    const-string v2, "vendor.ril.imsi.status.sim1"

    const-string v3, "vendor.ril.imsi.status.sim2"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->PROPERTY_SIM_IMSI_STATUS:[Ljava/lang/String;

    .line 155
    const-string v0, "vendor.gsm.ril.fulluicctype.3"

    const-string v1, "vendor.gsm.ril.fulluicctype.4"

    const-string v2, "vendor.gsm.ril.fulluicctype"

    const-string v3, "vendor.gsm.ril.fulluicctype.2"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->PROPERTY_RIL_FULL_UICC_TYPE:[Ljava/lang/String;

    .line 162
    const-string v0, "vendor.gsm.ril.ct3g.3"

    const-string v1, "vendor.gsm.ril.ct3g.4"

    const-string v2, "vendor.gsm.ril.ct3g"

    const-string v3, "vendor.gsm.ril.ct3g.2"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->PROPERTY_RIL_CT3G:[Ljava/lang/String;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist getDeviceNrType()I
    .registers 4

    .line 615
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getDefaultPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getModemUuId()Ljava/lang/String;

    move-result-object v0

    .line 616
    .local v0, "uuid":Ljava/lang/String;
    const/4 v1, 0x0

    .line 618
    .local v1, "nrType":I
    const-string v2, "nr1"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_13

    .line 620
    const/4 v1, 0x1

    goto :goto_26

    .line 621
    :cond_13
    const-string v2, "nr2"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1d

    .line 623
    const/4 v1, 0x2

    goto :goto_26

    .line 624
    :cond_1d
    const-string v2, "nr3"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_26

    .line 626
    const/4 v1, 0x3

    .line 628
    :cond_26
    :goto_26
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getDeviceNrType:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", nrType:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->logd(Ljava/lang/String;)V

    .line 630
    return v1
.end method

.method public static blacklist getHashCode(Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    .param p0, "iccid"    # Ljava/lang/String;

    .line 657
    :try_start_0
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 658
    .local v0, "alga":Ljava/security/MessageDigest;
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/security/MessageDigest;->update([B)V

    .line 659
    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v1

    .line 660
    .local v1, "hashCode":[B
    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v1}, Ljava/lang/String;-><init>([B)V
    :try_end_16
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_16} :catch_17

    .line 661
    .local v2, "strIccid":Ljava/lang/String;
    return-object v2

    .line 662
    .end local v0    # "alga":Ljava/security/MessageDigest;
    .end local v1    # "hashCode":[B
    .end local v2    # "strIccid":Ljava/lang/String;
    :catch_17
    move-exception v0

    .line 663
    .local v0, "e":Ljava/security/NoSuchAlgorithmException;
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "RadioCapabilitySwitchUtil SHA-256 must exist"

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static blacklist getHighestPriorityPhone(I[I)I
    .registers 10
    .param p0, "capPhoneId"    # I
    .param p1, "priority"    # [I

    .line 572
    const/4 v0, 0x0

    .line 573
    .local v0, "targetPhone":I
    array-length v1, p1

    .line 574
    .local v1, "phoneNum":I
    const/4 v2, 0x0

    .line 575
    .local v2, "highestPriorityCount":I
    const/4 v3, 0x0

    .line 577
    .local v3, "highestPriorityBitMap":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_5
    const/4 v5, 0x1

    if-ge v4, v1, :cond_20

    .line 578
    aget v6, p1, v4

    aget v7, p1, v0

    if-ge v6, v7, :cond_13

    .line 579
    move v0, v4

    .line 580
    const/4 v2, 0x1

    .line 581
    shl-int v3, v5, v4

    goto :goto_1d

    .line 582
    :cond_13
    aget v6, p1, v4

    aget v7, p1, v0

    if-ne v6, v7, :cond_1d

    .line 583
    add-int/lit8 v2, v2, 0x1

    .line 584
    shl-int/2addr v5, v4

    or-int/2addr v3, v5

    .line 577
    :cond_1d
    :goto_1d
    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    .line 588
    .end local v4    # "i":I
    :cond_20
    if-ne v2, v5, :cond_23

    .line 589
    return v0

    .line 590
    :cond_23
    const/4 v4, -0x1

    if-ne p0, v4, :cond_27

    .line 593
    return v4

    .line 594
    :cond_27
    shl-int/2addr v5, p0

    and-int/2addr v5, v3

    if-eqz v5, :cond_2c

    .line 595
    return p0

    .line 597
    :cond_2c
    return v4
.end method

.method public static blacklist getMainCapabilityPhoneId()I
    .registers 3

    .line 607
    const/4 v0, 0x0

    .line 608
    .local v0, "phoneId":I
    const-string v1, "persist.vendor.radio.simswitch"

    const/4 v2, 0x1

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v1

    sub-int/2addr v1, v2

    .line 610
    .end local v0    # "phoneId":I
    .local v1, "phoneId":I
    return v1
.end method

.method public static blacklist getSimInfo([I[II)Z
    .registers 19
    .param p0, "simOpInfo"    # [I
    .param p1, "simType"    # [I
    .param p2, "insertedStatus"    # I

    .line 187
    move-object/from16 v0, p0

    move/from16 v1, p2

    array-length v2, v0

    new-array v2, v2, [Ljava/lang/String;

    .line 188
    .local v2, "strMnc":[Ljava/lang/String;
    array-length v3, v0

    new-array v3, v3, [Ljava/lang/String;

    .line 191
    .local v3, "strSimType":[Ljava/lang/String;
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_b
    array-length v5, v0

    const/4 v6, 0x1

    if-ge v4, v5, :cond_2a7

    .line 192
    if-nez v4, :cond_14

    .line 193
    const-string v5, "vendor.gsm.ril.uicctype"

    .local v5, "propStr":Ljava/lang/String;
    goto :goto_29

    .line 195
    .end local v5    # "propStr":Ljava/lang/String;
    :cond_14
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "vendor.gsm.ril.uicctype."

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    add-int/lit8 v7, v4, 0x1

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 197
    .restart local v5    # "propStr":Ljava/lang/String;
    :goto_29
    const-string v7, ""

    invoke-static {v5, v7}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v3, v4

    .line 198
    aget-object v8, v3, v4

    const-string v9, "SIM"

    invoke-virtual {v8, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    const/4 v9, 0x2

    const/4 v10, 0x0

    if-eqz v8, :cond_40

    .line 199
    aput v10, p1, v4

    goto :goto_4f

    .line 200
    :cond_40
    aget-object v8, v3, v4

    const-string v11, "USIM"

    invoke-virtual {v8, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4d

    .line 201
    aput v6, p1, v4

    goto :goto_4f

    .line 203
    :cond_4d
    aput v9, p1, v4

    .line 206
    :goto_4f
    invoke-static {v4}, Lcom/mediatek/internal/telephony/MtkSubscriptionManager;->getSubIdUsingPhoneId(I)I

    move-result v8

    .line 207
    .local v8, "subId":I
    const-string v11, "strMnc["

    if-gez v8, :cond_5e

    .line 208
    const-string v12, "subId is invalid"

    invoke-static {v12}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->logd(Ljava/lang/String;)V

    goto/16 :goto_e1

    .line 210
    :cond_5e
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v12

    invoke-virtual {v12, v8}, Landroid/telephony/TelephonyManager;->getSubscriberId(I)Ljava/lang/String;

    move-result-object v12

    aput-object v12, v2, v4

    .line 211
    aget-object v12, v2, v4

    if-nez v12, :cond_a1

    .line 212
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, "] is null, get mnc by ril.uim.subscriberid"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->logd(Ljava/lang/String;)V

    .line 213
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "vendor.ril.uim.subscriberid."

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    add-int/lit8 v13, v4, 0x1

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 214
    invoke-static {v5, v7}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    aput-object v12, v2, v4

    .line 216
    :cond_a1
    aget-object v12, v2, v4

    invoke-virtual {v12, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_e1

    .line 217
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, "] is null, get mnc by vendor.gsm.ril.uicc.mccmnc"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->logd(Ljava/lang/String;)V

    .line 218
    if-nez v4, :cond_c8

    .line 219
    const-string v5, "vendor.gsm.ril.uicc.mccmnc"

    goto :goto_db

    .line 221
    :cond_c8
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "vendor.gsm.ril.uicc.mccmnc."

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 223
    :goto_db
    invoke-static {v5, v7}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    aput-object v12, v2, v4

    .line 227
    :cond_e1
    :goto_e1
    aget-object v12, v2, v4

    if-nez v12, :cond_101

    .line 228
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, "] is null"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->logd(Ljava/lang/String;)V

    .line 229
    aput-object v7, v2, v4

    .line 232
    :cond_101
    aget-object v12, v2, v4

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v12

    const/4 v13, 0x6

    if-lt v12, v13, :cond_113

    .line 233
    aget-object v12, v2, v4

    invoke-virtual {v12, v10, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v12

    aput-object v12, v2, v4

    goto :goto_124

    .line 234
    :cond_113
    aget-object v12, v2, v4

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v12

    const/4 v13, 0x5

    if-lt v12, v13, :cond_124

    .line 235
    aget-object v12, v2, v4

    invoke-virtual {v12, v10, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v12

    aput-object v12, v2, v4

    .line 237
    :cond_124
    :goto_124
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "SimType["

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, "]= "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    aget-object v14, v3, v4

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v14, "insertedStatus:"

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->logd(Ljava/lang/String;)V

    .line 239
    const-string v12, "N/A"

    if-ltz v1, :cond_1ab

    shl-int v14, v6, v4

    and-int/2addr v14, v1

    if-lez v14, :cond_1ab

    .line 240
    aget-object v14, v2, v4

    invoke-virtual {v14, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_1a5

    aget-object v14, v2, v4

    const-string v15, "error"

    invoke-virtual {v14, v15}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_16c

    goto :goto_1a5

    .line 244
    :cond_16c
    aget-object v14, v2, v4

    const-string v15, "sim_lock"

    invoke-virtual {v14, v15}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_17c

    .line 245
    const-string v6, "SIM is lock, wait pin unlock"

    invoke-static {v6}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->logd(Ljava/lang/String;)V

    .line 246
    return v10

    .line 248
    :cond_17c
    aget-object v14, v2, v4

    invoke-virtual {v14, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_19f

    aget-object v14, v2, v4

    const-string v15, "sim_absent"

    invoke-virtual {v14, v15}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_18f

    goto :goto_19f

    .line 252
    :cond_18f
    aget-object v14, v2, v4

    const-string v15, "[0-9]+"

    invoke-virtual {v14, v15}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_1ab

    .line 253
    const-string v6, "strMnc have non-numeric value, return false"

    invoke-static {v6}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->logd(Ljava/lang/String;)V

    .line 254
    return v10

    .line 249
    :cond_19f
    :goto_19f
    const-string v6, "strMnc have invalid value, return false"

    invoke-static {v6}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->logd(Ljava/lang/String;)V

    .line 250
    return v10

    .line 241
    :cond_1a5
    :goto_1a5
    const-string v6, "SIM is inserted but no imsi"

    invoke-static {v6}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->logd(Ljava/lang/String;)V

    .line 242
    return v10

    .line 257
    :cond_1ab
    sget-object v14, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->PLMN_TABLE_OP01:[Ljava/lang/String;

    array-length v15, v14

    :goto_1ae
    if-ge v10, v15, :cond_1c3

    aget-object v6, v14, v10

    .line 258
    .local v6, "mccmnc":Ljava/lang/String;
    aget-object v9, v2, v4

    invoke-virtual {v9, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_1be

    .line 259
    const/4 v9, 0x2

    aput v9, v0, v4

    .line 260
    goto :goto_1c3

    .line 258
    :cond_1be
    const/4 v9, 0x2

    .line 257
    .end local v6    # "mccmnc":Ljava/lang/String;
    add-int/lit8 v10, v10, 0x1

    const/4 v6, 0x1

    goto :goto_1ae

    .line 263
    :cond_1c3
    :goto_1c3
    aget v6, v0, v4

    if-nez v6, :cond_1de

    .line 264
    sget-object v6, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->PLMN_TABLE_OP02:[Ljava/lang/String;

    array-length v9, v6

    const/4 v10, 0x0

    :goto_1cb
    if-ge v10, v9, :cond_1de

    aget-object v14, v6, v10

    .line 265
    .local v14, "mccmnc":Ljava/lang/String;
    aget-object v15, v2, v4

    invoke-virtual {v15, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_1db

    .line 266
    const/4 v6, 0x3

    aput v6, v0, v4

    .line 267
    goto :goto_1de

    .line 264
    .end local v14    # "mccmnc":Ljava/lang/String;
    :cond_1db
    add-int/lit8 v10, v10, 0x1

    goto :goto_1cb

    .line 271
    :cond_1de
    :goto_1de
    aget v6, v0, v4

    if-nez v6, :cond_1f9

    .line 272
    sget-object v6, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->PLMN_TABLE_OP09:[Ljava/lang/String;

    array-length v10, v6

    const/4 v14, 0x0

    :goto_1e6
    if-ge v14, v10, :cond_1f9

    aget-object v15, v6, v14

    .line 273
    .local v15, "mccmnc":Ljava/lang/String;
    aget-object v9, v2, v4

    invoke-virtual {v9, v15}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_1f6

    .line 274
    const/4 v6, 0x4

    aput v6, v0, v4

    .line 275
    goto :goto_1f9

    .line 272
    .end local v15    # "mccmnc":Ljava/lang/String;
    :cond_1f6
    add-int/lit8 v14, v14, 0x1

    goto :goto_1e6

    .line 279
    :cond_1f9
    :goto_1f9
    aget v6, v0, v4

    if-nez v6, :cond_226

    .line 280
    sget-object v6, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->PLMN_TABLE_OP09_3G:[Ljava/lang/String;

    array-length v9, v6

    const/4 v10, 0x0

    :goto_201
    if-ge v10, v9, :cond_226

    aget-object v14, v6, v10

    .line 281
    .restart local v14    # "mccmnc":Ljava/lang/String;
    aget-object v15, v2, v4

    invoke-virtual {v15, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_221

    .line 282
    sget-object v15, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->PROPERTY_RIL_CT3G:[Ljava/lang/String;

    aget-object v15, v15, v4

    invoke-static {v15}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 283
    .local v15, "uimDualMode":Ljava/lang/String;
    const-string v1, "1"

    invoke-virtual {v1, v15}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_221

    .line 284
    const/4 v1, 0x4

    aput v1, v0, v4

    .line 285
    goto :goto_226

    .line 280
    .end local v14    # "mccmnc":Ljava/lang/String;
    .end local v15    # "uimDualMode":Ljava/lang/String;
    :cond_221
    add-int/lit8 v10, v10, 0x1

    move/from16 v1, p2

    goto :goto_201

    .line 291
    :cond_226
    :goto_226
    const-string v1, "persist.vendor.operator.optr"

    invoke-static {v1, v7}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v6, "OP18"

    invoke-virtual {v1, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_23a

    .line 292
    invoke-static {}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->isSubsidyLockForOmSupported()Z

    move-result v1

    if-eqz v1, :cond_256

    .line 293
    :cond_23a
    aget v1, v0, v4

    if-nez v1, :cond_256

    .line 294
    sget-object v1, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->PLMN_TABLE_OP18:[Ljava/lang/String;

    array-length v6, v1

    const/4 v10, 0x0

    :goto_242
    if-ge v10, v6, :cond_256

    aget-object v9, v1, v10

    .line 295
    .local v9, "mccmnc":Ljava/lang/String;
    aget-object v14, v2, v4

    invoke-virtual {v14, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_252

    .line 296
    const/4 v14, 0x4

    aput v14, v0, v4

    .line 297
    goto :goto_256

    .line 295
    :cond_252
    const/4 v14, 0x4

    .line 294
    .end local v9    # "mccmnc":Ljava/lang/String;
    add-int/lit8 v10, v10, 0x1

    goto :goto_242

    .line 302
    :cond_256
    :goto_256
    aget v1, v0, v4

    if-nez v1, :cond_26d

    .line 303
    aget-object v1, v2, v4

    invoke-virtual {v1, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_26d

    aget-object v1, v2, v4

    invoke-virtual {v1, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_26d

    .line 304
    const/4 v1, 0x1

    aput v1, v0, v4

    .line 307
    :cond_26d
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget-object v6, v2, v4

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, ", simOpInfo["

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, "]="

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget v6, v0, v4

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->logd(Ljava/lang/String;)V

    .line 191
    .end local v8    # "subId":I
    add-int/lit8 v4, v4, 0x1

    move/from16 v1, p2

    goto/16 :goto_b

    .line 311
    .end local v4    # "i":I
    .end local v5    # "propStr":Ljava/lang/String;
    :cond_2a7
    const/4 v1, 0x1

    return v1
.end method

.method public static blacklist isCapabilitySwitching()Z
    .registers 3

    .line 697
    const/4 v0, 0x0

    .line 699
    .local v0, "result":Z
    :try_start_1
    const-string v1, "phoneEx"

    .line 700
    invoke-static {v1}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/internal/telephony/IMtkTelephonyEx$Stub;->asInterface(Landroid/os/IBinder;)Lcom/mediatek/internal/telephony/IMtkTelephonyEx;

    move-result-object v1

    .line 701
    .local v1, "iTelEx":Lcom/mediatek/internal/telephony/IMtkTelephonyEx;
    if-nez v1, :cond_14

    .line 702
    const-string v2, "iTelEx is null!"

    invoke-static {v2}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->logd(Ljava/lang/String;)V

    .line 703
    const/4 v2, 0x0

    return v2

    .line 705
    :cond_14
    invoke-interface {v1}, Lcom/mediatek/internal/telephony/IMtkTelephonyEx;->isCapabilitySwitching()Z

    move-result v2
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_18} :catch_1a

    move v0, v2

    .line 708
    .end local v1    # "iTelEx":Lcom/mediatek/internal/telephony/IMtkTelephonyEx;
    goto :goto_1e

    .line 706
    :catch_1a
    move-exception v1

    .line 707
    .local v1, "ex":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->printStackTrace()V

    .line 709
    .end local v1    # "ex":Landroid/os/RemoteException;
    :goto_1e
    return v0
.end method

.method public static blacklist isCdmaCard(IILandroid/content/Context;)Z
    .registers 8
    .param p0, "phoneId"    # I
    .param p1, "opInfo"    # I
    .param p2, "context"    # Landroid/content/Context;

    .line 353
    const/4 v0, 0x0

    .line 354
    .local v0, "isCdmaSim":Z
    if-ltz p0, :cond_60

    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getPhoneCount()I

    move-result v1

    if-lt p0, v1, :cond_e

    goto :goto_60

    .line 359
    :cond_e
    sget-object v1, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->PROPERTY_RIL_FULL_UICC_TYPE:[Ljava/lang/String;

    aget-object v1, v1, p0

    invoke-static {v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 360
    .local v1, "cardType":Ljava/lang/String;
    const-string v2, "CSIM"

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x1

    if-gez v2, :cond_2a

    const-string v2, "RUIM"

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    if-ltz v2, :cond_28

    goto :goto_2a

    :cond_28
    const/4 v2, 0x0

    goto :goto_2b

    :cond_2a
    :goto_2a
    move v2, v3

    :goto_2b
    move v0, v2

    .line 362
    if-nez v0, :cond_47

    const-string v2, "SIM"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_47

    .line 363
    sget-object v2, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->PROPERTY_RIL_CT3G:[Ljava/lang/String;

    aget-object v2, v2, p0

    invoke-static {v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 364
    .local v2, "uimDualMode":Ljava/lang/String;
    const-string v4, "1"

    invoke-virtual {v4, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_47

    .line 365
    const/4 v0, 0x1

    .line 369
    .end local v2    # "uimDualMode":Ljava/lang/String;
    :cond_47
    const/4 v2, 0x4

    if-ne p1, v2, :cond_4b

    .line 370
    const/4 v0, 0x1

    .line 373
    :cond_4b
    if-ne v0, v3, :cond_5f

    invoke-static {p0, p2}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->isVolteEnabled(ILandroid/content/Context;)Z

    move-result v2

    if-ne v2, v3, :cond_5f

    .line 374
    invoke-static {}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->isHVolteEnabled()Z

    move-result v2

    if-nez v2, :cond_5f

    .line 376
    const/4 v0, 0x0

    .line 377
    const-string v2, "isCdmaCard, volte is enabled, SRLTE is unused for CT card"

    invoke-static {v2}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->logd(Ljava/lang/String;)V

    .line 380
    :cond_5f
    return v0

    .line 355
    .end local v1    # "cardType":Ljava/lang/String;
    :cond_60
    :goto_60
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isCdmaCard invalid phoneId:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->logd(Ljava/lang/String;)V

    .line 356
    return v0
.end method

.method public static blacklist isHVolteEnabled()Z
    .registers 3

    .line 345
    const-string v0, "persist.vendor.mtk_ct_volte_support"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "2"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1d

    .line 346
    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "3"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    goto :goto_1d

    .line 349
    :cond_1b
    const/4 v0, 0x0

    return v0

    .line 347
    :cond_1d
    :goto_1d
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist isPS2SupportLTE()Z
    .registers 2

    .line 639
    const-string v0, "persist.vendor.radio.mtk_ps2_rat"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x4c

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_11

    .line 641
    const/4 v0, 0x1

    return v0

    .line 644
    :cond_11
    const/4 v0, 0x0

    return v0
.end method

.method public static blacklist isRadioOffBySimManagement(I)Z
    .registers 5
    .param p0, "phoneId"    # I

    .line 681
    const/4 v0, 0x0

    .line 682
    .local v0, "result":Z
    invoke-static {p0}, Lcom/mediatek/internal/telephony/MtkSubscriptionManager;->getSubIdUsingPhoneId(I)I

    move-result v1

    .line 684
    .local v1, "subId":I
    :try_start_5
    const-string v2, "phoneEx"

    .line 685
    invoke-static {v2}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/internal/telephony/IMtkTelephonyEx$Stub;->asInterface(Landroid/os/IBinder;)Lcom/mediatek/internal/telephony/IMtkTelephonyEx;

    move-result-object v2

    .line 686
    .local v2, "iTelEx":Lcom/mediatek/internal/telephony/IMtkTelephonyEx;
    if-nez v2, :cond_18

    .line 687
    const-string v3, "iTelEx is null!"

    invoke-static {v3}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->logd(Ljava/lang/String;)V

    .line 688
    const/4 v3, 0x0

    return v3

    .line 690
    :cond_18
    invoke-interface {v2, v1}, Lcom/mediatek/internal/telephony/IMtkTelephonyEx;->isRadioOffBySimManagement(I)Z

    move-result v3
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_1c} :catch_1e

    move v0, v3

    .line 693
    .end local v2    # "iTelEx":Lcom/mediatek/internal/telephony/IMtkTelephonyEx;
    goto :goto_22

    .line 691
    :catch_1e
    move-exception v2

    .line 692
    .local v2, "ex":Landroid/os/RemoteException;
    invoke-virtual {v2}, Landroid/os/RemoteException;->printStackTrace()V

    .line 694
    .end local v2    # "ex":Landroid/os/RemoteException;
    :goto_22
    return v0
.end method

.method public static blacklist isSimOn(I)Z
    .registers 4
    .param p0, "slotId"    # I

    .line 668
    invoke-static {}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getDefault()Lcom/mediatek/telephony/MtkTelephonyManagerEx;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->isSimOnOffEnabled()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_c

    .line 669
    return v1

    .line 672
    :cond_c
    invoke-static {}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getDefault()Lcom/mediatek/telephony/MtkTelephonyManagerEx;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getSimOnOffState(I)I

    move-result v0

    .line 673
    .local v0, "state":I
    const/16 v2, 0xa

    if-ne v0, v2, :cond_1a

    .line 674
    const/4 v1, 0x0

    return v1

    .line 676
    :cond_1a
    return v1
.end method

.method public static blacklist isSkipCapabilitySwitch(IILandroid/content/Context;)Z
    .registers 21
    .param p0, "majorPhoneId"    # I
    .param p1, "phoneNum"    # I
    .param p2, "context"    # Landroid/content/Context;

    .line 436
    move/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    new-array v3, v1, [I

    .line 437
    .local v3, "simOpInfo":[I
    new-array v4, v1, [I

    .line 438
    .local v4, "simType":[I
    const/4 v5, 0x0

    .line 439
    .local v5, "insertedState":I
    const/4 v6, 0x0

    .line 440
    .local v6, "insertedSimCount":I
    const/4 v7, 0x0

    .line 441
    .local v7, "tSimCount":I
    const/4 v8, 0x0

    .line 442
    .local v8, "wSimCount":I
    const/4 v9, 0x0

    .line 443
    .local v9, "cSimCount":I
    new-array v10, v1, [Ljava/lang/String;

    .line 444
    .local v10, "currIccId":[Ljava/lang/String;
    const/4 v11, 0x0

    .line 445
    .local v11, "hasOp09Sim":Z
    const/4 v12, -0x1

    .line 446
    .local v12, "op09VolteOffPhoneId":I
    invoke-static {}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->isPS2SupportLTE()Z

    move-result v13

    if-eqz v13, :cond_1b5

    .line 447
    const/4 v13, 0x2

    const/4 v15, 0x1

    if-le v1, v13, :cond_34

    .line 448
    if-ge v0, v13, :cond_32

    invoke-static {}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->getMainCapabilityPhoneId()I

    move-result v14

    if-ge v14, v13, :cond_32

    .line 449
    invoke-static {}, Lcom/mediatek/internal/telephony/ratconfiguration/RatConfiguration;->isC2kSupported()Z

    move-result v13

    if-nez v13, :cond_32

    .line 450
    invoke-static {}, Lcom/mediatek/internal/telephony/ratconfiguration/RatConfiguration;->isTdscdmaSupported()Z

    move-result v13

    if-nez v13, :cond_32

    .line 451
    return v15

    .line 453
    :cond_32
    const/4 v13, 0x0

    return v13

    .line 456
    :cond_34
    const/4 v14, 0x0

    .local v14, "i":I
    :goto_35
    if-ge v14, v1, :cond_a1

    .line 457
    invoke-static {}, Lcom/android/internal/telephony/uicc/UiccController;->getInstance()Lcom/android/internal/telephony/uicc/UiccController;

    move-result-object v16

    move-object/from16 v13, v16

    check-cast v13, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;

    .line 458
    .local v13, "ctrl":Lcom/mediatek/internal/telephony/uicc/MtkUiccController;
    if-eqz v13, :cond_47

    .line 459
    invoke-virtual {v13, v14}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->getIccid(I)Ljava/lang/String;

    move-result-object v16

    aput-object v16, v10, v14

    .line 463
    :cond_47
    aget-object v16, v10, v14

    if-eqz v16, :cond_98

    const-string v15, ""

    move/from16 v17, v7

    .end local v7    # "tSimCount":I
    .local v17, "tSimCount":I
    aget-object v7, v10, v14

    invoke-virtual {v15, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_58

    goto :goto_9a

    .line 467
    :cond_58
    const-string v7, "N/A"

    aget-object v15, v10, v14

    invoke-virtual {v7, v15}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_91

    .line 469
    invoke-static {v14}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->isSimOn(I)Z

    move-result v7

    const/4 v15, 0x1

    if-ne v7, v15, :cond_75

    .line 470
    invoke-static {v14}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->isRadioOffBySimManagement(I)Z

    move-result v7

    if-nez v7, :cond_75

    .line 471
    add-int/lit8 v6, v6, 0x1

    .line 472
    shl-int v7, v15, v14

    or-int/2addr v5, v7

    goto :goto_91

    .line 474
    :cond_75
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "isSkipCapabilitySwitch, slot"

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v15, " is power off."

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->logd(Ljava/lang/String;)V

    .line 456
    .end local v13    # "ctrl":Lcom/mediatek/internal/telephony/uicc/MtkUiccController;
    :cond_91
    :goto_91
    add-int/lit8 v14, v14, 0x1

    move/from16 v7, v17

    const/4 v13, 0x2

    const/4 v15, 0x1

    goto :goto_35

    .line 463
    .end local v17    # "tSimCount":I
    .restart local v7    # "tSimCount":I
    .restart local v13    # "ctrl":Lcom/mediatek/internal/telephony/uicc/MtkUiccController;
    :cond_98
    move/from16 v17, v7

    .line 464
    .end local v7    # "tSimCount":I
    .restart local v17    # "tSimCount":I
    :goto_9a
    const-string v7, "iccid is not ready, do capability switch"

    invoke-static {v7}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->logd(Ljava/lang/String;)V

    .line 465
    const/4 v7, 0x0

    return v7

    .line 456
    .end local v13    # "ctrl":Lcom/mediatek/internal/telephony/uicc/MtkUiccController;
    .end local v17    # "tSimCount":I
    .restart local v7    # "tSimCount":I
    :cond_a1
    move/from16 v17, v7

    .line 480
    .end local v7    # "tSimCount":I
    .end local v14    # "i":I
    .restart local v17    # "tSimCount":I
    if-nez v6, :cond_ac

    .line 481
    const-string v7, "no sim card, skip capability switch"

    invoke-static {v7}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->logd(Ljava/lang/String;)V

    .line 482
    const/4 v7, 0x1

    return v7

    .line 486
    :cond_ac
    invoke-static {v3, v4, v5}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->getSimInfo([I[II)Z

    move-result v7

    if-nez v7, :cond_b9

    .line 487
    const-string v7, "cannot get sim operator info, do capability switch"

    invoke-static {v7}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->logd(Ljava/lang/String;)V

    .line 488
    const/4 v7, 0x0

    return v7

    .line 491
    :cond_b9
    const/4 v7, 0x0

    move v13, v12

    move v12, v11

    move v11, v9

    move v9, v8

    move/from16 v8, v17

    .end local v17    # "tSimCount":I
    .local v7, "i":I
    .local v8, "tSimCount":I
    .local v9, "wSimCount":I
    .local v11, "cSimCount":I
    .local v12, "hasOp09Sim":Z
    .local v13, "op09VolteOffPhoneId":I
    :goto_c0
    if-ge v7, v1, :cond_ec

    .line 492
    const/4 v15, 0x1

    shl-int v17, v15, v7

    and-int v15, v17, v5

    if-lez v15, :cond_e9

    .line 493
    aget v15, v3, v7

    const/4 v14, 0x2

    if-ne v14, v15, :cond_d1

    .line 494
    add-int/lit8 v8, v8, 0x1

    goto :goto_e3

    .line 495
    :cond_d1
    aget v14, v3, v7

    invoke-static {v7, v14, v2}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->isCdmaCard(IILandroid/content/Context;)Z

    move-result v14

    if-eqz v14, :cond_dd

    .line 496
    add-int/lit8 v11, v11, 0x1

    .line 497
    move v13, v7

    goto :goto_e3

    .line 498
    :cond_dd
    aget v14, v3, v7

    if-eqz v14, :cond_e3

    .line 499
    add-int/lit8 v9, v9, 0x1

    .line 501
    :cond_e3
    :goto_e3
    aget v14, v3, v7

    const/4 v15, 0x4

    if-ne v14, v15, :cond_e9

    .line 502
    const/4 v12, 0x1

    .line 491
    :cond_e9
    add-int/lit8 v7, v7, 0x1

    goto :goto_c0

    .line 507
    .end local v7    # "i":I
    :cond_ec
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "isSkipCapabilitySwitch : Inserted SIM count: "

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v14, ", insertedStatus: "

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v14, ", tSimCount: "

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v14, ", wSimCount: "

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v14, ", cSimCount: "

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->logd(Ljava/lang/String;)V

    .line 511
    const/4 v7, 0x0

    invoke-static {v7}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->isSupportSimSwitchEnhancement(I)Z

    move-result v14

    if-eqz v14, :cond_138

    const/4 v7, 0x2

    if-ne v6, v7, :cond_138

    if-ne v8, v7, :cond_138

    .line 513
    const/4 v7, 0x1

    return v7

    .line 511
    :cond_138
    const/4 v7, 0x1

    .line 517
    invoke-static {v7}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->isSupportSimSwitchEnhancement(I)Z

    move-result v14

    if-eqz v14, :cond_153

    const/4 v14, 0x2

    if-ne v6, v14, :cond_153

    if-ne v8, v7, :cond_153

    if-ne v9, v7, :cond_153

    .line 519
    invoke-static {}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->isTPlusWSupport()Z

    move-result v15

    if-eqz v15, :cond_153

    aget v15, v3, v0

    if-eq v15, v14, :cond_153

    if-nez v12, :cond_153

    .line 521
    return v7

    .line 526
    :cond_153
    const/4 v7, 0x2

    invoke-static {v7}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->isSupportSimSwitchEnhancement(I)Z

    move-result v14

    if-eqz v14, :cond_16a

    if-ne v6, v7, :cond_16a

    const/4 v7, 0x1

    if-ne v8, v7, :cond_16a

    if-ne v11, v7, :cond_16a

    .line 528
    aget v14, v3, v0

    invoke-static {v0, v14, v2}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->isCdmaCard(IILandroid/content/Context;)Z

    move-result v14

    if-nez v14, :cond_16a

    .line 529
    return v7

    .line 534
    :cond_16a
    const/4 v7, 0x3

    invoke-static {v7}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->isSupportSimSwitchEnhancement(I)Z

    move-result v7

    if-eqz v7, :cond_182

    const/4 v7, 0x2

    if-ne v6, v7, :cond_182

    const/4 v7, 0x1

    if-ne v9, v7, :cond_182

    if-ne v11, v7, :cond_182

    .line 536
    aget v14, v3, v0

    invoke-static {v0, v14, v2}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->isCdmaCard(IILandroid/content/Context;)Z

    move-result v14

    if-nez v14, :cond_182

    .line 537
    return v7

    .line 542
    :cond_182
    const/4 v7, 0x4

    invoke-static {v7}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->isSupportSimSwitchEnhancement(I)Z

    move-result v14

    if-eqz v14, :cond_190

    const/4 v7, 0x2

    if-ne v6, v7, :cond_190

    if-ne v9, v7, :cond_190

    .line 544
    const/4 v7, 0x1

    return v7

    .line 548
    :cond_190
    const/4 v7, 0x5

    invoke-static {v7}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->isSupportSimSwitchEnhancement(I)Z

    move-result v7

    if-eqz v7, :cond_19d

    const/4 v7, 0x1

    if-ne v6, v7, :cond_19e

    if-ne v9, v7, :cond_19e

    .line 550
    return v7

    .line 548
    :cond_19d
    const/4 v7, 0x1

    .line 554
    :cond_19e
    const/4 v14, 0x0

    aget v15, v3, v14

    const/4 v14, 0x4

    if-ne v14, v15, :cond_1af

    aget v15, v3, v7

    if-ne v14, v15, :cond_1af

    if-ne v11, v7, :cond_1af

    if-ne v9, v7, :cond_1af

    if-eq v13, v0, :cond_1af

    .line 557
    return v7

    .line 561
    :cond_1af
    move v7, v8

    move v8, v9

    move v9, v11

    move v11, v12

    move v12, v13

    goto :goto_1b7

    .line 446
    .end local v13    # "op09VolteOffPhoneId":I
    .local v7, "tSimCount":I
    .local v8, "wSimCount":I
    .local v9, "cSimCount":I
    .local v11, "hasOp09Sim":Z
    .local v12, "op09VolteOffPhoneId":I
    :cond_1b5
    move/from16 v17, v7

    .line 561
    :goto_1b7
    const/4 v13, 0x0

    return v13
.end method

.method public static blacklist isSubsidyLockFeatureOn()Z
    .registers 3

    .line 713
    nop

    .line 714
    const-string v0, "ro.vendor.mtk_subsidy_lock_support"

    const-string v1, "0"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 715
    .local v0, "supportSubsidYLock":Z
    invoke-static {}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getDefault()Lcom/mediatek/telephony/MtkTelephonyManagerEx;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getSimLockPolicy()I

    move-result v1

    .line 717
    .local v1, "lockPolicy":I
    const/16 v2, 0xa

    if-ne v2, v1, :cond_1d

    .line 718
    const/4 v2, 0x1

    return v2

    .line 720
    :cond_1d
    return v0
.end method

.method public static blacklist isSubsidyLockForOmSupported()Z
    .registers 3

    .line 729
    invoke-static {}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->isSubsidyLockFeatureOn()Z

    move-result v0

    .line 732
    .local v0, "isSubsidyLockSupported":Z
    nop

    .line 733
    const-string v1, "persist.vendor.subsidylock"

    const-string v2, "0"

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "2"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    xor-int/2addr v1, v2

    .line 738
    .local v1, "subsidylockStatus":Z
    if-eqz v0, :cond_1a

    if-eqz v1, :cond_1a

    goto :goto_1b

    :cond_1a
    const/4 v2, 0x0

    :goto_1b
    return v2
.end method

.method public static blacklist isSupportSimSwitchEnhancement(I)Z
    .registers 2
    .param p0, "simType"    # I

    .line 390
    const/4 v0, 0x0

    .line 391
    .local v0, "ret":Z
    packed-switch p0, :pswitch_data_12

    goto :goto_11

    .line 419
    :pswitch_5
    const/4 v0, 0x1

    .line 420
    goto :goto_11

    .line 414
    :pswitch_7
    const/4 v0, 0x1

    .line 415
    goto :goto_11

    .line 409
    :pswitch_9
    const/4 v0, 0x0

    .line 410
    goto :goto_11

    .line 404
    :pswitch_b
    const/4 v0, 0x0

    .line 405
    goto :goto_11

    .line 399
    :pswitch_d
    const/4 v0, 0x1

    .line 400
    goto :goto_11

    .line 394
    :pswitch_f
    const/4 v0, 0x1

    .line 395
    nop

    .line 425
    :goto_11
    return v0

    :pswitch_data_12
    .packed-switch 0x0
        :pswitch_f
        :pswitch_d
        :pswitch_b
        :pswitch_9
        :pswitch_7
        :pswitch_5
    .end packed-switch
.end method

.method public static blacklist isTPlusWSupport()Z
    .registers 2

    .line 648
    const-string v0, "vendor.ril.simswitch.tpluswsupport"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 650
    const/4 v0, 0x1

    return v0

    .line 652
    :cond_10
    const/4 v0, 0x0

    return v0
.end method

.method public static blacklist isVolteEnabled(ILandroid/content/Context;)Z
    .registers 10
    .param p0, "phoneId"    # I
    .param p1, "context"    # Landroid/content/Context;

    .line 315
    invoke-static {p1, p0}, Lcom/android/ims/ImsManager;->getInstance(Landroid/content/Context;I)Lcom/android/ims/ImsManager;

    move-result-object v0

    .line 316
    .local v0, "imsManager":Lcom/android/ims/ImsManager;
    invoke-virtual {v0}, Lcom/android/ims/ImsManager;->isVolteEnabledByPlatform()Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_14

    .line 317
    invoke-virtual {v0}, Lcom/android/ims/ImsManager;->isEnhanced4gLteModeSettingEnabledByUser()Z

    move-result v1

    if-eqz v1, :cond_14

    move v1, v2

    goto :goto_15

    :cond_14
    move v1, v3

    .line 319
    .local v1, "imsUseEnabled":Z
    :goto_15
    if-ne v1, v2, :cond_83

    .line 321
    invoke-static {p0}, Landroid/telephony/SubscriptionManager;->getSubId(I)[I

    move-result-object v2

    .line 322
    .local v2, "subId":[I
    if-eqz v2, :cond_7e

    .line 323
    nop

    .line 324
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "preferred_network_mode"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    aget v3, v2, v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    sget v5, Lcom/mediatek/internal/telephony/MtkRILConstants;->PREFERRED_NETWORK_MODE:I

    .line 323
    invoke-static {v4, v3, v5}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v3

    .line 327
    .local v3, "nwMode":I
    invoke-static {v3}, Landroid/telephony/MtkRadioAccessFamily;->getRafFromNetworkType(I)I

    move-result v4

    .line 328
    .local v4, "rafFromNwMode":I
    const v5, 0x41000

    .line 329
    .local v5, "rafLteGroup":I
    and-int v6, v4, v5

    if-nez v6, :cond_49

    .line 330
    const/4 v1, 0x0

    .line 332
    :cond_49
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "isVolteEnabled, imsUseEnabled = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", nwMode = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", rafFromNwMode = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", rafLteGroup = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->logd(Ljava/lang/String;)V

    .line 336
    .end local v3    # "nwMode":I
    .end local v4    # "rafFromNwMode":I
    .end local v5    # "rafLteGroup":I
    goto :goto_83

    .line 337
    :cond_7e
    const-string v3, "isVolteEnabled, subId[] is null"

    invoke-static {v3}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->logd(Ljava/lang/String;)V

    .line 340
    .end local v2    # "subId":[I
    :cond_83
    :goto_83
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isVolteEnabled = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->logd(Ljava/lang/String;)V

    .line 341
    return v1
.end method

.method private static blacklist logd(Ljava/lang/String;)V
    .registers 3
    .param p0, "s"    # Ljava/lang/String;

    .line 634
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[RadioCapSwitchUtil] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RadioCapabilitySwitchUtil"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 635
    return-void
.end method
