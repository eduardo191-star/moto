.class public final Lcom/android/wifi/x/android/security/FeatureFlagsImpl;
.super Ljava/lang/Object;
.source "FeatureFlagsImpl.java"

# interfaces
.implements Lcom/android/wifi/x/android/security/FeatureFlags;


# static fields
.field private static aapmApi:Z = false

.field private static aapmApiV2:Z = false

.field private static aapmFeatureDisableInsecureWifiAutojoin:Z = false

.field private static aflApi:Z = false

.field private static appLockApis:Z = false

.field private static asmRestrictionsEnabled:Z = false

.field private static autoSimPinManagement:Z = false

.field private static certificateTransparencyConfiguration:Z = false

.field private static conscryptNetworkSecurityConfig:Z = false

.field private static contentUriPermissionApis:Z = false

.field private static deprecateUsesCleartextTraffic2:Z = false

.field private static enableIntentMatchingFlags:Z = false

.field private static encryptedClientHelloConfiguration:Z = false

.field private static enforceIntentFilterMatch:Z = false

.field private static extendAapmToA11yServices:Z = false

.field private static frpEnforcement:Z = false

.field private static fsverityApi:Z = false

.field private static volatile isCached:Z = false

.field private static keyinfoUnlockedDeviceRequired:Z = false

.field private static keystoreGrantApi:Z = false

.field private static mgf1DigestSetterV2:Z = false

.field private static preventIntentRedirect:Z = false

.field private static secureLockDevice:Z = false

