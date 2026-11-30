.class public Lcom/motorola/server/enterprise/license/manager/storage/LicenseMemoryStore;
.super Ljava/lang/Object;
.source "LicenseMemoryStore.java"


# instance fields
.field private mLicenseDescriptorModel:Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public clearLicense()V
    .registers 2

    const/4 v0, 0x0

    .line 35
    iput-object v0, p0, Lcom/motorola/server/enterprise/license/manager/storage/LicenseMemoryStore;->mLicenseDescriptorModel:Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;

    return-void
.end method

.method public getLicenseDescriptor()Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;
    .registers 1

    .line 14
    iget-object p0, p0, Lcom/motorola/server/enterprise/license/manager/storage/LicenseMemoryStore;->mLicenseDescriptorModel:Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;

    return-object p0
.end method

.method public isLicenseDescriptorModelEmpty()Z
    .registers 1

    .line 22
    iget-object p0, p0, Lcom/motorola/server/enterprise/license/manager/storage/LicenseMemoryStore;->mLicenseDescriptorModel:Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;

    if-nez p0, :cond_6

    const/4 p0, 0x1

    goto :goto_7

    :cond_6
    const/4 p0, 0x0

    :goto_7
    return p0
.end method

.method public storeLicense(Ljava/lang/String;)V
    .registers 2

    .line 31
    invoke-static {p1}, Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;->from(Ljava/lang/String;)Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/license/manager/storage/LicenseMemoryStore;->mLicenseDescriptorModel:Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;

    return-void
.end method
