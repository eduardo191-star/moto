.class Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;
.super Ljava/lang/Object;
.source "AnalyticsAdapter.java"


# instance fields
.field private final mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

.field private final mContext:Landroid/content/Context;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

.field private final mPlayAllSoundsOnSpeaker:Lcom/motorola/server/enterprise/system/PlayAllSoundsOnSpeakerPolicy;

.field private final mPowerControlPolicy:Lcom/motorola/server/enterprise/system/PowerControlPolicy;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V
    .registers 4

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput-object p1, p0, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->mContext:Landroid/content/Context;

    .line 46
    iput-object p2, p0, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    .line 47
    iput-object p3, p0, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 49
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getMotoDevicePolicyInternalAdapter()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object p2

    iput-object p2, p0, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 50
    new-instance p2, Lcom/motorola/server/enterprise/system/PowerControlPolicy;

    invoke-direct {p2, p1, p3}, Lcom/motorola/server/enterprise/system/PowerControlPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    iput-object p2, p0, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->mPowerControlPolicy:Lcom/motorola/server/enterprise/system/PowerControlPolicy;

    .line 51
    new-instance p2, Lcom/motorola/server/enterprise/system/PlayAllSoundsOnSpeakerPolicy;

    invoke-direct {p2, p1}, Lcom/motorola/server/enterprise/system/PlayAllSoundsOnSpeakerPolicy;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->mPlayAllSoundsOnSpeaker:Lcom/motorola/server/enterprise/system/PlayAllSoundsOnSpeakerPolicy;

    return-void
.end method

.method private convertValueToState(I)Z
    .registers 2

    .line 517
    iget-object p0, p0, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getPolicyEnabledState()I

    move-result p0

    if-ne p1, p0, :cond_a

    const/4 p0, 0x1

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :goto_b
    return p0
.end method

.method private getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;
    .registers 1

    .line 55
    iget-object p0, p0, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    return-object p0
.end method

.method private hasMotoDevicePolicyAdapterService()Z
    .registers 1

    .line 59
    iget-object p0, p0, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->hasMotoDevicePolicyAdapterService()Z

    move-result p0

    return p0
.end method

.method private isApnPolicyEnforcedEnabled()Z
    .registers 1

    .line 269
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mApnEnforced:Z

    return p0
.end method

.method private isApnSetEnabled()Z
    .registers 1

    .line 265
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget-object p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mApnIds:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private isDoublePressPolicyEnabled()I
    .registers 1

    .line 278
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressPwrBehavior:I

    if-eqz p0, :cond_a

    const/4 p0, 0x4

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :goto_b
    return p0
.end method

.method private isDoublePressRedKeyPolicyEnabled()I
    .registers 1

    .line 429
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressRedKeyBehavior:I

    if-eqz p0, :cond_a

    const/4 p0, 0x4

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :goto_b
    return p0
.end method

.method private isLongPressPolicyEnabled()I
    .registers 1

    .line 283
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressPwrBehavior:I

    if-eqz p0, :cond_a

    const/4 p0, 0x2

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :goto_b
    return p0
.end method

.method private isLongPressRedKeyPolicyEnabled()I
    .registers 1

    .line 425
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressRedKeyBehavior:I

    if-eqz p0, :cond_a

    const/4 p0, 0x2

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :goto_b
    return p0
.end method

.method private isSideKeyPolicyEnabled()I
    .registers 1

    .line 287
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSideKeyBehavior:I

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :goto_b
    return p0
.end method

.method private isSinglePressRedKeyPolicyEnabled()I
    .registers 1

    .line 420
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSinglePressRedKeyBehavior:I

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :goto_b
    return p0
.end method


# virtual methods
.method getApnStatus()Ljava/lang/String;
    .registers 2

    .line 273
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isApnSetEnabled()Z

    move-result v0

    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isApnPolicyEnforcedEnabled()Z

    move-result p0

    if-eqz p0, :cond_c

    const/4 p0, 0x2

    goto :goto_d

    :cond_c
    const/4 p0, 0x0

    :goto_d
    or-int/2addr p0, v0

    .line 274
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method getAutoPowerOffState()Z
    .registers 1

    .line 663
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getAutoPowerOffState()Z

    move-result p0

    return p0
