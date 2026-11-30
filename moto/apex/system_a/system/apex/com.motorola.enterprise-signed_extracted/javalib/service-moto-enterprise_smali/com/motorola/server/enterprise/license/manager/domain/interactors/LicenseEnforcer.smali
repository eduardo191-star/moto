.class public Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnforcer;
.super Ljava/lang/Object;
.source "LicenseEnforcer.java"


# instance fields
.field private final mEnforcementHandler:Lcom/motorola/server/enterprise/license/manager/domain/interfaces/LicenseEnforcementRequester;

.field private final mEnroller:Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnroller;

.field private final mLicenseMemoryStore:Lcom/motorola/server/enterprise/license/manager/storage/LicenseMemoryStore;

.field private final mMotoDpmsInvoker:Lcom/motorola/server/enterprise/license/manager/domain/interfaces/MotoDpmsInvoker;


# direct methods
.method public constructor <init>(Lcom/motorola/server/enterprise/license/manager/domain/interfaces/LicenseEnforcementRequester;Lcom/motorola/server/enterprise/license/manager/storage/LicenseMemoryStore;Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnroller;Lcom/motorola/server/enterprise/license/manager/domain/interfaces/MotoDpmsInvoker;)V
    .registers 5

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p1, p0, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnforcer;->mEnforcementHandler:Lcom/motorola/server/enterprise/license/manager/domain/interfaces/LicenseEnforcementRequester;

    .line 33
    iput-object p2, p0, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnforcer;->mLicenseMemoryStore:Lcom/motorola/server/enterprise/license/manager/storage/LicenseMemoryStore;

    .line 34
    iput-object p3, p0, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnforcer;->mEnroller:Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnroller;

    .line 35
    iput-object p4, p0, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnforcer;->mMotoDpmsInvoker:Lcom/motorola/server/enterprise/license/manager/domain/interfaces/MotoDpmsInvoker;

    return-void
.end method

.method private buildRequestFeaturesLoad()Landroid/os/Bundle;
    .registers 3

    .line 67
    new-instance p0, Landroid/os/Bundle;

    invoke-direct {p0}, Landroid/os/Bundle;-><init>()V

    .line 68
    const-string v0, "deviceId"

    invoke-static {}, Lcom/motorola/server/enterprise/license/manager/gateways/LicenseSecurity;->getSecureDeviceId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method


# virtual methods
.method public resetNonLicensedFeatures(Ljava/util/List;)V
    .registers 2

    .line 88
    iget-object p0, p0, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnforcer;->mMotoDpmsInvoker:Lcom/motorola/server/enterprise/license/manager/domain/interfaces/MotoDpmsInvoker;

    invoke-interface {p0, p1}, Lcom/motorola/server/enterprise/license/manager/domain/interfaces/MotoDpmsInvoker;->enforceLicense(Ljava/util/List;)V

    return-void
.end method

.method public syncWithServerAndEnforce()V
    .registers 2

    .line 60
    const-string v0, "LicenseEnforcer - syncWithServerAndEnforce"

    invoke-static {v0}, Lcom/motorola/server/enterprise/license/manager/gateways/util/LicenseLogger;->d(Ljava/lang/String;)V

    .line 61
    invoke-direct {p0}, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnforcer;->buildRequestFeaturesLoad()Landroid/os/Bundle;

    move-result-object v0

    .line 63
    iget-object p0, p0, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnforcer;->mEnforcementHandler:Lcom/motorola/server/enterprise/license/manager/domain/interfaces/LicenseEnforcementRequester;

    invoke-interface {p0, v0}, Lcom/motorola/server/enterprise/license/manager/domain/interfaces/LicenseEnforcementRequester;->start(Landroid/os/Bundle;)V

    return-void
.end method

.method public updateEnrollmentAndEnforce()V
    .registers 2

    .line 50
    const-string v0, "LicenseEnforcer - updateEnrollmentAndEnforce"

    invoke-static {v0}, Lcom/motorola/server/enterprise/license/manager/gateways/util/LicenseLogger;->d(Ljava/lang/String;)V

    .line 52
    iget-object v0, p0, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnforcer;->mLicenseMemoryStore:Lcom/motorola/server/enterprise/license/manager/storage/LicenseMemoryStore;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/license/manager/storage/LicenseMemoryStore;->isLicenseDescriptorModelEmpty()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 53
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnforcer;->syncWithServerAndEnforce()V

    goto :goto_18

    .line 55
    :cond_11
    iget-object v0, p0, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnforcer;->mEnroller:Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnroller;

    iget-object p0, p0, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnforcer;->mLicenseMemoryStore:Lcom/motorola/server/enterprise/license/manager/storage/LicenseMemoryStore;

    invoke-virtual {v0, p0}, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnroller;->refreshEnroll(Lcom/motorola/server/enterprise/license/manager/storage/LicenseMemoryStore;)V

    :goto_18
    return-void
.end method
