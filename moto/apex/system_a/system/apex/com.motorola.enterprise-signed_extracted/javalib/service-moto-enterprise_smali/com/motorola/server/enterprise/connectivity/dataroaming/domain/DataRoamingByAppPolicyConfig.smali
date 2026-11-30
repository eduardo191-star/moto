.class public Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicyConfig;
.super Ljava/lang/Object;
.source "DataRoamingByAppPolicyConfig.java"

# interfaces
.implements Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;


# static fields
.field private static final TAG:Ljava/lang/String; = "DataRoamingByAppPolicyConfig"


# instance fields
.field private final mAppList:Ljava/util/List;

.field private final mIsFeatureEnabled:Z


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method private constructor <init>(ZLjava/util/List;)V
    .registers 3

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-boolean p1, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicyConfig;->mIsFeatureEnabled:Z

    .line 32
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicyConfig;->mAppList:Ljava/util/List;

    return-void
.end method

.method static fromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicyConfig;
    .registers 3

    .line 38
    :try_start_0
    invoke-static {p0}, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Extractor;->fromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Extractor;

    move-result-object p0

    .line 39
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Extractor;->dequeue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 40
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Extractor;->dequeue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    .line 41
    new-instance v1, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicyConfig;

    invoke-direct {v1, v0, p0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicyConfig;-><init>(ZLjava/util/List;)V
    :try_end_19
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_19} :catch_22
    .catch Ljava/util/NoSuchElementException; {:try_start_0 .. :try_end_19} :catch_1a

    return-object v1

    .line 45
    :catch_1a
    sget-object p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicyConfig;->TAG:Ljava/lang/String;

    const-string v0, "PolicyParam empty. No elements to pop"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_29

    .line 43
    :catch_22
    sget-object p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicyConfig;->TAG:Ljava/lang/String;

    const-string v0, "Invalid cast to specific class"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_29
    const/4 p0, 0x0

    return-object p0
.end method

.method static fromSerializedConfig(Ljava/lang/String;Ljava/lang/String;)Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicyConfig;
    .registers 4

    .line 52
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    .line 53
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p1, :cond_1a

    .line 55
    new-instance v0, Ljava/util/ArrayList;

    const-string v1, ","

    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 57
    :cond_1a
    new-instance p1, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicyConfig;

    invoke-direct {p1, p0, v0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicyConfig;-><init>(ZLjava/util/List;)V

    return-object p1
.end method


# virtual methods
.method getAppList()Ljava/util/List;
    .registers 2

    .line 65
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicyConfig;->mAppList:Ljava/util/List;

    if-eqz v0, :cond_e

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_e

    .line 68
    :cond_b
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicyConfig;->mAppList:Ljava/util/List;

    return-object p0

    .line 66
    :cond_e
    :goto_e
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method getIsFeatureEnabled()Z
    .registers 1

    .line 61
    iget-boolean p0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicyConfig;->mIsFeatureEnabled:Z

    return p0
.end method

.method serialize()Ljava/lang/String;
    .registers 3

    .line 72
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-boolean v1, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicyConfig;->mIsFeatureEnabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ","

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicyConfig;->mAppList:Ljava/util/List;

    invoke-static {v1, p0}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
