.class public Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/SetDataRoamingByApp;
.super Ljava/lang/Object;
.source "SetDataRoamingByApp.java"


# instance fields
.field private final mDataRoamingByApp:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;

.field private final mDataRoamingChangedListener:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;

.field private final mEnhancedRoamingChangedListener:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;

.field private final mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/SimStateChangedListener;


# direct methods
.method public constructor <init>(Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/SimStateChangedListener;Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;)V
    .registers 5

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/SetDataRoamingByApp;->mDataRoamingByApp:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;

    .line 30
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/SetDataRoamingByApp;->mDataRoamingChangedListener:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;

    .line 31
    iput-object p3, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/SetDataRoamingByApp;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/SimStateChangedListener;

    .line 32
    iput-object p4, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/SetDataRoamingByApp;->mEnhancedRoamingChangedListener:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;

    return-void
.end method

.method private isDataRoamingEnabled()Z
    .registers 1

    .line 52
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/SetDataRoamingByApp;->mDataRoamingByApp:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;

    invoke-interface {p0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;->isDataRoamingEnabled()Z

    move-result p0

    return p0
.end method


# virtual methods
.method public execute(ZLjava/util/List;)V
    .registers 3

    if-eqz p1, :cond_1d

    .line 37
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/SetDataRoamingByApp;->isDataRoamingEnabled()Z

    move-result p1

    if-eqz p1, :cond_d

    .line 38
    iget-object p1, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/SetDataRoamingByApp;->mDataRoamingByApp:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;

    invoke-interface {p1, p2}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;->applyAppConnectionRestrictions(Ljava/util/List;)V

    .line 40
    :cond_d
    iget-object p1, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/SetDataRoamingByApp;->mDataRoamingChangedListener:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;

    invoke-interface {p1}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;->registerListener()V

    .line 41
    iget-object p1, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/SetDataRoamingByApp;->mEnhancedRoamingChangedListener:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;

    invoke-interface {p1}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;->registerListener()V

    .line 42
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/SetDataRoamingByApp;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/SimStateChangedListener;

    invoke-interface {p0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/SimStateChangedListener;->registerListener()V

    goto :goto_36

    .line 44
    :cond_1d
    iget-object p1, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/SetDataRoamingByApp;->mDataRoamingChangedListener:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;

    invoke-interface {p1}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;->unregisterListener()V

    .line 45
    iget-object p1, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/SetDataRoamingByApp;->mEnhancedRoamingChangedListener:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;

    invoke-interface {p1}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;->unregisterListener()V

    .line 46
    iget-object p1, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/SetDataRoamingByApp;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/SimStateChangedListener;

    invoke-interface {p1}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/SimStateChangedListener;->unregisterListener()V

    .line 47
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/SetDataRoamingByApp;->mDataRoamingByApp:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0, p1}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;->applyAppConnectionRestrictions(Ljava/util/List;)V

    :goto_36
    return-void
.end method
