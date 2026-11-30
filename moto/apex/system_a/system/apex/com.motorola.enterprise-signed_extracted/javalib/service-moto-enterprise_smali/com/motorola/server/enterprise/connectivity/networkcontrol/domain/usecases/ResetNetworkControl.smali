.class public Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/ResetNetworkControl;
.super Ljava/lang/Object;
.source "ResetNetworkControl.java"


# instance fields
.field private final mNetworkControl:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkControl;

.field private final mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;


# direct methods
.method public constructor <init>(Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkControl;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;)V
    .registers 3

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/ResetNetworkControl;->mNetworkControl:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkControl;

    .line 21
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/ResetNetworkControl;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

    return-void
.end method


# virtual methods
.method public execute()V
    .registers 2

    .line 25
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/ResetNetworkControl;->mNetworkControl:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkControl;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkControl;->resetWifiChange()V

    .line 26
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/ResetNetworkControl;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

    invoke-interface {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;->unregisterListener()V

    return-void
.end method
