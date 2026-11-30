.class Lcom/motorola/server/enterprise/debugtools/PolicyStatusConfig;
.super Ljava/lang/Object;
.source "PolicyStatusConfig.java"

# interfaces
.implements Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;


# instance fields
.field private final mIsFeatureEnabled:Z


# direct methods
.method private constructor <init>(Z)V
    .registers 2

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-boolean p1, p0, Lcom/motorola/server/enterprise/debugtools/PolicyStatusConfig;->mIsFeatureEnabled:Z

    return-void
.end method

.method static fromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/debugtools/PolicyStatusConfig;
    .registers 2

    .line 26
    invoke-static {p0}, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Extractor;->fromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Extractor;

    move-result-object p0

    .line 27
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Extractor;->dequeue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    .line 29
    new-instance v0, Lcom/motorola/server/enterprise/debugtools/PolicyStatusConfig;

    invoke-direct {v0, p0}, Lcom/motorola/server/enterprise/debugtools/PolicyStatusConfig;-><init>(Z)V

    return-object v0
.end method

.method static fromSerializedConfig(Ljava/lang/String;)Lcom/motorola/server/enterprise/debugtools/PolicyStatusConfig;
    .registers 2

    .line 33
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    .line 34
    new-instance v0, Lcom/motorola/server/enterprise/debugtools/PolicyStatusConfig;

    invoke-direct {v0, p0}, Lcom/motorola/server/enterprise/debugtools/PolicyStatusConfig;-><init>(Z)V

    return-object v0
.end method


# virtual methods
.method getIsFeatureEnabled()Z
    .registers 1

    .line 38
    iget-boolean p0, p0, Lcom/motorola/server/enterprise/debugtools/PolicyStatusConfig;->mIsFeatureEnabled:Z

    return p0
.end method

.method serialize()Ljava/lang/String;
    .registers 1

    .line 42
    iget-boolean p0, p0, Lcom/motorola/server/enterprise/debugtools/PolicyStatusConfig;->mIsFeatureEnabled:Z

    invoke-static {p0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
