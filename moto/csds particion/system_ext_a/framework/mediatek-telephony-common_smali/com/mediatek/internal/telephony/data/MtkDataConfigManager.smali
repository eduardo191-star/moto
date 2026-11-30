.class public Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;
.super Lcom/android/internal/telephony/data/DataConfigManager;
.source "MtkDataConfigManager.java"


# static fields
.field private static final blacklist LOG_TAG:Ljava/lang/String; = "MtkDCM"

.field private static final blacklist SKIP_DATA_STALL_ALARM:Ljava/lang/String; = "persist.vendor.skip.data.stall.alarm"


# instance fields
.field private blacklist mCcDomesticRoamingEnabled:Z

.field private blacklist mCcDomesticRoamingSpecifiedNw:[Ljava/lang/String;

.field private blacklist mCcIntlRoamingEnabled:Z

.field private blacklist mHandleDialingDuringCall:Z

.field private blacklist mMtuForTestSim:I

.field private blacklist mSkipDataStallApnList:[Ljava/lang/String;

.field private blacklist mSkipRoamingOnIwlanApnTypes:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mVolteIotFirewall:Z


# direct methods
.method public constructor blacklist <init>(Lcom/android/internal/telephony/Phone;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;)V
    .registers 6
    .param p1, "phone"    # Lcom/android/internal/telephony/Phone;
    .param p2, "looper"    # Landroid/os/Looper;
    .param p3, "featureFlags"    # Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 79
    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/telephony/data/DataConfigManager;-><init>(Lcom/android/internal/telephony/Phone;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    .line 68
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->mSkipDataStallApnList:[Ljava/lang/String;

    .line 69
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->mSkipRoamingOnIwlanApnTypes:Ljava/util/Set;

    .line 70
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->mCcDomesticRoamingEnabled:Z

    .line 71
    iput-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->mCcDomesticRoamingSpecifiedNw:[Ljava/lang/String;

    .line 72
    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->mCcIntlRoamingEnabled:Z

    .line 73
    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->mVolteIotFirewall:Z

    .line 74
    iput v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->mMtuForTestSim:I

    .line 75
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->mHandleDialingDuringCall:Z

    .line 80
    return-void
.end method

.method private blacklist log(Ljava/lang/String;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;

    .line 237
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->mLogTag:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkDCM"

    invoke-static {v1, v0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 238
    return-void
.end method

.method private blacklist loge(Ljava/lang/String;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;

    .line 241
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->mLogTag:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkDCM"

    invoke-static {v1, v0}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 242
    return-void
.end method

.method private blacklist updateHandleDialingDuringCall(Landroid/os/PersistableBundle;)V
    .registers 3
    .param p1, "config"    # Landroid/os/PersistableBundle;

    .line 140
    if-eqz p1, :cond_a

    .line 141
    const-string v0, "mtk_handle_dialing_data_during_call_bool"

    invoke-virtual {p1, v0}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->mHandleDialingDuringCall:Z

    .line 144
    :cond_a
    return-void
.end method

.method private blacklist updateMtuForTestSim(Landroid/os/PersistableBundle;)V
    .registers 3
    .param p1, "config"    # Landroid/os/PersistableBundle;

    .line 125
    if-eqz p1, :cond_a

    .line 126
    const-string v0, "mtk_test_sim_mtu_value_int"

    invoke-virtual {p1, v0}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->mMtuForTestSim:I

    .line 129
    :cond_a
    return-void
.end method

.method private blacklist updateRoamingConfigs(Landroid/os/PersistableBundle;)V
    .registers 8
    .param p1, "config"    # Landroid/os/PersistableBundle;

    .line 107
    if-nez p1, :cond_3

    return-void

    .line 109
    :cond_3
    const-string v0, "mtk_skip_roaming_data_on_iwlan_apn_types_int_array"

    invoke-virtual {p1, v0}, Landroid/os/PersistableBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v0

    .line 111
    .local v0, "apnTypes":[I
    if-eqz v0, :cond_1d

    .line 112
    array-length v1, v0

    const/4 v2, 0x0

    :goto_d
    if-ge v2, v1, :cond_1d

    aget v3, v0, v2

    .line 113
    .local v3, "apn":I
    iget-object v4, p0, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->mSkipRoamingOnIwlanApnTypes:Ljava/util/Set;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 112
    .end local v3    # "apn":I
    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    .line 116
    :cond_1d
    const-string v1, "mtk_domestic_roaming_enabled_only_by_mobile_data_setting"

    invoke-virtual {p1, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->mCcDomesticRoamingEnabled:Z

    .line 118
    const-string v1, "mtk_domestic_roaming_enabled_only_by_mobile_data_setting_check_nw_plmn"

    invoke-virtual {p1, v1}, Landroid/os/PersistableBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->mCcDomesticRoamingSpecifiedNw:[Ljava/lang/String;

    .line 120
    const-string v1, "mtk_intl_roaming_enabled_only_by_roaming_data_setting"

    invoke-virtual {p1, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->mCcIntlRoamingEnabled:Z

    .line 122
    return-void
.end method

.method private blacklist updateSkipDataStallApnList(Landroid/os/PersistableBundle;)V
    .registers 3
    .param p1, "config"    # Landroid/os/PersistableBundle;

    .line 100
    if-eqz p1, :cond_a

    .line 101
    const-string v0, "mtk_skip_data_stall_apn_list_strings"

    invoke-virtual {p1, v0}, Landroid/os/PersistableBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->mSkipDataStallApnList:[Ljava/lang/String;

    .line 104
    :cond_a
    return-void
.end method

.method private blacklist updateVolteIOTConfig(Landroid/os/PersistableBundle;)V
    .registers 4
    .param p1, "config"    # Landroid/os/PersistableBundle;

    .line 132
    if-eqz p1, :cond_22

    .line 133
    const-string v0, "mtk_volte_iot_firewall_enable_bool"

    invoke-virtual {p1, v0}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->mVolteIotFirewall:Z

    .line 135
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateVolteIOTConfig: mVolteIotFirewall "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->mVolteIotFirewall:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->log(Ljava/lang/String;)V

    .line 137
    :cond_22
    return-void
.end method


# virtual methods
.method public blacklist getDataFdnSupported()Z
    .registers 6

    .line 215
    const/4 v0, 0x0

    .line 216
    .local v0, "isDataFdnSupported":Z
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 217
    const-string v2, "carrier_config"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/CarrierConfigManager;

    .line 218
    .local v1, "configManager":Landroid/telephony/CarrierConfigManager;
    if-nez v1, :cond_17

    .line 219
    const-string v2, "config manager is null, return false."

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->loge(Ljava/lang/String;)V

    .line 220
    return v0

    .line 222
    :cond_17
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/telephony/CarrierConfigManager;->getConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v2

    .line 223
    .local v2, "b":Landroid/os/PersistableBundle;
    if-nez v2, :cond_29

    .line 224
    const-string v3, "PersistableBundle is null, return false."

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->loge(Ljava/lang/String;)V

    .line 225
    return v0

    .line 227
    :cond_29
    const-string v3, "mtk_data_fdn_supported_bool"

    invoke-virtual {v2, v3}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    .line 228
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "get data Fdn Supported: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->log(Ljava/lang/String;)V

    .line 229
    return v0
.end method

.method public blacklist getDomesticRoamingConfig()Z
    .registers 4

    .line 195
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->mCcDomesticRoamingEnabled:Z

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->mCcDomesticRoamingSpecifiedNw:[Ljava/lang/String;

    if-nez v0, :cond_9

    goto :goto_1e

    .line 198
    :cond_9
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->mCcDomesticRoamingSpecifiedNw:[Ljava/lang/String;

    .line 199
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/telephony/TelephonyManager;->getNetworkOperatorForPhone(I)Ljava/lang/String;

    move-result-object v1

    .line 198
    invoke-static {v0, v1}, Lcom/android/internal/util/ArrayUtils;->contains([Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0

    .line 196
    :cond_1e
    :goto_1e
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->mCcDomesticRoamingEnabled:Z

    return v0
.end method

.method public blacklist getHandleDialingDuringCall()Z
    .registers 2

    .line 233
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->mHandleDialingDuringCall:Z

    return v0
.end method

.method public blacklist getInternatioalRoamingConfig()Z
    .registers 2

    .line 203
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->mCcIntlRoamingEnabled:Z

    return v0
.end method

.method public blacklist getMtuForTestSim()I
    .registers 2

    .line 211
    iget v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->mMtuForTestSim:I

    return v0
.end method

.method public blacklist getSkipRoamingOnIwlanApnTypes()Ljava/util/Set;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 190
    new-instance v0, Ljava/util/HashSet;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->mSkipRoamingOnIwlanApnTypes:Ljava/util/Set;

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 191
    .local v0, "types":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/Integer;>;"
    return-object v0
.end method

.method public blacklist getVolteIotFirewallConfig()Z
    .registers 2

    .line 207
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->mVolteIotFirewall:Z

    return v0
.end method

.method public blacklist isPingTestBeforeAutoDataSwitchRequired()Z
    .registers 3

    .line 94
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->mPhone:Lcom/android/internal/telephony/Phone;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/Phone;->getHalVersion(I)Lcom/android/internal/telephony/HalVersion;

    move-result-object v0

    sget-object v1, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_2_1:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/HalVersion;->less(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v0

    if-eqz v0, :cond_11

    const/4 v0, 0x0

    return v0

    .line 96
    :cond_11
    invoke-super {p0}, Lcom/android/internal/telephony/data/DataConfigManager;->isPingTestBeforeAutoDataSwitchRequired()Z

    move-result v0

    return v0
.end method

.method public blacklist shouldSkipDataStall(Ljava/lang/String;)Z
    .registers 13
    .param p1, "apn"    # Ljava/lang/String;

    .line 147
    const/4 v0, 0x1

    .line 148
    .local v0, "skipStall":Z
    const/4 v1, 0x0

    .line 150
    .local v1, "isTestSim":Z
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v2

    .line 151
    .local v2, "phoneId":I
    invoke-static {}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->getInstance()Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    move-result-object v3

    .line 153
    .local v3, "dcHelper":Lcom/mediatek/internal/telephony/data/MtkDataHelper;
    invoke-static {v2}, Landroid/telephony/SubscriptionManager;->isValidPhoneId(I)Z

    move-result v4

    if-eqz v4, :cond_1b

    if-eqz v3, :cond_1b

    .line 154
    invoke-virtual {v3, v2}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->isTestIccCard(I)Z

    move-result v4

    if-eqz v4, :cond_1b

    .line 155
    const/4 v1, 0x1

    .line 158
    :cond_1b
    const-string v4, "persist.vendor.skip.data.stall.alarm"

    if-eqz v1, :cond_2f

    .line 159
    invoke-static {v4}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "0"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2d

    .line 160
    const/4 v0, 0x0

    goto :goto_3e

    .line 163
    :cond_2d
    const/4 v0, 0x1

    goto :goto_3e

    .line 166
    :cond_2f
    invoke-static {v4}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "1"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3d

    .line 167
    const/4 v0, 0x1

    goto :goto_3e

    .line 170
    :cond_3d
    const/4 v0, 0x0

    .line 173
    :goto_3e
    const/4 v4, 0x1

    if-eqz v0, :cond_58

    .line 174
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "skipStall, sim type: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->log(Ljava/lang/String;)V

    .line 175
    return v4

    .line 179
    :cond_58
    iget-object v5, p0, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->mSkipDataStallApnList:[Ljava/lang/String;

    const/4 v6, 0x0

    if-eqz v5, :cond_71

    .line 180
    iget-object v5, p0, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->mSkipDataStallApnList:[Ljava/lang/String;

    array-length v7, v5

    move v8, v6

    :goto_61
    if-ge v8, v7, :cond_71

    aget-object v9, v5, v8

    .line 181
    .local v9, "item":Ljava/lang/String;
    if-eqz v9, :cond_6e

    invoke-virtual {v9, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    .line 182
    return v4

    .line 180
    .end local v9    # "item":Ljava/lang/String;
    :cond_6e
    add-int/lit8 v8, v8, 0x1

    goto :goto_61

    .line 186
    :cond_71
    return v6
.end method

.method public blacklist updateMtkExtendConfig(Landroid/os/PersistableBundle;)V
    .registers 2
    .param p1, "config"    # Landroid/os/PersistableBundle;

    .line 84
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->updateSkipDataStallApnList(Landroid/os/PersistableBundle;)V

    .line 85
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->updateRoamingConfigs(Landroid/os/PersistableBundle;)V

    .line 86
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->updateVolteIOTConfig(Landroid/os/PersistableBundle;)V

    .line 87
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->updateMtuForTestSim(Landroid/os/PersistableBundle;)V

    .line 88
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->updateHandleDialingDuringCall(Landroid/os/PersistableBundle;)V

    .line 89
    return-void
.end method
