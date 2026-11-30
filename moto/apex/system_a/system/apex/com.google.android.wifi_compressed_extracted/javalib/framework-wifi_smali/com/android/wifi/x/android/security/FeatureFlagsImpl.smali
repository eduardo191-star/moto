.class public final Lcom/android/wifi/x/android/security/FeatureFlagsImpl;
.super Ljava/lang/Object;
.source "FeatureFlagsImpl.java"

# interfaces
.implements Lcom/android/wifi/x/android/security/FeatureFlags;


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "FeatureFlagsImplExport"

.field private static blacklist aapmApi:Z

.field private static blacklist aapmApiV2:Z

.field private static blacklist aapmFeatureDisableInsecureWifiAutojoin:Z

.field private static blacklist aflApi:Z

.field private static blacklist appLockApis:Z

.field private static blacklist asmRestrictionsEnabled:Z

.field private static blacklist autoSimPinManagement:Z

.field private static blacklist certificateTransparencyConfiguration:Z

.field private static blacklist conscryptNetworkSecurityConfig:Z

.field private static blacklist contentUriPermissionApis:Z

.field private static blacklist deprecateUsesCleartextTraffic2:Z

.field private static blacklist enableIntentMatchingFlags:Z

.field private static blacklist encryptedClientHelloConfiguration:Z

.field private static blacklist enforceIntentFilterMatch:Z

.field private static blacklist extendAapmToA11yServices:Z

.field private static blacklist frpEnforcement:Z

.field private static blacklist fsverityApi:Z

.field private static volatile blacklist isCached:Z

.field private static blacklist keyinfoUnlockedDeviceRequired:Z

.field private static blacklist keystoreGrantApi:Z

.field private static blacklist mgf1DigestSetterV2:Z

.field private static blacklist preventIntentRedirect:Z

.field private static blacklist secureLockDevice:Z

