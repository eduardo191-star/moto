.class public abstract Lcom/motorola/server/enterprise/policytemplate/CustomizationBasePolicy;
.super Ljava/lang/Object;
.source "CustomizationBasePolicy.java"

# interfaces
.implements Lcom/motorola/server/enterprise/common/domain/interfaces/Enforceable;


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "CustomizationBasePolicy"


# instance fields
.field private final mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

.field private final mContext:Landroid/content/Context;

.field private final mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V
    .registers 4

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput-object p1, p0, Lcom/motorola/server/enterprise/policytemplate/CustomizationBasePolicy;->mContext:Landroid/content/Context;

    .line 40
    iput-object p2, p0, Lcom/motorola/server/enterprise/policytemplate/CustomizationBasePolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    .line 41
    iput-object p3, p0, Lcom/motorola/server/enterprise/policytemplate/CustomizationBasePolicy;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    return-void
.end method

.method private checkEnterpriseAdapterApp(Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;)V
    .registers 2

    .line 58
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p1

    .line 59
    iget-object p0, p0, Lcom/motorola/server/enterprise/policytemplate/CustomizationBasePolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkEnterpriseAdapterApp(I)V

    return-void
.end method


# virtual methods
.method public abstract getConfigFromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;
.end method

.method public getLogger()Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;
    .registers 1

    .line 67
    iget-object p0, p0, Lcom/motorola/server/enterprise/policytemplate/CustomizationBasePolicy;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    return-object p0
.end method

.method protected abstract invokeApis(Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;)V
.end method

.method public set(Landroid/os/Bundle;)V
    .registers 3

    .line 47
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/policytemplate/CustomizationBasePolicy;->getConfigFromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;

    move-result-object p1

    .line 48
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/policytemplate/CustomizationBasePolicy;->checkEnterpriseAdapterApp(Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;)V

    .line 49
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/policytemplate/CustomizationBasePolicy;->validatePolicyConfig(Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;)Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 50
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/policytemplate/CustomizationBasePolicy;->invokeApis(Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;)V
    :try_end_10
    .catch Ljava/security/InvalidParameterException; {:try_start_0 .. :try_end_10} :catch_11

    goto :goto_1b

    :catch_11
    move-exception p0

    .line 53
    sget-object p1, Lcom/motorola/server/enterprise/policytemplate/CustomizationBasePolicy;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/security/InvalidParameterException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1b
    :goto_1b
    return-void
.end method

.method protected abstract validatePolicyConfig(Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;)Z
.end method
