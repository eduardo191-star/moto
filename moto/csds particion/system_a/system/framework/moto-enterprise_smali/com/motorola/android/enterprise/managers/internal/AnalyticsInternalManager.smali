.class public Lcom/motorola/android/enterprise/managers/internal/AnalyticsInternalManager;
.super Lcom/motorola/android/enterprise/managers/BaseManager;
.source "AnalyticsInternalManager.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation


# direct methods
.method public static synthetic $r8$lambda$N5b9BbuYzL4huRPspy5LqTu5TDI(Lcom/motorola/android/enterprise/managers/internal/AnalyticsInternalManager;)Landroid/os/Bundle;
    .registers 1

    invoke-direct {p0}, Lcom/motorola/android/enterprise/managers/internal/AnalyticsInternalManager;->lambda$getPoliciesAnalyticsValue$0()Landroid/os/Bundle;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    .param p1, "context"    # Landroid/content/Context;

    .line 28
    invoke-direct {p0, p1}, Lcom/motorola/android/enterprise/managers/BaseManager;-><init>(Landroid/content/Context;)V

    .line 29
    return-void
.end method

.method private synthetic lambda$getPoliciesAnalyticsValue$0()Landroid/os/Bundle;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 44
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/internal/AnalyticsInternalManager;->getMotoDevicePolicyManagerService()Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    move-result-object v0

    invoke-interface {v0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getPoliciesAnalyticsValue()Landroid/os/Bundle;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public getPoliciesAnalyticsValue()Landroid/os/Bundle;
    .registers 4
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .line 41
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/internal/AnalyticsInternalManager;->getAuthorizer()Lcom/motorola/android/enterprise/authorizer/Authorizer;

    move-result-object v0

    const-wide/32 v1, 0x16eb30

    invoke-virtual {v0, v1, v2}, Lcom/motorola/android/enterprise/authorizer/Authorizer;->checkMinimumVersion(J)V

    .line 43
    new-instance v0, Lcom/motorola/android/enterprise/managers/internal/AnalyticsInternalManager$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/motorola/android/enterprise/managers/internal/AnalyticsInternalManager$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/android/enterprise/managers/internal/AnalyticsInternalManager;)V

    invoke-static {v0}, Lcom/motorola/android/enterprise/managers/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/android/enterprise/managers/invoker/Callable;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Bundle;

    return-object v0
.end method