.field private static blacklist secureLockdown:Z


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 9
    const/4 v0, 0x0

    sput-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->isCached:Z

    .line 11
    sput-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->aapmApi:Z

    .line 12
    sput-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->aapmApiV2:Z

    .line 13
    sput-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->aapmFeatureDisableInsecureWifiAutojoin:Z

    .line 14
    sput-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->aflApi:Z

    .line 15
    sput-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->appLockApis:Z

    .line 16
    sput-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->asmRestrictionsEnabled:Z

    .line 17
    sput-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->autoSimPinManagement:Z

    .line 18
    sput-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->certificateTransparencyConfiguration:Z

    .line 19
    sput-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->conscryptNetworkSecurityConfig:Z

    .line 20
    sput-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->contentUriPermissionApis:Z

    .line 21
    sput-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->deprecateUsesCleartextTraffic2:Z

    .line 22
    sput-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->enableIntentMatchingFlags:Z

    .line 23
    sput-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->encryptedClientHelloConfiguration:Z

    .line 24
    sput-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->enforceIntentFilterMatch:Z

    .line 25
    sput-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->extendAapmToA11yServices:Z

    .line 26
    sput-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->frpEnforcement:Z

    .line 27
    sput-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->fsverityApi:Z

    .line 28
    sput-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->keyinfoUnlockedDeviceRequired:Z

    .line 29
    sput-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->keystoreGrantApi:Z

    .line 30
    sput-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->mgf1DigestSetterV2:Z

    .line 31
    sput-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->preventIntentRedirect:Z

    .line 32
    sput-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->secureLockDevice:Z

    .line 33
    sput-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->secureLockdown:Z

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private blacklist init()V
    .registers 9

    .line 36
    const-string v0, "FeatureFlagsImplExport"

    const/4 v1, 0x1

    :try_start_3
    const-string v2, "android.security"

    invoke-static {v2}, Landroid/os/flagging/AconfigPackage;->load(Ljava/lang/String;)Landroid/os/flagging/AconfigPackage;

    move-result-object v2

    .line 37
    .local v2, "reader":Landroid/os/flagging/AconfigPackage;
    const-string v3, "extend_aapm_to_a11y_services"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->extendAapmToA11yServices:Z

    .line 38
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const v5, 0x36ee81

    const/16 v6, 0x24

    if-lt v3, v6, :cond_23

    invoke-static {}, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v3

    if-lt v3, v5, :cond_23

    move v3, v1

    goto :goto_29

    :cond_23
    const-string v3, "secure_lock_device"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_29
    sput-boolean v3, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->secureLockDevice:Z

    .line 39
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v6, :cond_37

    invoke-static {}, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v3

    if-lt v3, v5, :cond_37

    move v3, v1

    goto :goto_3d

    :cond_37
    const-string v3, "secure_lockdown"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_3d
    sput-boolean v3, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->secureLockdown:Z

    .line 40
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v6, :cond_45

    move v3, v1

    goto :goto_4b

    :cond_45
    const-string v3, "afl_api"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_4b
    sput-boolean v3, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->aflApi:Z

    .line 41
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x23

    if-lt v3, v7, :cond_55

    move v3, v1

    goto :goto_5b

    :cond_55
    const-string v3, "frp_enforcement"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_5b
    sput-boolean v3, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->frpEnforcement:Z

    .line 42
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v7, :cond_63

    move v3, v1

    goto :goto_69

    :cond_63
    const-string v3, "fsverity_api"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_69
    sput-boolean v3, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->fsverityApi:Z

    .line 43
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v6, :cond_77

    invoke-static {}, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v3

    if-lt v3, v5, :cond_77

    move v3, v1

    goto :goto_7d

    :cond_77
    const-string v3, "keyinfo_unlocked_device_required"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_7d
    sput-boolean v3, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->keyinfoUnlockedDeviceRequired:Z

    .line 44
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v6, :cond_85

    move v3, v1

    goto :goto_8b

    :cond_85
    const-string v3, "keystore_grant_api"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_8b
    sput-boolean v3, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->keystoreGrantApi:Z

    .line 45
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v7, :cond_93

    move v3, v1

    goto :goto_99

    :cond_93
    const-string v3, "mgf1_digest_setter_v2"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_99
    sput-boolean v3, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->mgf1DigestSetterV2:Z

    .line 46
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v6, :cond_a1

    move v3, v1

    goto :goto_a7

    :cond_a1
    const-string v3, "certificate_transparency_configuration"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_a7
    sput-boolean v3, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->certificateTransparencyConfiguration:Z

    .line 47
    const-string v3, "conscrypt_network_security_config"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->conscryptNetworkSecurityConfig:Z

    .line 48
    const-string v3, "deprecate_uses_cleartext_traffic2"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->deprecateUsesCleartextTraffic2:Z

    .line 49
    const-string v3, "encrypted_client_hello_configuration"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->encryptedClientHelloConfiguration:Z

    .line 50
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v6, :cond_c7

    move v3, v1

    goto :goto_cd

    :cond_c7
    const-string v3, "enable_intent_matching_flags"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_cd
    sput-boolean v3, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->enableIntentMatchingFlags:Z

    .line 51
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v6, :cond_d5

    move v3, v1

    goto :goto_db

    :cond_d5
    const-string v3, "aapm_api"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_db
    sput-boolean v3, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->aapmApi:Z

    .line 52
    const-string v3, "aapm_api_v2"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->aapmApiV2:Z

    .line 53
    const-string v3, "aapm_feature_disable_insecure_wifi_autojoin"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->aapmFeatureDisableInsecureWifiAutojoin:Z

    .line 54
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v7, :cond_f3

    move v3, v1

    goto :goto_f9

    :cond_f3
    const-string v3, "asm_restrictions_enabled"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_f9
    sput-boolean v3, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->asmRestrictionsEnabled:Z

    .line 55
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v7, :cond_101

    move v3, v1

    goto :goto_107

    :cond_101
    const-string v3, "content_uri_permission_apis"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_107
    sput-boolean v3, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->contentUriPermissionApis:Z

    .line 56
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v7, :cond_10f

    move v3, v1

    goto :goto_115

    :cond_10f
    const-string v3, "enforce_intent_filter_match"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_115
    sput-boolean v3, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->enforceIntentFilterMatch:Z

    .line 57
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v6, :cond_11d

    move v3, v1

    goto :goto_123

    :cond_11d
    const-string v3, "prevent_intent_redirect"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_123
    sput-boolean v3, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->preventIntentRedirect:Z

    .line 58
    const-string v3, "app_lock_apis"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->appLockApis:Z

    .line 59
    const-string v3, "auto_sim_pin_management"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->autoSimPinManagement:Z
    :try_end_135
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_135} :catch_13f
    .catch Ljava/lang/LinkageError; {:try_start_3 .. :try_end_135} :catch_136

    .end local v2    # "reader":Landroid/os/flagging/AconfigPackage;
    goto :goto_147

    .line 63
    :catch_136
    move-exception v2

    .line 66
    .local v2, "e":Ljava/lang/LinkageError;
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_148

    .line 60
    .end local v2    # "e":Ljava/lang/LinkageError;
    :catch_13f
    move-exception v2

    .line 62
    .local v2, "e":Ljava/lang/Exception;
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 67
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_147
    nop

    .line 68
    :goto_148
    sput-boolean v1, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->isCached:Z

    .line 69
    return-void
.end method


# virtual methods
.method public blacklist aapmApi()Z
    .registers 2

    .line 73
    sget-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 74
    invoke-direct {p0}, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->init()V

    .line 76
    :cond_7
    sget-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->aapmApi:Z

    return v0
.end method

.method public blacklist aapmApiV2()Z
    .registers 2

    .line 81
    sget-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 82
    invoke-direct {p0}, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->init()V

    .line 84
    :cond_7
    sget-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->aapmApiV2:Z

    return v0
.end method

.method public blacklist aapmFeatureDisableInsecureWifiAutojoin()Z
    .registers 2

    .line 89
    sget-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 90
    invoke-direct {p0}, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->init()V

    .line 92
    :cond_7
    sget-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->aapmFeatureDisableInsecureWifiAutojoin:Z

    return v0
.end method

