.class public Lcom/motorola/internal/enterprise/policyparam/policyhandle/PolicyParamHandle;
.super Ljava/lang/Object;
.source "PolicyParamHandle.java"


# static fields
.field private static final blacklist POLICY_ARGS:Ljava/lang/String; = "policyArgs"

.field private static final blacklist POLICY_KEY:Ljava/lang/String; = "policyKey"


# instance fields
.field private final blacklist mPolicyParam:Landroid/os/Bundle;


# direct methods
.method private constructor blacklist <init>(Landroid/os/Bundle;)V
    .registers 2

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-object p1, p0, Lcom/motorola/internal/enterprise/policyparam/policyhandle/PolicyParamHandle;->mPolicyParam:Landroid/os/Bundle;

    return-void
.end method

.method private constructor blacklist <init>(Ljava/lang/String;)V
    .registers 3

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    iput-object v0, p0, Lcom/motorola/internal/enterprise/policyparam/policyhandle/PolicyParamHandle;->mPolicyParam:Landroid/os/Bundle;

    .line 21
    const-string p0, "policyKey"

    invoke-virtual {v0, p0, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static whitelist createPolicyParam(Ljava/lang/String;)Lcom/motorola/internal/enterprise/policyparam/policyhandle/PolicyParamHandle;
    .registers 2

    .line 34
    new-instance v0, Lcom/motorola/internal/enterprise/policyparam/policyhandle/PolicyParamHandle;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/policyparam/policyhandle/PolicyParamHandle;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public static whitelist fromBundle(Landroid/os/Bundle;)Lcom/motorola/internal/enterprise/policyparam/policyhandle/PolicyParamHandle;
    .registers 2

    .line 43
    new-instance v0, Lcom/motorola/internal/enterprise/policyparam/policyhandle/PolicyParamHandle;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/policyparam/policyhandle/PolicyParamHandle;-><init>(Landroid/os/Bundle;)V

    return-object v0
.end method


# virtual methods
.method public whitelist exportPolicyParam()Landroid/os/Bundle;
    .registers 1

    .line 75
    iget-object p0, p0, Lcom/motorola/internal/enterprise/policyparam/policyhandle/PolicyParamHandle;->mPolicyParam:Landroid/os/Bundle;

    invoke-virtual {p0}, Landroid/os/Bundle;->deepCopy()Landroid/os/Bundle;

    move-result-object p0

    return-object p0
.end method

.method public whitelist getPolicyArgs()Landroid/os/Bundle;
    .registers 2

    .line 67
    iget-object p0, p0, Lcom/motorola/internal/enterprise/policyparam/policyhandle/PolicyParamHandle;->mPolicyParam:Landroid/os/Bundle;

    const-string v0, "policyArgs"

    invoke-virtual {p0, v0}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p0

    return-object p0
.end method

.method public whitelist getPolicyKey()Ljava/lang/String;
    .registers 2

    .line 59
    iget-object p0, p0, Lcom/motorola/internal/enterprise/policyparam/policyhandle/PolicyParamHandle;->mPolicyParam:Landroid/os/Bundle;

    const-string v0, "policyKey"

    invoke-virtual {p0, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public whitelist putPolicyArgs(Landroid/os/Bundle;)V
    .registers 3

    .line 51
    iget-object p0, p0, Lcom/motorola/internal/enterprise/policyparam/policyhandle/PolicyParamHandle;->mPolicyParam:Landroid/os/Bundle;

    const-string v0, "policyArgs"

    invoke-virtual {p0, v0, p1}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    return-void
.end method
