.class public Lcom/motorola/server/enterprise/motocustomization/domain/SetGridLayoutPolicy;
.super Lcom/motorola/server/enterprise/policytemplate/CustomizationBasePolicy;
.source "SetGridLayoutPolicy.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "SetGridLayoutPolicy"


# instance fields
.field private final mSetGridLayout:Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetGridLayout;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V
    .registers 4

    .line 28
    invoke-direct {p0, p1, p2, p3}, Lcom/motorola/server/enterprise/policytemplate/CustomizationBasePolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V

    .line 30
    new-instance p1, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetGridLayoutImpl;

    invoke-direct {p1}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetGridLayoutImpl;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/enterprise/motocustomization/domain/SetGridLayoutPolicy;->mSetGridLayout:Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetGridLayout;

    return-void
.end method

.method private isValidGridLayout(Ljava/lang/String;)Z
    .registers 5

    .line 56
    const-string v0, "([2-7])_by_([2-6])"

    .line 57
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 58
    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 59
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-nez v0, :cond_2c

    .line 60
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/CustomizationBasePolicy;->getLogger()Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    move-result-object p0

    sget-object v0, Lcom/motorola/server/enterprise/motocustomization/domain/SetGridLayoutPolicy;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid grid name: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, v0, p1}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    :cond_2c
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public getConfigFromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/motocustomization/domain/SetGridLayoutPolicyConfig;
    .registers 2

    .line 52
    invoke-static {p1}, Lcom/motorola/server/enterprise/motocustomization/domain/SetGridLayoutPolicyConfig;->fromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/motocustomization/domain/SetGridLayoutPolicyConfig;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getConfigFromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;
    .registers 2

    .line 23
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/motocustomization/domain/SetGridLayoutPolicy;->getConfigFromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/motocustomization/domain/SetGridLayoutPolicyConfig;

    move-result-object p0

    return-object p0
.end method

.method protected invokeApis(Lcom/motorola/server/enterprise/motocustomization/domain/SetGridLayoutPolicyConfig;)V
    .registers 6

    .line 43
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/CustomizationBasePolicy;->getLogger()Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    move-result-object v0

    sget-object v1, Lcom/motorola/server/enterprise/motocustomization/domain/SetGridLayoutPolicy;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SetGridLayoutPolicy.invokeApis: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 44
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/motocustomization/domain/SetGridLayoutPolicyConfig;->getGridName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 43
    invoke-interface {v0, v1, v2}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 46
    new-instance v0, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/SetGridLayoutUseCase;

    iget-object p0, p0, Lcom/motorola/server/enterprise/motocustomization/domain/SetGridLayoutPolicy;->mSetGridLayout:Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetGridLayout;

    invoke-direct {v0, p0}, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/SetGridLayoutUseCase;-><init>(Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetGridLayout;)V

    .line 47
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/motocustomization/domain/SetGridLayoutPolicyConfig;->getGridName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/SetGridLayoutUseCase;->setGridLayout(Ljava/lang/String;)V

    return-void
.end method

.method protected bridge synthetic invokeApis(Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;)V
    .registers 2

    .line 23
    check-cast p1, Lcom/motorola/server/enterprise/motocustomization/domain/SetGridLayoutPolicyConfig;

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/motocustomization/domain/SetGridLayoutPolicy;->invokeApis(Lcom/motorola/server/enterprise/motocustomization/domain/SetGridLayoutPolicyConfig;)V

    return-void
.end method

.method protected validatePolicyConfig(Lcom/motorola/server/enterprise/motocustomization/domain/SetGridLayoutPolicyConfig;)Z
    .registers 2

    if-eqz p1, :cond_e

    .line 35
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/motocustomization/domain/SetGridLayoutPolicyConfig;->getGridName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/motocustomization/domain/SetGridLayoutPolicy;->isValidGridLayout(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_e

    const/4 p0, 0x1

    return p0

    .line 36
    :cond_e
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid Grid Layout Name"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method protected bridge synthetic validatePolicyConfig(Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;)Z
    .registers 2

    .line 23
    check-cast p1, Lcom/motorola/server/enterprise/motocustomization/domain/SetGridLayoutPolicyConfig;

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/motocustomization/domain/SetGridLayoutPolicy;->validatePolicyConfig(Lcom/motorola/server/enterprise/motocustomization/domain/SetGridLayoutPolicyConfig;)Z

    move-result p0

    return p0
.end method
