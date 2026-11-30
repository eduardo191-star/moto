.class public Lcom/motorola/server/enterprise/license/manager/controllers/MotoEnterpriseLicenseManagerImpl;
.super Lcom/motorola/internal/enterprise/license/IMotoEnterpriseLicenseService$Stub;
.source "MotoEnterpriseLicenseManagerImpl.java"


# instance fields
.field private final mEnroller:Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnroller;

.field private final mLicenseAuthorizer:Lcom/motorola/server/enterprise/license/manager/gateways/a11n/LicenseAuthorizer;

.field private final mLicenseEnforcer:Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnforcer;

.field private final mValidator:Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseValidator;


# direct methods
.method public constructor <init>(Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnroller;Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseValidator;Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnforcer;Lcom/motorola/server/enterprise/license/manager/gateways/a11n/LicenseAuthorizer;)V
    .registers 5

    .line 29
    invoke-direct {p0}, Lcom/motorola/internal/enterprise/license/IMotoEnterpriseLicenseService$Stub;-><init>()V

    .line 30
    iput-object p1, p0, Lcom/motorola/server/enterprise/license/manager/controllers/MotoEnterpriseLicenseManagerImpl;->mEnroller:Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnroller;

    .line 31
    iput-object p2, p0, Lcom/motorola/server/enterprise/license/manager/controllers/MotoEnterpriseLicenseManagerImpl;->mValidator:Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseValidator;

    .line 32
    iput-object p3, p0, Lcom/motorola/server/enterprise/license/manager/controllers/MotoEnterpriseLicenseManagerImpl;->mLicenseEnforcer:Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnforcer;

    .line 33
    iput-object p4, p0, Lcom/motorola/server/enterprise/license/manager/controllers/MotoEnterpriseLicenseManagerImpl;->mLicenseAuthorizer:Lcom/motorola/server/enterprise/license/manager/gateways/a11n/LicenseAuthorizer;

    return-void
.end method


# virtual methods
.method public checkLicense(Ljava/lang/String;)V
    .registers 5

    .line 66
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 67
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 69
    :try_start_8
    iget-object p0, p0, Lcom/motorola/server/enterprise/license/manager/controllers/MotoEnterpriseLicenseManagerImpl;->mValidator:Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseValidator;

    invoke-virtual {p0, v0, p1}, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseValidator;->checkLicense(ILjava/lang/String;)V
    :try_end_d
    .catchall {:try_start_8 .. :try_end_d} :catchall_11

    .line 71
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_11
    move-exception p0

    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 72
    throw p0
.end method

.method public enforceLicense(Ljava/util/List;)V
    .registers 4

    .line 146
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 147
    iget-object v1, p0, Lcom/motorola/server/enterprise/license/manager/controllers/MotoEnterpriseLicenseManagerImpl;->mLicenseAuthorizer:Lcom/motorola/server/enterprise/license/manager/gateways/a11n/LicenseAuthorizer;

    invoke-virtual {v1, v0}, Lcom/motorola/server/enterprise/license/manager/gateways/a11n/LicenseAuthorizer;->checkEnterpriseAdapterApp(I)V

    .line 148
    iget-object p0, p0, Lcom/motorola/server/enterprise/license/manager/controllers/MotoEnterpriseLicenseManagerImpl;->mLicenseEnforcer:Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnforcer;

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnforcer;->resetNonLicensedFeatures(Ljava/util/List;)V

    return-void
.end method

.method public enroll(Ljava/lang/String;)V
    .registers 2

    .line 55
    iget-object p0, p0, Lcom/motorola/server/enterprise/license/manager/controllers/MotoEnterpriseLicenseManagerImpl;->mEnroller:Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnroller;

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnroller;->enroll(Ljava/lang/String;)V

    return-void
.end method

.method public isCallerLicensed(ILjava/lang/String;)Z
    .registers 5

    .line 86
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 88
    :try_start_4
    iget-object p0, p0, Lcom/motorola/server/enterprise/license/manager/controllers/MotoEnterpriseLicenseManagerImpl;->mValidator:Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseValidator;

    invoke-virtual {p0, p1, p2}, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseValidator;->checkLicense(ILjava/lang/String;)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_9} :catch_10
    .catchall {:try_start_4 .. :try_end_9} :catchall_e

    .line 93
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const/4 p0, 0x1

    goto :goto_19

    :catchall_e
    move-exception p0

    goto :goto_1a

    .line 91
    :catch_10
    :try_start_10
    const-string p0, "Exception in checkLicense"

    invoke-static {p0}, Lcom/motorola/server/enterprise/license/manager/gateways/util/LicenseLogger;->e(Ljava/lang/String;)V
    :try_end_15
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    .line 93
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const/4 p0, 0x0

    :goto_19
    return p0

    :goto_1a
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 94
    throw p0
.end method

.method public onEnrollSucceeded()V
    .registers 3

    .line 124
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 125
    iget-object v1, p0, Lcom/motorola/server/enterprise/license/manager/controllers/MotoEnterpriseLicenseManagerImpl;->mLicenseAuthorizer:Lcom/motorola/server/enterprise/license/manager/gateways/a11n/LicenseAuthorizer;

    invoke-virtual {v1, v0}, Lcom/motorola/server/enterprise/license/manager/gateways/a11n/LicenseAuthorizer;->checkEnterpriseAdapterApp(I)V

    .line 126
    iget-object p0, p0, Lcom/motorola/server/enterprise/license/manager/controllers/MotoEnterpriseLicenseManagerImpl;->mLicenseEnforcer:Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnforcer;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnforcer;->syncWithServerAndEnforce()V

    return-void
.end method

.method public storeLicense(Ljava/lang/String;)V
    .registers 4

    .line 111
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 112
    iget-object v1, p0, Lcom/motorola/server/enterprise/license/manager/controllers/MotoEnterpriseLicenseManagerImpl;->mLicenseAuthorizer:Lcom/motorola/server/enterprise/license/manager/gateways/a11n/LicenseAuthorizer;

    invoke-virtual {v1, v0}, Lcom/motorola/server/enterprise/license/manager/gateways/a11n/LicenseAuthorizer;->checkEnterpriseAdapterApp(I)V

    .line 113
    iget-object p0, p0, Lcom/motorola/server/enterprise/license/manager/controllers/MotoEnterpriseLicenseManagerImpl;->mEnroller:Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnroller;

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnroller;->storeLicense(Ljava/lang/String;)V

    return-void
.end method
