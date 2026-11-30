.class public Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/ResetDataRoamingByApp;
.super Ljava/lang/Object;
.source "ResetDataRoamingByApp.java"


# instance fields
.field private final mDataRoamingByApp:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;

.field private final mDataRoamingChangedListener:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;

.field private final mEnhancedRoamingChangedListener:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;

.field private final mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/SimStateChangedListener;


# direct methods
.method public constructor <init>(Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/SimStateChangedListener;Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;)V
    .registers 5

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/ResetDataRoamingByApp;->mDataRoamingByApp:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;

    .line 29
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/ResetDataRoamingByApp;->mDataRoamingChangedListener:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;

    .line 30
    iput-object p3, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/ResetDataRoamingByApp;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/SimStateChangedListener;

    .line 31
    iput-object p4, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/ResetDataRoamingByApp;->mEnhancedRoamingChangedListener:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;

    return-void
.end method


# virtual methods
.method public execute()V
    .registers 2

    .line 35
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/ResetDataRoamingByApp;->mDataRoamingChangedListener:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;->unregisterListener()V

    .line 36
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/ResetDataRoamingByApp;->mEnhancedRoamingChangedListener:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;->unregisterListener()V

    .line 37
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/ResetDataRoamingByApp;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/SimStateChangedListener;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/SimStateChangedListener;->unregisterListener()V

    .line 38
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/ResetDataRoamingByApp;->mDataRoamingByApp:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0, v0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;->applyAppConnectionRestrictions(Ljava/util/List;)V

    return-void
.end method
