.class public Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseValidator;
.super Ljava/lang/Object;
.source "LicenseValidator.java"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mLicenseAuthorizer:Lcom/motorola/server/enterprise/license/manager/gateways/a11n/LicenseAuthorizer;

.field private final mLicenseMemoryStore:Lcom/motorola/server/enterprise/license/manager/storage/LicenseMemoryStore;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/license/manager/gateways/a11n/LicenseAuthorizer;Lcom/motorola/server/enterprise/license/manager/storage/LicenseMemoryStore;)V
    .registers 4

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseValidator;->mContext:Landroid/content/Context;

    .line 38
    iput-object p2, p0, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseValidator;->mLicenseAuthorizer:Lcom/motorola/server/enterprise/license/manager/gateways/a11n/LicenseAuthorizer;

    .line 39
    iput-object p3, p0, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseValidator;->mLicenseMemoryStore:Lcom/motorola/server/enterprise/license/manager/storage/LicenseMemoryStore;

    return-void
.end method

.method private checkFeature(Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;Ljava/lang/String;)V
    .registers 4

    .line 160
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;->getFeatureSet()Ljava/util/Set;

    move-result-object p0

    const-string v0, "*"

    invoke-interface {p0, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_22

    .line 161
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;->getFeatureSet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_17

    goto :goto_22

    .line 163
    :cond_17
    const-string p0, "Feature not licensed"

    invoke-static {p0}, Lcom/motorola/server/enterprise/license/manager/gateways/util/LicenseLogger;->e(Ljava/lang/String;)V

    .line 164
    new-instance p1, Lcom/motorola/server/enterprise/license/manager/exceptions/FeatureNotLicensedException;

    invoke-direct {p1, p0}, Lcom/motorola/server/enterprise/license/manager/exceptions/FeatureNotLicensedException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_22
    :goto_22
    return-void
.end method

.method private checkTenantApp(Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;I)V
    .registers 4

    .line 126
    iget-object v0, p0, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseValidator;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/content/pm/PackageManager;->getNameForUid(I)Ljava/lang/String;

    move-result-object v0

    .line 127
    iget-object p0, p0, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseValidator;->mLicenseAuthorizer:Lcom/motorola/server/enterprise/license/manager/gateways/a11n/LicenseAuthorizer;

    invoke-virtual {p0, p2}, Lcom/motorola/server/enterprise/license/manager/gateways/a11n/LicenseAuthorizer;->getFingerprintByUid(I)Ljava/lang/String;

    move-result-object p0

    .line 129
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;->getTenantPackageName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_25

    .line 130
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;->getTenantFingerprints()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_25

    return-void

    .line 133
    :cond_25
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "Unrecognized tenant app: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 134
    invoke-static {p0}, Lcom/motorola/server/enterprise/license/manager/gateways/util/LicenseLogger;->e(Ljava/lang/String;)V

    .line 135
    new-instance p1, Lcom/motorola/server/enterprise/license/manager/exceptions/EnrolledBySomeOtherAppException;

    invoke-direct {p1, p0}, Lcom/motorola/server/enterprise/license/manager/exceptions/EnrolledBySomeOtherAppException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private checkValidityPeriod(Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;)V
    .registers 5

    .line 140
    new-instance p0, Ljava/util/Date;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Ljava/util/Date;-><init>(J)V

    .line 145
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 146
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;->getEndDate()Ljava/util/Date;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    const/4 v1, 0x5

    const/4 v2, 0x1

    .line 147
    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->add(II)V

    .line 149
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;->getStartDate()Ljava/util/Date;

    move-result-object p1

    .line 150
    invoke-virtual {v0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v0

    .line 152
    invoke-virtual {p0, p1}, Ljava/util/Date;->after(Ljava/util/Date;)Z

    move-result p1

    if-eqz p1, :cond_2e

    invoke-virtual {p0, v0}, Ljava/util/Date;->before(Ljava/util/Date;)Z

    move-result p0

    if-eqz p0, :cond_2e

    return-void

    .line 154
    :cond_2e
    const-string p0, "License period not valid"

    invoke-static {p0}, Lcom/motorola/server/enterprise/license/manager/gateways/util/LicenseLogger;->e(Ljava/lang/String;)V

    .line 155
    new-instance p1, Lcom/motorola/server/enterprise/license/manager/exceptions/LicenseExpiredException;

    invoke-direct {p1, p0}, Lcom/motorola/server/enterprise/license/manager/exceptions/LicenseExpiredException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private shouldBypass(I)Z
    .registers 5

    .line 92
    invoke-static {}, Lcom/motorola/server/enterprise/license/manager/gateways/adapters/LicenseDeviceAndBuildInfo;->isSecureHardware()Z

    move-result v0

    .line 93
    invoke-static {}, Lcom/motorola/server/enterprise/license/manager/gateways/adapters/LicenseDeviceAndBuildInfo;->getLicenceConfig()I

    move-result v1

    .line 94
    iget-object p0, p0, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseValidator;->mLicenseAuthorizer:Lcom/motorola/server/enterprise/license/manager/gateways/a11n/LicenseAuthorizer;

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/license/manager/gateways/a11n/LicenseAuthorizer;->isMotoOemConfig(I)Z

    move-result p0

    .line 96
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "shouldBypass: "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/motorola/server/enterprise/license/manager/gateways/util/LicenseLogger;->i(Ljava/lang/String;)V

    const/4 p1, 0x1

    if-eqz v0, :cond_38

    if-eqz p0, :cond_45

    .line 101
    const-string p0, "Bypassing license check in secure hardware since caller is MotoOemConfig"

    goto :goto_48

    :cond_38
    if-eqz p0, :cond_45

    const/4 p0, 0x2

    if-eq v1, p0, :cond_45

    const/4 p0, 0x3

    if-eq v1, p0, :cond_45

    if-eq v1, p1, :cond_45

    .line 108
    const-string p0, "Bypassing license check in non secure hardware."

    goto :goto_48

    :cond_45
    const/4 p1, 0x0

    .line 111
    const-string p0, "No bypass of license check"

    :goto_48
    invoke-static {p0}, Lcom/motorola/server/enterprise/license/manager/gateways/util/LicenseLogger;->i(Ljava/lang/String;)V

    return p1
.end method


# virtual methods
.method public callingIsSystem(I)Z
    .registers 3

    .line 50
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "LicenseValidator - callingIsSystem uid/Process.SYSTEM_UID: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0x3e8

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/motorola/server/enterprise/license/manager/gateways/util/LicenseLogger;->d(Ljava/lang/String;)V

    if-ne p1, v0, :cond_22

    const/4 p0, 0x1

    goto :goto_23

    :cond_22
    const/4 p0, 0x0

    :goto_23
    return p0
.end method

.method public checkEnrollmentState(I)V
    .registers 3

    .line 43
    iget-object v0, p0, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseValidator;->mLicenseMemoryStore:Lcom/motorola/server/enterprise/license/manager/storage/LicenseMemoryStore;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/license/manager/storage/LicenseMemoryStore;->getLicenseDescriptor()Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;

    move-result-object v0

    if-eqz v0, :cond_b

    .line 45
    invoke-direct {p0, v0, p1}, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseValidator;->checkTenantApp(Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;I)V

    :cond_b
    return-void
.end method

.method public checkLicense(ILjava/lang/String;)V
    .registers 5

    .line 56
    iget-object v0, p0, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseValidator;->mLicenseMemoryStore:Lcom/motorola/server/enterprise/license/manager/storage/LicenseMemoryStore;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/license/manager/storage/LicenseMemoryStore;->getLicenseDescriptor()Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;

    move-result-object v0

    .line 58
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseValidator;->shouldBypass(I)Z

    move-result v1

    if-eqz v1, :cond_21

    .line 59
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "Bypassing license check for feature: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/motorola/server/enterprise/license/manager/gateways/util/LicenseLogger;->i(Ljava/lang/String;)V

    return-void

    :cond_21
    if-eqz v0, :cond_2d

    .line 69
    invoke-direct {p0, v0, p1}, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseValidator;->checkTenantApp(Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;I)V

    .line 70
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseValidator;->checkValidityPeriod(Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;)V

    .line 71
    invoke-direct {p0, v0, p2}, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseValidator;->checkFeature(Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseDescriptorModel;Ljava/lang/String;)V

    return-void

    .line 65
    :cond_2d
    const-string p0, "No license enrolled"

    invoke-static {p0}, Lcom/motorola/server/enterprise/license/manager/gateways/util/LicenseLogger;->e(Ljava/lang/String;)V

    .line 66
    new-instance p1, Lcom/motorola/server/enterprise/license/manager/exceptions/NoEnrollmentException;

    invoke-direct {p1, p0}, Lcom/motorola/server/enterprise/license/manager/exceptions/NoEnrollmentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
