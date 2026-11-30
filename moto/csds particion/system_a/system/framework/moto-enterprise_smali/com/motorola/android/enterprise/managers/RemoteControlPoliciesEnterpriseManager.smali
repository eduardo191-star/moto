.class public Lcom/motorola/android/enterprise/managers/RemoteControlPoliciesEnterpriseManager;
.super Lcom/motorola/android/enterprise/managers/BaseManager;
.source "RemoteControlPoliciesEnterpriseManager.java"


# direct methods
.method public static synthetic $r8$lambda$RAXfeWrQTv1kL20hYb3PC3PZUPA(Lcom/motorola/android/enterprise/managers/RemoteControlPoliciesEnterpriseManager;ZLjava/lang/String;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/motorola/android/enterprise/managers/RemoteControlPoliciesEnterpriseManager;->lambda$setRemoteControl$0(ZLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    .param p1, "context"    # Landroid/content/Context;

    .line 29
    invoke-direct {p0, p1}, Lcom/motorola/android/enterprise/managers/BaseManager;-><init>(Landroid/content/Context;)V

    .line 30
    return-void
.end method

.method private synthetic lambda$setRemoteControl$0(ZLjava/lang/String;Ljava/lang/String;)V
    .registers 5
    .param p1, "allowRemoteControl"    # Z
    .param p2, "packageName"    # Ljava/lang/String;
    .param p3, "certificate"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 57
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/RemoteControlPoliciesEnterpriseManager;->getMotoDevicePolicyManagerService()Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    move-result-object v0

    .line 58
    invoke-interface {v0, p1, p2, p3}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setRemoteControl(ZLjava/lang/String;Ljava/lang/String;)V

    .line 57
    return-void
.end method


# virtual methods
.method public setRemoteControl(ZLjava/lang/String;Ljava/lang/String;)V
    .registers 7
    .param p1, "allowRemoteControl"    # Z
    .param p2, "packageName"    # Ljava/lang/String;
    .param p3, "certificate"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .line 54
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/RemoteControlPoliciesEnterpriseManager;->getAuthorizer()Lcom/motorola/android/enterprise/authorizer/Authorizer;

    move-result-object v0

    const-wide/32 v1, 0x125368

    invoke-virtual {v0, v1, v2}, Lcom/motorola/android/enterprise/authorizer/Authorizer;->checkMinimumVersion(J)V

    .line 56
    new-instance v0, Lcom/motorola/android/enterprise/managers/RemoteControlPoliciesEnterpriseManager$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/motorola/android/enterprise/managers/RemoteControlPoliciesEnterpriseManager$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/android/enterprise/managers/RemoteControlPoliciesEnterpriseManager;ZLjava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/motorola/android/enterprise/managers/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/android/enterprise/managers/invoker/CallableWithVoidReturn;)V

    .line 60
    return-void
.end method
