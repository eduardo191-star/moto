.class public final Landroid/net/wifi/WifiNetworkSuggestion$Builder;
.super Ljava/lang/Object;
.source "WifiNetworkSuggestion.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/wifi/WifiNetworkSuggestion;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# static fields
.field private static final blacklist UNASSIGNED_PRIORITY:I = -0x1

.field private static final blacklist WPA3_ENTERPRISE_192_BIT:I = 0x2

.field private static final blacklist WPA3_ENTERPRISE_AUTO:I = 0x0

.field private static final blacklist WPA3_ENTERPRISE_STANDARD:I = 0x1


# instance fields
.field private blacklist mBssid:Landroid/net/MacAddress;

.field private blacklist mCarrierId:I

.field private blacklist mIsAppInteractionRequired:Z

.field private blacklist mIsCarrierMerged:Z

.field private blacklist mIsEnhancedOpen:Z

.field private blacklist mIsHiddenSSID:Z

.field private blacklist mIsInitialAutojoinEnabled:Z

.field private blacklist mIsNetworkOemPaid:Z

.field private blacklist mIsNetworkOemPrivate:Z

.field private blacklist mIsNetworkRestricted:Z

.field private blacklist mIsNetworkUntrusted:Z

.field private blacklist mIsSharedWithUser:Z

.field private blacklist mIsSharedWithUserSet:Z

.field private blacklist mIsUserInteractionRequired:Z

.field private blacklist mIsWifi7Enabled:Z

.field private blacklist mMacRandomizationSetting:I

.field private blacklist mMeteredOverride:I

.field private blacklist mPasspointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

.field private blacklist mPriority:I

.field private blacklist mPriorityGroup:I

.field private blacklist mSaeH2eOnlyMode:Z

.field private blacklist mSubscriptionGroup:Landroid/os/ParcelUuid;

.field private blacklist mSubscriptionId:I

.field private blacklist mWapiEnterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

.field private blacklist mWapiPskPassphrase:Ljava/lang/String;

.field private blacklist mWifiSsid:Landroid/net/wifi/WifiSsid;

.field private blacklist mWpa2EnterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

.field private blacklist mWpa2PskPassphrase:Ljava/lang/String;

.field private blacklist mWpa3EnterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

.field private blacklist mWpa3EnterpriseType:I

.field private blacklist mWpa3SaePassphrase:Ljava/lang/String;


# direct methods
.method public constructor whitelist <init>()V
    .registers 5

    .line 250
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 130
    const/4 v0, 0x0

    iput v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mWpa3EnterpriseType:I

    .line 251
    const/4 v1, 0x0

    iput-object v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mBssid:Landroid/net/MacAddress;

    .line 252
    iput-boolean v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsEnhancedOpen:Z

    .line 253
    iput-object v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mWpa2PskPassphrase:Ljava/lang/String;

    .line 254
    iput-object v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mWpa3SaePassphrase:Ljava/lang/String;

    .line 255
    iput-object v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mWpa2EnterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    .line 256
    iput-object v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mWpa3EnterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    .line 257
    iput-object v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mPasspointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    .line 258
    iput-boolean v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsHiddenSSID:Z

    .line 259
    iput-boolean v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsAppInteractionRequired:Z

    .line 260
    iput-boolean v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsUserInteractionRequired:Z

    .line 261
    iput v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mMeteredOverride:I

    .line 262
    const/4 v2, 0x1

    iput-boolean v2, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsSharedWithUser:Z

    .line 263
    iput-boolean v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsSharedWithUserSet:Z

    .line 264
    iput-boolean v2, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsInitialAutojoinEnabled:Z

    .line 265
    const/4 v3, -0x1

    iput v3, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mPriority:I

    .line 266
    iput v3, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mCarrierId:I

    .line 267
    iput-object v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mWapiPskPassphrase:Ljava/lang/String;

    .line 268
    iput-object v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mWapiEnterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    .line 269
    iput-boolean v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsNetworkUntrusted:Z

    .line 270
    iput-boolean v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsNetworkOemPaid:Z

    .line 271
    iput-boolean v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsNetworkOemPrivate:Z

    .line 272
    iput-boolean v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsCarrierMerged:Z

    .line 273
    iput v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mPriorityGroup:I

    .line 274
    iput v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mMacRandomizationSetting:I

    .line 275
    iput v3, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mSubscriptionId:I

    .line 276
    iput-boolean v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mSaeH2eOnlyMode:Z

    .line 277
    iput-boolean v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsNetworkRestricted:Z

    .line 278
    iput-object v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mSubscriptionGroup:Landroid/os/ParcelUuid;

    .line 279
    iput-object v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mWifiSsid:Landroid/net/wifi/WifiSsid;

    .line 280
    iput-boolean v2, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsWifi7Enabled:Z

    .line 281
    return-void
.end method

