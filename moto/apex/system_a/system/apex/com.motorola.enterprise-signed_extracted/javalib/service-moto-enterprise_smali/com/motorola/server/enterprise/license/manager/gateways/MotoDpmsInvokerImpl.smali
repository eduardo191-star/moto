.class public Lcom/motorola/server/enterprise/license/manager/gateways/MotoDpmsInvokerImpl;
.super Ljava/lang/Object;
.source "MotoDpmsInvokerImpl.java"

# interfaces
.implements Lcom/motorola/server/enterprise/license/manager/domain/interfaces/MotoDpmsInvoker;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private getMotoDpmService()Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;
    .registers 1

    .line 56
    const-string p0, "mot_device_policy"

    .line 58
    invoke-static {p0}, Landroid/os/ServiceManager;->getServiceOrThrow(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object p0

    .line 57
    invoke-static {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public enforceLicense(Ljava/util/List;)V
    .registers 3

    if-eqz p1, :cond_10

    .line 22
    const-string v0, "*"

    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 23
    const-string p0, "All features licensed. No revocation to perform."

    invoke-static {p0}, Lcom/motorola/server/enterprise/license/manager/gateways/util/LicenseLogger;->i(Ljava/lang/String;)V

    return-void

    .line 28
    :cond_10
    :try_start_10
    invoke-direct {p0}, Lcom/motorola/server/enterprise/license/manager/gateways/MotoDpmsInvokerImpl;->getMotoDpmService()Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->enforceLicense(Ljava/util/List;)V
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_17} :catch_18

    return-void

    :catch_18
    move-exception p0

    .line 30
    const-string p1, "Failed to enforce license in motoDPMS"

    invoke-static {p1}, Lcom/motorola/server/enterprise/license/manager/gateways/util/LicenseLogger;->e(Ljava/lang/String;)V

    .line 31
    new-instance p1, Lcom/motorola/server/enterprise/license/manager/exceptions/FailedLicenseEnforcementException;

    invoke-direct {p1, p0}, Lcom/motorola/server/enterprise/license/manager/exceptions/FailedLicenseEnforcementException;-><init>(Ljava/lang/Exception;)V

    throw p1
.end method

.method public storeLicensedPackageName(Ljava/lang/String;)V
    .registers 2

    .line 38
    :try_start_0
    invoke-direct {p0}, Lcom/motorola/server/enterprise/license/manager/gateways/MotoDpmsInvokerImpl;->getMotoDpmService()Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->storeLicensedPackageName(Ljava/lang/String;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_7} :catch_8

    goto :goto_d

    .line 40
    :catch_8
    const-string p0, "Failed to store Licensed Package Name in motoDPMS"

    invoke-static {p0}, Lcom/motorola/server/enterprise/license/manager/gateways/util/LicenseLogger;->e(Ljava/lang/String;)V

    :goto_d
    return-void
.end method
