.class public Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnroller;
.super Ljava/lang/Object;
.source "LicenseEnroller.java"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mEnrollmentRequester:Lcom/motorola/server/enterprise/license/manager/domain/interfaces/LicenseEnrollmentRequester;

.field private final mLicenseAuthorizer:Lcom/motorola/server/enterprise/license/manager/gateways/a11n/LicenseAuthorizer;

.field private final mMemoryStore:Lcom/motorola/server/enterprise/license/manager/storage/LicenseMemoryStore;

.field private final mMotoDpmsInvoker:Lcom/motorola/server/enterprise/license/manager/domain/interfaces/MotoDpmsInvoker;

.field private final mValidator:Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseValidator;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/license/manager/gateways/a11n/LicenseAuthorizer;Lcom/motorola/server/enterprise/license/manager/domain/interfaces/LicenseEnrollmentRequester;Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseValidator;Lcom/motorola/server/enterprise/license/manager/domain/interfaces/MotoDpmsInvoker;Lcom/motorola/server/enterprise/license/manager/storage/LicenseMemoryStore;)V
    .registers 7

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p2, p0, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnroller;->mLicenseAuthorizer:Lcom/motorola/server/enterprise/license/manager/gateways/a11n/LicenseAuthorizer;

    .line 36
    iput-object p1, p0, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnroller;->mContext:Landroid/content/Context;

    .line 37
    iput-object p3, p0, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnroller;->mEnrollmentRequester:Lcom/motorola/server/enterprise/license/manager/domain/interfaces/LicenseEnrollmentRequester;

    .line 38
    iput-object p4, p0, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnroller;->mValidator:Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseValidator;

    .line 39
    iput-object p5, p0, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnroller;->mMotoDpmsInvoker:Lcom/motorola/server/enterprise/license/manager/domain/interfaces/MotoDpmsInvoker;

    .line 40
    iput-object p6, p0, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnroller;->mMemoryStore:Lcom/motorola/server/enterprise/license/manager/storage/LicenseMemoryStore;

    return-void
.end method

