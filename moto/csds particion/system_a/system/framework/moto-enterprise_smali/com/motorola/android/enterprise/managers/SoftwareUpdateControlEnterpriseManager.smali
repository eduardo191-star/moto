.class public Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager;
.super Lcom/motorola/android/enterprise/managers/BaseManager;
.source "SoftwareUpdateControlEnterpriseManager.java"


# direct methods
.method public static synthetic $r8$lambda$A3kCmSzXBXRFWI8g-2dsyG8S0cM(Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager;)Ljava/lang/Boolean;
    .registers 1

    invoke-direct {p0}, Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager;->lambda$getFOTAPreventionState$4()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$OlUlpvzS9de_HoH5-Le7Hi4oacw(Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager;)Ljava/lang/Boolean;
    .registers 1

    invoke-direct {p0}, Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager;->lambda$isOtaUpdateDisabled$1()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$XbgF6tanhoNKyyaEUmrCFbZrMEY(Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager;Z)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager;->lambda$setFotaAutoUpdateOverAnyDataNetworkEnabled$3(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$m1lQBoriUOI4dnSWUQFLqxTxvxM(Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager;)Ljava/lang/Boolean;
    .registers 1

    invoke-direct {p0}, Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager;->lambda$isFotaAutoUpdateOverAnyDataNetworkEnabled$2()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$mRcIUdP4ldZsYSvLjN082U9V9Cs(Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager;Z)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager;->lambda$setOtaUpdateDisabled$0(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$vZNeIwU_NOHHEuDb1UXxWPGgSgY(Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager;Z)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager;->lambda$setFOTAPreventionState$5(Z)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    .param p1, "context"    # Landroid/content/Context;

    .line 27
    invoke-direct {p0, p1}, Lcom/motorola/android/enterprise/managers/BaseManager;-><init>(Landroid/content/Context;)V

    .line 28
    return-void
.end method

.method private synthetic lambda$getFOTAPreventionState$4()Ljava/lang/Boolean;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 127
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager;->getMotoDevicePolicyManagerService()Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    move-result-object v0

    .line 128
    invoke-interface {v0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getFOTAPreventionState()Z

    move-result v0

    .line 127
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method private synthetic lambda$isFotaAutoUpdateOverAnyDataNetworkEnabled$2()Ljava/lang/Boolean;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 85
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager;->getMotoDevicePolicyManagerService()Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    move-result-object v0

    .line 86
    invoke-interface {v0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isFotaAutoUpdateOverAnyDataNetworkEnabled()Z

    move-result v0

    .line 85
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method private synthetic lambda$isOtaUpdateDisabled$1()Ljava/lang/Boolean;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 64
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager;->getMotoDevicePolicyManagerService()Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    move-result-object v0

    .line 65
    invoke-interface {v0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isOtaUpdateDisabled()Z

    move-result v0

    .line 64
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method private synthetic lambda$setFOTAPreventionState$5(Z)V
    .registers 3
    .param p1, "enable"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 149
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager;->getMotoDevicePolicyManagerService()Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    move-result-object v0

    .line 150
    invoke-interface {v0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setFOTAPreventionState(Z)V

    .line 149
    return-void
.end method

.method private synthetic lambda$setFotaAutoUpdateOverAnyDataNetworkEnabled$3(Z)V
    .registers 3
    .param p1, "enable"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 107
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager;->getMotoDevicePolicyManagerService()Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    move-result-object v0

    .line 108
    invoke-interface {v0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setFotaAutoUpdateOverAnyDataNetworkEnabled(Z)V

    .line 107
    return-void
.end method

.method private synthetic lambda$setOtaUpdateDisabled$0(Z)V
    .registers 3
    .param p1, "disabled"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 45
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager;->getMotoDevicePolicyManagerService()Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    move-result-object v0

    .line 46
    invoke-interface {v0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setOtaUpdateDisabled(Z)V

    .line 45
    return-void
.end method


# virtual methods
.method public getFOTAPreventionState()Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .line 124
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager;->getAuthorizer()Lcom/motorola/android/enterprise/authorizer/Authorizer;

    move-result-object v0

    const-wide/32 v1, 0x18a88

    invoke-virtual {v0, v1, v2}, Lcom/motorola/android/enterprise/authorizer/Authorizer;->checkMinimumVersion(J)V

    .line 126
    new-instance v0, Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager$$ExternalSyntheticLambda5;-><init>(Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager;)V

    invoke-static {v0}, Lcom/motorola/android/enterprise/managers/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/android/enterprise/managers/invoker/Callable;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public isFotaAutoUpdateOverAnyDataNetworkEnabled()Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .line 82
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager;->getAuthorizer()Lcom/motorola/android/enterprise/authorizer/Authorizer;

    move-result-object v0

    const-wide/32 v1, 0x18a88

    invoke-virtual {v0, v1, v2}, Lcom/motorola/android/enterprise/authorizer/Authorizer;->checkMinimumVersion(J)V

    .line 84
    new-instance v0, Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager$$ExternalSyntheticLambda3;-><init>(Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager;)V

    invoke-static {v0}, Lcom/motorola/android/enterprise/managers/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/android/enterprise/managers/invoker/Callable;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public isOtaUpdateDisabled()Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .line 61
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager;->getAuthorizer()Lcom/motorola/android/enterprise/authorizer/Authorizer;

    move-result-object v0

    const-wide/32 v1, 0x18a88

    invoke-virtual {v0, v1, v2}, Lcom/motorola/android/enterprise/authorizer/Authorizer;->checkMinimumVersion(J)V

    .line 63
    new-instance v0, Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager$$ExternalSyntheticLambda1;-><init>(Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager;)V

    invoke-static {v0}, Lcom/motorola/android/enterprise/managers/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/android/enterprise/managers/invoker/Callable;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public setFOTAPreventionState(Z)V
    .registers 5
    .param p1, "enable"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .line 146
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager;->getAuthorizer()Lcom/motorola/android/enterprise/authorizer/Authorizer;

    move-result-object v0

    const-wide/32 v1, 0x18a88

    invoke-virtual {v0, v1, v2}, Lcom/motorola/android/enterprise/authorizer/Authorizer;->checkMinimumVersion(J)V

    .line 148
    new-instance v0, Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager;Z)V

    invoke-static {v0}, Lcom/motorola/android/enterprise/managers/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/android/enterprise/managers/invoker/CallableWithVoidReturn;)V

    .line 152
    return-void
.end method

.method public setFotaAutoUpdateOverAnyDataNetworkEnabled(Z)V
    .registers 5
    .param p1, "enable"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .line 104
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager;->getAuthorizer()Lcom/motorola/android/enterprise/authorizer/Authorizer;

    move-result-object v0

    const-wide/32 v1, 0x18a88

    invoke-virtual {v0, v1, v2}, Lcom/motorola/android/enterprise/authorizer/Authorizer;->checkMinimumVersion(J)V

    .line 106
    new-instance v0, Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1}, Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager$$ExternalSyntheticLambda2;-><init>(Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager;Z)V

    invoke-static {v0}, Lcom/motorola/android/enterprise/managers/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/android/enterprise/managers/invoker/CallableWithVoidReturn;)V

    .line 110
    return-void
.end method

.method public setOtaUpdateDisabled(Z)V
    .registers 5
    .param p1, "disabled"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .line 42
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager;->getAuthorizer()Lcom/motorola/android/enterprise/authorizer/Authorizer;

    move-result-object v0

    const-wide/32 v1, 0x18a88

    invoke-virtual {v0, v1, v2}, Lcom/motorola/android/enterprise/authorizer/Authorizer;->checkMinimumVersion(J)V

    .line 44
    new-instance v0, Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p1}, Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager$$ExternalSyntheticLambda4;-><init>(Lcom/motorola/android/enterprise/managers/SoftwareUpdateControlEnterpriseManager;Z)V

    invoke-static {v0}, Lcom/motorola/android/enterprise/managers/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/android/enterprise/managers/invoker/CallableWithVoidReturn;)V

    .line 48
    return-void
.end method
