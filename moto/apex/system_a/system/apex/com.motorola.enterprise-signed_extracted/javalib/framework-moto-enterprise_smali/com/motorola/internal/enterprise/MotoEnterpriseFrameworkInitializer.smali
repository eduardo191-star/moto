.class public Lcom/motorola/internal/enterprise/MotoEnterpriseFrameworkInitializer;
.super Ljava/lang/Object;
.source "MotoEnterpriseFrameworkInitializer.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
    client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
.end annotation


# direct methods
.method public static synthetic blacklist $r8$lambda$5d3s7dlpJY953vUeatfZpQovuGI(Landroid/content/Context;Landroid/os/IBinder;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/motorola/internal/enterprise/MotoEnterpriseFrameworkInitializer;->lambda$registerServiceWrappers$1(Landroid/content/Context;Landroid/os/IBinder;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$AxhP09zYEMwbzvdhNs2MO95IMCs(Landroid/content/Context;Landroid/os/IBinder;)Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/motorola/internal/enterprise/MotoEnterpriseFrameworkInitializer;->lambda$registerServiceWrappers$0(Landroid/content/Context;Landroid/os/IBinder;)Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

    move-result-object p0

    return-object p0
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static synthetic blacklist lambda$registerServiceWrappers$0(Landroid/content/Context;Landroid/os/IBinder;)Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;
    .registers 3

    .line 27
    new-instance v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

    .line 28
    invoke-static {p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;-><init>(Landroid/content/Context;Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;)V

    return-object v0
.end method

.method private static synthetic blacklist lambda$registerServiceWrappers$1(Landroid/content/Context;Landroid/os/IBinder;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;
    .registers 3

    .line 35
    new-instance v0, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    .line 36
    invoke-static {p1}, Lcom/motorola/internal/enterprise/license/IMotoEnterpriseLicenseService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/motorola/internal/enterprise/license/IMotoEnterpriseLicenseService;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;-><init>(Landroid/content/Context;Lcom/motorola/internal/enterprise/license/IMotoEnterpriseLicenseService;)V

    return-object v0
.end method

.method public static blacklist registerServiceWrappers()V
    .registers 3

    .line 24
    invoke-static {}, Lcom/motorola/internal/enterprise/reflection/ContextReflector;->getMotoDevicePolicyManagerServiceName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/motorola/internal/enterprise/MotoEnterpriseFrameworkInitializer$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/motorola/internal/enterprise/MotoEnterpriseFrameworkInitializer$$ExternalSyntheticLambda0;-><init>()V

    .line 23
    const-class v2, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

    invoke-static {v0, v2, v1}, Landroid/app/SystemServiceRegistry;->registerContextAwareService(Ljava/lang/String;Ljava/lang/Class;Landroid/app/SystemServiceRegistry$ContextAwareServiceProducerWithBinder;)V

    .line 32
    invoke-static {}, Lcom/motorola/internal/enterprise/reflection/ContextReflector;->getMotoEnterpriseLicenseServiceName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/motorola/internal/enterprise/MotoEnterpriseFrameworkInitializer$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lcom/motorola/internal/enterprise/MotoEnterpriseFrameworkInitializer$$ExternalSyntheticLambda1;-><init>()V

    .line 31
    const-class v2, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    invoke-static {v0, v2, v1}, Landroid/app/SystemServiceRegistry;->registerContextAwareService(Ljava/lang/String;Ljava/lang/Class;Landroid/app/SystemServiceRegistry$ContextAwareServiceProducerWithBinder;)V

    return-void
.end method
