.class public Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnDeviceBoot;
.super Ljava/lang/Object;
.source "OnDeviceBoot.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "OnDeviceBoot"


# instance fields
.field private final mDao:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

.field private final mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/SimStateChangedListener;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/SimStateChangedListener;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V
    .registers 4

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnDeviceBoot;->mDao:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 26
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnDeviceBoot;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/SimStateChangedListener;

    .line 27
    iput-object p3, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnDeviceBoot;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    return-void
.end method

.method private isPolicyEnabled()Z
    .registers 4

    .line 40
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnDeviceBoot;->mDao:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    const-string v0, "data_roaming_by_app"

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getSerializedPolicyState(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    if-eqz p0, :cond_1e

    .line 42
    const-string v1, ";"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 43
    array-length v1, p0

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1e

    aget-object p0, p0, v0

    if-eqz p0, :cond_1e

    .line 44
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_1e
    return v0
.end method


# virtual methods
.method public execute()V
    .registers 6

    .line 31
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnDeviceBoot;->isPolicyEnabled()Z

    move-result v0

    .line 32
    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnDeviceBoot;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    sget-object v2, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnDeviceBoot;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isPolicyEnabled: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_23

    .line 35
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnDeviceBoot;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/SimStateChangedListener;

    invoke-interface {p0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/SimStateChangedListener;->registerListener()V

    :cond_23
    return-void
.end method
