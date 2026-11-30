.class public final Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlagsImpl;
.super Ljava/lang/Object;
.source "FeatureFlagsImpl.java"

# interfaces
.implements Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlags;


# static fields
.field private static addFallback:Z = false

.field private static addFallbackIcons:Z = false

.field private static addKeyAgreementCryptoObject:Z = false

.field private static clearFallbackOption:Z = false

.field private static customBiometricPrompt:Z = false

.field private static getBiometricSensorStrengths:Z = false

.field private static getOpIdCryptoObject:Z = false

.field private static identityCheckApi:Z = false

.field private static volatile isCached:Z = false

.field private static moveFmApiToBm:Z = false

.field private static screenOffUnlockUdfps:Z = false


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

    .line 23
    const-string p0, "FeatureFlagsImplExport"

    const/4 v0, 0x1

    :try_start_3
    const-string v1, "android.hardware.biometrics"

    invoke-static {v1}, Landroid/os/flagging/AconfigPackage;->load(Ljava/lang/String;)Landroid/os/flagging/AconfigPackage;

    move-result-object v1

    .line 24
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const v3, 0x36ee81

    const/16 v4, 0x24

    const/4 v5, 0x0

    if-lt v2, v4, :cond_21

    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v6

    if-lt v6, v3, :cond_21

    move v6, v0

    goto :goto_27

    :catch_1b
    move-exception v1

    goto/16 :goto_98

    :catch_1e
    move-exception v1

    goto/16 :goto_a0

    :cond_21
    const-string v6, "add_key_agreement_crypto_object"

    invoke-virtual {v1, v6, v5}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_27
    sput-boolean v6, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlagsImpl;->addKeyAgreementCryptoObject:Z

    if-lt v2, v4, :cond_33

    .line 25
    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v6

    if-lt v6, v3, :cond_33

    move v6, v0

    goto :goto_39

    :cond_33
    const-string v6, "add_fallback"

    invoke-virtual {v1, v6, v5}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_39
    sput-boolean v6, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlagsImpl;->addFallback:Z

    .line 26
    const-string v6, "add_fallback_icons"

    invoke-virtual {v1, v6, v5}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlagsImpl;->addFallbackIcons:Z

    .line 27
    const-string v6, "clear_fallback_option"

    invoke-virtual {v1, v6, v5}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlagsImpl;->clearFallbackOption:Z

    const/16 v6, 0x23

    if-lt v2, v6, :cond_51

    move v7, v0

    goto :goto_57

    .line 28
    :cond_51
    const-string v7, "custom_biometric_prompt"

    invoke-virtual {v1, v7, v5}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_57
    sput-boolean v7, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlagsImpl;->customBiometricPrompt:Z

    .line 29
    const-string v7, "get_biometric_sensor_strengths"

    invoke-virtual {v1, v7, v5}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlagsImpl;->getBiometricSensorStrengths:Z

    if-lt v2, v6, :cond_65

    move v6, v0

    goto :goto_6b

    .line 30
    :cond_65
    const-string v6, "get_op_id_crypto_object"

    invoke-virtual {v1, v6, v5}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_6b
    sput-boolean v6, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlagsImpl;->getOpIdCryptoObject:Z

    if-lt v2, v4, :cond_71

    move v6, v0

    goto :goto_77

    .line 31
    :cond_71
    const-string v6, "identity_check_api"

    invoke-virtual {v1, v6, v5}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_77
    sput-boolean v6, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlagsImpl;->identityCheckApi:Z

    if-lt v2, v4, :cond_83

    .line 32
    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v6

    if-lt v6, v3, :cond_83

    move v3, v0

    goto :goto_89

    :cond_83
    const-string v3, "move_fm_api_to_bm"

    invoke-virtual {v1, v3, v5}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_89
    sput-boolean v3, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlagsImpl;->moveFmApiToBm:Z

    if-lt v2, v4, :cond_8f

    move v1, v0

    goto :goto_95

    .line 33
    :cond_8f
    const-string v2, "screen_off_unlock_udfps"

    invoke-virtual {v1, v2, v5}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v1

    :goto_95
    sput-boolean v1, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlagsImpl;->screenOffUnlockUdfps:Z
    :try_end_97
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_97} :catch_1e
    .catch Ljava/lang/LinkageError; {:try_start_3 .. :try_end_97} :catch_1b

    goto :goto_a7

    .line 40
    :goto_98
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_a7

    .line 36
    :goto_a0
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 42
    :goto_a7
    sput-boolean v0, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlagsImpl;->isCached:Z

    return-void
.end method


# virtual methods
.method public addFallback()Z
    .registers 2

    .line 47
    sget-boolean v0, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 48
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlagsImpl;->init()V

    .line 50
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlagsImpl;->addFallback:Z

    return p0
.end method

.method public addFallbackIcons()Z
    .registers 2

    .line 55
    sget-boolean v0, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 56
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlagsImpl;->init()V

    .line 58
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlagsImpl;->addFallbackIcons:Z

    return p0
.end method

.method public addKeyAgreementCryptoObject()Z
    .registers 2

    .line 63
    sget-boolean v0, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 64
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlagsImpl;->init()V

    .line 66
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlagsImpl;->addKeyAgreementCryptoObject:Z

    return p0
.end method

.method public clearFallbackOption()Z
    .registers 2

    .line 71
    sget-boolean v0, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 72
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlagsImpl;->init()V

    .line 74
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlagsImpl;->clearFallbackOption:Z

    return p0
.end method

.method public customBiometricPrompt()Z
    .registers 2

    .line 79
    sget-boolean v0, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 80
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlagsImpl;->init()V

    .line 82
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlagsImpl;->customBiometricPrompt:Z

    return p0
.end method

.method public getBiometricSensorStrengths()Z
    .registers 2

    .line 87
    sget-boolean v0, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 88
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlagsImpl;->init()V

    .line 90
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlagsImpl;->getBiometricSensorStrengths:Z

    return p0
.end method

.method public getOpIdCryptoObject()Z
    .registers 2

    .line 95
    sget-boolean v0, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 96
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlagsImpl;->init()V

    .line 98
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlagsImpl;->getOpIdCryptoObject:Z

    return p0
.end method

.method public identityCheckApi()Z
    .registers 2

    .line 103
    sget-boolean v0, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 104
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlagsImpl;->init()V

    .line 106
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlagsImpl;->identityCheckApi:Z

    return p0
.end method

.method public moveFmApiToBm()Z
    .registers 2

    .line 111
    sget-boolean v0, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 112
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlagsImpl;->init()V

    .line 114
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlagsImpl;->moveFmApiToBm:Z

    return p0
.end method

.method public screenOffUnlockUdfps()Z
    .registers 2

    .line 119
    sget-boolean v0, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 120
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlagsImpl;->init()V

    .line 122
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/hardware/biometrics/FeatureFlagsImpl;->screenOffUnlockUdfps:Z

    return p0
.end method
