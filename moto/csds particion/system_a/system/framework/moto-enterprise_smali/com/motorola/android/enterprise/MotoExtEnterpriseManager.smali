.class public Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;
.super Lcom/motorola/android/enterprise/managers/BaseManager;
.source "MotoExtEnterpriseManager.java"


# static fields
.field private static final DBG:Z

.field private static final TAG:Ljava/lang/String; = "MotoExtEnterpriseManager"


# instance fields
.field private mConnectivityPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;

.field private mCustomizationPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/CustomizationPoliciesEnterpriseManager;

.field private mLicenseEnterpriseManager:Lcom/motorola/android/enterprise/managers/LicenseEnterpriseManager;

.field private mReadyForEnterpriseManager:Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;

.field private mRemoteControlPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/RemoteControlPoliciesEnterpriseManager;

.field private mSoftwareUpdateControlEnterpriseManager:Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager;

.field private mSystemPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/SystemPoliciesEnterpriseManager;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 43
    sget-boolean v0, Landroid/os/Build;->IS_DEBUGGABLE:Z

    sput-boolean v0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->DBG:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .line 59
    invoke-direct {p0, p1}, Lcom/motorola/android/enterprise/managers/BaseManager;-><init>(Landroid/content/Context;)V

    .line 60
    new-instance v0, Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;

    invoke-direct {v0, p1}, Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mConnectivityPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;

    .line 61
    new-instance v0, Lcom/motorola/android/enterprise/managers/CustomizationPoliciesEnterpriseManager;

    invoke-direct {v0, p1}, Lcom/motorola/android/enterprise/managers/CustomizationPoliciesEnterpriseManager;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mCustomizationPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/CustomizationPoliciesEnterpriseManager;

    .line 62
    new-instance v0, Lcom/motorola/android/enterprise/managers/LicenseEnterpriseManager;

    invoke-direct {v0, p1}, Lcom/motorola/android/enterprise/managers/LicenseEnterpriseManager;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mLicenseEnterpriseManager:Lcom/motorola/android/enterprise/managers/LicenseEnterpriseManager;

    .line 63
    new-instance v0, Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;

    invoke-direct {v0, p1}, Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mReadyForEnterpriseManager:Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;

    .line 64
    new-instance v0, Lcom/motorola/android/enterprise/managers/SystemPoliciesEnterpriseManager;

    invoke-direct {v0, p1}, Lcom/motorola/android/enterprise/managers/SystemPoliciesEnterpriseManager;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mSystemPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/SystemPoliciesEnterpriseManager;

    .line 65
    new-instance v0, Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager;

    invoke-direct {v0, p1}, Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mSoftwareUpdateControlEnterpriseManager:Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager;

    .line 67
    new-instance v0, Lcom/motorola/android/enterprise/managers/RemoteControlPoliciesEnterpriseManager;

    invoke-direct {v0, p1}, Lcom/motorola/android/enterprise/managers/RemoteControlPoliciesEnterpriseManager;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mRemoteControlPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/RemoteControlPoliciesEnterpriseManager;

    .line 69
    return-void
.end method


# virtual methods
.method public disallowDeviceSettingsChange(Z)V
    .registers 3
    .param p1, "state"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 793
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mSystemPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/SystemPoliciesEnterpriseManager;

    invoke-virtual {v0, p1}, Lcom/motorola/android/enterprise/managers/SystemPoliciesEnterpriseManager;->disallowDeviceSettingsChange(Z)V

    .line 794
    return-void
.end method

.method public enroll(Ljava/lang/String;)V
    .registers 3
    .param p1, "licenseId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 119
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mLicenseEnterpriseManager:Lcom/motorola/android/enterprise/managers/LicenseEnterpriseManager;

    invoke-virtual {v0, p1}, Lcom/motorola/android/enterprise/managers/LicenseEnterpriseManager;->enroll(Ljava/lang/String;)V

    .line 120
    return-void
.end method

