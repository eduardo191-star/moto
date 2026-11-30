.class public Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnDefaultDataSubscriptionChanged;
.super Ljava/lang/Object;
.source "OnDefaultDataSubscriptionChanged.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "OnDefaultDataSubscriptionChanged"


# instance fields
.field private final mDao:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mDataRoamingChangedListener:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;

.field private final mEnhancedRoamingChangedListener:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;

.field private final mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;)V
    .registers 5

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnDefaultDataSubscriptionChanged;->mDao:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 29
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnDefaultDataSubscriptionChanged;->mDataRoamingChangedListener:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;

    .line 30
    iput-object p3, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnDefaultDataSubscriptionChanged;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    .line 31
    iput-object p4, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnDefaultDataSubscriptionChanged;->mEnhancedRoamingChangedListener:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;

    return-void
.end method

.method private isPolicyEnabled()Z
    .registers 4

    .line 47
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnDefaultDataSubscriptionChanged;->mDao:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    const-string v0, "data_roaming_by_app"

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getSerializedPolicyState(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    if-eqz p0, :cond_1e

    .line 49
    const-string v1, ";"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 50
    array-length v1, p0

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1e

    aget-object p0, p0, v0

    if-eqz p0, :cond_1e

    .line 51
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_1e
    return v0
.end method


# virtual methods
.method public execute()V
    .registers 6

    .line 35
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnDefaultDataSubscriptionChanged;->isPolicyEnabled()Z

    move-result v0

    .line 36
    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnDefaultDataSubscriptionChanged;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    sget-object v2, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnDefaultDataSubscriptionChanged;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isPolicyEnabled: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v2, v0}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 38
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnDefaultDataSubscriptionChanged;->isPolicyEnabled()Z

    move-result v0

    if-eqz v0, :cond_36

    .line 39
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnDefaultDataSubscriptionChanged;->mDataRoamingChangedListener:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;->unregisterListener()V

    .line 40
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnDefaultDataSubscriptionChanged;->mDataRoamingChangedListener:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;->registerListener()V

    .line 41
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnDefaultDataSubscriptionChanged;->mEnhancedRoamingChangedListener:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;->unregisterListener()V

    .line 42
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnDefaultDataSubscriptionChanged;->mEnhancedRoamingChangedListener:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;

    invoke-interface {p0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;->registerListener()V

    :cond_36
    return-void
.end method