.method public blacklist aflApi()Z
    .registers 2

    .line 97
    sget-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 98
    invoke-direct {p0}, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->init()V

    .line 100
    :cond_7
    sget-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->aflApi:Z

    return v0
.end method

.method public blacklist appLockApis()Z
    .registers 2

    .line 105
    sget-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 106
    invoke-direct {p0}, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->init()V

    .line 108
    :cond_7
    sget-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->appLockApis:Z

    return v0
.end method

.method public blacklist asmRestrictionsEnabled()Z
    .registers 2

    .line 113
    sget-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 114
    invoke-direct {p0}, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->init()V

    .line 116
    :cond_7
    sget-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->asmRestrictionsEnabled:Z

    return v0
.end method

.method public blacklist autoSimPinManagement()Z
    .registers 2

    .line 121
    sget-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 122
    invoke-direct {p0}, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->init()V

    .line 124
    :cond_7
    sget-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->autoSimPinManagement:Z

    return v0
.end method

.method public blacklist certificateTransparencyConfiguration()Z
    .registers 2

    .line 129
    sget-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 130
    invoke-direct {p0}, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->init()V

    .line 132
    :cond_7
    sget-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->certificateTransparencyConfiguration:Z

    return v0
.end method

.method public blacklist conscryptNetworkSecurityConfig()Z
    .registers 2

    .line 137
    sget-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 138
    invoke-direct {p0}, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->init()V

    .line 140
    :cond_7
    sget-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->conscryptNetworkSecurityConfig:Z

    return v0
.end method

.method public blacklist contentUriPermissionApis()Z
    .registers 2

    .line 145
    sget-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 146
    invoke-direct {p0}, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->init()V

    .line 148
    :cond_7
    sget-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->contentUriPermissionApis:Z

    return v0
.end method

.method public blacklist deprecateUsesCleartextTraffic2()Z
    .registers 2

    .line 153
    sget-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 154
    invoke-direct {p0}, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->init()V

    .line 156
    :cond_7
    sget-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->deprecateUsesCleartextTraffic2:Z

    return v0
.end method

.method public blacklist enableIntentMatchingFlags()Z
    .registers 2

    .line 161
    sget-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 162
    invoke-direct {p0}, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->init()V

    .line 164
    :cond_7
    sget-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->enableIntentMatchingFlags:Z

    return v0
.end method

.method public blacklist encryptedClientHelloConfiguration()Z
    .registers 2

    .line 169
    sget-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 170
    invoke-direct {p0}, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->init()V

    .line 172
    :cond_7
    sget-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->encryptedClientHelloConfiguration:Z

    return v0
.end method

.method public blacklist enforceIntentFilterMatch()Z
    .registers 2

    .line 177
    sget-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 178
    invoke-direct {p0}, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->init()V

    .line 180
    :cond_7
    sget-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->enforceIntentFilterMatch:Z

    return v0
.end method

.method public blacklist extendAapmToA11yServices()Z
    .registers 2

    .line 185
    sget-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 186
    invoke-direct {p0}, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->init()V

    .line 188
    :cond_7
    sget-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->extendAapmToA11yServices:Z

    return v0
.end method

.method public blacklist frpEnforcement()Z
    .registers 2

    .line 193
    sget-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 194
    invoke-direct {p0}, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->init()V

    .line 196
    :cond_7
    sget-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->frpEnforcement:Z

    return v0
.end method

.method public blacklist fsverityApi()Z
    .registers 2

    .line 201
    sget-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 202
    invoke-direct {p0}, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->init()V

    .line 204
    :cond_7
    sget-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->fsverityApi:Z

    return v0
.end method

.method public blacklist keyinfoUnlockedDeviceRequired()Z
    .registers 2

    .line 209
    sget-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 210
    invoke-direct {p0}, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->init()V

    .line 212
    :cond_7
    sget-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->keyinfoUnlockedDeviceRequired:Z

    return v0
.end method

.method public blacklist keystoreGrantApi()Z
    .registers 2

    .line 217
    sget-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 218
    invoke-direct {p0}, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->init()V

    .line 220
    :cond_7
    sget-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->keystoreGrantApi:Z

    return v0
.end method

.method public blacklist mgf1DigestSetterV2()Z
    .registers 2

    .line 225
    sget-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 226
    invoke-direct {p0}, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->init()V

    .line 228
    :cond_7
    sget-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->mgf1DigestSetterV2:Z

    return v0
.end method

.method public blacklist preventIntentRedirect()Z
    .registers 2

    .line 233
    sget-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 234
    invoke-direct {p0}, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->init()V

    .line 236
    :cond_7
    sget-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->preventIntentRedirect:Z

    return v0
.end method

.method public blacklist secureLockDevice()Z
    .registers 2

    .line 241
    sget-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 242
    invoke-direct {p0}, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->init()V

    .line 244
    :cond_7
    sget-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->secureLockDevice:Z

    return v0
.end method

.method public blacklist secureLockdown()Z
    .registers 2

    .line 249
    sget-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 250
    invoke-direct {p0}, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->init()V

    .line 252
    :cond_7
    sget-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->secureLockdown:Z

    return v0
.end method
