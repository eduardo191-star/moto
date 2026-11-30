.class Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/entrypoints/EsimOnlyStateChangedListenerImpl$SimStateChangedReceiver;
.super Landroid/content/BroadcastReceiver;
.source "EsimOnlyStateChangedListenerImpl.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/entrypoints/EsimOnlyStateChangedListenerImpl;


# direct methods
.method private constructor <init>(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/entrypoints/EsimOnlyStateChangedListenerImpl;)V
    .registers 2

    .line 54
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/entrypoints/EsimOnlyStateChangedListenerImpl$SimStateChangedReceiver;->this$0:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/entrypoints/EsimOnlyStateChangedListenerImpl;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/entrypoints/EsimOnlyStateChangedListenerImpl;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/entrypoints/EsimOnlyStateChangedListenerImpl$SimStateChangedReceiver-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/entrypoints/EsimOnlyStateChangedListenerImpl$SimStateChangedReceiver;-><init>(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/entrypoints/EsimOnlyStateChangedListenerImpl;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 57
    new-instance p1, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/usecases/EsimOnlyOnStateChanged;

    iget-object p2, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/entrypoints/EsimOnlyStateChangedListenerImpl$SimStateChangedReceiver;->this$0:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/entrypoints/EsimOnlyStateChangedListenerImpl;

    invoke-static {p2}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/entrypoints/EsimOnlyStateChangedListenerImpl;->-$$Nest$fgetmSimSlotControl(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/entrypoints/EsimOnlyStateChangedListenerImpl;)Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    move-result-object p2

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/entrypoints/EsimOnlyStateChangedListenerImpl$SimStateChangedReceiver;->this$0:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/entrypoints/EsimOnlyStateChangedListenerImpl;

    invoke-static {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/entrypoints/EsimOnlyStateChangedListenerImpl;->-$$Nest$fgetmMotoDevicePolicyDataDAO(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/entrypoints/EsimOnlyStateChangedListenerImpl;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    move-result-object p0

    invoke-direct {p1, p2, p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/usecases/EsimOnlyOnStateChanged;-><init>(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/usecases/EsimOnlyOnStateChanged;->execute()V

    return-void
.end method