.method private blacklist buildWifiConfiguration()Landroid/net/wifi/WifiConfiguration;
    .registers 4

    .line 1079
    new-instance v0, Landroid/net/wifi/WifiConfiguration;

    invoke-direct {v0}, Landroid/net/wifi/WifiConfiguration;-><init>()V

    .line 1081
    .local v0, "wifiConfiguration":Landroid/net/wifi/WifiConfiguration;
    iget-object v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mWifiSsid:Landroid/net/wifi/WifiSsid;

    invoke-virtual {v1}, Landroid/net/wifi/WifiSsid;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 1082
    iget-object v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mBssid:Landroid/net/MacAddress;

    if-eqz v1, :cond_19

    .line 1083
    iget-object v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mBssid:Landroid/net/MacAddress;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    .line 1086
    :cond_19
    invoke-direct {p0, v0}, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->setSecurityParamsInWifiConfiguration(Landroid/net/wifi/WifiConfiguration;)V

    .line 1088
    iget-boolean v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsHiddenSSID:Z

    iput-boolean v1, v0, Landroid/net/wifi/WifiConfiguration;->hiddenSSID:Z

    .line 1089
    iget v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mPriority:I

    iput v1, v0, Landroid/net/wifi/WifiConfiguration;->priority:I

    .line 1090
    iget v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mMeteredOverride:I

    iput v1, v0, Landroid/net/wifi/WifiConfiguration;->meteredOverride:I

    .line 1091
    iget v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mCarrierId:I

    iput v1, v0, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    .line 1092
    iget-boolean v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsNetworkUntrusted:Z

    const/4 v2, 0x1

    xor-int/2addr v1, v2

    iput-boolean v1, v0, Landroid/net/wifi/WifiConfiguration;->trusted:Z

    .line 1093
    iget-boolean v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsNetworkOemPaid:Z

    iput-boolean v1, v0, Landroid/net/wifi/WifiConfiguration;->oemPaid:Z

    .line 1094
    iget-boolean v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsNetworkOemPrivate:Z

    iput-boolean v1, v0, Landroid/net/wifi/WifiConfiguration;->oemPrivate:Z

    .line 1095
    iget-boolean v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsCarrierMerged:Z

    iput-boolean v1, v0, Landroid/net/wifi/WifiConfiguration;->carrierMerged:Z

    .line 1096
    nop

    .line 1097
    iget v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mMacRandomizationSetting:I

    if-ne v1, v2, :cond_45

    .line 1098
    const/4 v2, 0x2

    goto :goto_46

    .line 1099
    :cond_45
    nop

    :goto_46
    iput v2, v0, Landroid/net/wifi/WifiConfiguration;->macRandomizationSetting:I

    .line 1100
    iget v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mSubscriptionId:I

    iput v1, v0, Landroid/net/wifi/WifiConfiguration;->subscriptionId:I

    .line 1101
    iget-boolean v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsNetworkRestricted:Z

    iput-boolean v1, v0, Landroid/net/wifi/WifiConfiguration;->restricted:Z

    .line 1102
    iget-object v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mSubscriptionGroup:Landroid/os/ParcelUuid;

    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiConfiguration;->setSubscriptionGroup(Landroid/os/ParcelUuid;)V

    .line 1103
    iget-boolean v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsWifi7Enabled:Z

    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiConfiguration;->setWifi7Enabled(Z)V

    .line 1104
    return-object v0
.end method

.method private blacklist buildWifiConfigurationForPasspoint()Landroid/net/wifi/WifiConfiguration;
    .registers 5

    .line 1126
    new-instance v0, Landroid/net/wifi/WifiConfiguration;

    invoke-direct {v0}, Landroid/net/wifi/WifiConfiguration;-><init>()V

    .line 1127
    .local v0, "wifiConfiguration":Landroid/net/wifi/WifiConfiguration;
    iget-object v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mPasspointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getHomeSp()Landroid/net/wifi/hotspot2/pps/HomeSp;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/wifi/hotspot2/pps/HomeSp;->getFqdn()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroid/net/wifi/WifiConfiguration;->FQDN:Ljava/lang/String;

    .line 1128
    iget-object v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mPasspointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getUniqueId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiConfiguration;->setPasspointUniqueId(Ljava/lang/String;)V

    .line 1129
    iget v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mPriority:I

    iput v1, v0, Landroid/net/wifi/WifiConfiguration;->priority:I

    .line 1130
    iget v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mMeteredOverride:I

    iput v1, v0, Landroid/net/wifi/WifiConfiguration;->meteredOverride:I

    .line 1131
    iget-boolean v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsNetworkUntrusted:Z

    const/4 v2, 0x1

    xor-int/2addr v1, v2

    iput-boolean v1, v0, Landroid/net/wifi/WifiConfiguration;->trusted:Z

    .line 1132
    iget-boolean v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsNetworkOemPaid:Z

    iput-boolean v1, v0, Landroid/net/wifi/WifiConfiguration;->oemPaid:Z

    .line 1133
    iget-boolean v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsNetworkOemPrivate:Z

    iput-boolean v1, v0, Landroid/net/wifi/WifiConfiguration;->oemPrivate:Z

    .line 1134
    iget-boolean v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsCarrierMerged:Z

    iput-boolean v1, v0, Landroid/net/wifi/WifiConfiguration;->carrierMerged:Z

    .line 1135
    iget v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mCarrierId:I

    iput v1, v0, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    .line 1136
    iget v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mSubscriptionId:I

    iput v1, v0, Landroid/net/wifi/WifiConfiguration;->subscriptionId:I

    .line 1137
    nop

    .line 1138
    iget v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mMacRandomizationSetting:I

    if-ne v1, v2, :cond_43

    .line 1139
    const/4 v1, 0x2

    goto :goto_44

    .line 1140
    :cond_43
    move v1, v2

    :goto_44
    iput v1, v0, Landroid/net/wifi/WifiConfiguration;->macRandomizationSetting:I

    .line 1141
    iget-boolean v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsNetworkRestricted:Z

    iput-boolean v1, v0, Landroid/net/wifi/WifiConfiguration;->restricted:Z

    .line 1142
    iget-object v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mSubscriptionGroup:Landroid/os/ParcelUuid;

    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiConfiguration;->setSubscriptionGroup(Landroid/os/ParcelUuid;)V

    .line 1143
    iget-boolean v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsWifi7Enabled:Z

    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiConfiguration;->setWifi7Enabled(Z)V

    .line 1144
    iget-object v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mPasspointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    iget v3, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mCarrierId:I

    invoke-virtual {v1, v3}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->setCarrierId(I)V

    .line 1145
    iget-object v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mPasspointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    iget v3, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mSubscriptionId:I

    invoke-virtual {v1, v3}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->setSubscriptionId(I)V

    .line 1146
    iget-object v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mPasspointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    iget-object v3, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mSubscriptionGroup:Landroid/os/ParcelUuid;

    invoke-virtual {v1, v3}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->setSubscriptionGroup(Landroid/os/ParcelUuid;)V

    .line 1147
    iget-object v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mPasspointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    iget v3, v0, Landroid/net/wifi/WifiConfiguration;->meteredOverride:I

    invoke-virtual {v1, v3}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->setMeteredOverride(I)V

    .line 1148
    iget-object v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mPasspointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    iget-boolean v3, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsNetworkOemPrivate:Z

    invoke-virtual {v1, v3}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->setOemPrivate(Z)V

    .line 1149
    iget-object v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mPasspointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    iget-boolean v3, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsNetworkOemPaid:Z

    invoke-virtual {v1, v3}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->setOemPaid(Z)V

    .line 1150
    iget-object v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mPasspointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    iget-boolean v3, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsCarrierMerged:Z

    invoke-virtual {v1, v3}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->setCarrierMerged(Z)V

    .line 1153
    iget-object v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mPasspointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v1, v2}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->setMacRandomizationEnabled(Z)V

    .line 1154
    iget-object v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mPasspointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    iget v3, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mMacRandomizationSetting:I

    if-ne v3, v2, :cond_91

    goto :goto_92

    :cond_91
    const/4 v2, 0x0

    :goto_92
    invoke-virtual {v1, v2}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->setNonPersistentMacRandomizationEnabled(Z)V

    .line 1156
    return-object v0
