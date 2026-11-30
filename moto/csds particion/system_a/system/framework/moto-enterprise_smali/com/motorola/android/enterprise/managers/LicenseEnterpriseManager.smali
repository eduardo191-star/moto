.class public Lcom/motorola/android/enterprise/managers/LicenseEnterpriseManager;
.super Lcom/motorola/android/enterprise/managers/BaseManager;
.source "LicenseEnterpriseManager.java"


# direct methods
.method public static synthetic $r8$lambda$5i8LI5wAAhA8GpYh-d8h8P4R2sE(Lcom/motorola/android/enterprise/managers/LicenseEnterpriseManager;)Ljava/lang/Long;
    .registers 1

    invoke-direct {p0}, Lcom/motorola/android/enterprise/managers/LicenseEnterpriseManager;->lambda$getVersion$0()Ljava/lang/Long;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$pLjHNd4CDc_asdD9tUJndndWahk(Lcom/motorola/android/enterprise/managers/LicenseEnterpriseManager;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/motorola/android/enterprise/managers/LicenseEnterpriseManager;->lambda$enroll$2(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    .param p1, "context"    # Landroid/content/Context;

    .line 31
    invoke-direct {p0, p1}, Lcom/motorola/android/enterprise/managers/BaseManager;-><init>(Landroid/content/Context;)V

    .line 32
    return-void
.end method

.method private getVersion()J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .line 42
    new-instance v0, Lcom/motorola/android/enterprise/managers/LicenseEnterpriseManager$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/motorola/android/enterprise/managers/LicenseEnterpriseManager$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/android/enterprise/managers/LicenseEnterpriseManager;)V

    invoke-static {v0}, Lcom/motorola/android/enterprise/managers/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/android/enterprise/managers/invoker/Callable;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method static synthetic lambda$enroll$1(Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;Ljava/lang/String;)V
    .registers 2
    .param p0, "licenseManager"    # Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;
    .param p1, "licenseId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 76
    invoke-virtual {p0, p1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->enroll(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$enroll$2(Ljava/lang/String;)V
    .registers 3
    .param p1, "licenseId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 80
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/LicenseEnterpriseManager;->getMotoDevicePolicyManagerService()Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    move-result-object v0

    .line 81
    invoke-interface {v0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->enroll(Ljava/lang/String;)V

    .line 80
    return-void
.end method

.method private synthetic lambda$getVersion$0()Ljava/lang/Long;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 43
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/LicenseEnterpriseManager;->getMotoDevicePolicyManagerService()Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    move-result-object v0

    .line 44
    invoke-interface {v0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getVersion()J

    move-result-wide v0

    .line 43
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public enroll(Ljava/lang/String;)V
    .registers 7
    .param p1, "licenseId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .line 69
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/LicenseEnterpriseManager;->getAuthorizer()Lcom/motorola/android/enterprise/authorizer/Authorizer;

    move-result-object v0

    const-wide/32 v1, 0x125b38

    invoke-virtual {v0, v1, v2}, Lcom/motorola/android/enterprise/authorizer/Authorizer;->checkMinimumVersion(J)V

    .line 71
    invoke-direct {p0}, Lcom/motorola/android/enterprise/managers/LicenseEnterpriseManager;->getVersion()J

    move-result-wide v3

    cmp-long v0, v3, v1

    if-lez v0, :cond_27

    .line 72
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/LicenseEnterpriseManager;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    .line 75
    .local v0, "licenseManager":Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;
    new-instance v1, Lcom/motorola/android/enterprise/managers/LicenseEnterpriseManager$$ExternalSyntheticLambda1;

    invoke-direct {v1, v0, p1}, Lcom/motorola/android/enterprise/managers/LicenseEnterpriseManager$$ExternalSyntheticLambda1;-><init>(Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/motorola/android/enterprise/managers/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/android/enterprise/managers/invoker/CallableWithVoidReturn;)V

    .line 78
    .end local v0    # "licenseManager":Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;
    goto :goto_2f

    .line 79
    :cond_27
    new-instance v0, Lcom/motorola/android/enterprise/managers/LicenseEnterpriseManager$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1}, Lcom/motorola/android/enterprise/managers/LicenseEnterpriseManager$$ExternalSyntheticLambda2;-><init>(Lcom/motorola/android/enterprise/managers/LicenseEnterpriseManager;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/motorola/android/enterprise/managers/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/android/enterprise/managers/invoker/CallableWithVoidReturn;)V

    .line 84
    :goto_2f
    return-void
.end method
