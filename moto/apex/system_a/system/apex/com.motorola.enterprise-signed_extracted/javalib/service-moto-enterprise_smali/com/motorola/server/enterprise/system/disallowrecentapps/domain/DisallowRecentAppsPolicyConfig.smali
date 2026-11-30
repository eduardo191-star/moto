.class public Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicyConfig;
.super Ljava/lang/Object;
.source "DisallowRecentAppsPolicyConfig.java"

# interfaces
.implements Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;


# instance fields
.field private final mIsFeatureEnabled:Z


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method private constructor <init>(Z)V
    .registers 2

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput-boolean p1, p0, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicyConfig;->mIsFeatureEnabled:Z

    return-void
.end method

.method static fromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicyConfig;
    .registers 2

    .line 27
    invoke-static {p0}, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Extractor;->fromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Extractor;

    move-result-object p0

    .line 28
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Extractor;->dequeue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    .line 30
    new-instance v0, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicyConfig;

    invoke-direct {v0, p0}, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicyConfig;-><init>(Z)V

    return-object v0
.end method

.method static fromSerializedConfig(Ljava/lang/String;)Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicyConfig;
    .registers 2

    .line 34
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    .line 35
    new-instance v0, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicyConfig;

    invoke-direct {v0, p0}, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicyConfig;-><init>(Z)V

    return-object v0
.end method


# virtual methods
.method getIsFeatureEnabled()Z
    .registers 1

    .line 39
    iget-boolean p0, p0, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicyConfig;->mIsFeatureEnabled:Z

    return p0
.end method

.method serialize()Ljava/lang/String;
    .registers 1

    .line 43
    iget-boolean p0, p0, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicyConfig;->mIsFeatureEnabled:Z

    invoke-static {p0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
