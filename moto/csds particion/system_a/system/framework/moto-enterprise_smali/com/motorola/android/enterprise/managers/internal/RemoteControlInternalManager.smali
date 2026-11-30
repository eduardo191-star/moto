.class public Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager;
.super Lcom/motorola/android/enterprise/managers/BaseManager;
.source "RemoteControlInternalManager.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation


# direct methods
.method public static synthetic $r8$lambda$FBicdlBDMRjm4Ff03ULIOEdRfw8(Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager;Landroid/view/MotionEvent;)Ljava/lang/Boolean;
    .registers 2

    invoke-direct {p0, p1}, Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager;->lambda$injectKeyMotion$2(Landroid/view/MotionEvent;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$HRgmmpIjXA5jYJCQnGlBLggckbo(Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager;Landroid/view/KeyEvent;)Ljava/lang/Boolean;
    .registers 2

    invoke-direct {p0, p1}, Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager;->lambda$injectKeyInput$1(Landroid/view/KeyEvent;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$RzYBL69_0Pji638FYzY5V1-X1qk(Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager;II)Ljava/lang/Boolean;
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager;->lambda$injectKeyEvent$0(II)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$TZ5I1F1_FmaFlxQUMA_-kF0SLCY(Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager;Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 2

    invoke-direct {p0, p1}, Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager;->lambda$remoteControlServiceBindCheck$3(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    .param p1, "context"    # Landroid/content/Context;

    .line 29
    invoke-direct {p0, p1}, Lcom/motorola/android/enterprise/managers/BaseManager;-><init>(Landroid/content/Context;)V

    .line 30
    return-void
.end method

.method private synthetic lambda$injectKeyEvent$0(II)Ljava/lang/Boolean;
    .registers 4
    .param p1, "action"    # I
    .param p2, "code"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 50
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager;->getMotoDevicePolicyManagerService()Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->injectKeyEvent(II)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method private synthetic lambda$injectKeyInput$1(Landroid/view/KeyEvent;)Ljava/lang/Boolean;
    .registers 3
    .param p1, "keyEvent"    # Landroid/view/KeyEvent;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 69
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager;->getMotoDevicePolicyManagerService()Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->injectKeyInput(Landroid/view/KeyEvent;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method private synthetic lambda$injectKeyMotion$2(Landroid/view/MotionEvent;)Ljava/lang/Boolean;
    .registers 3
    .param p1, "event"    # Landroid/view/MotionEvent;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 90
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager;->getMotoDevicePolicyManagerService()Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->injectKeyMotion(Landroid/view/MotionEvent;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method private synthetic lambda$remoteControlServiceBindCheck$3(Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 3
    .param p1, "bindingAppPackageName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 108
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager;->getMotoDevicePolicyManagerService()Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    move-result-object v0

    .line 109
    invoke-interface {v0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->remoteControlServiceBindCheck(Ljava/lang/String;)Z

    move-result v0

    .line 108
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public injectKeyEvent(II)Z
    .registers 6
    .param p1, "action"    # I
    .param p2, "code"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .line 47
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager;->getAuthorizer()Lcom/motorola/android/enterprise/authorizer/Authorizer;

    move-result-object v0

    const-wide/32 v1, 0x13e1d8

    invoke-virtual {v0, v1, v2}, Lcom/motorola/android/enterprise/authorizer/Authorizer;->checkMinimumVersion(J)V

    .line 49
    new-instance v0, Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1, p2}, Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager$$ExternalSyntheticLambda2;-><init>(Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager;II)V

    invoke-static {v0}, Lcom/motorola/android/enterprise/managers/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/android/enterprise/managers/invoker/Callable;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public injectKeyInput(Landroid/view/KeyEvent;)Z
    .registers 5
    .param p1, "keyEvent"    # Landroid/view/KeyEvent;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .line 66
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager;->getAuthorizer()Lcom/motorola/android/enterprise/authorizer/Authorizer;

    move-result-object v0

    const-wide/32 v1, 0x13e1d9

    invoke-virtual {v0, v1, v2}, Lcom/motorola/android/enterprise/authorizer/Authorizer;->checkMinimumVersion(J)V

    .line 68
    new-instance v0, Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1}, Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager$$ExternalSyntheticLambda3;-><init>(Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager;Landroid/view/KeyEvent;)V

    invoke-static {v0}, Lcom/motorola/android/enterprise/managers/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/android/enterprise/managers/invoker/Callable;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public injectKeyMotion(Landroid/view/MotionEvent;)Z
    .registers 5
    .param p1, "event"    # Landroid/view/MotionEvent;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .line 87
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager;->getAuthorizer()Lcom/motorola/android/enterprise/authorizer/Authorizer;

    move-result-object v0

    const-wide/32 v1, 0x13e1d8

    invoke-virtual {v0, v1, v2}, Lcom/motorola/android/enterprise/authorizer/Authorizer;->checkMinimumVersion(J)V

    .line 89
    new-instance v0, Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager;Landroid/view/MotionEvent;)V

    invoke-static {v0}, Lcom/motorola/android/enterprise/managers/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/android/enterprise/managers/invoker/Callable;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public remoteControlServiceBindCheck(Ljava/lang/String;)Z
    .registers 5
    .param p1, "bindingAppPackageName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .line 105
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager;->getAuthorizer()Lcom/motorola/android/enterprise/authorizer/Authorizer;

    move-result-object v0

    const-wide/32 v1, 0x13e1d8

    invoke-virtual {v0, v1, v2}, Lcom/motorola/android/enterprise/authorizer/Authorizer;->checkMinimumVersion(J)V

    .line 107
    new-instance v0, Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager$$ExternalSyntheticLambda1;-><init>(Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/motorola/android/enterprise/managers/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/android/enterprise/managers/invoker/Callable;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method