.end method

.method private blacklist isEnterpriseSuggestion()Z
    .registers 2

    .line 1305
    iget-object v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mWpa2EnterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    if-nez v0, :cond_13

    iget-object v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mWpa3EnterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    if-nez v0, :cond_13

    iget-object v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mWapiEnterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    if-nez v0, :cond_13

    iget-object v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mPasspointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    if-eqz v0, :cond_11

    goto :goto_13

    :cond_11
    const/4 v0, 0x0

    goto :goto_14

    :cond_13
    :goto_13
    const/4 v0, 0x1

    :goto_14
    return v0
.end method

.method private blacklist setSecurityParamsInWifiConfiguration(Landroid/net/wifi/WifiConfiguration;)V
    .registers 6
    .param p1, "configuration"    # Landroid/net/wifi/WifiConfiguration;

    .line 1028
    iget-object v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mWpa2PskPassphrase:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x2

    const-string v2, "\""

    if-nez v0, :cond_29

    .line 1029
    invoke-virtual {p1, v1}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(I)V

    .line 1031
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mWpa2PskPassphrase:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    goto/16 :goto_e8

    .line 1032
    :cond_29
    iget-object v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mWpa3SaePassphrase:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_59

    .line 1033
    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(I)V

    .line 1035
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mWpa3SaePassphrase:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    .line 1036
    iget-boolean v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mSaeH2eOnlyMode:Z

    if-eqz v0, :cond_e8

    iget-boolean v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mSaeH2eOnlyMode:Z

    invoke-virtual {p1, v0}, Landroid/net/wifi/WifiConfiguration;->enableSaeH2eOnlyMode(Z)V

    goto/16 :goto_e8

    .line 1037
    :cond_59
    iget-object v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mWpa2EnterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    if-eqz v0, :cond_67

    .line 1038
    const/4 v0, 0x3

    invoke-virtual {p1, v0}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(I)V

    .line 1039
    iget-object v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mWpa2EnterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    iput-object v0, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    goto/16 :goto_e8

    .line 1040
    :cond_67
    iget-object v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mWpa3EnterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    if-eqz v0, :cond_a7

    .line 1041
    iget v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mWpa3EnterpriseType:I

    const/4 v2, 0x5

    if-nez v0, :cond_95

    iget-object v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mWpa3EnterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    .line 1042
    invoke-virtual {v0}, Landroid/net/wifi/WifiEnterpriseConfig;->getEapMethod()I

    move-result v0

    const/4 v3, 0x1

    if-ne v0, v3, :cond_95

    iget-object v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mWpa3EnterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    .line 1044
    invoke-virtual {v0}, Landroid/net/wifi/WifiEnterpriseConfig;->getClientCertificate()Ljava/security/cert/X509Certificate;

    move-result-object v0

    .line 1043
    invoke-static {v0}, Landroid/net/wifi/WifiEnterpriseConfig;->isSuiteBCipherCert(Ljava/security/cert/X509Certificate;)Z

    move-result v0

    if-eqz v0, :cond_95

    iget-object v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mWpa3EnterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    .line 1046
    invoke-virtual {v0}, Landroid/net/wifi/WifiEnterpriseConfig;->getCaCertificate()Ljava/security/cert/X509Certificate;

    move-result-object v0

    .line 1045
    invoke-static {v0}, Landroid/net/wifi/WifiEnterpriseConfig;->isSuiteBCipherCert(Ljava/security/cert/X509Certificate;)Z

    move-result v0

    if-eqz v0, :cond_95

    .line 1048
    invoke-virtual {p1, v2}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(I)V

    goto :goto_a2

    .line 1050
    :cond_95
    iget v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mWpa3EnterpriseType:I

    if-ne v0, v1, :cond_9d

    .line 1052
    invoke-virtual {p1, v2}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(I)V

    goto :goto_a2

    .line 1056
    :cond_9d
    const/16 v0, 0x9

    invoke-virtual {p1, v0}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(I)V

    .line 1059
    :goto_a2
    iget-object v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mWpa3EnterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    iput-object v0, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    goto :goto_e8

    .line 1060
    :cond_a7
    iget-boolean v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsEnhancedOpen:Z

    if-eqz v0, :cond_b0

    .line 1061
    const/4 v0, 0x6

    invoke-virtual {p1, v0}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(I)V

    goto :goto_e8

    .line 1062
    :cond_b0
    iget-object v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mWapiPskPassphrase:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_d6

    .line 1063
    const/4 v0, 0x7

    invoke-virtual {p1, v0}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(I)V

    .line 1065
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mWapiPskPassphrase:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    goto :goto_e8

    .line 1066
    :cond_d6
    iget-object v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mWapiEnterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    if-eqz v0, :cond_e4

    .line 1067
    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(I)V

    .line 1068
    iget-object v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mWapiEnterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    iput-object v0, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    goto :goto_e8

    .line 1070
    :cond_e4
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(I)V

    .line 1072
    :cond_e8
    :goto_e8
    return-void
