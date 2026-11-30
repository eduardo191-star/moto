.class public Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;
.super Lcom/motorola/android/enterprise/managers/BaseManager;
.source "ReadyForEnterpriseManager.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "MotoExtEnterpriseManager"


# instance fields
.field private final mApiMinimumVersionMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$54SLadThR8TxR6kNrrnTHGO75MQ(Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;I)Ljava/lang/Boolean;
    .registers 2

    invoke-direct {p0, p1}, Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;->lambda$getRestriction$4(I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$8RE60TYIpw2VX2GSQcnnqi2uYkU(Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;IZ)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;->lambda$setRestriction$3(IZ)V

    return-void
.end method

.method public static synthetic $r8$lambda$PeWePj58FYSmakKMVXHkg1s0YkQ(Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;II)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;->lambda$setRestrictionState$5(II)V

    return-void
.end method

.method public static synthetic $r8$lambda$dlc_a8JMt9OGTKr2EM5_Fdg4AGE(Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;->lambda$setReadyForScreenTimeout$0(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$enLiZdR84e4xTLu70eptmmdwuNI(Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;)Ljava/lang/Boolean;
    .registers 1

    invoke-direct {p0}, Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;->lambda$isReadyForSupported$2()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$qjiqgol-oY7-P59G89p9DEEJzL4(Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;)Ljava/lang/Integer;
    .registers 1

    invoke-direct {p0}, Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;->lambda$getReadyForScreenTimeout$1()Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .line 40
    invoke-direct {p0, p1}, Lcom/motorola/android/enterprise/managers/BaseManager;-><init>(Landroid/content/Context;)V

    .line 43
    new-instance v0, Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager$1;

    invoke-direct {v0, p0}, Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager$1;-><init>(Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;)V

    iput-object v0, p0, Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;->mApiMinimumVersionMap:Ljava/util/Map;

    .line 41
    return-void
.end method

.method private synthetic lambda$getReadyForScreenTimeout$1()Ljava/lang/Integer;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 100
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;->getMotoDevicePolicyManagerService()Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    move-result-object v0

    .line 101
    invoke-interface {v0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getReadyForScreenTimeout()I

    move-result v0

    .line 100
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method private synthetic lambda$getRestriction$4(I)Ljava/lang/Boolean;
    .registers 3
    .param p1, "restriction"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 228
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;->getMotoDevicePolicyManagerService()Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    move-result-object v0

    .line 229
    invoke-interface {v0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getRestriction(I)Z

    move-result v0

    .line 228
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method private synthetic lambda$isReadyForSupported$2()Ljava/lang/Boolean;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 115
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;->getMotoDevicePolicyManagerService()Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    move-result-object v0

    .line 116
    invoke-interface {v0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isReadyForSupported()Z

    move-result v0

    .line 115
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method private synthetic lambda$setReadyForScreenTimeout$0(I)V
    .registers 3
    .param p1, "timeout"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 81
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;->getMotoDevicePolicyManagerService()Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    move-result-object v0

    .line 82
    invoke-interface {v0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setReadyForScreenTimeout(I)V

    .line 81
    return-void
.end method

.method private synthetic lambda$setRestriction$3(IZ)V
    .registers 4
    .param p1, "restriction"    # I
    .param p2, "state"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 172
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;->getMotoDevicePolicyManagerService()Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    move-result-object v0

    .line 173
    invoke-interface {v0, p1, p2}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setRestriction(IZ)V

    .line 172
    return-void
.end method

.method private synthetic lambda$setRestrictionState$5(II)V
    .registers 4
    .param p1, "restriction"    # I
    .param p2, "state"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 263
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;->getMotoDevicePolicyManagerService()Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setRestrictionState(II)V

    return-void
.end method


# virtual methods
.method public getReadyForScreenTimeout()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .line 97
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;->getAuthorizer()Lcom/motorola/android/enterprise/authorizer/Authorizer;

    move-result-object v0

    const-wide/32 v1, 0x18a88

    invoke-virtual {v0, v1, v2}, Lcom/motorola/android/enterprise/authorizer/Authorizer;->checkMinimumVersion(J)V

    .line 99
    new-instance v0, Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager$$ExternalSyntheticLambda1;-><init>(Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;)V

    invoke-static {v0}, Lcom/motorola/android/enterprise/managers/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/android/enterprise/managers/invoker/Callable;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getRestriction(I)Z
    .registers 6
    .param p1, "restriction"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .line 217
    iget-object v0, p0, Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;->mApiMinimumVersionMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    .line 219
    .local v0, "minimumVersion":Ljava/lang/Long;
    if-eqz v0, :cond_29

    .line 220
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;->getAuthorizer()Lcom/motorola/android/enterprise/authorizer/Authorizer;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/motorola/android/enterprise/authorizer/Authorizer;->checkMinimumVersion(J)V

    .line 227
    new-instance v1, Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1}, Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager$$ExternalSyntheticLambda4;-><init>(Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;I)V

    invoke-static {v1}, Lcom/motorola/android/enterprise/managers/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/android/enterprise/managers/invoker/Callable;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    return v1

    .line 222
    :cond_29
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getRestriction: Illegal restriction: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 223
    .local v1, "message":Ljava/lang/String;
    const-string v2, "MotoExtEnterpriseManager"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 224
    new-instance v2, Ljava/security/InvalidParameterException;

    invoke-direct {v2, v1}, Ljava/security/InvalidParameterException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public isReadyForSupported()Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .line 114
    new-instance v0, Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager$$ExternalSyntheticLambda3;-><init>(Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;)V

    invoke-static {v0}, Lcom/motorola/android/enterprise/managers/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/android/enterprise/managers/invoker/Callable;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public setReadyForScreenTimeout(I)V
    .registers 5
    .param p1, "timeout"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .line 78
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;->getAuthorizer()Lcom/motorola/android/enterprise/authorizer/Authorizer;

    move-result-object v0

    const-wide/32 v1, 0x18a88

    invoke-virtual {v0, v1, v2}, Lcom/motorola/android/enterprise/authorizer/Authorizer;->checkMinimumVersion(J)V

    .line 80
    new-instance v0, Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1}, Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager$$ExternalSyntheticLambda2;-><init>(Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;I)V

    invoke-static {v0}, Lcom/motorola/android/enterprise/managers/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/android/enterprise/managers/invoker/CallableWithVoidReturn;)V

    .line 84
    return-void
.end method

.method public setRestriction(IZ)V
    .registers 7
    .param p1, "restriction"    # I
    .param p2, "state"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .line 161
    iget-object v0, p0, Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;->mApiMinimumVersionMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    .line 163
    .local v0, "minimumVersion":Ljava/lang/Long;
    if-eqz v0, :cond_22

    .line 164
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;->getAuthorizer()Lcom/motorola/android/enterprise/authorizer/Authorizer;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/motorola/android/enterprise/authorizer/Authorizer;->checkMinimumVersion(J)V

    .line 171
    new-instance v1, Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2}, Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;IZ)V

    invoke-static {v1}, Lcom/motorola/android/enterprise/managers/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/android/enterprise/managers/invoker/CallableWithVoidReturn;)V

    .line 175
    return-void

    .line 166
    :cond_22
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setRestriction: Illegal restriction: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 167
    .local v1, "message":Ljava/lang/String;
    const-string v2, "MotoExtEnterpriseManager"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    new-instance v2, Ljava/security/InvalidParameterException;

    invoke-direct {v2, v1}, Ljava/security/InvalidParameterException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public setRestrictionState(II)V
    .registers 7
    .param p1, "restriction"    # I
    .param p2, "state"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .line 252
    iget-object v0, p0, Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;->mApiMinimumVersionMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    .line 254
    .local v0, "minimumVersion":Ljava/lang/Long;
    if-eqz v0, :cond_22

    .line 255
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;->getAuthorizer()Lcom/motorola/android/enterprise/authorizer/Authorizer;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/motorola/android/enterprise/authorizer/Authorizer;->checkMinimumVersion(J)V

    .line 262
    new-instance v1, Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1, p2}, Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager$$ExternalSyntheticLambda5;-><init>(Lcom/motorola/android/enterprise/managers/ReadyForEnterpriseManager;II)V

    invoke-static {v1}, Lcom/motorola/android/enterprise/managers/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/android/enterprise/managers/invoker/CallableWithVoidReturn;)V

    .line 265
    return-void

    .line 257
    :cond_22
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setRestrictionState: Illegal restriction: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 258
    .local v1, "message":Ljava/lang/String;
    const-string v2, "MotoExtEnterpriseManager"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 259
    new-instance v2, Ljava/security/InvalidParameterException;

    invoke-direct {v2, v1}, Ljava/security/InvalidParameterException;-><init>(Ljava/lang/String;)V

    throw v2
.end method
