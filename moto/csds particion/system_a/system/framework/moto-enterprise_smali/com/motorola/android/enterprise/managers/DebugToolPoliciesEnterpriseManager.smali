.class public Lcom/motorola/android/enterprise/managers/DebugToolPoliciesEnterpriseManager;
.super Lcom/motorola/android/enterprise/managers/BaseManager;
.source "DebugToolPoliciesEnterpriseManager.java"


# direct methods
.method public static synthetic $r8$lambda$dt9GYFLw0u0tYy7vkzdRRYzy2JM(Lcom/motorola/android/enterprise/managers/DebugToolPoliciesEnterpriseManager;Z)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/motorola/android/enterprise/managers/DebugToolPoliciesEnterpriseManager;->lambda$setDumpsysState$0(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$iX24DP4OxZTE2VznvklR3dRk4UY(Lcom/motorola/android/enterprise/managers/DebugToolPoliciesEnterpriseManager;Z)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/motorola/android/enterprise/managers/DebugToolPoliciesEnterpriseManager;->lambda$setDebugFirewallByUrl$1(Z)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    .param p1, "context"    # Landroid/content/Context;

    .line 26
    invoke-direct {p0, p1}, Lcom/motorola/android/enterprise/managers/BaseManager;-><init>(Landroid/content/Context;)V

    .line 27
    return-void
.end method

.method private synthetic lambda$setDebugFirewallByUrl$1(Z)V
    .registers 5
    .param p1, "state"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 58
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/DebugToolPoliciesEnterpriseManager;->getApplier()Lcom/motorola/android/enterprise/managers/appliers/PolicyApplier;

    move-result-object v0

    .line 59
    const-string v1, "POLICY_DEBUG_FIREWALL_BY_URL"

    invoke-static {v1}, Lcom/motorola/android/enterprise/PolicyKeysReflection;->getPolicyKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 60
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 58
    invoke-virtual {v0, v1, v2}, Lcom/motorola/android/enterprise/managers/appliers/PolicyApplier;->applyPolicy(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private synthetic lambda$setDumpsysState$0(Z)V
    .registers 3
    .param p1, "state"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 42
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/DebugToolPoliciesEnterpriseManager;->getMotoDevicePolicyManagerService()Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setDumpsysState(Z)V

    return-void
.end method


# virtual methods
.method public setDebugFirewallByUrl(Z)V
    .registers 5
    .param p1, "state"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .line 56
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/DebugToolPoliciesEnterpriseManager;->getAuthorizer()Lcom/motorola/android/enterprise/authorizer/Authorizer;

    move-result-object v0

    const-wide/32 v1, 0x16eb30

    invoke-virtual {v0, v1, v2}, Lcom/motorola/android/enterprise/authorizer/Authorizer;->checkMinimumVersion(J)V

    .line 57
    new-instance v0, Lcom/motorola/android/enterprise/managers/DebugToolPoliciesEnterpriseManager$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/motorola/android/enterprise/managers/DebugToolPoliciesEnterpriseManager$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/android/enterprise/managers/DebugToolPoliciesEnterpriseManager;Z)V

    invoke-static {v0}, Lcom/motorola/android/enterprise/managers/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/android/enterprise/managers/invoker/CallableWithVoidReturn;)V

    .line 63
    return-void
.end method

.method public setDumpsysState(Z)V
    .registers 5
    .param p1, "state"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .line 39
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/DebugToolPoliciesEnterpriseManager;->getAuthorizer()Lcom/motorola/android/enterprise/authorizer/Authorizer;

    move-result-object v0

    const-wide/32 v1, 0x16e749

    invoke-virtual {v0, v1, v2}, Lcom/motorola/android/enterprise/authorizer/Authorizer;->checkMinimumVersion(J)V

    .line 41
    new-instance v0, Lcom/motorola/android/enterprise/managers/DebugToolPoliciesEnterpriseManager$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Lcom/motorola/android/enterprise/managers/DebugToolPoliciesEnterpriseManager$$ExternalSyntheticLambda1;-><init>(Lcom/motorola/android/enterprise/managers/DebugToolPoliciesEnterpriseManager;Z)V

    invoke-static {v0}, Lcom/motorola/android/enterprise/managers/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/android/enterprise/managers/invoker/CallableWithVoidReturn;)V

    .line 44
    return-void
.end method
