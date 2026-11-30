.class public final Lcom/android/permission/jarjar/android/hardware/biometrics/Flags;
.super Ljava/lang/Object;
.source "Flags.java"


# static fields
.field private static FEATURE_FLAGS:Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlags; = null

.field public static final FLAG_ADD_FALLBACK:Ljava/lang/String; = "android.hardware.biometrics.add_fallback"

.field public static final FLAG_ADD_FALLBACK_ICONS:Ljava/lang/String; = "android.hardware.biometrics.add_fallback_icons"

.field public static final FLAG_ADD_KEY_AGREEMENT_CRYPTO_OBJECT:Ljava/lang/String; = "android.hardware.biometrics.add_key_agreement_crypto_object"

.field public static final FLAG_CLEAR_FALLBACK_OPTION:Ljava/lang/String; = "android.hardware.biometrics.clear_fallback_option"

.field public static final FLAG_CUSTOM_BIOMETRIC_PROMPT:Ljava/lang/String; = "android.hardware.biometrics.custom_biometric_prompt"

.field public static final FLAG_GET_BIOMETRIC_SENSOR_STRENGTHS:Ljava/lang/String; = "android.hardware.biometrics.get_biometric_sensor_strengths"

.field public static final FLAG_GET_OP_ID_CRYPTO_OBJECT:Ljava/lang/String; = "android.hardware.biometrics.get_op_id_crypto_object"

.field public static final FLAG_IDENTITY_CHECK_API:Ljava/lang/String; = "android.hardware.biometrics.identity_check_api"

.field public static final FLAG_MOVE_FM_API_TO_BM:Ljava/lang/String; = "android.hardware.biometrics.move_fm_api_to_bm"

.field public static final FLAG_SCREEN_OFF_UNLOCK_UDFPS:Ljava/lang/String; = "android.hardware.biometrics.screen_off_unlock_udfps"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 89
    new-instance v0, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlagsImpl;

    invoke-direct {v0}, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlagsImpl;-><init>()V

    sput-object v0, Lcom/android/permission/jarjar/android/hardware/biometrics/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlags;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addFallback()Z
    .registers 2

    .line 29
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_11

    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    const v1, 0x36ee81

    if-lt v0, v1, :cond_11

    const/4 v0, 0x1

    return v0

    .line 32
    :cond_11
    sget-object v0, Lcom/android/permission/jarjar/android/hardware/biometrics/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlags;->addFallback()Z

    move-result v0

    return v0
.end method

.method public static addFallbackIcons()Z
    .registers 1

    .line 36
    sget-object v0, Lcom/android/permission/jarjar/android/hardware/biometrics/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlags;->addFallbackIcons()Z

    move-result v0

    return v0
.end method

.method public static addKeyAgreementCryptoObject()Z
    .registers 2

    .line 40
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_11

    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    const v1, 0x36ee81

    if-lt v0, v1, :cond_11

    const/4 v0, 0x1

    return v0

    .line 43
    :cond_11
    sget-object v0, Lcom/android/permission/jarjar/android/hardware/biometrics/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlags;->addKeyAgreementCryptoObject()Z

    move-result v0

    return v0
.end method

.method public static clearFallbackOption()Z
    .registers 1

    .line 47
    sget-object v0, Lcom/android/permission/jarjar/android/hardware/biometrics/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlags;->clearFallbackOption()Z

    move-result v0

    return v0
.end method

.method public static customBiometricPrompt()Z
    .registers 2

    .line 51
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 54
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/hardware/biometrics/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlags;->customBiometricPrompt()Z

    move-result v0

    return v0
.end method

.method public static getBiometricSensorStrengths()Z
    .registers 1

    .line 58
    sget-object v0, Lcom/android/permission/jarjar/android/hardware/biometrics/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlags;->getBiometricSensorStrengths()Z

    move-result v0

    return v0
.end method

.method public static getOpIdCryptoObject()Z
    .registers 2

    .line 62
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 65
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/hardware/biometrics/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlags;->getOpIdCryptoObject()Z

    move-result v0

    return v0
.end method

.method public static identityCheckApi()Z
    .registers 2

    .line 69
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 72
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/hardware/biometrics/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlags;->identityCheckApi()Z

    move-result v0

    return v0
.end method

.method public static moveFmApiToBm()Z
    .registers 2

    .line 76
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_11

    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    const v1, 0x36ee81

    if-lt v0, v1, :cond_11

    const/4 v0, 0x1

    return v0

    .line 79
    :cond_11
    sget-object v0, Lcom/android/permission/jarjar/android/hardware/biometrics/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlags;->moveFmApiToBm()Z

    move-result v0

    return v0
.end method

.method public static screenOffUnlockUdfps()Z
    .registers 2

    .line 83
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 86
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/hardware/biometrics/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlags;->screenOffUnlockUdfps()Z

    move-result v0

    return v0
.end method