.end method

.method private blacklist validateSecurityParams()V
    .registers 5

    .line 1108
    const/4 v0, 0x0

    .line 1109
    .local v0, "numSecurityTypes":I
    iget-boolean v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsEnhancedOpen:Z

    add-int/2addr v0, v1

    .line 1110
    iget-object v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mWpa2PskPassphrase:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x1

    xor-int/2addr v1, v2

    add-int/2addr v0, v1

    .line 1111
    iget-object v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mWpa3SaePassphrase:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    xor-int/2addr v1, v2

    add-int/2addr v0, v1

    .line 1112
    iget-object v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mWapiPskPassphrase:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    xor-int/2addr v1, v2

    add-int/2addr v0, v1

    .line 1113
    iget-object v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mWpa2EnterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    const/4 v3, 0x0

    if-eqz v1, :cond_24

    move v1, v2

    goto :goto_25

    :cond_24
    move v1, v3

    :goto_25
    add-int/2addr v0, v1

    .line 1114
    iget-object v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mWpa3EnterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    if-eqz v1, :cond_2c

    move v1, v2

    goto :goto_2d

    :cond_2c
    move v1, v3

    :goto_2d
    add-int/2addr v0, v1

    .line 1115
    iget-object v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mWapiEnterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    if-eqz v1, :cond_34

    move v1, v2

    goto :goto_35

    :cond_34
    move v1, v3

    :goto_35
    add-int/2addr v0, v1

    .line 1116
    iget-object v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mPasspointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    if-eqz v1, :cond_3b

    move v3, v2

    :cond_3b
    add-int/2addr v0, v3

    .line 1117
    if-gt v0, v2, :cond_3f

    .line 1123
    return-void

    .line 1118
    :cond_3f
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "only one of setIsEnhancedOpen, setWpa2Passphrase, setWpa3Passphrase, setWpa2EnterpriseConfig, setWpa3EnterpriseConfig setWapiPassphrase, setWapiCertSuite, setIsWapiCertSuiteAuto or setPasspointConfig can be invoked for network suggestion"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method