.method public getBlockedBtProfiles()[I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 679
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mConnectivityPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;

    invoke-virtual {v0}, Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;->getBlockedBtProfiles()[I

    move-result-object v0

    return-object v0
.end method

.method public getFDRPreventionState()Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 129
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mSystemPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/SystemPoliciesEnterpriseManager;

    invoke-virtual {v0}, Lcom/motorola/android/enterprise/managers/SystemPoliciesEnterpriseManager;->getFDRPreventionState()Z

    move-result v0

    return v0
.end method

.method public getFOTAPreventionState()Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 347
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mSoftwareUpdateControlEnterpriseManager:Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager;

    invoke-virtual {v0}, Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager;->getFOTAPreventionState()Z

    move-result v0

    return v0
.end method

.method public getFirewallFilterRestrictionState()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 294
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mConnectivityPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;

    invoke-virtual {v0}, Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;->getFirewallFilterRestrictionState()I

    move-result v0

    return v0
.end method

.method public getFirewallUrlAllowList()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 315
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mConnectivityPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;

    invoke-virtual {v0}, Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;->getFirewallUrlAllowList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getFirewallUrlBlockList()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 336
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mConnectivityPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;

    invoke-virtual {v0}, Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;->getFirewallUrlBlockList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getNFCState()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 153
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mConnectivityPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;

    invoke-virtual {v0}, Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;->getNFCState()I

    move-result v0

    return v0
.end method

.method public getNonBatteryOptimizedAppList()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 234
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mSystemPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/SystemPoliciesEnterpriseManager;

    invoke-virtual {v0}, Lcom/motorola/android/enterprise/managers/SystemPoliciesEnterpriseManager;->getNonBatteryOptimizedAppList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getProvisioningType()I
    .registers 4

    .line 102
    :try_start_0
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->getMotoDevicePolicyManagerService()Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    move-result-object v0

    invoke-interface {v0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getProvisioningType()I

    move-result v0
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_8} :catch_9

    return v0

    .line 103
    :catch_9
    move-exception v0

    .line 104
    .local v0, "e":Landroid/os/RemoteException;
    sget-boolean v1, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->DBG:Z

    if-eqz v1, :cond_17

    .line 105
    const-string v1, "MotoExtEnterpriseManager"

    invoke-virtual {v0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 107
    :cond_17
    const/4 v1, 0x0

    return v1
.end method

.method public getReadyForScreenTimeout()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 434
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mReadyForEnterpriseManager:Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;

    invoke-virtual {v0}, Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;->getReadyForScreenTimeout()I

    move-result v0

    return v0
.end method

.method public getRestriction(I)Z
    .registers 3
    .param p1, "restriction"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 472
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mReadyForEnterpriseManager:Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;

    invoke-virtual {v0, p1}, Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;->getRestriction(I)Z

    move-result v0

    return v0
.end method

.method public getThinkshieldMobileVersion()Ljava/lang/String;
    .registers 4

    .line 78
    :try_start_0
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->getMotoDevicePolicyManagerService()Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    move-result-object v0

    invoke-interface {v0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getThinkshieldMobileVersion()Ljava/lang/String;

    move-result-object v0
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_8} :catch_9

    return-object v0

    .line 79
    :catch_9
    move-exception v0

    .line 80
    .local v0, "e":Landroid/os/RemoteException;
    sget-boolean v1, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->DBG:Z

    if-eqz v1, :cond_17

    .line 81
    const-string v1, "MotoExtEnterpriseManager"

    invoke-virtual {v0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    :cond_17
    const-string v1, "00.00.000"

    return-object v1
.end method

.method public isApnPolicyEnforced()Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 638
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mConnectivityPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;

    invoke-virtual {v0}, Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;->isApnPolicyEnforced()Z

    move-result v0

    return v0
.end method

.method public isBatterySaverDisallowed()Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 757
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mSystemPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/SystemPoliciesEnterpriseManager;

    invoke-virtual {v0}, Lcom/motorola/android/enterprise/managers/SystemPoliciesEnterpriseManager;->isBatterySaverDisallowed()Z

    move-result v0

    return v0
.end method

.method public isFotaAutoUpdateOverAnyDataNetworkEnabled()Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 506
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mSoftwareUpdateControlEnterpriseManager:Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager;

    .line 507
    invoke-virtual {v0}, Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager;->isFotaAutoUpdateOverAnyDataNetworkEnabled()Z

    move-result v0

    .line 506
    return v0
.end method

.method public isHotspotSecurityPolicyEnabled()Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1047
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mConnectivityPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;

    invoke-virtual {v0}, Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;->isHotspotSecurityPolicyEnabled()Z

    move-result v0

    return v0
.end method

.method public isMobileDataSecurityPolicyEnabled()Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1003
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mConnectivityPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;

    invoke-virtual {v0}, Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;->isMobileDataSecurityPolicyEnabled()Z

    move-result v0

    return v0
.end method

.method public isOtaUpdateDisabled()Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 494
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mSoftwareUpdateControlEnterpriseManager:Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager;

    invoke-virtual {v0}, Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager;->isOtaUpdateDisabled()Z

    move-result v0

    return v0
.end method

.method public isPinScramblePolicyEnabled()Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 936
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mSystemPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/SystemPoliciesEnterpriseManager;

    invoke-virtual {v0}, Lcom/motorola/android/enterprise/managers/SystemPoliciesEnterpriseManager;->isPinScramblePolicyEnabled()Z

    move-result v0

    return v0
.end method

.method public isPowerOffDisabled()Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 258
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mSystemPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/SystemPoliciesEnterpriseManager;

    invoke-virtual {v0}, Lcom/motorola/android/enterprise/managers/SystemPoliciesEnterpriseManager;->isPowerOffDisabled()Z

    move-result v0

    return v0
.end method

.method public isProtectedLockScreenPolicyEnabled()Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 958
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mSystemPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/SystemPoliciesEnterpriseManager;

    invoke-virtual {v0}, Lcom/motorola/android/enterprise/managers/SystemPoliciesEnterpriseManager;->isProtectedLockScreenPolicyEnabled()Z

    move-result v0

    return v0
.end method

.method public isQuickSettingsAllowUserEditEnabled()Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 867
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mCustomizationPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/CustomizationPoliciesEnterpriseManager;

    invoke-virtual {v0}, Lcom/motorola/android/enterprise/managers/CustomizationPoliciesEnterpriseManager;->isQuickSettingsAllowUserEditEnabled()Z

    move-result v0

    return v0
.end method

.method public isQuickSettingsTilesPolicyEnabled()Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 856
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mCustomizationPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/CustomizationPoliciesEnterpriseManager;

    invoke-virtual {v0}, Lcom/motorola/android/enterprise/managers/CustomizationPoliciesEnterpriseManager;->isQuickSettingsTilesPolicyEnabled()Z

    move-result v0

    return v0
.end method

.method public isReadyForDisplayConnectionDisabled()Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 411
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mReadyForEnterpriseManager:Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;->getRestriction(I)Z

    move-result v0

    return v0
.end method

.method public isReadyForRemoteAccessDisabled()Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 385
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mReadyForEnterpriseManager:Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;->getRestriction(I)Z

    move-result v0

    return v0
.end method

.method public isReadyForSupported()Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 445
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mReadyForEnterpriseManager:Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;

    invoke-virtual {v0}, Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;->isReadyForSupported()Z

    move-result v0

    return v0
.end method

.method public isRedKeyDisabled()Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 981
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mCustomizationPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/CustomizationPoliciesEnterpriseManager;

    invoke-virtual {v0}, Lcom/motorola/android/enterprise/managers/CustomizationPoliciesEnterpriseManager;->isRedKeyDisabled()Z

    move-result v0

    return v0
.end method

.method public isWifiBlocklistPolicyEnabled()Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1072
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mConnectivityPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;

    invoke-virtual {v0}, Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;->isWifiBlocklistPolicyEnabled()Z

    move-result v0

    return v0
.end method

.method public isWifiSecurityPolicyEnabled()Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1025
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mConnectivityPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;

    invoke-virtual {v0}, Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;->isWifiSecurityPolicyEnabled()Z

    move-result v0

    return v0
.end method

.method public setApnPolicyEnforced(Z)V
    .registers 3
    .param p1, "enforce"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 627
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mConnectivityPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;

    invoke-virtual {v0, p1}, Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;->setApnPolicyEnforced(Z)V

    .line 628
    return-void
.end method

.method public setApnRestrictions([Landroid/os/Bundle;)V
    .registers 3
    .param p1, "apnRestrictionBundleArray"    # [Landroid/os/Bundle;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 602
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mConnectivityPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;

    invoke-virtual {v0, p1}, Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;->setApnRestrictions([Landroid/os/Bundle;)V

    .line 603
    return-void
.end method

.method public setBlockedBtProfiles([I)V
    .registers 3
    .param p1, "blockedProfiles"    # [I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 668
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mConnectivityPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;

    invoke-virtual {v0, p1}, Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;->setBlockedBtProfiles([I)V

    .line 669
    return-void
.end method

.method public setCustomLogo(Landroid/net/Uri;I)V
    .registers 4
    .param p1, "customLogoImage"    # Landroid/net/Uri;
    .param p2, "logoType"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 696
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mCustomizationPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/CustomizationPoliciesEnterpriseManager;

    invoke-virtual {v0, p1, p2}, Lcom/motorola/android/enterprise/managers/CustomizationPoliciesEnterpriseManager;->setCustomLogo(Landroid/net/Uri;I)V

    .line 697
    return-void
.end method

.method public setDeviceAdmin([Ljava/lang/String;)V
    .registers 3
    .param p1, "appsInfo"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 781
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mSystemPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/SystemPoliciesEnterpriseManager;

    invoke-virtual {v0, p1}, Lcom/motorola/android/enterprise/managers/SystemPoliciesEnterpriseManager;->setDeviceAdmin([Ljava/lang/String;)V

    .line 782
    return-void
.end method

.method public setDeviceLanguage(Ljava/lang/String;)V
    .registers 3
    .param p1, "language"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 549
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mCustomizationPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/CustomizationPoliciesEnterpriseManager;

    invoke-virtual {v0, p1}, Lcom/motorola/android/enterprise/managers/CustomizationPoliciesEnterpriseManager;->setDeviceLanguage(Ljava/lang/String;)V

    .line 550
    return-void
.end method

.method public setDisallowBatterySaver(Z)V
    .registers 3
    .param p1, "state"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 769
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mSystemPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/SystemPoliciesEnterpriseManager;

    invoke-virtual {v0, p1}, Lcom/motorola/android/enterprise/managers/SystemPoliciesEnterpriseManager;->setDisallowBatterySaver(Z)V

    .line 770
    return-void
.end method

.method public setDisallowUnsecureWifiNetworks(Z)V
    .registers 3
    .param p1, "disallow"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 177
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mConnectivityPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;

    invoke-virtual {v0, p1}, Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;->setDisallowUnsecureWifiNetworks(Z)V

    .line 178
    return-void
.end method

.method public setEnterpriseKeyRemapping(IILjava/lang/String;Ljava/lang/String;)V
    .registers 6
    .param p1, "gesture"    # I
    .param p2, "state"    # I
    .param p3, "packageName"    # Ljava/lang/String;
    .param p4, "action"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 717
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mCustomizationPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/CustomizationPoliciesEnterpriseManager;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/motorola/android/enterprise/managers/CustomizationPoliciesEnterpriseManager;->setEnterpriseKeyRemapping(IILjava/lang/String;Ljava/lang/String;)V

    .line 719
    return-void
.end method

.method public setFDRPreventionState(Z)V
    .registers 3
    .param p1, "enable"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 142
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mSystemPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/SystemPoliciesEnterpriseManager;

    invoke-virtual {v0, p1}, Lcom/motorola/android/enterprise/managers/SystemPoliciesEnterpriseManager;->setFDRPreventionState(Z)V

    .line 143
    return-void
.end method

.method public setFOTAPreventionState(Z)V
    .registers 3
    .param p1, "enable"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 359
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mSoftwareUpdateControlEnterpriseManager:Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager;

    invoke-virtual {v0, p1}, Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager;->setFOTAPreventionState(Z)V

    .line 360
    return-void
.end method

.method public setFirewallByAppConnection(IILjava/util/List;)V
    .registers 5
    .param p1, "filterType"    # I
    .param p2, "connType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 822
    .local p3, "appList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mConnectivityPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;

    invoke-virtual {v0, p1, p2, p3}, Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;->setFirewallByAppConnection(IILjava/util/List;)V

    .line 823
    return-void
.end method

.method public setFirewallByUrl(ILjava/util/List;)V
    .registers 4
    .param p1, "firewallByUrlFilterType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 881
    .local p2, "firewallByUrlList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mConnectivityPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;

    invoke-virtual {v0, p1, p2}, Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;->setFirewallByUrl(ILjava/util/List;)V

    .line 882
    return-void
.end method

.method public setFirewallFilterRestrictionState(I)V
    .registers 3
    .param p1, "state"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 276
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mConnectivityPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;

    invoke-virtual {v0, p1}, Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;->setFirewallFilterRestrictionState(I)V

    .line 277
    return-void
.end method

.method public setFirewallUrlAllowList(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 305
    .local p1, "urls":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mConnectivityPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;

    invoke-virtual {v0, p1}, Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;->setFirewallUrlAllowList(Ljava/util/List;)V

    .line 306
    return-void
.end method

.method public setFirewallUrlBlockList(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 326
    .local p1, "urls":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mConnectivityPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;

    invoke-virtual {v0, p1}, Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;->setFirewallUrlBlockList(Ljava/util/List;)V

    .line 327
    return-void
.end method

.method public setFotaAutoUpdateOverAnyDataNetworkEnabled(Z)V
    .registers 3
    .param p1, "enable"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 520
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mSoftwareUpdateControlEnterpriseManager:Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager;

    .line 521
    invoke-virtual {v0, p1}, Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager;->setFotaAutoUpdateOverAnyDataNetworkEnabled(Z)V

    .line 522
    return-void
.end method

.method public setGlobalProxy(Ljava/lang/String;)V
    .registers 3
    .param p1, "pacURL"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 904
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mConnectivityPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;

    invoke-virtual {v0, p1}, Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;->setGlobalProxy(Ljava/lang/String;)V

    .line 905
    return-void
.end method

.method public setGlobalProxy(Ljava/lang/String;I)V
    .registers 4
    .param p1, "host"    # Ljava/lang/String;
    .param p2, "port"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 893
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mConnectivityPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;

    invoke-virtual {v0, p1, p2}, Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;->setGlobalProxy(Ljava/lang/String;I)V

    .line 894
    return-void
.end method

.method public setHotspotSecurityPolicy(I)V
    .registers 3
    .param p1, "state"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1036
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mConnectivityPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;

    invoke-virtual {v0, p1}, Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;->setHotspotSecurityPolicy(I)V

    .line 1037
    return-void
.end method

.method public setMobileDataSecurityPolicy(I)V
    .registers 3
    .param p1, "state"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 992
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mConnectivityPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;

    invoke-virtual {v0, p1}, Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;->setMobileDataSecurityPolicy(I)V

    .line 993
    return-void
.end method

.method public setMobileDataState(I)V
    .registers 3
    .param p1, "state"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 732
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mConnectivityPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;

    invoke-virtual {v0, p1}, Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;->setMobileDataState(I)V

    .line 733
    return-void
.end method

.method public setNFCState(I)V
    .registers 3
    .param p1, "state"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 164
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mConnectivityPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;

    invoke-virtual {v0, p1}, Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;->setNFCState(I)V

    .line 165
    return-void
.end method

.method public setNonBatteryOptimizedAppList(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 223
    .local p1, "packages":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mSystemPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/SystemPoliciesEnterpriseManager;

    invoke-virtual {v0, p1}, Lcom/motorola/android/enterprise/managers/SystemPoliciesEnterpriseManager;->setNonBatteryOptimizedAppList(Ljava/util/List;)V

    .line 224
    return-void
.end method

.method public setOtaUpdateDisabled(Z)V
    .registers 3
    .param p1, "disabled"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 483
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mSoftwareUpdateControlEnterpriseManager:Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager;

    invoke-virtual {v0, p1}, Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager;->setOtaUpdateDisabled(Z)V

    .line 484
    return-void
.end method

.method public setPinScramblePolicy(I)V
    .registers 3
    .param p1, "state"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 925
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mSystemPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/SystemPoliciesEnterpriseManager;

    invoke-virtual {v0, p1}, Lcom/motorola/android/enterprise/managers/SystemPoliciesEnterpriseManager;->setPinScramblePolicy(I)V

    .line 926
    return-void
.end method

.method public setPowerOffDisabled(Z)V
    .registers 3
    .param p1, "state"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 247
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mSystemPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/SystemPoliciesEnterpriseManager;

    invoke-virtual {v0, p1}, Lcom/motorola/android/enterprise/managers/SystemPoliciesEnterpriseManager;->setPowerOffDisabled(Z)V

    .line 248
    return-void
.end method

.method public setPreferredApn(Ljava/lang/String;I)V
    .registers 4
    .param p1, "apnItId"    # Ljava/lang/String;
    .param p2, "slotId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 615
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mConnectivityPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;

    invoke-virtual {v0, p1, p2}, Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;->setPreferredApn(Ljava/lang/String;I)V

    .line 616
    return-void
.end method

.method public setProtectedLockScreenPolicy(I)V
    .registers 3
    .param p1, "state"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 947
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mSystemPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/SystemPoliciesEnterpriseManager;

    invoke-virtual {v0, p1}, Lcom/motorola/android/enterprise/managers/SystemPoliciesEnterpriseManager;->setProtectedLockScreenPolicy(I)V

    .line 948
    return-void
.end method

.method public setQuickSettingsTilesPolicy(ZLjava/util/List;Ljava/util/List;Z)V
    .registers 6
    .param p1, "state"    # Z
    .param p4, "allowUserEditState"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 844
    .local p2, "tilesToBeHidden":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local p3, "tilesToBeShown":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mCustomizationPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/CustomizationPoliciesEnterpriseManager;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/motorola/android/enterprise/managers/CustomizationPoliciesEnterpriseManager;->setQuickSettingsTilesPolicy(ZLjava/util/List;Ljava/util/List;Z)V

    .line 846
    return-void
.end method

.method public setReadyForDisplayConnectionDisabled(Z)V
    .registers 4
    .param p1, "disabled"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 398
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mReadyForEnterpriseManager:Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;

    const/4 v1, 0x4

    invoke-virtual {v0, v1, p1}, Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;->setRestriction(IZ)V

    .line 400
    return-void
.end method

.method public setReadyForRemoteAccessDisabled(Z)V
    .registers 4
    .param p1, "disabled"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 372
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mReadyForEnterpriseManager:Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;

    const/4 v1, 0x3

    invoke-virtual {v0, v1, p1}, Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;->setRestriction(IZ)V

    .line 374
    return-void
.end method

.method public setReadyForScreenTimeout(I)V
    .registers 3
    .param p1, "timeout"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 424
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mReadyForEnterpriseManager:Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;

    invoke-virtual {v0, p1}, Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;->setReadyForScreenTimeout(I)V

    .line 425
    return-void
.end method

.method public setRedKeyDisabled(Z)V
    .registers 3
    .param p1, "state"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 970
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mCustomizationPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/CustomizationPoliciesEnterpriseManager;

    invoke-virtual {v0, p1}, Lcom/motorola/android/enterprise/managers/CustomizationPoliciesEnterpriseManager;->setRedKeyDisabled(Z)V

    .line 971
    return-void
.end method

.method public setRemoteControl(ZLjava/lang/String;Ljava/lang/String;)V
    .registers 5
    .param p1, "allowRemoteControl"    # Z
    .param p2, "packageName"    # Ljava/lang/String;
    .param p3, "certificate"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 538
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mRemoteControlPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/RemoteControlPoliciesEnterpriseManager;

    invoke-virtual {v0, p1, p2, p3}, Lcom/motorola/android/enterprise/managers/RemoteControlPoliciesEnterpriseManager;->setRemoteControl(ZLjava/lang/String;Ljava/lang/String;)V

    .line 539
    return-void
.end method

.method public setRestriction(IZ)V
    .registers 4
    .param p1, "restriction"    # I
    .param p2, "state"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 459
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mReadyForEnterpriseManager:Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;

    invoke-virtual {v0, p1, p2}, Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;->setRestriction(IZ)V

    .line 460
    return-void
.end method

.method public setShortcuts([Landroid/os/Bundle;I)V
    .registers 4
    .param p1, "shortcuts"    # [Landroid/os/Bundle;
    .param p2, "type"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 590
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mCustomizationPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/CustomizationPoliciesEnterpriseManager;

    invoke-virtual {v0, p1, p2}, Lcom/motorola/android/enterprise/managers/CustomizationPoliciesEnterpriseManager;->setShortcuts([Landroid/os/Bundle;I)V

    .line 591
    return-void
.end method

.method public setSimPinLock(ILjava/lang/String;Ljava/lang/String;)I
    .registers 5
    .param p1, "slotId"    # I
    .param p2, "originalSimPin"    # Ljava/lang/String;
    .param p3, "newSimPin"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 566
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mConnectivityPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;

    invoke-virtual {v0, p1, p2, p3}, Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;->setSimPinLock(ILjava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public setSimPinUnlock(I)I
    .registers 3
    .param p1, "slotId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 578
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mConnectivityPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;

    invoke-virtual {v0, p1}, Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;->setSimPinUnlock(I)I

    move-result v0

    return v0
.end method

.method public setSingleSimSlot(Z)V
    .registers 3
    .param p1, "state"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 654
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mConnectivityPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;

    invoke-virtual {v0, p1}, Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;->setSingleSimSlot(Z)V

    .line 655
    return-void
.end method

.method public setWallpaper(Landroid/net/Uri;I)V
    .registers 4
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "which"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1087
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mCustomizationPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/CustomizationPoliciesEnterpriseManager;

    invoke-virtual {v0, p1, p2}, Lcom/motorola/android/enterprise/managers/CustomizationPoliciesEnterpriseManager;->setWallpaper(Landroid/net/Uri;I)V

    .line 1088
    return-void
.end method

.method public setWifiBlocklistPolicy(I[Ljava/lang/String;)V
    .registers 4
    .param p1, "state"    # I
    .param p2, "appsToBeBlocked"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1061
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mConnectivityPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;

    invoke-virtual {v0, p1, p2}, Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;->setWifiBlocklistPolicy(I[Ljava/lang/String;)V

    .line 1062
    return-void
.end method

.method public setWifiSecurityPolicy(I)V
    .registers 3
    .param p1, "state"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1014
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mConnectivityPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;

    invoke-virtual {v0, p1}, Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;->setWifiSecurityPolicy(I)V

    .line 1015
    return-void
.end method

.method public setWifiSsidAllowlist(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 199
    .local p1, "ssids":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mConnectivityPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;

    invoke-virtual {v0, p1}, Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;->setWifiSsidAllowlist(Ljava/util/List;)V

    .line 200
    return-void
.end method

.method public setWifiSsidBlocklist(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 210
    .local p1, "ssids":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mConnectivityPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;

    invoke-virtual {v0, p1}, Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;->setWifiSsidBlocklist(Ljava/util/List;)V

    .line 211
    return-void
.end method

.method public setWifiSsidRestrictionState(I)V
    .registers 3
    .param p1, "state"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 188
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mConnectivityPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;

    invoke-virtual {v0, p1}, Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;->setWifiSsidRestrictionState(I)V

    .line 189
    return-void
.end method

.method public setWifiState(I)V
    .registers 3
    .param p1, "state"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 746
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mConnectivityPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;

    invoke-virtual {v0, p1}, Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;->setWifiState(I)V

    .line 747
    return-void
.end method

.method public unsetGlobalProxy()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 914
    iget-object v0, p0, Lcom/motorola/android/enterprise/MotoExtEnterpriseManager;->mConnectivityPoliciesEnterpriseManager:Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;

    invoke-virtual {v0}, Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;->unsetGlobalProxy()V

    .line 915
    return-void
.end method
