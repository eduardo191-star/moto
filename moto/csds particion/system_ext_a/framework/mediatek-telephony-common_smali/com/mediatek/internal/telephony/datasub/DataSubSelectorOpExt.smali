.class public Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;
.super Ljava/lang/Object;
.source "DataSubSelectorOpExt.java"

# interfaces
.implements Lcom/mediatek/internal/telephony/datasub/IDataSubSelectorOPExt;


# static fields
.field private static blacklist DBG:Z = false

.field private static final blacklist DSS_RET_CANNOT_GET_SIM_INFO:I = -0x2

.field private static final blacklist DSS_RET_INVALID_PHONE_INDEX:I = -0x1

.field private static final blacklist DSS_RET_SIM_NOT_ALL_LOADED:I = -0x3

.field private static blacklist LOG_TAG:Ljava/lang/String;

.field private static blacklist mCapabilitySwitch:Lcom/mediatek/internal/telephony/datasub/CapabilitySwitch;

.field private static blacklist mContext:Landroid/content/Context;

.field private static blacklist mDataSubSelector:Lcom/mediatek/internal/telephony/datasub/DataSubSelector;

.field private static blacklist mSimSwitchForDSS:Lcom/mediatek/internal/telephony/datasub/ISimSwitchForDSSExt;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 22
    const/4 v0, 0x1

    sput-boolean v0, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;->DBG:Z

    .line 23
    const-string v0, "DSSExt"

    sput-object v0, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;->LOG_TAG:Ljava/lang/String;

    .line 24
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;->mContext:Landroid/content/Context;

    .line 25
    sput-object v0, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;->mDataSubSelector:Lcom/mediatek/internal/telephony/datasub/DataSubSelector;

    .line 26
    sput-object v0, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;->mSimSwitchForDSS:Lcom/mediatek/internal/telephony/datasub/ISimSwitchForDSSExt;

    .line 27
    sput-object v0, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;->mCapabilitySwitch:Lcom/mediatek/internal/telephony/datasub/CapabilitySwitch;

    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;)V
    .registers 2
    .param p1, "context"    # Landroid/content/Context;

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    sput-object p1, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;->mContext:Landroid/content/Context;

    .line 35
    return-void
.end method