# virtual methods
.method public whitelist build()Landroid/net/wifi/WifiNetworkSuggestion;
    .registers 12

    .line 1212
    invoke-direct {p0}, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->validateSecurityParams()V

    .line 1214
    iget-object v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mPasspointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    .line 1225
    iget-object v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mWifiSsid:Landroid/net/wifi/WifiSsid;

    .line 1214
    const/4 v2, 0x0

    if-eqz v0, :cond_27

    .line 1215
    if-nez v1, :cond_1f

    .line 1219
    iget-boolean v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsHiddenSSID:Z

    if-nez v0, :cond_17

    .line 1223
    invoke-direct {p0}, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->buildWifiConfigurationForPasspoint()Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    move-object v4, v0

    .local v0, "wifiConfiguration":Landroid/net/wifi/WifiConfiguration;
    goto/16 :goto_86

    .line 1220
    .end local v0    # "wifiConfiguration":Landroid/net/wifi/WifiConfiguration;
    :cond_17
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "setIsHiddenSsid should not be invoked for suggestion with Passpoint configuration"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1216
    :cond_1f
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "setSsid should not be invoked for suggestion with Passpoint configuration"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1225
    :cond_27
    if-eqz v1, :cond_137

    .line 1228
    iget-object v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mWifiSsid:Landroid/net/wifi/WifiSsid;

    invoke-virtual {v0}, Landroid/net/wifi/WifiSsid;->getBytes()[B

    move-result-object v0

    array-length v0, v0

    if-eqz v0, :cond_12f

    .line 1231
    iget-object v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mBssid:Landroid/net/MacAddress;

    if-eqz v0, :cond_53

    iget-object v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mBssid:Landroid/net/MacAddress;

    sget-object v1, Landroid/net/MacAddress;->BROADCAST_ADDRESS:Landroid/net/MacAddress;

    .line 1232
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4b

    iget-object v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mBssid:Landroid/net/MacAddress;

    sget-object v1, Landroid/net/wifi/WifiManager;->ALL_ZEROS_MAC_ADDRESS:Landroid/net/MacAddress;

    .line 1233
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4b

    goto :goto_53

    .line 1234
    :cond_4b
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "invalid bssid for suggestion"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1236
    :cond_53
    :goto_53
    iget-object v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mWpa3SaePassphrase:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_68

    iget-boolean v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mSaeH2eOnlyMode:Z

    if-nez v0, :cond_60

    goto :goto_68

    .line 1237
    :cond_60
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Hash-to-Element only mode is only allowed for the SAE network"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1241
    :cond_68
    :goto_68
    invoke-direct {p0}, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->buildWifiConfiguration()Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    .line 1242
    .restart local v0    # "wifiConfiguration":Landroid/net/wifi/WifiConfiguration;
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->isOpenNetwork()Z

    move-result v1

    if-eqz v1, :cond_85

    .line 1243
    iget-boolean v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsSharedWithUserSet:Z

    if-eqz v1, :cond_83

    iget-boolean v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsSharedWithUser:Z

    if-nez v1, :cond_7b

    goto :goto_83

    .line 1244
    :cond_7b
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Open network should not be setCredentialSharedWithUser to true"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1247
    :cond_83
    :goto_83
    iput-boolean v2, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsSharedWithUser:Z

    .line 1250
    :cond_85
    move-object v4, v0

    .end local v0    # "wifiConfiguration":Landroid/net/wifi/WifiConfiguration;
    .local v4, "wifiConfiguration":Landroid/net/wifi/WifiConfiguration;
    :goto_86
    iget-boolean v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsSharedWithUser:Z

    if-nez v0, :cond_97

    iget-boolean v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsInitialAutojoinEnabled:Z

    if-eqz v0, :cond_8f

    goto :goto_97

    .line 1251
    :cond_8f
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Should have not a network with both setCredentialSharedWithUser and setIsAutojoinEnabled set to false"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1255
    :cond_97
    :goto_97
    iget-boolean v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsNetworkUntrusted:Z

    if-nez v0, :cond_9f

    iget-boolean v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsNetworkRestricted:Z

    if-eqz v0, :cond_b2

    .line 1256
    :cond_9f
    iget-boolean v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsSharedWithUserSet:Z

    if-eqz v0, :cond_b0

    iget-boolean v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsSharedWithUser:Z

    if-nez v0, :cond_a8

    goto :goto_b0

    .line 1257
    :cond_a8
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Should not be bothsetCredentialSharedWithUser and +setUntrusted or setRestricted to true"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1261
    :cond_b0
    :goto_b0
    iput-boolean v2, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsSharedWithUser:Z

    .line 1263
    :cond_b2
    iget-boolean v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsNetworkOemPaid:Z

    if-eqz v0, :cond_c9

    .line 1264
    iget-boolean v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsSharedWithUserSet:Z

    if-eqz v0, :cond_c7

    iget-boolean v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsSharedWithUser:Z

    if-nez v0, :cond_bf

    goto :goto_c7

    .line 1265
    :cond_bf
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Should not be bothsetCredentialSharedWithUser and +setOemPaid to true"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1269
    :cond_c7
    :goto_c7
    iput-boolean v2, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsSharedWithUser:Z

    .line 1271
    :cond_c9
    iget-boolean v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsNetworkOemPrivate:Z

    if-eqz v0, :cond_e0

    .line 1272
    iget-boolean v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsSharedWithUserSet:Z

    if-eqz v0, :cond_de

    iget-boolean v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsSharedWithUser:Z

    if-nez v0, :cond_d6

    goto :goto_de

    .line 1273
    :cond_d6
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Should not be bothsetCredentialSharedWithUser and +setOemPrivate to true"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1277
    :cond_de
    :goto_de
    iput-boolean v2, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsSharedWithUser:Z

    .line 1279
    :cond_e0
    iget-boolean v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsCarrierMerged:Z

    const/4 v1, -0x1

    if-eqz v0, :cond_10c

    .line 1280
    invoke-static {}, Landroid/net/wifi/util/BuildProperties;->getInstance()Landroid/net/wifi/util/BuildProperties;

    move-result-object v0

    .line 1281
    .local v0, "buildProperties":Landroid/net/wifi/util/BuildProperties;
    iget v2, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mSubscriptionId:I

    if-ne v2, v1, :cond_f1

    iget-object v2, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mSubscriptionGroup:Landroid/os/ParcelUuid;

    if-eqz v2, :cond_104

    .line 1283
    :cond_f1
    invoke-direct {p0}, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->isEnterpriseSuggestion()Z

    move-result v2

    if-nez v2, :cond_10c

    .line 1284
    invoke-virtual {v0}, Landroid/net/wifi/util/BuildProperties;->isEngBuild()Z

    move-result v2

    if-nez v2, :cond_10c

    invoke-virtual {v0}, Landroid/net/wifi/util/BuildProperties;->isUserdebugBuild()Z

    move-result v2

    if-eqz v2, :cond_104

    goto :goto_10c

    .line 1285
    :cond_104
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "A carrier merged network must be an enterprise network with valid subscription Id"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1289
    .end local v0    # "buildProperties":Landroid/net/wifi/util/BuildProperties;
    :cond_10c
    :goto_10c
    iget-object v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mSubscriptionGroup:Landroid/os/ParcelUuid;

    if-eqz v0, :cond_11d

    iget v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mSubscriptionId:I

    if-ne v0, v1, :cond_115

    goto :goto_11d

    .line 1291
    :cond_115
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Should not be set both SubscriptionGroup and SubscriptionId"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1294
    :cond_11d
    :goto_11d
    new-instance v3, Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object v5, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mPasspointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    iget-boolean v6, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsAppInteractionRequired:Z

    iget-boolean v7, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsUserInteractionRequired:Z

    iget-boolean v8, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsSharedWithUser:Z

    iget-boolean v9, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsInitialAutojoinEnabled:Z

    iget v10, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mPriorityGroup:I

    invoke-direct/range {v3 .. v10}, Landroid/net/wifi/WifiNetworkSuggestion;-><init>(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/hotspot2/PasspointConfiguration;ZZZZI)V

    return-object v3

    .line 1229
    .end local v4    # "wifiConfiguration":Landroid/net/wifi/WifiConfiguration;
    :cond_12f
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "invalid ssid for suggestion"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1226
    :cond_137
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "setSsid should be invoked for suggestion"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setBssid(Landroid/net/MacAddress;)Landroid/net/wifi/WifiNetworkSuggestion$Builder;
    .registers 3
    .param p1, "bssid"    # Landroid/net/MacAddress;

    .line 343
    invoke-static {p1}, Lcom/android/wifi/x/com/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 344
    invoke-virtual {p1}, Landroid/net/MacAddress;->toByteArray()[B

    move-result-object v0

    invoke-static {v0}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object v0

    iput-object v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mBssid:Landroid/net/MacAddress;

    .line 345
    return-object p0
.end method

.method public whitelist setCarrierId(I)Landroid/net/wifi/WifiNetworkSuggestion$Builder;
    .registers 2
    .param p1, "carrierId"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 537
    iput p1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mCarrierId:I

    .line 538
    return-object p0
.end method

.method public whitelist setCarrierMerged(Z)Landroid/net/wifi/WifiNetworkSuggestion$Builder;
    .registers 3
    .param p1, "isCarrierMerged"    # Z

    .line 996
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 999
    iput-boolean p1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsCarrierMerged:Z

    .line 1000
    return-object p0

    .line 997
    :cond_9
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist setCredentialSharedWithUser(Z)Landroid/net/wifi/WifiNetworkSuggestion$Builder;
    .registers 3
    .param p1, "isShared"    # Z

    .line 799
    iput-boolean p1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsSharedWithUser:Z

    .line 800
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsSharedWithUserSet:Z

    .line 801
    return-object p0
.end method

.method public whitelist setIsAppInteractionRequired(Z)Landroid/net/wifi/WifiNetworkSuggestion$Builder;
    .registers 2
    .param p1, "isAppInteractionRequired"    # Z

    .line 727
    iput-boolean p1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsAppInteractionRequired:Z

    .line 728
    return-object p0
.end method

.method public whitelist setIsEnhancedOpen(Z)Landroid/net/wifi/WifiNetworkSuggestion$Builder;
    .registers 2
    .param p1, "isEnhancedOpen"    # Z

    .line 356
    iput-boolean p1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsEnhancedOpen:Z

    .line 357
    return-object p0
.end method

.method public whitelist setIsHiddenSsid(Z)Landroid/net/wifi/WifiNetworkSuggestion$Builder;
    .registers 2
    .param p1, "isHiddenSsid"    # Z

    .line 683
    iput-boolean p1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsHiddenSSID:Z

    .line 684
    return-object p0
.end method

.method public whitelist setIsInitialAutojoinEnabled(Z)Landroid/net/wifi/WifiNetworkSuggestion$Builder;
    .registers 2
    .param p1, "enabled"    # Z

    .line 821
    iput-boolean p1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsInitialAutojoinEnabled:Z

    .line 822
    return-object p0
.end method

.method public whitelist setIsMetered(Z)Landroid/net/wifi/WifiNetworkSuggestion$Builder;
    .registers 3
    .param p1, "isMetered"    # Z

    .line 775
    if-eqz p1, :cond_6

    .line 776
    const/4 v0, 0x1

    iput v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mMeteredOverride:I

    goto :goto_9

    .line 778
    :cond_6
    const/4 v0, 0x2

    iput v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mMeteredOverride:I

    .line 780
    :goto_9
    return-object p0
.end method

.method public whitelist setIsUserInteractionRequired(Z)Landroid/net/wifi/WifiNetworkSuggestion$Builder;
    .registers 2
    .param p1, "isUserInteractionRequired"    # Z

    .line 741
    iput-boolean p1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsUserInteractionRequired:Z

    .line 742
    return-object p0
.end method

.method public whitelist setIsWpa3SaeH2eOnlyModeEnabled(Z)Landroid/net/wifi/WifiNetworkSuggestion$Builder;
    .registers 3
    .param p1, "enable"    # Z

    .line 1019
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 1022
    iput-boolean p1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mSaeH2eOnlyMode:Z

    .line 1023
    return-object p0

    .line 1020
    :cond_9
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist setMacRandomizationSetting(I)Landroid/net/wifi/WifiNetworkSuggestion$Builder;
    .registers 3
    .param p1, "macRandomizationSetting"    # I

    .line 700
    packed-switch p1, :pswitch_data_e

    .line 706
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    .line 703
    :pswitch_9
    iput p1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mMacRandomizationSetting:I

    .line 704
    nop

    .line 708
    return-object p0

    nop

    :pswitch_data_e
    .packed-switch 0x0
        :pswitch_9
        :pswitch_9
    .end packed-switch
.end method

.method public whitelist setOemPaid(Z)Landroid/net/wifi/WifiNetworkSuggestion$Builder;
    .registers 3
    .param p1, "isOemPaid"    # Z
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 920
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 923
    iput-boolean p1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsNetworkOemPaid:Z

    .line 924
    return-object p0

    .line 921
    :cond_9
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist setOemPrivate(Z)Landroid/net/wifi/WifiNetworkSuggestion$Builder;
    .registers 3
    .param p1, "isOemPrivate"    # Z
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 963
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 966
    iput-boolean p1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsNetworkOemPrivate:Z

    .line 967
    return-object p0

    .line 964
    :cond_9
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist setPasspointConfig(Landroid/net/wifi/hotspot2/PasspointConfiguration;)Landroid/net/wifi/WifiNetworkSuggestion$Builder;
    .registers 4
    .param p1, "passpointConfig"    # Landroid/net/wifi/hotspot2/PasspointConfiguration;

    .line 516
    invoke-static {p1}, Lcom/android/wifi/x/com/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 517
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->validate()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 520
    new-instance v0, Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-direct {v0, p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;-><init>(Landroid/net/wifi/hotspot2/PasspointConfiguration;)V

    iput-object v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mPasspointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    .line 521
    return-object p0

    .line 518
    :cond_11
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Passpoint configuration is invalid"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setPriority(I)Landroid/net/wifi/WifiNetworkSuggestion$Builder;
    .registers 5
    .param p1, "priority"    # I

    .line 758
    if-ltz p1, :cond_5

    .line 761
    iput p1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mPriority:I

    .line 762
    return-object p0

    .line 759
    :cond_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid priority value "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setPriorityGroup(I)Landroid/net/wifi/WifiNetworkSuggestion$Builder;
    .registers 2
    .param p1, "priorityGroup"    # I

    .line 636
    iput p1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mPriorityGroup:I

    .line 637
    return-object p0
.end method

.method public whitelist setRestricted(Z)Landroid/net/wifi/WifiNetworkSuggestion$Builder;
    .registers 2
    .param p1, "isRestricted"    # Z

    .line 869
    iput-boolean p1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsNetworkRestricted:Z

    .line 870
    return-object p0
.end method

.method public whitelist setSsid(Ljava/lang/String;)Landroid/net/wifi/WifiNetworkSuggestion$Builder;
    .registers 5
    .param p1, "ssid"    # Ljava/lang/String;

    .line 297
    invoke-static {p1}, Lcom/android/wifi/x/com/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 298
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0}, Ljava/nio/charset/Charset;->newEncoder()Ljava/nio/charset/CharsetEncoder;

    move-result-object v0

    .line 299
    .local v0, "unicodeEncoder":Ljava/nio/charset/CharsetEncoder;
    invoke-virtual {v0, p1}, Ljava/nio/charset/CharsetEncoder;->canEncode(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_16

    .line 302
    invoke-static {p1}, Landroid/net/wifi/WifiSsid;->fromUtf8Text(Ljava/lang/CharSequence;)Landroid/net/wifi/WifiSsid;

    move-result-object v1

    iput-object v1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mWifiSsid:Landroid/net/wifi/WifiSsid;

    .line 303
    return-object p0

    .line 300
    :cond_16
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "SSID is not a valid unicode string"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public whitelist setSubscriptionGroup(Landroid/os/ParcelUuid;)Landroid/net/wifi/WifiNetworkSuggestion$Builder;
    .registers 4
    .param p1, "groupUuid"    # Landroid/os/ParcelUuid;

    .line 601
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 604
    if-eqz p1, :cond_b

    .line 607
    iput-object p1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mSubscriptionGroup:Landroid/os/ParcelUuid;

    .line 608
    return-object p0

    .line 605
    :cond_b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "SubscriptionGroup is invalid"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 602
    :cond_13
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist setSubscriptionId(I)Landroid/net/wifi/WifiNetworkSuggestion$Builder;
    .registers 4
    .param p1, "subscriptionId"    # I

    .line 566
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 569
    const/4 v0, -0x1

    if-eq p1, v0, :cond_c

    .line 572
    iput p1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mSubscriptionId:I

    .line 573
    return-object p0

    .line 570
    :cond_c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Subscription Id is invalid"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 567
    :cond_14
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist setUntrusted(Z)Landroid/net/wifi/WifiNetworkSuggestion$Builder;
    .registers 2
    .param p1, "isUntrusted"    # Z

    .line 845
    iput-boolean p1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsNetworkUntrusted:Z

    .line 846
    return-object p0
.end method

.method public whitelist setWapiEnterpriseConfig(Landroid/net/wifi/WifiEnterpriseConfig;)Landroid/net/wifi/WifiNetworkSuggestion$Builder;
    .registers 3
    .param p1, "enterpriseConfig"    # Landroid/net/wifi/WifiEnterpriseConfig;

    .line 668
    invoke-static {p1}, Lcom/android/wifi/x/com/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 669
    new-instance v0, Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-direct {v0, p1}, Landroid/net/wifi/WifiEnterpriseConfig;-><init>(Landroid/net/wifi/WifiEnterpriseConfig;)V

    iput-object v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mWapiEnterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    .line 670
    return-object p0
.end method

.method public whitelist setWapiPassphrase(Ljava/lang/String;)Landroid/net/wifi/WifiNetworkSuggestion$Builder;
    .registers 5
    .param p1, "passphrase"    # Ljava/lang/String;

    .line 650
    invoke-static {p1}, Lcom/android/wifi/x/com/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 651
    sget-object v0, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v0}, Ljava/nio/charset/Charset;->newEncoder()Ljava/nio/charset/CharsetEncoder;

    move-result-object v0

    .line 652
    .local v0, "asciiEncoder":Ljava/nio/charset/CharsetEncoder;
    invoke-virtual {v0, p1}, Ljava/nio/charset/CharsetEncoder;->canEncode(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_12

    .line 655
    iput-object p1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mWapiPskPassphrase:Ljava/lang/String;

    .line 656
    return-object p0

    .line 653
    :cond_12
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "passphrase not ASCII encodable"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public whitelist setWifi7Enabled(Z)Landroid/net/wifi/WifiNetworkSuggestion$Builder;
    .registers 2
    .param p1, "enabled"    # Z

    .line 881
    iput-boolean p1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mIsWifi7Enabled:Z

    .line 882
    return-object p0
.end method

.method public whitelist setWifiSsid(Landroid/net/wifi/WifiSsid;)Landroid/net/wifi/WifiNetworkSuggestion$Builder;
    .registers 4
    .param p1, "wifiSsid"    # Landroid/net/wifi/WifiSsid;

    .line 319
    invoke-static {p1}, Lcom/android/wifi/x/com/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 320
    invoke-virtual {p1}, Landroid/net/wifi/WifiSsid;->getBytes()[B

    move-result-object v0

    array-length v0, v0

    if-eqz v0, :cond_15

    .line 323
    invoke-virtual {p1}, Landroid/net/wifi/WifiSsid;->getBytes()[B

    move-result-object v0

    invoke-static {v0}, Landroid/net/wifi/WifiSsid;->fromBytes([B)Landroid/net/wifi/WifiSsid;

    move-result-object v0

    iput-object v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mWifiSsid:Landroid/net/wifi/WifiSsid;

    .line 324
    return-object p0

    .line 321
    :cond_15
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Empty WifiSsid is invalid"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setWpa2EnterpriseConfig(Landroid/net/wifi/WifiEnterpriseConfig;)Landroid/net/wifi/WifiNetworkSuggestion$Builder;
    .registers 4
    .param p1, "enterpriseConfig"    # Landroid/net/wifi/WifiEnterpriseConfig;

    .line 407
    invoke-static {p1}, Lcom/android/wifi/x/com/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 408
    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->isEapMethodServerCertUsed()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 409
    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->isMandatoryParameterSetForServerCertValidation()Z

    move-result v0

    if-eqz v0, :cond_10

    goto :goto_18

    .line 410
    :cond_10
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Enterprise configuration mandates server certificate but validation is not enabled."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 413
    :cond_18
    :goto_18
    new-instance v0, Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-direct {v0, p1}, Landroid/net/wifi/WifiEnterpriseConfig;-><init>(Landroid/net/wifi/WifiEnterpriseConfig;)V

    iput-object v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mWpa2EnterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    .line 414
    return-object p0
.end method

.method public whitelist setWpa2Passphrase(Ljava/lang/String;)Landroid/net/wifi/WifiNetworkSuggestion$Builder;
    .registers 5
    .param p1, "passphrase"    # Ljava/lang/String;

    .line 369
    invoke-static {p1}, Lcom/android/wifi/x/com/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 370
    sget-object v0, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v0}, Ljava/nio/charset/Charset;->newEncoder()Ljava/nio/charset/CharsetEncoder;

    move-result-object v0

    .line 371
    .local v0, "asciiEncoder":Ljava/nio/charset/CharsetEncoder;
    invoke-virtual {v0, p1}, Ljava/nio/charset/CharsetEncoder;->canEncode(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_12

    .line 374
    iput-object p1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mWpa2PskPassphrase:Ljava/lang/String;

    .line 375
    return-object p0

    .line 372
    :cond_12
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "passphrase not ASCII encodable"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public whitelist setWpa3Enterprise192BitModeConfig(Landroid/net/wifi/WifiEnterpriseConfig;)Landroid/net/wifi/WifiNetworkSuggestion$Builder;
    .registers 4
    .param p1, "enterpriseConfig"    # Landroid/net/wifi/WifiEnterpriseConfig;

    .line 486
    invoke-static {p1}, Lcom/android/wifi/x/com/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 487
    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->getEapMethod()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_3b

    .line 490
    nop

    .line 491
    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->getClientCertificate()Ljava/security/cert/X509Certificate;

    move-result-object v0

    .line 490
    invoke-static {v0}, Landroid/net/wifi/WifiEnterpriseConfig;->isSuiteBCipherCert(Ljava/security/cert/X509Certificate;)Z

    move-result v0

    if-eqz v0, :cond_33

    .line 495
    nop

    .line 496
    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->getCaCertificate()Ljava/security/cert/X509Certificate;

    move-result-object v0

    .line 495
    invoke-static {v0}, Landroid/net/wifi/WifiEnterpriseConfig;->isSuiteBCipherCert(Ljava/security/cert/X509Certificate;)Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 501
    new-instance v0, Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-direct {v0, p1}, Landroid/net/wifi/WifiEnterpriseConfig;-><init>(Landroid/net/wifi/WifiEnterpriseConfig;)V

    iput-object v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mWpa3EnterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    .line 502
    const/4 v0, 0x2

    iput v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mWpa3EnterpriseType:I

    .line 503
    return-object p0

    .line 497
    :cond_2b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "The CA certificate does not meet 192-bit mode requirements."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 492
    :cond_33
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "The client certificate does not meet 192-bit mode requirements."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 488
    :cond_3b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "The 192-bit mode network type must be TLS"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setWpa3EnterpriseConfig(Landroid/net/wifi/WifiEnterpriseConfig;)Landroid/net/wifi/WifiNetworkSuggestion$Builder;
    .registers 4
    .param p1, "enterpriseConfig"    # Landroid/net/wifi/WifiEnterpriseConfig;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 437
    invoke-static {p1}, Lcom/android/wifi/x/com/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 438
    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->isEapMethodServerCertUsed()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 439
    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->isMandatoryParameterSetForServerCertValidation()Z

    move-result v0

    if-eqz v0, :cond_10

    goto :goto_18

    .line 440
    :cond_10
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Enterprise configuration mandates server certificate but validation is not enabled."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 443
    :cond_18
    :goto_18
    new-instance v0, Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-direct {v0, p1}, Landroid/net/wifi/WifiEnterpriseConfig;-><init>(Landroid/net/wifi/WifiEnterpriseConfig;)V

    iput-object v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mWpa3EnterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    .line 444
    return-object p0
.end method

.method public whitelist setWpa3EnterpriseStandardModeConfig(Landroid/net/wifi/WifiEnterpriseConfig;)Landroid/net/wifi/WifiNetworkSuggestion$Builder;
    .registers 4
    .param p1, "enterpriseConfig"    # Landroid/net/wifi/WifiEnterpriseConfig;

    .line 460
    invoke-static {p1}, Lcom/android/wifi/x/com/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 461
    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->isEapMethodServerCertUsed()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 462
    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->isMandatoryParameterSetForServerCertValidation()Z

    move-result v0

    if-eqz v0, :cond_10

    goto :goto_18

    .line 463
    :cond_10
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Enterprise configuration mandates server certificate but validation is not enabled."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 466
    :cond_18
    :goto_18
    new-instance v0, Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-direct {v0, p1}, Landroid/net/wifi/WifiEnterpriseConfig;-><init>(Landroid/net/wifi/WifiEnterpriseConfig;)V

    iput-object v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mWpa3EnterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    .line 467
    const/4 v0, 0x1

    iput v0, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mWpa3EnterpriseType:I

    .line 468
    return-object p0
.end method

.method public whitelist setWpa3Passphrase(Ljava/lang/String;)Landroid/net/wifi/WifiNetworkSuggestion$Builder;
    .registers 5
    .param p1, "passphrase"    # Ljava/lang/String;

    .line 387
    invoke-static {p1}, Lcom/android/wifi/x/com/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 388
    sget-object v0, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v0}, Ljava/nio/charset/Charset;->newEncoder()Ljava/nio/charset/CharsetEncoder;

    move-result-object v0

    .line 389
    .local v0, "asciiEncoder":Ljava/nio/charset/CharsetEncoder;
    invoke-virtual {v0, p1}, Ljava/nio/charset/CharsetEncoder;->canEncode(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_12

    .line 392
    iput-object p1, p0, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->mWpa3SaePassphrase:Ljava/lang/String;

    .line 393
    return-object p0

    .line 390
    :cond_12
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "passphrase not ASCII encodable"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method