.method private buildLicenseEnrollmentLoad(Ljava/lang/String;I)Landroid/os/Bundle;
    .registers 6

    .line 94
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 96
    iget-object v1, p0, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnroller;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, p2}, Landroid/content/pm/PackageManager;->getNameForUid(I)Ljava/lang/String;

    move-result-object v1

    .line 97
    iget-object p0, p0, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnroller;->mLicenseAuthorizer:Lcom/motorola/server/enterprise/license/manager/gateways/a11n/LicenseAuthorizer;

    invoke-virtual {p0, p2}, Lcom/motorola/server/enterprise/license/manager/gateways/a11n/LicenseAuthorizer;->getFingerprintByUid(I)Ljava/lang/String;

    move-result-object p0

    .line 99
    const-string v2, "licenseId"

    invoke-virtual {v0, v2, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 100
    const-string p1, "deviceId"

    invoke-static {}, Lcom/motorola/server/enterprise/license/manager/gateways/LicenseSecurity;->getSecureDeviceId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 101
    const-string p1, "tenantPackageName"

    invoke-virtual {v0, p1, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 102
    const-string p1, "tenantFingerprints"

    invoke-virtual {v0, p1, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 103
    const-string p0, "callingPackageUid"

    invoke-virtual {v0, p0, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    return-object v0
.end method

.method private buildLicenseEnrollmentLoad(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;
    .registers 5

    .line 110
    new-instance p0, Landroid/os/Bundle;

    invoke-direct {p0}, Landroid/os/Bundle;-><init>()V

    .line 112
    const-string v0, "licenseId"

    invoke-virtual {p0, v0, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 113
    const-string p1, "deviceId"

    invoke-static {}, Lcom/motorola/server/enterprise/license/manager/gateways/LicenseSecurity;->getSecureDeviceId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 114
    const-string p1, "tenantPackageName"

    invoke-virtual {p0, p1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 115
    const-string p1, "tenantFingerprints"

    invoke-virtual {p0, p1, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method private refreshLicenseEnrollment(Lcom/motorola/server/enterprise/license/manager/storage/LicenseMemoryStore;)V
    .registers 4

    .line 82
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/license/manager/storage/LicenseMemoryStore;->getLicenseDescriptor()Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;->getLicenseId()Ljava/lang/String;

    move-result-object v0

    .line 84
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/license/manager/storage/LicenseMemoryStore;->getLicenseDescriptor()Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;

    move-result-object v1

    invoke-virtual {v1}, Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;->getTenantPackageName()Ljava/lang/String;

    move-result-object v1

    .line 86
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/license/manager/storage/LicenseMemoryStore;->getLicenseDescriptor()Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;

    move-result-object p1

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;->getTenantFingerprints()Ljava/lang/String;

    move-result-object p1

    .line 88
    invoke-direct {p0, v0, v1, p1}, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnroller;->buildLicenseEnrollmentLoad(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1

    .line 90
    iget-object p0, p0, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnroller;->mEnrollmentRequester:Lcom/motorola/server/enterprise/license/manager/domain/interfaces/LicenseEnrollmentRequester;

    invoke-interface {p0, p1}, Lcom/motorola/server/enterprise/license/manager/domain/interfaces/LicenseEnrollmentRequester;->start(Landroid/os/Bundle;)V

    return-void
.end method

.method private requestLicenseEnrollment(Ljava/lang/String;I)V
    .registers 3

    .line 77
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnroller;->buildLicenseEnrollmentLoad(Ljava/lang/String;I)Landroid/os/Bundle;

    move-result-object p1

    .line 78
    iget-object p0, p0, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnroller;->mEnrollmentRequester:Lcom/motorola/server/enterprise/license/manager/domain/interfaces/LicenseEnrollmentRequester;

    invoke-interface {p0, p1}, Lcom/motorola/server/enterprise/license/manager/domain/interfaces/LicenseEnrollmentRequester;->start(Landroid/os/Bundle;)V

    return-void
.end method


# virtual methods
.method public clearLicense()V
    .registers 1

    .line 66
    iget-object p0, p0, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnroller;->mMemoryStore:Lcom/motorola/server/enterprise/license/manager/storage/LicenseMemoryStore;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/license/manager/storage/LicenseMemoryStore;->clearLicense()V

    return-void
.end method

.method public enroll(Ljava/lang/String;)V
    .registers 6

    .line 44
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 45
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 48
    :try_start_8
    iget-object v3, p0, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnroller;->mValidator:Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseValidator;

    invoke-virtual {v3, v0}, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseValidator;->checkEnrollmentState(I)V

    .line 49
    invoke-direct {p0, p1, v0}, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnroller;->requestLicenseEnrollment(Ljava/lang/String;I)V
    :try_end_10
    .catchall {:try_start_8 .. :try_end_10} :catchall_14

    .line 51
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_14
    move-exception p0

    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 52
    throw p0
.end method

.method public refreshEnroll(Lcom/motorola/server/enterprise/license/manager/storage/LicenseMemoryStore;)V
    .registers 4

    .line 56
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 58
    iget-object v1, p0, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnroller;->mValidator:Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseValidator;

    invoke-virtual {v1, v0}, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseValidator;->callingIsSystem(I)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 59
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnroller;->refreshLicenseEnrollment(Lcom/motorola/server/enterprise/license/manager/storage/LicenseMemoryStore;)V

    goto :goto_15

    .line 61
    :cond_10
    const-string p0, "LicenseManager - refreshEnroll: callingUid isn\'t from System."

    invoke-static {p0}, Lcom/motorola/server/enterprise/license/manager/gateways/util/LicenseLogger;->e(Ljava/lang/String;)V

    :goto_15
    return-void
.end method

.method public storeLicense(Ljava/lang/String;)V
    .registers 3

    .line 70
    iget-object v0, p0, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnroller;->mMemoryStore:Lcom/motorola/server/enterprise/license/manager/storage/LicenseMemoryStore;

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/license/manager/storage/LicenseMemoryStore;->storeLicense(Ljava/lang/String;)V

    .line 71
    iget-object p1, p0, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnroller;->mMemoryStore:Lcom/motorola/server/enterprise/license/manager/storage/LicenseMemoryStore;

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/license/manager/storage/LicenseMemoryStore;->getLicenseDescriptor()Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;

    move-result-object p1

    .line 73
    iget-object p0, p0, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnroller;->mMotoDpmsInvoker:Lcom/motorola/server/enterprise/license/manager/domain/interfaces/MotoDpmsInvoker;

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;->getTenantPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/motorola/server/enterprise/license/manager/domain/interfaces/MotoDpmsInvoker;->storeLicensedPackageName(Ljava/lang/String;)V

    return-void
.end method
