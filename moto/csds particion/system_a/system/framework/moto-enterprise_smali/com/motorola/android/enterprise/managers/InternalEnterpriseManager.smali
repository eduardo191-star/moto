.class public Lcom/motorola/android/enterprise/managers/InternalEnterpriseManager;
.super Lcom/motorola/android/enterprise/managers/BaseManager;
.source "InternalEnterpriseManager.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation


# static fields
.field private static final DBG:Z

.field private static final TAG:Ljava/lang/String; = "InternalEnterpriseManager"


# direct methods
.method public static synthetic $r8$lambda$2vtc3DBfOfk__9w_HxgIt5NLn1c(Lcom/motorola/android/enterprise/managers/InternalEnterpriseManager;)Ljava/lang/String;
    .registers 1

    invoke-direct {p0}, Lcom/motorola/android/enterprise/managers/InternalEnterpriseManager;->lambda$getSerialNumber$2()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Ba30NStOwxDCKb2QrZKhXnqaWtA(Lcom/motorola/android/enterprise/managers/InternalEnterpriseManager;Z)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/motorola/android/enterprise/managers/InternalEnterpriseManager;->lambda$setSoftwareUpdatePreventionForAsc$0(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$S0MhFgItKpG5HnXo8J6xRxtg3LM(Lcom/motorola/android/enterprise/managers/InternalEnterpriseManager;)Ljava/lang/Boolean;
    .registers 1

    invoke-direct {p0}, Lcom/motorola/android/enterprise/managers/InternalEnterpriseManager;->lambda$isSecureHardware$1()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 29
    sget-boolean v0, Landroid/os/Build;->IS_DEBUGGABLE:Z

    sput-boolean v0, Lcom/motorola/android/enterprise/managers/InternalEnterpriseManager;->DBG:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    .param p1, "context"    # Landroid/content/Context;

    .line 32
    invoke-direct {p0, p1}, Lcom/motorola/android/enterprise/managers/BaseManager;-><init>(Landroid/content/Context;)V

    .line 33
    return-void
.end method

.method private synthetic lambda$getSerialNumber$2()Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 80
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/InternalEnterpriseManager;->getMotoDevicePolicyManagerService()Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    move-result-object v0

    invoke-interface {v0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getSerialNumber()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private synthetic lambda$isSecureHardware$1()Ljava/lang/Boolean;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 64
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/InternalEnterpriseManager;->getMotoDevicePolicyManagerService()Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    move-result-object v0

    invoke-interface {v0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isSecureHardware()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method private synthetic lambda$setSoftwareUpdatePreventionForAsc$0(Z)V
    .registers 3
    .param p1, "state"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 47
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/InternalEnterpriseManager;->getMotoDevicePolicyManagerService()Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    move-result-object v0

    .line 48
    invoke-interface {v0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setSoftwareUpdatePreventionForAsc(Z)V

    .line 47
    return-void
.end method


# virtual methods
.method public getSerialNumber()Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .line 77
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/InternalEnterpriseManager;->getAuthorizer()Lcom/motorola/android/enterprise/authorizer/Authorizer;

    move-result-object v0

    const-wide/32 v1, 0x13e1d8

    invoke-virtual {v0, v1, v2}, Lcom/motorola/android/enterprise/authorizer/Authorizer;->checkMinimumVersion(J)V

    .line 79
    new-instance v0, Lcom/motorola/android/enterprise/managers/InternalEnterpriseManager$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/motorola/android/enterprise/managers/InternalEnterpriseManager$$ExternalSyntheticLambda1;-><init>(Lcom/motorola/android/enterprise/managers/InternalEnterpriseManager;)V

    invoke-static {v0}, Lcom/motorola/android/enterprise/managers/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/android/enterprise/managers/invoker/Callable;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getThinkshieldMobileVersion()Ljava/lang/String;
    .registers 4

    .line 91
    :try_start_0
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/InternalEnterpriseManager;->getMotoDevicePolicyManagerService()Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    move-result-object v0

    invoke-interface {v0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getThinkshieldMobileVersion()Ljava/lang/String;

    move-result-object v0
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_8} :catch_9

    return-object v0

    .line 92
    :catch_9
    move-exception v0

    .line 93
    .local v0, "e":Landroid/os/RemoteException;
    sget-boolean v1, Lcom/motorola/android/enterprise/managers/InternalEnterpriseManager;->DBG:Z

    if-eqz v1, :cond_17

    .line 94
    const-string v1, "InternalEnterpriseManager"

    invoke-virtual {v0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 97
    :cond_17
    const-string v1, "00.00.000"

    return-object v1
.end method

.method public isSecureHardware()Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .line 61
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/InternalEnterpriseManager;->getAuthorizer()Lcom/motorola/android/enterprise/authorizer/Authorizer;

    move-result-object v0

    const-wide/32 v1, 0x13e1d8

    invoke-virtual {v0, v1, v2}, Lcom/motorola/android/enterprise/authorizer/Authorizer;->checkMinimumVersion(J)V

    .line 63
    new-instance v0, Lcom/motorola/android/enterprise/managers/InternalEnterpriseManager$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/motorola/android/enterprise/managers/InternalEnterpriseManager$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/android/enterprise/managers/InternalEnterpriseManager;)V

    invoke-static {v0}, Lcom/motorola/android/enterprise/managers/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/android/enterprise/managers/invoker/Callable;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public setSoftwareUpdatePreventionForAsc(Z)V
    .registers 5
    .param p1, "state"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .line 44
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/InternalEnterpriseManager;->getAuthorizer()Lcom/motorola/android/enterprise/authorizer/Authorizer;

    move-result-object v0

    const-wide/32 v1, 0x13e1d8

    invoke-virtual {v0, v1, v2}, Lcom/motorola/android/enterprise/authorizer/Authorizer;->checkMinimumVersion(J)V

    .line 46
    new-instance v0, Lcom/motorola/android/enterprise/managers/InternalEnterpriseManager$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1}, Lcom/motorola/android/enterprise/managers/InternalEnterpriseManager$$ExternalSyntheticLambda2;-><init>(Lcom/motorola/android/enterprise/managers/InternalEnterpriseManager;Z)V

    invoke-static {v0}, Lcom/motorola/android/enterprise/managers/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/android/enterprise/managers/invoker/CallableWithVoidReturn;)V

    .line 50
    return-void
.end method
