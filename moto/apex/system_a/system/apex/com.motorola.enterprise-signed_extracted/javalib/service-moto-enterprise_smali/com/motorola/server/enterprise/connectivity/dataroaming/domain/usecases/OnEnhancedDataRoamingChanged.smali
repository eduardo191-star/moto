.class public Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnEnhancedDataRoamingChanged;
.super Ljava/lang/Object;
.source "OnEnhancedDataRoamingChanged.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "OnEnhancedDataRoamingChanged"


# instance fields
.field private final mDao:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mDataRoamingByApp:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;

.field private final mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V
    .registers 4

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnEnhancedDataRoamingChanged;->mDataRoamingByApp:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;

    .line 29
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnEnhancedDataRoamingChanged;->mDao:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 30
    iput-object p3, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnEnhancedDataRoamingChanged;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    return-void
.end method

.method private enforceRestrictions()V
    .registers 2

    .line 68
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnEnhancedDataRoamingChanged;->mDataRoamingByApp:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;

    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnEnhancedDataRoamingChanged;->getAllowedAppList()Ljava/util/List;

    move-result-object p0

    invoke-interface {v0, p0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;->applyAppConnectionRestrictions(Ljava/util/List;)V

    return-void
.end method

.method private getAllowedAppList()Ljava/util/List;
    .registers 3

    .line 72
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnEnhancedDataRoamingChanged;->mDao:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    const-string v0, "data_roaming_by_app"

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getSerializedPolicyState(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_2b

    .line 74
    const-string v0, ";"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 75
    array-length v0, p0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2b

    const/4 v0, 0x1

    aget-object v1, p0, v0

    if-eqz v1, :cond_2b

    .line 76
    new-instance v1, Ljava/util/ArrayList;

    aget-object p0, p0, v0

    const-string v0, ","

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v1

    .line 79
    :cond_2b
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method private isDataRoamingEnabled()Z
    .registers 1

    .line 60
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnEnhancedDataRoamingChanged;->mDataRoamingByApp:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;

    invoke-interface {p0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;->isDataRoamingEnabled()Z

    move-result p0

    return p0
.end method

.method private isPolicyEnabled()Z
    .registers 4

    .line 49
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnEnhancedDataRoamingChanged;->mDao:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    const-string v0, "data_roaming_by_app"

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getSerializedPolicyState(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    if-eqz p0, :cond_1e

    .line 51
    const-string v1, ";"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 52
    array-length v1, p0

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1e

    aget-object p0, p0, v0

    if-eqz p0, :cond_1e

    .line 53
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_1e
    return v0
.end method

.method private releaseRestrictions()V
    .registers 2

    .line 64
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnEnhancedDataRoamingChanged;->mDataRoamingByApp:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0, v0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;->applyAppConnectionRestrictions(Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method public execute()V
    .registers 7

    .line 34
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnEnhancedDataRoamingChanged;->isPolicyEnabled()Z

    move-result v0

    .line 35
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnEnhancedDataRoamingChanged;->isDataRoamingEnabled()Z

    move-result v1

    .line 36
    iget-object v2, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnEnhancedDataRoamingChanged;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    sget-object v3, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnEnhancedDataRoamingChanged;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "isPolicyEnabled: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, " isDataRoamingEnabled: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_33

    if-eqz v1, :cond_30

    .line 41
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnEnhancedDataRoamingChanged;->enforceRestrictions()V

    goto :goto_33

    .line 43
    :cond_30
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnEnhancedDataRoamingChanged;->releaseRestrictions()V

    :cond_33
    :goto_33
    return-void
.end method
