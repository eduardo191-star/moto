.class public final Lcom/android/permission/jarjar/android/security/Flags;
.super Ljava/lang/Object;
.source "Flags.java"


# static fields
.field private static FEATURE_FLAGS:Lcom/android/permission/jarjar/android/security/FeatureFlags; = null

.field public static final FLAG_AAPM_API:Ljava/lang/String; = "android.security.aapm_api"

.field public static final FLAG_AAPM_API_V2:Ljava/lang/String; = "android.security.aapm_api_v2"

.field public static final FLAG_AAPM_FEATURE_DISABLE_INSECURE_WIFI_AUTOJOIN:Ljava/lang/String; = "android.security.aapm_feature_disable_insecure_wifi_autojoin"

.field public static final FLAG_AFL_API:Ljava/lang/String; = "android.security.afl_api"

.field public static final FLAG_APP_LOCK_APIS:Ljava/lang/String; = "android.security.app_lock_apis"

.field public static final FLAG_ASM_RESTRICTIONS_ENABLED:Ljava/lang/String; = "android.security.asm_restrictions_enabled"

.field public static final FLAG_AUTO_SIM_PIN_MANAGEMENT:Ljava/lang/String; = "android.security.auto_sim_pin_management"

.field public static final FLAG_CERTIFICATE_TRANSPARENCY_CONFIGURATION:Ljava/lang/String; = "android.security.certificate_transparency_configuration"

.field public static final FLAG_CONSCRYPT_NETWORK_SECURITY_CONFIG:Ljava/lang/String; = "android.security.conscrypt_network_security_config"

.field public static final FLAG_CONTENT_URI_PERMISSION_APIS:Ljava/lang/String; = "android.security.content_uri_permission_apis"

.field public static final FLAG_DEPRECATE_USES_CLEARTEXT_TRAFFIC2:Ljava/lang/String; = "android.security.deprecate_uses_cleartext_traffic2"

.field public static final FLAG_ENABLE_INTENT_MATCHING_FLAGS:Ljava/lang/String; = "android.security.enable_intent_matching_flags"

.field public static final FLAG_ENCRYPTED_CLIENT_HELLO_CONFIGURATION:Ljava/lang/String; = "android.security.encrypted_client_hello_configuration"

.field public static final FLAG_ENFORCE_INTENT_FILTER_MATCH:Ljava/lang/String; = "android.security.enforce_intent_filter_match"

.field public static final FLAG_EXTEND_AAPM_TO_A11Y_SERVICES:Ljava/lang/String; = "android.security.extend_aapm_to_a11y_services"

.field public static final FLAG_FRP_ENFORCEMENT:Ljava/lang/String; = "android.security.frp_enforcement"

.field public static final FLAG_FSVERITY_API:Ljava/lang/String; = "android.security.fsverity_api"

.field public static final FLAG_KEYINFO_UNLOCKED_DEVICE_REQUIRED:Ljava/lang/String; = "android.security.keyinfo_unlocked_device_required"

.field public static final FLAG_KEYSTORE_GRANT_API:Ljava/lang/String; = "android.security.keystore_grant_api"

.field public static final FLAG_MGF1_DIGEST_SETTER_V2:Ljava/lang/String; = "android.security.mgf1_digest_setter_v2"

.field public static final FLAG_PREVENT_INTENT_REDIRECT:Ljava/lang/String; = "android.security.prevent_intent_redirect"

.field public static final FLAG_SECURE_LOCKDOWN:Ljava/lang/String; = "android.security.secure_lockdown"

.field public static final FLAG_SECURE_LOCK_DEVICE:Ljava/lang/String; = "android.security.secure_lock_device"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 191
    new-instance v0, Lcom/android/permission/jarjar/android/security/FeatureFlagsImpl;

    invoke-direct {v0}, Lcom/android/permission/jarjar/android/security/FeatureFlagsImpl;-><init>()V

    sput-object v0, Lcom/android/permission/jarjar/android/security/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/security/FeatureFlags;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static aapmApi()Z
    .registers 2

    .line 55
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 58
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/security/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/security/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/security/FeatureFlags;->aapmApi()Z

    move-result v0

    return v0
.end method

.method public static aapmApiV2()Z
    .registers 1

    .line 62
    sget-object v0, Lcom/android/permission/jarjar/android/security/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/security/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/security/FeatureFlags;->aapmApiV2()Z

    move-result v0

    return v0
.end method

.method public static aapmFeatureDisableInsecureWifiAutojoin()Z
    .registers 1

    .line 66
    sget-object v0, Lcom/android/permission/jarjar/android/security/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/security/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/security/FeatureFlags;->aapmFeatureDisableInsecureWifiAutojoin()Z

    move-result v0

    return v0
.end method

.method public static aflApi()Z
    .registers 2

    .line 70
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 73
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/security/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/security/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/security/FeatureFlags;->aflApi()Z

    move-result v0

    return v0
.end method