.field private static secureLockdown:Z = false


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private init()V
    .registers 9

    .line 36
    const-string p0, "FeatureFlagsImplExport"

    const/4 v0, 0x1

    :try_start_3
    const-string v1, "android.security"

    invoke-static {v1}, Landroid/os/flagging/AconfigPackage;->load(Ljava/lang/String;)Landroid/os/flagging/AconfigPackage;

    move-result-object v1

    .line 37
    const-string v2, "extend_aapm_to_a11y_services"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v2

    sput-boolean v2, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->extendAapmToA11yServices:Z

    .line 38
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const v4, 0x36ee81

    const/16 v5, 0x24

    if-lt v2, v5, :cond_29

    invoke-static {}, Lcom/android/net/flags/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v6

    if-lt v6, v4, :cond_29

    move v6, v0

    goto :goto_2f

    :catch_23
    move-exception v1

    goto/16 :goto_120

    :catch_26
    move-exception v1

    goto/16 :goto_128

    :cond_29
    const-string v6, "secure_lock_device"

    invoke-virtual {v1, v6, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_2f
    sput-boolean v6, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->secureLockDevice:Z

    if-lt v2, v5, :cond_3b

    .line 39
    invoke-static {}, Lcom/android/net/flags/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v6

    if-lt v6, v4, :cond_3b

    move v6, v0

    goto :goto_41

    :cond_3b
    const-string v6, "secure_lockdown"

    invoke-virtual {v1, v6, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_41
    sput-boolean v6, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->secureLockdown:Z

    if-lt v2, v5, :cond_47

    move v6, v0

    goto :goto_4d

    .line 40
    :cond_47
    const-string v6, "afl_api"

    invoke-virtual {v1, v6, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_4d
    sput-boolean v6, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->aflApi:Z

    const/16 v6, 0x23

    if-lt v2, v6, :cond_55

    move v7, v0

    goto :goto_5b

    .line 41
    :cond_55
    const-string v7, "frp_enforcement"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_5b
    sput-boolean v7, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->frpEnforcement:Z

    if-lt v2, v6, :cond_61

    move v7, v0

    goto :goto_67

    .line 42
    :cond_61
    const-string v7, "fsverity_api"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_67
    sput-boolean v7, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->fsverityApi:Z

    if-lt v2, v5, :cond_73

    .line 43
    invoke-static {}, Lcom/android/net/flags/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v7

    if-lt v7, v4, :cond_73

    move v4, v0

    goto :goto_79

    :cond_73
    const-string v4, "keyinfo_unlocked_device_required"

    invoke-virtual {v1, v4, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v4

    :goto_79
    sput-boolean v4, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->keyinfoUnlockedDeviceRequired:Z

    if-lt v2, v5, :cond_7f

    move v4, v0

    goto :goto_85

    .line 44
    :cond_7f
    const-string v4, "keystore_grant_api"

    invoke-virtual {v1, v4, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v4

    :goto_85
    sput-boolean v4, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->keystoreGrantApi:Z

    if-lt v2, v6, :cond_8b

    move v4, v0

    goto :goto_91

    .line 45
    :cond_8b
    const-string v4, "mgf1_digest_setter_v2"

    invoke-virtual {v1, v4, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v4

    :goto_91
    sput-boolean v4, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->mgf1DigestSetterV2:Z

    if-lt v2, v5, :cond_97

    move v4, v0

    goto :goto_9d

    .line 46
    :cond_97
    const-string v4, "certificate_transparency_configuration"

    invoke-virtual {v1, v4, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v4

    :goto_9d
    sput-boolean v4, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->certificateTransparencyConfiguration:Z

    .line 47
    const-string v4, "conscrypt_network_security_config"

    invoke-virtual {v1, v4, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v4

    sput-boolean v4, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->conscryptNetworkSecurityConfig:Z

    .line 48
    const-string v4, "deprecate_uses_cleartext_traffic2"

    invoke-virtual {v1, v4, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v4

    sput-boolean v4, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->deprecateUsesCleartextTraffic2:Z

    .line 49
    const-string v4, "encrypted_client_hello_configuration"

    invoke-virtual {v1, v4, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v4

    sput-boolean v4, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->encryptedClientHelloConfiguration:Z

    if-lt v2, v5, :cond_bb

    move v4, v0

    goto :goto_c1

    .line 50
    :cond_bb
    const-string v4, "enable_intent_matching_flags"

    invoke-virtual {v1, v4, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v4

    :goto_c1
    sput-boolean v4, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->enableIntentMatchingFlags:Z

    if-lt v2, v5, :cond_c7

    move v4, v0

    goto :goto_cd

    .line 51
    :cond_c7
    const-string v4, "aapm_api"

    invoke-virtual {v1, v4, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v4

    :goto_cd
    sput-boolean v4, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->aapmApi:Z

    .line 52
    const-string v4, "aapm_api_v2"

    invoke-virtual {v1, v4, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v4

    sput-boolean v4, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->aapmApiV2:Z

    .line 53
    const-string v4, "aapm_feature_disable_insecure_wifi_autojoin"

    invoke-virtual {v1, v4, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v4

    sput-boolean v4, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->aapmFeatureDisableInsecureWifiAutojoin:Z

    if-lt v2, v6, :cond_e3

    move v4, v0

    goto :goto_e9

    .line 54
    :cond_e3
    const-string v4, "asm_restrictions_enabled"

    invoke-virtual {v1, v4, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v4

    :goto_e9
    sput-boolean v4, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->asmRestrictionsEnabled:Z

    if-lt v2, v6, :cond_ef

    move v4, v0

    goto :goto_f5

    .line 55
    :cond_ef
    const-string v4, "content_uri_permission_apis"

    invoke-virtual {v1, v4, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v4

    :goto_f5
    sput-boolean v4, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->contentUriPermissionApis:Z

    if-lt v2, v6, :cond_fb

    move v4, v0

    goto :goto_101

    .line 56
    :cond_fb
    const-string v4, "enforce_intent_filter_match"

    invoke-virtual {v1, v4, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v4

    :goto_101
    sput-boolean v4, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->enforceIntentFilterMatch:Z

    if-lt v2, v5, :cond_107

    move v2, v0

    goto :goto_10d

    .line 57
    :cond_107
    const-string v2, "prevent_intent_redirect"

    invoke-virtual {v1, v2, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v2

    :goto_10d
    sput-boolean v2, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->preventIntentRedirect:Z

    .line 58
    const-string v2, "app_lock_apis"

    invoke-virtual {v1, v2, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v2

    sput-boolean v2, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->appLockApis:Z

    .line 59
    const-string v2, "auto_sim_pin_management"

    invoke-virtual {v1, v2, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->autoSimPinManagement:Z
    :try_end_11f
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_11f} :catch_26
    .catch Ljava/lang/LinkageError; {:try_start_3 .. :try_end_11f} :catch_23

    goto :goto_12f

    .line 66
    :goto_120
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_12f

    .line 62
    :goto_128
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 68
    :goto_12f
    sput-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->isCached:Z

    return-void
.end method


# virtual methods
.method public aapmApi()Z
    .registers 2

    .line 73
    sget-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 74
    invoke-direct {p0}, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->init()V

    .line 76
    :cond_7
    sget-boolean p0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->aapmApi:Z

    return p0
.end method

.method public aapmFeatureDisableInsecureWifiAutojoin()Z
    .registers 2

    .line 89
    sget-boolean v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 90
    invoke-direct {p0}, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->init()V

    .line 92
    :cond_7
    sget-boolean p0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;->aapmFeatureDisableInsecureWifiAutojoin:Z

    return p0
.end method
