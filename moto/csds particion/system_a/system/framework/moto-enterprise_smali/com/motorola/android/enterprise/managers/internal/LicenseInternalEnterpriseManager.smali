.class public Lcom/motorola/android/enterprise/managers/internal/LicenseInternalEnterpriseManager;
.super Lcom/motorola/android/enterprise/managers/BaseManager;
.source "LicenseInternalEnterpriseManager.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation


# direct methods
.method public static synthetic $r8$lambda$1-_zY0i56wtGJLiUd60kqz6qM5c(Lcom/motorola/android/enterprise/managers/internal/LicenseInternalEnterpriseManager;Ljava/util/List;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/motorola/android/enterprise/managers/internal/LicenseInternalEnterpriseManager;->lambda$enforceLicense$2(Ljava/util/List;)V

    return-void
.end method

.method public static synthetic $r8$lambda$fksTGchabp6gQrmw46fEu1vc7Dw(Lcom/motorola/android/enterprise/managers/internal/LicenseInternalEnterpriseManager;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/motorola/android/enterprise/managers/internal/LicenseInternalEnterpriseManager;->lambda$storeLicense$0(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$hJCrGFWBL3xHg8vJY-2z5DBrKek(Lcom/motorola/android/enterprise/managers/internal/LicenseInternalEnterpriseManager;)V
    .registers 1

    invoke-direct {p0}, Lcom/motorola/android/enterprise/managers/internal/LicenseInternalEnterpriseManager;->lambda$onEnrollSucceeded$1()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    .param p1, "context"    # Landroid/content/Context;

    .line 34
    invoke-direct {p0, p1}, Lcom/motorola/android/enterprise/managers/BaseManager;-><init>(Landroid/content/Context;)V

    .line 35
    return-void
.end method

.method private getMotoEnterpriseLicenseService()Lcom/motorola/internal/enterprise/license/IMotoEnterpriseLicenseService;
    .registers 4

    .line 108
    :try_start_0
    const-string v0, "mot_ent_license_service"

    .line 109
    invoke-static {v0}, Landroid/os/ServiceManager;->getServiceOrThrow(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 108
    invoke-static {v0}, Lcom/motorola/internal/enterprise/license/IMotoEnterpriseLicenseService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/motorola/internal/enterprise/license/IMotoEnterpriseLicenseService;

    move-result-object v0
    :try_end_a
    .catch Landroid/os/ServiceManager$ServiceNotFoundException; {:try_start_0 .. :try_end_a} :catch_b

    return-object v0

    .line 110
    :catch_b
    move-exception v0

    .line 111
    .local v0, "e":Landroid/os/ServiceManager$ServiceNotFoundException;
    const-string v1, "failed to get MOTO_ENTERPRISE_LICENSE_SERVICE"

    .line 112
    .local v1, "err":Ljava/lang/String;
    iget-object v2, p0, Lcom/motorola/android/enterprise/managers/internal/LicenseInternalEnterpriseManager;->tag:Ljava/lang/String;

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 113
    new-instance v2, Lcom/motorola/android/enterprise/exceptions/UnavailableManagerException;

    invoke-direct {v2, v1}, Lcom/motorola/android/enterprise/exceptions/UnavailableManagerException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method private synthetic lambda$enforceLicense$2(Ljava/util/List;)V
    .registers 3
    .param p1, "features"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 102
    invoke-direct {p0}, Lcom/motorola/android/enterprise/managers/internal/LicenseInternalEnterpriseManager;->getMotoEnterpriseLicenseService()Lcom/motorola/internal/enterprise/license/IMotoEnterpriseLicenseService;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/motorola/internal/enterprise/license/IMotoEnterpriseLicenseService;->enforceLicense(Ljava/util/List;)V

    return-void
.end method

.method private synthetic lambda$onEnrollSucceeded$1()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 75
    invoke-direct {p0}, Lcom/motorola/android/enterprise/managers/internal/LicenseInternalEnterpriseManager;->getMotoEnterpriseLicenseService()Lcom/motorola/internal/enterprise/license/IMotoEnterpriseLicenseService;

    move-result-object v0

    invoke-interface {v0}, Lcom/motorola/internal/enterprise/license/IMotoEnterpriseLicenseService;->onEnrollSucceeded()V

    return-void
.end method

.method private synthetic lambda$storeLicense$0(Ljava/lang/String;)V
    .registers 3
    .param p1, "licenseDescriptorString"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 56
    invoke-direct {p0}, Lcom/motorola/android/enterprise/managers/internal/LicenseInternalEnterpriseManager;->getMotoEnterpriseLicenseService()Lcom/motorola/internal/enterprise/license/IMotoEnterpriseLicenseService;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/motorola/internal/enterprise/license/IMotoEnterpriseLicenseService;->storeLicense(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public enforceLicense(Ljava/util/List;)V
    .registers 5
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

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

    .line 99
    .local p1, "features":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/internal/LicenseInternalEnterpriseManager;->getAuthorizer()Lcom/motorola/android/enterprise/authorizer/Authorizer;

    move-result-object v0

    const-wide/32 v1, 0x16e748

    invoke-virtual {v0, v1, v2}, Lcom/motorola/android/enterprise/authorizer/Authorizer;->checkMinimumVersion(J)V

    .line 101
    new-instance v0, Lcom/motorola/android/enterprise/managers/internal/LicenseInternalEnterpriseManager$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Lcom/motorola/android/enterprise/managers/internal/LicenseInternalEnterpriseManager$$ExternalSyntheticLambda1;-><init>(Lcom/motorola/android/enterprise/managers/internal/LicenseInternalEnterpriseManager;Ljava/util/List;)V

    invoke-static {v0}, Lcom/motorola/android/enterprise/managers/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/android/enterprise/managers/invoker/CallableWithVoidReturn;)V

    .line 104
    return-void
.end method

.method public onEnrollSucceeded()V
    .registers 4
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .line 72
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/internal/LicenseInternalEnterpriseManager;->getAuthorizer()Lcom/motorola/android/enterprise/authorizer/Authorizer;

    move-result-object v0

    const-wide/32 v1, 0x16e748

    invoke-virtual {v0, v1, v2}, Lcom/motorola/android/enterprise/authorizer/Authorizer;->checkMinimumVersion(J)V

    .line 74
    new-instance v0, Lcom/motorola/android/enterprise/managers/internal/LicenseInternalEnterpriseManager$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/motorola/android/enterprise/managers/internal/LicenseInternalEnterpriseManager$$ExternalSyntheticLambda2;-><init>(Lcom/motorola/android/enterprise/managers/internal/LicenseInternalEnterpriseManager;)V

    invoke-static {v0}, Lcom/motorola/android/enterprise/managers/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/android/enterprise/managers/invoker/CallableWithVoidReturn;)V

    .line 77
    return-void
.end method

.method public storeLicense(Ljava/lang/String;)V
    .registers 5
    .param p1, "licenseDescriptorString"    # Ljava/lang/String;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .line 53
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/internal/LicenseInternalEnterpriseManager;->getAuthorizer()Lcom/motorola/android/enterprise/authorizer/Authorizer;

    move-result-object v0

    const-wide/32 v1, 0x16e748

    invoke-virtual {v0, v1, v2}, Lcom/motorola/android/enterprise/authorizer/Authorizer;->checkMinimumVersion(J)V

    .line 55
    new-instance v0, Lcom/motorola/android/enterprise/managers/internal/LicenseInternalEnterpriseManager$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/motorola/android/enterprise/managers/internal/LicenseInternalEnterpriseManager$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/android/enterprise/managers/internal/LicenseInternalEnterpriseManager;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/motorola/android/enterprise/managers/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/android/enterprise/managers/invoker/CallableWithVoidReturn;)V

    .line 58
    return-void
.end method