.method public static appLockApis()Z
    .registers 1

    .line 77
    sget-object v0, Lcom/android/permission/jarjar/android/security/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/security/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/security/FeatureFlags;->appLockApis()Z

    move-result v0

    return v0
.end method

.method public static asmRestrictionsEnabled()Z
    .registers 2

    .line 81
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 84
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/security/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/security/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/security/FeatureFlags;->asmRestrictionsEnabled()Z

    move-result v0

    return v0
.end method

.method public static autoSimPinManagement()Z
    .registers 1

    .line 88
    sget-object v0, Lcom/android/permission/jarjar/android/security/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/security/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/security/FeatureFlags;->autoSimPinManagement()Z

    move-result v0

    return v0
.end method

.method public static certificateTransparencyConfiguration()Z
    .registers 2

    .line 92
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 95
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/security/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/security/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/security/FeatureFlags;->certificateTransparencyConfiguration()Z

    move-result v0

    return v0
.end method

.method public static conscryptNetworkSecurityConfig()Z
    .registers 1

    .line 99
    sget-object v0, Lcom/android/permission/jarjar/android/security/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/security/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/security/FeatureFlags;->conscryptNetworkSecurityConfig()Z

    move-result v0

    return v0
.end method

.method public static contentUriPermissionApis()Z
    .registers 2

    .line 103
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 106
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/security/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/security/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/security/FeatureFlags;->contentUriPermissionApis()Z

    move-result v0

    return v0
.end method

.method public static deprecateUsesCleartextTraffic2()Z
    .registers 1

    .line 110
    sget-object v0, Lcom/android/permission/jarjar/android/security/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/security/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/security/FeatureFlags;->deprecateUsesCleartextTraffic2()Z

    move-result v0

    return v0
.end method

.method public static enableIntentMatchingFlags()Z
    .registers 2

    .line 114
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 117
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/security/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/security/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/security/FeatureFlags;->enableIntentMatchingFlags()Z

    move-result v0

    return v0
.end method

.method public static encryptedClientHelloConfiguration()Z
    .registers 1

    .line 121
    sget-object v0, Lcom/android/permission/jarjar/android/security/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/security/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/security/FeatureFlags;->encryptedClientHelloConfiguration()Z

    move-result v0

    return v0
.end method

.method public static enforceIntentFilterMatch()Z
    .registers 2

    .line 125
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 128
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/security/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/security/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/security/FeatureFlags;->enforceIntentFilterMatch()Z

    move-result v0

    return v0
.end method

.method public static extendAapmToA11yServices()Z
    .registers 1

    .line 132
    sget-object v0, Lcom/android/permission/jarjar/android/security/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/security/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/security/FeatureFlags;->extendAapmToA11yServices()Z

    move-result v0

    return v0
.end method

.method public static frpEnforcement()Z
    .registers 2

    .line 136
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 139
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/security/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/security/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/security/FeatureFlags;->frpEnforcement()Z

    move-result v0

    return v0
.end method

.method public static fsverityApi()Z
    .registers 2

    .line 143
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 146
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/security/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/security/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/security/FeatureFlags;->fsverityApi()Z

    move-result v0

    return v0
.end method

.method public static keyinfoUnlockedDeviceRequired()Z
    .registers 2

    .line 150
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_11

    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    const v1, 0x36ee81

    if-lt v0, v1, :cond_11

    const/4 v0, 0x1

    return v0

    .line 153
    :cond_11
    sget-object v0, Lcom/android/permission/jarjar/android/security/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/security/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/security/FeatureFlags;->keyinfoUnlockedDeviceRequired()Z

    move-result v0

    return v0
.end method

.method public static keystoreGrantApi()Z
    .registers 2

    .line 157
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 160
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/security/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/security/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/security/FeatureFlags;->keystoreGrantApi()Z

    move-result v0

    return v0
.end method

.method public static mgf1DigestSetterV2()Z
    .registers 2

    .line 164
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 167
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/security/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/security/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/security/FeatureFlags;->mgf1DigestSetterV2()Z

    move-result v0

    return v0
.end method

.method public static preventIntentRedirect()Z
    .registers 2

    .line 171
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 174
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/security/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/security/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/security/FeatureFlags;->preventIntentRedirect()Z

    move-result v0

    return v0
.end method

.method public static secureLockDevice()Z
    .registers 2

    .line 178
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_11

    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    const v1, 0x36ee81

    if-lt v0, v1, :cond_11

    const/4 v0, 0x1

    return v0

    .line 181
    :cond_11
    sget-object v0, Lcom/android/permission/jarjar/android/security/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/security/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/security/FeatureFlags;->secureLockDevice()Z

    move-result v0

    return v0
.end method

.method public static secureLockdown()Z
    .registers 2

    .line 185
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_11

    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    const v1, 0x36ee81

    if-lt v0, v1, :cond_11

    const/4 v0, 0x1

    return v0

    .line 188
    :cond_11
    sget-object v0, Lcom/android/permission/jarjar/android/security/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/security/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/security/FeatureFlags;->secureLockdown()Z

    move-result v0

    return v0
.end method
