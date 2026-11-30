.class Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/entrypoints/DisableSimCardsChangedListenerImpl$SimStateChangedReceiver;
.super Landroid/content/BroadcastReceiver;
.source "DisableSimCardsChangedListenerImpl.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/entrypoints/DisableSimCardsChangedListenerImpl;


# direct methods
.method private constructor <init>(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/entrypoints/DisableSimCardsChangedListenerImpl;)V
    .registers 2

    .line 53
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/entrypoints/DisableSimCardsChangedListenerImpl$SimStateChangedReceiver;->this$0:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/entrypoints/DisableSimCardsChangedListenerImpl;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/entrypoints/DisableSimCardsChangedListenerImpl;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/entrypoints/DisableSimCardsChangedListenerImpl$SimStateChangedReceiver-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/entrypoints/DisableSimCardsChangedListenerImpl$SimStateChangedReceiver;-><init>(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/entrypoints/DisableSimCardsChangedListenerImpl;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 56
    new-instance p2, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/DisableSimCardsOnStateChanged;

    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/entrypoints/DisableSimCardsChangedListenerImpl$SimStateChangedReceiver;->this$0:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/entrypoints/DisableSimCardsChangedListenerImpl;

    invoke-static {v0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/entrypoints/DisableSimCardsChangedListenerImpl;->-$$Nest$fgetmSimSlotControl(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/entrypoints/DisableSimCardsChangedListenerImpl;)Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    move-result-object v0

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/entrypoints/DisableSimCardsChangedListenerImpl$SimStateChangedReceiver;->this$0:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/entrypoints/DisableSimCardsChangedListenerImpl;

    invoke-static {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/entrypoints/DisableSimCardsChangedListenerImpl;->-$$Nest$fgetmMotoDevicePolicyDataDAO(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/entrypoints/DisableSimCardsChangedListenerImpl;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    move-result-object p0

    invoke-direct {p2, v0, p1, p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/DisableSimCardsOnStateChanged;-><init>(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    .line 57
    invoke-virtual {p2}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/DisableSimCardsOnStateChanged;->execute()V

    return-void
.end method