.method private blacklist getHighCapabilityPhoneIdBySimType()I
    .registers 21

    .line 71
    move-object/from16 v0, p0

    const/4 v1, -0x1

    .line 72
    .local v1, "phoneId":I
    sget-object v2, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;->mDataSubSelector:Lcom/mediatek/internal/telephony/datasub/DataSubSelector;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->getPhoneNum()I

    move-result v2

    .line 73
    .local v2, "phoneCount":I
    new-array v3, v2, [I

    .line 74
    .local v3, "simOpInfo":[I
    new-array v4, v2, [I

    .line 75
    .local v4, "simType":[I
    const/4 v5, 0x0

    .line 76
    .local v5, "insertedState":I
    const/4 v6, 0x0

    .line 77
    .local v6, "insertedSimCount":I
    const/4 v7, 0x0

    .line 78
    .local v7, "tSimCount":I
    const/4 v8, 0x0

    .line 79
    .local v8, "wSimCount":I
    const/4 v9, 0x0

    .line 80
    .local v9, "cSimCount":I
    const/4 v10, -0x1

    .line 82
    .local v10, "op09VolteOffPhoneId":I
    invoke-static {}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->isPS2SupportLTE()Z

    move-result v11

    if-eqz v11, :cond_183

    const/4 v11, 0x2

    if-ne v2, v11, :cond_183

    .line 84
    sget-object v12, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;->mContext:Landroid/content/Context;

    .line 85
    const-string v13, "telephony_subscription_service"

    invoke-virtual {v12, v13}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/telephony/SubscriptionManager;

    .line 86
    .local v12, "subManager":Landroid/telephony/SubscriptionManager;
    invoke-virtual {v12}, Landroid/telephony/SubscriptionManager;->getAvailableSubscriptionInfoList()Ljava/util/List;

    move-result-object v13

    .line 87
    .local v13, "subList":Ljava/util/List;, "Ljava/util/List<Landroid/telephony/SubscriptionInfo;>;"
    if-eqz v13, :cond_38

    invoke-interface {v13}, Ljava/util/List;->isEmpty()Z

    move-result v15

    if-eqz v15, :cond_33

    goto :goto_38

    :cond_33
    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v15

    goto :goto_39

    :cond_38
    :goto_38
    const/4 v15, 0x0

    :goto_39
    move v6, v15

    .line 88
    sget-object v15, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;->mContext:Landroid/content/Context;

    invoke-static {v15, v6}, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorUtil;->isAnySimNotReady(Landroid/content/Context;I)Z

    move-result v15

    if-eqz v15, :cond_49

    .line 89
    const-string v11, "error: sim not ready, wait for next sub ready"

    invoke-direct {v0, v11}, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;->log(Ljava/lang/String;)V

    .line 90
    const/4 v11, -0x3

    return v11

    .line 92
    :cond_49
    const/4 v15, 0x1

    if-lez v6, :cond_65

    .line 93
    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_50
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_65

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Landroid/telephony/SubscriptionInfo;

    .line 94
    .local v17, "sub":Landroid/telephony/SubscriptionInfo;
    invoke-virtual/range {v17 .. v17}, Landroid/telephony/SubscriptionInfo;->getSimSlotIndex()I

    move-result v18

    .line 95
    .local v18, "slotId":I
    shl-int v19, v15, v18

    or-int v5, v5, v19

    .line 96
    .end local v17    # "sub":Landroid/telephony/SubscriptionInfo;
    .end local v18    # "slotId":I
    goto :goto_50

    .line 100
    :cond_65
    const/4 v14, -0x1

    if-nez v6, :cond_6e

    .line 101
    const-string v11, "no sim card, don\'t switch"

    invoke-direct {v0, v11}, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;->log(Ljava/lang/String;)V

    .line 102
    return v14

    .line 106
    :cond_6e
    invoke-static {v3, v4, v5}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->getSimInfo([I[II)Z

    move-result v17

    if-nez v17, :cond_7b

    .line 107
    const-string v11, "cannot get sim operator info, don\'t switch"

    invoke-direct {v0, v11}, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;->log(Ljava/lang/String;)V

    .line 108
    const/4 v11, -0x2

    return v11

    .line 111
    :cond_7b
    const/16 v17, 0x0

    move/from16 v14, v17

    .local v14, "i":I
    :goto_7f
    if-ge v14, v2, :cond_ac

    .line 112
    aget v15, v3, v14

    if-ne v11, v15, :cond_88

    .line 113
    add-int/lit8 v7, v7, 0x1

    goto :goto_a7

    .line 114
    :cond_88
    aget v15, v3, v14

    sget-object v11, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;->mContext:Landroid/content/Context;

    invoke-static {v14, v15, v11}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->isCdmaCard(IILandroid/content/Context;)Z

    move-result v11

    if-eqz v11, :cond_99

    .line 115
    add-int/lit8 v9, v9, 0x1

    .line 116
    const/4 v11, 0x4

    aput v11, v3, v14

    .line 117
    move v10, v14

    goto :goto_a7

    .line 118
    :cond_99
    aget v11, v3, v14

    if-eqz v11, :cond_a7

    .line 119
    add-int/lit8 v8, v8, 0x1

    .line 120
    aget v11, v3, v14

    const/4 v15, 0x4

    if-eq v11, v15, :cond_a7

    .line 121
    const/4 v11, 0x3

    aput v11, v3, v14

    .line 111
    :cond_a7
    :goto_a7
    add-int/lit8 v14, v14, 0x1

    const/4 v11, 0x2

    const/4 v15, 0x1

    goto :goto_7f

    .line 125
    .end local v14    # "i":I
    :cond_ac
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "getHighCapabilityPhoneIdBySimType : Inserted SIM count: "

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v14, ", insertedStatus: "

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v14, ", tSimCount: "

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v14, ", wSimCount: "

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v14, ", cSimCount: "

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    .line 128
    invoke-static {v3}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 125
    invoke-direct {v0, v11}, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;->log(Ljava/lang/String;)V

    .line 131
    const/4 v11, 0x1

    invoke-static {v11}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->isSupportSimSwitchEnhancement(I)Z

    move-result v14

    if-eqz v14, :cond_119

    .line 133
    invoke-static {}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->isTPlusWSupport()Z

    move-result v14

    if-eqz v14, :cond_119

    .line 134
    const/4 v14, 0x0

    aget v15, v3, v14

    const/4 v14, 0x2

    if-ne v15, v14, :cond_10c

    aget v14, v3, v11

    const/4 v11, 0x3

    if-ne v14, v11, :cond_10d

    .line 136
    const/4 v1, 0x0

    goto :goto_119

    .line 134
    :cond_10c
    const/4 v11, 0x3

    .line 137
    :cond_10d
    const/4 v14, 0x0

    aget v15, v3, v14

    if-ne v15, v11, :cond_119

    const/4 v11, 0x1

    aget v14, v3, v11

    const/4 v11, 0x2

    if-ne v14, v11, :cond_119

    .line 139
    const/4 v1, 0x1

    .line 144
    :cond_119
    :goto_119
    const/4 v11, 0x2

    invoke-static {v11}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->isSupportSimSwitchEnhancement(I)Z

    move-result v14

    if-eqz v14, :cond_144

    .line 146
    const/4 v14, 0x0

    aget v15, v3, v14

    if-ne v15, v11, :cond_132

    const/4 v11, 0x1

    aget v14, v3, v11

    sget-object v15, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;->mContext:Landroid/content/Context;

    .line 147
    invoke-static {v11, v14, v15}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->isCdmaCard(IILandroid/content/Context;)Z

    move-result v14

    if-eqz v14, :cond_132

    .line 148
    const/4 v1, 0x1

    goto :goto_144

    .line 149
    :cond_132
    const/4 v11, 0x0

    aget v14, v3, v11

    sget-object v15, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;->mContext:Landroid/content/Context;

    invoke-static {v11, v14, v15}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->isCdmaCard(IILandroid/content/Context;)Z

    move-result v14

    if-eqz v14, :cond_144

    const/4 v11, 0x1

    aget v14, v3, v11

    const/4 v11, 0x2

    if-ne v14, v11, :cond_144

    .line 151
    const/4 v1, 0x0

    .line 156
    :cond_144
    :goto_144
    const/4 v11, 0x3

    invoke-static {v11}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->isSupportSimSwitchEnhancement(I)Z

    move-result v14

    if-eqz v14, :cond_170

    .line 158
    const/4 v14, 0x0

    aget v15, v3, v14

    sget-object v11, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;->mContext:Landroid/content/Context;

    invoke-static {v14, v15, v11}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->isCdmaCard(IILandroid/content/Context;)Z

    move-result v11

    if-eqz v11, :cond_15e

    const/4 v11, 0x1

    aget v14, v3, v11

    const/4 v11, 0x3

    if-ne v14, v11, :cond_15f

    .line 160
    const/4 v1, 0x0

    goto :goto_170

    .line 158
    :cond_15e
    const/4 v11, 0x3

    .line 161
    :cond_15f
    const/4 v14, 0x0

    aget v15, v3, v14

    if-ne v15, v11, :cond_170

    const/4 v11, 0x1

    aget v14, v3, v11

    sget-object v15, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;->mContext:Landroid/content/Context;

    .line 162
    invoke-static {v11, v14, v15}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->isCdmaCard(IILandroid/content/Context;)Z

    move-result v14

    if-eqz v14, :cond_170

    .line 163
    const/4 v1, 0x1

    .line 168
    :cond_170
    :goto_170
    const/4 v11, 0x0

    aget v11, v3, v11

    const/4 v14, 0x4

    if-ne v11, v14, :cond_183

    const/4 v11, 0x1

    aget v15, v3, v11

    if-ne v15, v14, :cond_183

    if-ne v8, v11, :cond_183

    if-ne v9, v11, :cond_183

    const/4 v11, -0x1

    if-eq v10, v11, :cond_183

    .line 171
    move v1, v10

    .line 174
    .end local v12    # "subManager":Landroid/telephony/SubscriptionManager;
    .end local v13    # "subList":Ljava/util/List;, "Ljava/util/List<Landroid/telephony/SubscriptionInfo;>;"
    :cond_183
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "getHighCapabilityPhoneIdBySimType : "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v0, v11}, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;->log(Ljava/lang/String;)V

    .line 175
    return v1
.end method

.method private blacklist handleNeedWaitImsi(Landroid/content/Intent;)V
    .registers 2
    .param p1, "intent"    # Landroid/content/Intent;

    .line 65
    return-void
.end method

.method private blacklist handleNeedWaitUnlock(Landroid/content/Intent;)V
    .registers 2
    .param p1, "intent"    # Landroid/content/Intent;

    .line 68
    return-void
.end method

.method private blacklist hasConnectivity()Z
    .registers 6

    .line 216
    sget-object v0, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;->mContext:Landroid/content/Context;

    .line 217
    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 218
    .local v0, "cm":Landroid/net/ConnectivityManager;
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v1

    .line 219
    .local v1, "info":Landroid/net/NetworkInfo;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "DataSubselector, networkinfo: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;->log(Ljava/lang/String;)V

    .line 220
    if-eqz v1, :cond_4c

    invoke-virtual {v1}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v2

    if-eqz v2, :cond_4c

    .line 221
    invoke-virtual {v1}, Landroid/net/NetworkInfo;->getDetailedState()Landroid/net/NetworkInfo$DetailedState;

    move-result-object v2

    .line 222
    .local v2, "state":Landroid/net/NetworkInfo$DetailedState;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "DataSubselector, DetailedState : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;->log(Ljava/lang/String;)V

    .line 223
    sget-object v3, Landroid/net/NetworkInfo$DetailedState;->CONNECTED:Landroid/net/NetworkInfo$DetailedState;

    if-ne v2, v3, :cond_4c

    .line 224
    const/4 v3, 0x1

    return v3

    .line 227
    .end local v2    # "state":Landroid/net/NetworkInfo$DetailedState;
    :cond_4c
    const/4 v2, 0x0

    return v2
.end method

.method private blacklist log(Ljava/lang/String;)V
    .registers 3
    .param p1, "txt"    # Ljava/lang/String;

    .line 252
    sget-boolean v0, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;->DBG:Z

    if-eqz v0, :cond_9

    .line 253
    sget-object v0, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;->LOG_TAG:Ljava/lang/String;

    invoke-static {v0, p1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 255
    :cond_9
    return-void
.end method


# virtual methods
.method public blacklist handleAirPlaneModeOff(Landroid/content/Intent;)V
    .registers 2
    .param p1, "intent"    # Landroid/content/Intent;

    .line 246
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;->subSelector(Landroid/content/Intent;)V

    .line 247
    return-void
.end method

.method public blacklist handleBootCompleteAction()V
    .registers 7

    .line 204
    const-string v0, "handleBootCompleteAction"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;->log(Ljava/lang/String;)V

    .line 205
    sget-object v0, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/telephony/TelephonyManager;->from(Landroid/content/Context;)Landroid/telephony/TelephonyManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/telephony/TelephonyManager;->getSimState(I)I

    move-result v0

    .line 206
    .local v0, "simState1":I
    sget-object v2, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;->mContext:Landroid/content/Context;

    invoke-static {v2}, Landroid/telephony/TelephonyManager;->from(Landroid/content/Context;)Landroid/telephony/TelephonyManager;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/telephony/TelephonyManager;->getSimState(I)I

    move-result v2

    .line 207
    .local v2, "simState2":I
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "subsidylock: simState1 :"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", simState2 : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;->log(Ljava/lang/String;)V

    .line 208
    if-ne v0, v3, :cond_49

    if-ne v2, v3, :cond_49

    .line 210
    const-string v3, "subsidylock: both SIM ABSENT, Set capability and data to phoneId 0"

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;->log(Ljava/lang/String;)V

    .line 211
    sget-object v3, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;->mCapabilitySwitch:Lcom/mediatek/internal/telephony/datasub/CapabilitySwitch;

    invoke-virtual {v3, v1}, Lcom/mediatek/internal/telephony/datasub/CapabilitySwitch;->setCapability(I)Z

    .line 213
    :cond_49
    return-void
.end method

.method public blacklist handleConnectivityAction()V
    .registers 3

    .line 231
    const-string v0, "handleConnectivityAction"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;->log(Ljava/lang/String;)V

    .line 232
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;->hasConnectivity()Z

    move-result v0

    const-string v1, "persist.vendor.subsidylock.connectivity_status"

    if-eqz v0, :cond_1c

    .line 233
    const-string v0, "SET CONNECTIVITY_STATUS TO 1"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;->log(Ljava/lang/String;)V

    .line 234
    nop

    .line 235
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    .line 234
    invoke-static {v1, v0}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2a

    .line 237
    :cond_1c
    const-string v0, "SET CONNECTIVITY_STATUS TO 0"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;->log(Ljava/lang/String;)V

    .line 238
    nop

    .line 239
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    .line 238
    invoke-static {v1, v0}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 241
    :goto_2a
    return-void
.end method

.method public blacklist handleDefaultDataChanged(Landroid/content/Intent;)V
    .registers 2
    .param p1, "intent"    # Landroid/content/Intent;

    .line 249
    return-void
.end method

.method public blacklist handleSimStateChanged(Landroid/content/Intent;)V
    .registers 5
    .param p1, "intent"    # Landroid/content/Intent;

    .line 45
    const-string v0, "android.telephony.extra.SIM_STATE"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 47
    .local v0, "simStatus":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "subsidylock: handleSimStateChanged: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;->log(Ljava/lang/String;)V

    .line 48
    const/16 v1, 0xa

    if-ne v0, v1, :cond_2c

    .line 49
    const-string v1, "handleSimStateChanged: INTENT_VALUE_ICC_IMSI"

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;->log(Ljava/lang/String;)V

    .line 51
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;->handleNeedWaitImsi(Landroid/content/Intent;)V

    .line 52
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;->handleNeedWaitUnlock(Landroid/content/Intent;)V

    .line 54
    :cond_2c
    return-void
.end method

.method public blacklist handleSubinfoRecordUpdated(Landroid/content/Intent;)V
    .registers 5
    .param p1, "intent"    # Landroid/content/Intent;

    .line 58
    const-string v0, "simDetectStatus"

    const/4 v1, 0x4

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 60
    .local v0, "detectedType":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleSubinfoRecordUpdated: detectedType = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;->log(Ljava/lang/String;)V

    .line 61
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;->subSelector(Landroid/content/Intent;)V

    .line 62
    return-void
.end method

.method public blacklist init(Lcom/mediatek/internal/telephony/datasub/DataSubSelector;Lcom/mediatek/internal/telephony/datasub/ISimSwitchForDSSExt;)V
    .registers 4
    .param p1, "dataSubSelector"    # Lcom/mediatek/internal/telephony/datasub/DataSubSelector;
    .param p2, "simSwitchForDSS"    # Lcom/mediatek/internal/telephony/datasub/ISimSwitchForDSSExt;

    .line 38
    sput-object p1, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;->mDataSubSelector:Lcom/mediatek/internal/telephony/datasub/DataSubSelector;

    .line 39
    sget-object v0, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;->mContext:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/mediatek/internal/telephony/datasub/CapabilitySwitch;->getInstance(Landroid/content/Context;Lcom/mediatek/internal/telephony/datasub/DataSubSelector;)Lcom/mediatek/internal/telephony/datasub/CapabilitySwitch;

    move-result-object v0

    sput-object v0, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;->mCapabilitySwitch:Lcom/mediatek/internal/telephony/datasub/CapabilitySwitch;

    .line 40
    sput-object p2, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;->mSimSwitchForDSS:Lcom/mediatek/internal/telephony/datasub/ISimSwitchForDSSExt;

    .line 41
    return-void
.end method

.method public blacklist subSelector(Landroid/content/Intent;)V
    .registers 5
    .param p1, "intent"    # Landroid/content/Intent;

    .line 181
    const/4 v0, -0x1

    .line 183
    .local v0, "phoneId":I
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;->getHighCapabilityPhoneIdBySimType()I

    move-result v0

    .line 185
    const/4 v1, -0x3

    if-ne v0, v1, :cond_9

    .line 186
    return-void

    .line 187
    :cond_9
    const/4 v1, -0x1

    if-ne v0, v1, :cond_18

    .line 189
    invoke-static {}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getInstance()Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultDataSubId()I

    move-result v1

    .line 190
    .local v1, "defDataSubId":I
    invoke-static {v1}, Landroid/telephony/SubscriptionManager;->getPhoneId(I)I

    move-result v0

    .line 193
    .end local v1    # "defDataSubId":I
    :cond_18
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Default data phoneid = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;->log(Ljava/lang/String;)V

    .line 195
    if-ltz v0, :cond_43

    sget-object v1, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;->mDataSubSelector:Lcom/mediatek/internal/telephony/datasub/DataSubSelector;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->getPhoneNum()I

    move-result v1

    if-ge v0, v1, :cond_43

    .line 196
    invoke-static {}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->getMainCapabilityPhoneId()I

    move-result v1

    if-eq v0, v1, :cond_43

    .line 198
    sget-object v1, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;->mCapabilitySwitch:Lcom/mediatek/internal/telephony/datasub/CapabilitySwitch;

    invoke-virtual {v1, v0}, Lcom/mediatek/internal/telephony/datasub/CapabilitySwitch;->setCapability(I)Z

    .line 200
    :cond_43
    return-void
.end method