.end method

.method getDeviceKeyRemappingStatus()Ljava/lang/String;
    .registers 4

    .line 291
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isSideKeyPolicyEnabled()I

    move-result v0

    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isLongPressPolicyEnabled()I

    move-result v1

    .line 292
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isDoublePressPolicyEnabled()I

    move-result p0

    filled-new-array {v0, v1, p0}, [I

    move-result-object p0

    const/4 v0, 0x0

    move v1, v0

    :goto_12
    const/4 v2, 0x3

    if-ge v0, v2, :cond_1b

    .line 295
    aget v2, p0, v0

    or-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_12

    .line 298
    :cond_1b
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method getFirewallByAppConnectionState()Ljava/lang/String;
    .registers 2

    .line 316
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 317
    iget v0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallbyAppConnectionType:I

    if-eqz v0, :cond_f

    .line 319
    iget p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallByAppFilterType:I

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_f
    const/4 p0, 0x0

    .line 321
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method getFirewallByUrlState()Ljava/lang/String;
    .registers 2

    .line 149
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 150
    iget-object v0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallByUrlList:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_13

    .line 151
    iget p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallByUrlFilterType:I

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_13
    const/4 p0, 0x0

    .line 153
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method getGlobalProxyStatus()Ljava/lang/String;
    .registers 1

    .line 362
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 363
    iget p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mGlobalProxyType:I

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method getPowerOffCommandState()Z
    .registers 1

    .line 659
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getPowerOffCommandState()Z

    move-result p0

    return p0
.end method

.method getRedKeyRemappingStatus()Ljava/lang/String;
    .registers 4

    .line 435
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isSinglePressRedKeyPolicyEnabled()I

    move-result v0

    .line 436
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isLongPressRedKeyPolicyEnabled()I

    move-result v1

    .line 437
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isDoublePressRedKeyPolicyEnabled()I

    move-result p0

    filled-new-array {v0, v1, p0}, [I

    move-result-object p0

    const/4 v0, 0x0

    move v1, v0

    :goto_12
    const/4 v2, 0x3

    if-ge v0, v2, :cond_1b

    .line 440
    aget v2, p0, v0

    or-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_12

    .line 443
    :cond_1b
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method getThinkshieldMobileVersion()Ljava/lang/String;
    .registers 2

    .line 244
    iget-object p0, p0, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->mContext:Landroid/content/Context;

    const-class v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

    .line 245
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->getThinkshieldMobileVersion()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method isAirplaneModeDisallowed()Z
    .registers 4

    .line 407
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 411
    :cond_8
    iget-object v0, p0, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 412
    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getAirplaneModeCustomPropertyName()Ljava/lang/String;

    move-result-object v0

    .line 413
    iget-object v1, p0, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 415
    invoke-virtual {v1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getPolicyDisabledState()I

    move-result v2

    .line 413
    invoke-virtual {v1, v0, v2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getGlobalSettingInt(Ljava/lang/String;I)I

    move-result v0

    .line 416
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->convertValueToState(I)Z

    move-result p0

    return p0
.end method

.method isAllFilesAccessPolicyEnabled()Z
    .registers 1

    .line 345
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 346
    iget-object p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mAllFilesAccessPermissionApps:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method isAndroidEnterpriseProfileOwner()Z
    .registers 1

    .line 700
    iget-object p0, p0, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isAndroidEnterpriseProfileOwner()Z

    move-result p0

    return p0
.end method

.method isAppAutoLaunchEnabled()Z
    .registers 2

    .line 640
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 641
    iget-object v0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mAppAutoLaunchPrimaryList:Ljava/lang/String;

    if-eqz v0, :cond_e

    .line 642
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_18

    :cond_e
    iget-object p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mAppAutoLaunchWorkList:Ljava/lang/String;

    if-eqz p0, :cond_1a

    .line 644
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_1a

    :cond_18
    const/4 p0, 0x1

    goto :goto_1b

    :cond_1a
    const/4 p0, 0x0

    :goto_1b
    return p0
.end method

.method isAppStreamingDisabled()Z
    .registers 1

    .line 354
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 355
    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForAppStreaming:Z

    return p0
.end method

.method isAutoBootOnChargeEnforced()Z
    .registers 1

    .line 667
    iget-object p0, p0, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->mPowerControlPolicy:Lcom/motorola/server/enterprise/system/PowerControlPolicy;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->isAutoBootOnChargeEnforced()Z

    move-result p0

    return p0
.end method

.method isAutoRotationPolicyEnforced()Z
    .registers 3

    .line 671
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 672
    iget p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mAutoRotatePolicyType:I

    const/4 v0, 0x1

    if-eq p0, v0, :cond_e

    const/4 v1, 0x2

    if-ne p0, v1, :cond_d

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :cond_e
    :goto_e
    return v0
.end method

.method isBatteryOptimizationEnabled()Z
    .registers 1

    .line 139
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 140
    iget-object p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mNonBatteryOptimizedApps:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method isBatterySaverDisallowed()Z
    .registers 1

    .line 312
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mBatterySaverPolicyState:Z

    return p0
.end method

.method isBluetoothProfilePolicyEnabled()Z
    .registers 1

    .line 234
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 235
    iget-object p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mBlockedBtProfiles:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method isBrightnessPolicyEnabled()Z
    .registers 1

    .line 451
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mBrightnessState:Z

    return p0
.end method

.method isBusinessEditionPropertyEnabled()Z
    .registers 3

    .line 720
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 727
    :cond_8
    iget-object v0, p0, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 728
    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getBusinessEditionFlagCustomPropertyName()Ljava/lang/String;

    move-result-object v0

    .line 729
    iget-object p0, p0, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    const-string v1, "0"

    .line 730
    invoke-virtual {p0, v0, v1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getGlobalSettingString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 731
    const-string v0, "1"

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method isClearCacheControlEnabled()Z
    .registers 2

    .line 635
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    iget-object v0, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mClearCachePrimaryBlockList:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 636
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget-object p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mClearCacheWorkBlockList:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_19

    goto :goto_1b

    :cond_19
    const/4 p0, 0x0

    goto :goto_1c

    :cond_1b
    :goto_1b
    const/4 p0, 0x1

    :goto_1c
    return p0
.end method

.method isClearDataControlEnabled()Z
    .registers 2

    .line 630
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    iget-object v0, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mClearDataPrimaryBlockList:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 631
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget-object p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mClearDataWorkBlockList:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_19

    goto :goto_1b

    :cond_19
    const/4 p0, 0x0

    goto :goto_1c

    :cond_1b
    :goto_1b
    const/4 p0, 0x1

    :goto_1c
    return p0
.end method

.method isCustomBootLogoPolicyEnabled()Z
    .registers 1

    .line 257
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mCustomBootLogoState:Z

    return p0
.end method

.method isCustomShutdownLogoEnabled()Z
    .registers 1

    .line 261
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mCustomShutdownLogoState:Z

    return p0
.end method

.method isDeleteLauncherItemsPolicyEnabled()Z
    .registers 1

    .line 229
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 230
    iget-object p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLauncherItemsToDelete:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method isDeviceAdminPolicyEnabled()Z
    .registers 1

    .line 325
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 326
    iget-object p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDeviceAdmin:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method isDeviceControlsOnLockScreenEnabled()Z
    .registers 2

    .line 486
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getShowDeviceControlsOnLockScreenState()I

    move-result p0

    const/4 v0, 0x3

    if-eq p0, v0, :cond_d

    const/4 p0, 0x1

    goto :goto_e

    :cond_d
    const/4 p0, 0x0

    :goto_e
    return p0
.end method

.method isDeviceManaged()Z
    .registers 3

    .line 704
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 708
    :cond_8
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 711
    :try_start_c
    iget-object p0, p0, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->isDeviceManaged()Z

    move-result p0
    :try_end_12
    .catchall {:try_start_c .. :try_end_12} :catchall_16

    .line 713
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return p0

    :catchall_16
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 714
    throw p0
.end method

.method isDeviceSettingsChangeDisabled()Z
    .registers 1

    .line 358
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDeviceSettingsChangeState:Z

    return p0
.end method

.method isDisableWifiQRCodeSharingEnforced()Z
    .registers 1

    .line 613
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 614
    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDisableWifiQRCodeSharingEnforced:Z

    return p0
.end method

.method isDisallowChangeLockScreenEnabled()Z
    .registers 1

    .line 468
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->isUserDisallowedChangeLockScreen()Z

    move-result p0

    return p0
.end method

.method isDisallowQuickSettingsOnLockScreenEnabled()Z
    .registers 1

    .line 472
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->isDisallowedQuickSettingsOnLockScreen()Z

    move-result p0

    return p0
.end method

.method isDisplayAlwaysOnWhileChargingEnabled()Z
    .registers 1

    .line 682
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 683
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getDisplayAlwaysOnWhileChargingState()Z

    move-result p0

    return p0
.end method

.method isDisplayAndTextCustomizationEnabled()Z
    .registers 7

    .line 593
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 595
    iget v0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFontSize:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, -0x1

    if-eq v0, v3, :cond_d

    move v0, v2

    goto :goto_e

    :cond_d
    move v0, v1

    .line 597
    :goto_e
    iget v4, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDisplaySize:I

    if-eq v4, v3, :cond_14

    move v4, v2

    goto :goto_15

    :cond_14
    move v4, v1

    .line 599
    :goto_15
    iget v5, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mBoldText:I

    if-eq v5, v3, :cond_1b

    move v5, v2

    goto :goto_1c

    :cond_1b
    move v5, v1

    .line 601
    :goto_1c
    iget p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mHighContrastText:I

    if-eq p0, v3, :cond_22

    move p0, v2

    goto :goto_23

    :cond_22
    move p0, v1

    :goto_23
    if-nez v0, :cond_2b

    if-nez v4, :cond_2b

    if-nez v5, :cond_2b

    if-eqz p0, :cond_2c

    :cond_2b
    move v1, v2

    :cond_2c
    return v1
.end method

.method isDisplayOverTheOtherAppsPolicyEnabled()Z
    .registers 1

    .line 330
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 331
    iget-object p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDisplayOverTheOtherApps:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method isDomainAccountsControlEnabled()Z
    .registers 3

    .line 623
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 624
    iget p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDomainAccountsControlFilterType:I

    const/4 v0, 0x1

    if-eq p0, v0, :cond_e

    const/4 v1, 0x2

    if-ne p0, v1, :cond_d

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :cond_e
    :goto_e
    return v0
.end method

.method isEmergencyDialerPolicyEnabled()Z
    .registers 1

    .line 122
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 123
    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mEmergencyDialerDisabled:Z

    return p0
.end method

.method isEsimOneProfileEnabled()Z
    .registers 1

    .line 677
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 678
    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mEsimOneProfileState:Z

    return p0
.end method

.method isEsimOnlyEnabled()Z
    .registers 1

    .line 654
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 655
    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mEsimOnlyState:Z

    return p0
.end method

.method isExternalDisplayDisabled()Z
    .registers 1

    .line 162
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 163
    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForDisplayConnectionDisabled:Z

    return p0
.end method

.method isFdrOnCopePolicyEnabled()Z
    .registers 1

    .line 74
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getFdrPolicyOnCopeState()Z

    move-result p0

    return p0
.end method

.method isFdrPreventionEnabled()Z
    .registers 4

    .line 63
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 67
    :cond_8
    iget-object v0, p0, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getFdrCustomPropertyName()Ljava/lang/String;

    move-result-object v0

    .line 68
    iget-object v1, p0, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 69
    invoke-virtual {v1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getPolicyDisabledState()I

    move-result v2

    .line 68
    invoke-virtual {v1, v0, v2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getGlobalSettingInt(Ljava/lang/String;I)I

    move-result v0

    .line 70
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->convertValueToState(I)Z

    move-result p0

    return p0
.end method

.method isFileTransferDisabled()Z
    .registers 1

    .line 184
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 185
    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForFileTransfer:Z

    return p0
.end method

.method isFirewallByUrlByAppEnabled()Z
    .registers 1

    .line 157
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 158
    iget-object p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallByUrlByApp:Ljava/util/Map;

    if-eqz p0, :cond_10

    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_10

    const/4 p0, 0x1

    goto :goto_11

    :cond_10
    const/4 p0, 0x0

    :goto_11
    return p0
.end method

.method isFolderOfAppsEnabled()Z
    .registers 1

    .line 538
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget-object p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFolderOfApps:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method isForceStopControlEnabled()Z
    .registers 1

    .line 618
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 619
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getForceStopControlPackageList()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method isFotaAnyNetworkEnabled()Z
    .registers 1

    .line 194
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 195
    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFotaAutoUpdateOverAnyDataNetworkEnabled:Z

    return p0
.end method

.method isFotaIndefenitelyDisallowed()Z
    .registers 1

    .line 189
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 190
    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mOtaUpdateDisabled:Z

    return p0
.end method

.method isHomeScreenLockEnabled()Z
    .registers 1

    .line 219
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 220
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getHomeScreenLockState()Z

    move-result p0

    return p0
.end method

.method isLockSimByCarrierEnforced()Z
    .registers 1

    .line 692
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getLockSimByCarrierState()Z

    move-result p0

    return p0
.end method

.method isMacAddressRandomizationPolicyEnforced()Z
    .registers 1

    .line 534
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getMacAddressRandomizationState()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method isMobileDataEnforcedEnabled()Z
    .registers 3

    .line 302
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    iget v0, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mMobileDataState:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_14

    .line 303
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mMobileDataState:I

    const/4 v0, 0x2

    if-ne p0, v0, :cond_13

    goto :goto_14

    :cond_13
    const/4 v1, 0x0

    :cond_14
    :goto_14
    return v1
.end method

.method isMobileDesktopDisabled()Z
    .registers 1

    .line 144
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 145
    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForRemoteAccessDisabled:Z

    return p0
.end method

.method isModifySystemSettingsPolicyEnabled()Z
    .registers 1

    .line 335
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 336
    iget-object p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mModifySystemSettingsApps:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method isNetworkProtecionHotspotSecurityEnabled()Z
    .registers 3

    .line 393
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mNetworkProtectionHotspotState:I

    const/4 v0, 0x1

    if-eq p0, v0, :cond_e

    const/4 v1, 0x2

    if-ne p0, v1, :cond_d

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :cond_e
    :goto_e
    return v0
.end method

.method isNetworkProtecionMobileDataEnabled()Z
    .registers 3

    .line 379
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mNetworkProtectionMobileDataState:I

    const/4 v0, 0x1

    if-eq p0, v0, :cond_e

    const/4 v1, 0x2

    if-ne p0, v1, :cond_d

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :cond_e
    :goto_e
    return v0
.end method

.method isNetworkProtecionWifiBlockListEnabled()Z
    .registers 3

    .line 400
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mNetworkProtectionWifiBlocklistState:I

    const/4 v0, 0x1

    if-eq p0, v0, :cond_e

    const/4 v1, 0x2

    if-ne p0, v1, :cond_d

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :cond_e
    :goto_e
    return v0
.end method

.method isNetworkProtecionWifiSecurityEnabled()Z
    .registers 3

    .line 386
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mNetworkProtectionWifiState:I

    const/4 v0, 0x1

    if-eq p0, v0, :cond_e

    const/4 v1, 0x2

    if-ne p0, v1, :cond_d

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :cond_e
    :goto_e
    return v0
.end method

.method isNfcPolicyEnabled()Z
    .registers 3

    .line 78
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 79
    iget p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mNfcPolicyState:I

    const/4 v0, 0x1

    if-eq p0, v0, :cond_e

    const/4 v1, 0x2

    if-ne p0, v1, :cond_d

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :cond_e
    :goto_e
    return v0
.end method

.method isOptimizedChargingProtectionControlEnforced()Z
    .registers 4

    .line 504
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 508
    :cond_8
    iget-object v0, p0, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 509
    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getOptzChargControlPropertyName()Ljava/lang/String;

    move-result-object v0

    .line 510
    iget-object p0, p0, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    const/4 v2, 0x3

    invoke-virtual {p0, v0, v2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getGlobalSettingInt(Ljava/lang/String;I)I

    move-result p0

    if-eq p0, v2, :cond_18

    const/4 v1, 0x1

    :cond_18
    return v1
.end method

.method isOverchargeProtectionControlEnforced()Z
    .registers 4

    .line 491
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 495
    :cond_8
    iget-object v0, p0, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 496
    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getOverChargProtControlPropertyName()Ljava/lang/String;

    move-result-object v0

    .line 497
    iget-object p0, p0, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    const/4 v2, 0x3

    invoke-virtual {p0, v0, v2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getGlobalSettingInt(Ljava/lang/String;I)I

    move-result p0

    if-eq p0, v2, :cond_18

    const/4 v1, 0x1

    :cond_18
    return v1
.end method

.method isPhishingDetectionEnforced()Z
    .registers 2

    .line 529
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getPhishingDetectionState()I

    move-result p0

    const/4 v0, 0x3

    if-eq p0, v0, :cond_d

    const/4 p0, 0x1

    goto :goto_e

    :cond_d
    const/4 p0, 0x0

    :goto_e
    return p0
.end method

.method isPinScramblePolicyEnabled()Z
    .registers 3

    .line 367
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mPinScrambleState:I

    const/4 v0, 0x1

    if-eq p0, v0, :cond_e

    const/4 v1, 0x2

    if-ne p0, v1, :cond_d

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :cond_e
    :goto_e
    return v0
.end method

.method isPlayAllSoundsOnSpeakerEnforced()Z
    .registers 1

    .line 696
    iget-object p0, p0, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->mPlayAllSoundsOnSpeaker:Lcom/motorola/server/enterprise/system/PlayAllSoundsOnSpeakerPolicy;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/system/PlayAllSoundsOnSpeakerPolicy;->isPlayAllSoundsOnSpeakerEnforced()Z

    move-result p0

    return p0
.end method

.method isPowerOffPolicyEnabled()Z
    .registers 4

    .line 110
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 114
    :cond_8
    iget-object v0, p0, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 115
    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getPowerOffCustomPropertyName()Ljava/lang/String;

    move-result-object v0

    .line 116
    iget-object v1, p0, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 117
    invoke-virtual {v1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getPolicyDisabledState()I

    move-result v2

    .line 116
    invoke-virtual {v1, v0, v2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getGlobalSettingInt(Ljava/lang/String;I)I

    move-result v0

    .line 118
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->convertValueToState(I)Z

    move-result p0

    return p0
.end method

.method isProfileTabNamesEnabled()Z
    .registers 2

    .line 648
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 649
    iget-object v0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mPersonalProfileTabName:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_17

    iget-object p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mWorkProfileTabName:Ljava/lang/String;

    .line 650
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_15

    goto :goto_17

    :cond_15
    const/4 p0, 0x0

    goto :goto_18

    :cond_17
    :goto_17
    const/4 p0, 0x1

    :goto_18
    return p0
.end method

.method isProfileTypeByod()Z
    .registers 1

    .line 253
    iget-object p0, p0, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isByod()Z

    move-result p0

    return p0
.end method

.method isProfileTypeCope()Z
    .registers 1

    .line 249
    iget-object p0, p0, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isCope()Z

    move-result p0

    return p0
.end method

.method isProtectedLockScreenEnabled()Z
    .registers 3

    .line 373
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mProtectedLockScreenState:I

    const/4 v0, 0x1

    if-eq p0, v0, :cond_e

    const/4 v1, 0x2

    if-ne p0, v1, :cond_d

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :cond_e
    :goto_e
    return v0
.end method

.method isQuickSettingsTilesPolicyEnabled()Z
    .registers 1

    .line 350
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mQuickSettingsTilesState:Z

    return p0
.end method

.method isReadyForAllDisabled()Z
    .registers 1

    .line 572
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 573
    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForAllDisabled:Z

    return p0
.end method

.method isReadyForClipboardDisabled()Z
    .registers 1

    .line 567
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 568
    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForClipboardDisabled:Z

    return p0
.end method

.method isReadyForCrossControlDisabled()Z
    .registers 1

    .line 582
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 583
    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForCrossControlDisabled:Z

    return p0
.end method

.method isReadyForDesktopModeDisabled()Z
    .registers 1

    .line 542
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 543
    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForDesktopModeDisabled:Z

    return p0
.end method

.method isReadyForGameModeDisabled()Z
    .registers 1

    .line 557
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 558
    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForGameModeDisabled:Z

    return p0
.end method

.method isReadyForMirrorModeDisabled()Z
    .registers 1

    .line 562
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 563
    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForMirrorModeDisabled:Z

    return p0
.end method

.method isReadyForPcLockDisabled()Z
    .registers 1

    .line 577
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 578
    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForPcLockDisabled:Z

    return p0
.end method

.method isReadyForTvModeDisabled()Z
    .registers 1

    .line 547
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 548
    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForTvModeDisabled:Z

    return p0
.end method

.method isReadyForVideoChatModeDisabled()Z
    .registers 1

    .line 552
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 553
    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForVideoChatModeDisabled:Z

    return p0
.end method

.method isReadyForW365StateEnforced()Z
    .registers 3

    .line 587
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 588
    iget p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForW365ModeState:I

    const/4 v0, 0x1

    if-eq p0, v0, :cond_e

    const/4 v1, 0x2

    if-ne p0, v1, :cond_d

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :cond_e
    :goto_e
    return v0
.end method

.method isReadyForWallpaperEnabled()Z
    .registers 1

    .line 525
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getReadyForWallpaper()Z

    move-result p0

    return p0
.end method

.method isRedKeyDisabled()Z
    .registers 1

    .line 447
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mRedKeyDisabled:Z

    return p0
.end method

.method isRemoteControlEnabled()Z
    .registers 1

    .line 199
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 200
    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mAllowRemoteControl:Z

    return p0
.end method

.method isSafeModePolicyEnabled()Z
    .registers 4

    .line 127
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 131
    :cond_8
    iget-object v0, p0, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 132
    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getSafeModeCustomPropertyName()Ljava/lang/String;

    move-result-object v0

    .line 133
    iget-object v1, p0, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 134
    invoke-virtual {v1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getPolicyDisabledState()I

    move-result v2

    .line 133
    invoke-virtual {v1, v0, v2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getGlobalSettingInt(Ljava/lang/String;I)I

    move-result v0

    .line 135
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->convertValueToState(I)Z

    move-result p0

    return p0
.end method

.method isScreenSaverOnLockScreenEnabled()Z
    .registers 2

    .line 476
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getScreenSaverOnLockScreenState()I

    move-result p0

    const/4 v0, 0x3

    if-eq p0, v0, :cond_d

    const/4 p0, 0x1

    goto :goto_e

    :cond_d
    const/4 p0, 0x0

    :goto_e
    return p0
.end method

.method isScreenTimeoutEnabled()Z
    .registers 1

    .line 167
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 168
    iget p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForScreenTimeout:I

    if-lez p0, :cond_a

    const/4 p0, 0x1

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :goto_b
    return p0
.end method

.method isSetAppsShortcutsEnabled()Z
    .registers 1

    .line 224
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 225
    iget-object p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mAppsShortcuts:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method isSetBookmarkShortcutsEnabled()Z
    .registers 1

    .line 239
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 240
    iget-object p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mBookmarkShortcuts:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method isSetContactsEnabled()Z
    .registers 1

    .line 687
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 688
    iget-object p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mContacts:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method isSetDeviceLanguageEnabled()Z
    .registers 1

    .line 204
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 205
    iget-object p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDeviceLanguage:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method isShareMobileDataDisabled()Z
    .registers 1

    .line 179
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 180
    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForShareMobileData:Z

    return p0
.end method

.method isShowWalletOnLockScreenEnabled()Z
    .registers 2

    .line 481
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getShowWalletOnLockScreenState()I

    move-result p0

    const/4 v0, 0x3

    if-eq p0, v0, :cond_d

    const/4 p0, 0x1

    goto :goto_e

    :cond_d
    const/4 p0, 0x0

    :goto_e
    return p0
.end method

.method isSimCardsRestrictionEnabled()Z
    .registers 1

    .line 608
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 609
    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDisableSimCards:Z

    return p0
.end method

.method isSimPinLockEnabled()Z
    .registers 1

    .line 209
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 210
    iget-object p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSimData:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method isSoundAndVibrationEnabled()Z
    .registers 1

    .line 455
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget-object p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSoundAndVibration:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method isTimeFormatSet()Z
    .registers 2

    .line 464
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getTimeFormat()I

    move-result p0

    const/4 v0, 0x3

    if-eq p0, v0, :cond_d

    const/4 p0, 0x1

    goto :goto_e

    :cond_d
    const/4 p0, 0x0

    :goto_e
    return p0
.end method

.method isTimeZoneSet()Z
    .registers 1

    .line 459
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 460
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getTimeZone()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method isUnderSingleSimSlotPolicyEnabled()Z
    .registers 1

    .line 214
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 215
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->isSlotPolicyEnabled()Z

    move-result p0

    return p0
.end method

.method isUpdateViaRecoveryModeDisabled()Z
    .registers 1

    .line 87
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 88
    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFOTAPreventionState:Z

    return p0
.end method

.method isUpdateViaRecoveryModeDisabledForAsc()Z
    .registers 1

    .line 92
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 93
    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mAscSoftwareUpdatePreventionState:Z

    return p0
.end method

.method isUsageAccessPolicyEnabled()Z
    .registers 1

    .line 340
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 341
    iget-object p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mUsageAccessPermissionApps:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method isWallpaperEnabled()Z
    .registers 1

    .line 521
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getWallpaper()Z

    move-result p0

    return p0
.end method

.method isWebcamDisabled()Z
    .registers 1

    .line 174
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 175
    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForWebcam:Z

    return p0
.end method

.method isWifiDisallowUnsecureNetworkEnabled()Z
    .registers 1

    .line 97
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 98
    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mWifiDisallowUnsecureNetworks:Z

    return p0
.end method

.method isWifiEnforcedEnabled()Z
    .registers 3

    .line 307
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    iget v0, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mWifiState:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_14

    .line 308
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mWifiState:I

    const/4 v0, 0x2

    if-ne p0, v0, :cond_13

    goto :goto_14

    :cond_13
    const/4 v1, 0x0

    :cond_14
    :goto_14
    return v1
.end method

.method isWifiSsidRestrictionEnabled()Z
    .registers 3

    .line 102
    invoke-direct {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 103
    iget p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mWifiRestrictionsState:I

    const/4 v0, 0x1

    if-eq p0, v0, :cond_e

    const/4 v1, 0x2

    if-ne p0, v1, :cond_d

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :cond_e
    :goto_e
    return v0
.end method
