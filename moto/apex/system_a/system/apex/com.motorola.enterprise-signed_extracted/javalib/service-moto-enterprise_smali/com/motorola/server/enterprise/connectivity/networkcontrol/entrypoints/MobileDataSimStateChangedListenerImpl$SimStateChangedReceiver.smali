.class Lcom/motorola/server/enterprise/connectivity/networkcontrol/entrypoints/MobileDataSimStateChangedListenerImpl$SimStateChangedReceiver;
.super Landroid/content/BroadcastReceiver;
.source "MobileDataSimStateChangedListenerImpl.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/enterprise/connectivity/networkcontrol/entrypoints/MobileDataSimStateChangedListenerImpl;


# direct methods
.method private constructor <init>(Lcom/motorola/server/enterprise/connectivity/networkcontrol/entrypoints/MobileDataSimStateChangedListenerImpl;)V
    .registers 2

    .line 68
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/entrypoints/MobileDataSimStateChangedListenerImpl$SimStateChangedReceiver;->this$0:Lcom/motorola/server/enterprise/connectivity/networkcontrol/entrypoints/MobileDataSimStateChangedListenerImpl;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/motorola/server/enterprise/connectivity/networkcontrol/entrypoints/MobileDataSimStateChangedListenerImpl;Lcom/motorola/server/enterprise/connectivity/networkcontrol/entrypoints/MobileDataSimStateChangedListenerImpl$SimStateChangedReceiver-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/entrypoints/MobileDataSimStateChangedListenerImpl$SimStateChangedReceiver;-><init>(Lcom/motorola/server/enterprise/connectivity/networkcontrol/entrypoints/MobileDataSimStateChangedListenerImpl;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 71
    iget-object p1, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/entrypoints/MobileDataSimStateChangedListenerImpl$SimStateChangedReceiver;->this$0:Lcom/motorola/server/enterprise/connectivity/networkcontrol/entrypoints/MobileDataSimStateChangedListenerImpl;

    invoke-static {p1}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/entrypoints/MobileDataSimStateChangedListenerImpl;->-$$Nest$fgetmMotoDevicePolicyDataDAO(Lcom/motorola/server/enterprise/connectivity/networkcontrol/entrypoints/MobileDataSimStateChangedListenerImpl;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    move-result-object p1

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p1

    iget p1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mMobileDataState:I

    .line 73
    new-instance p2, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataOnChangeSimState;

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/entrypoints/MobileDataSimStateChangedListenerImpl$SimStateChangedReceiver;->this$0:Lcom/motorola/server/enterprise/connectivity/networkcontrol/entrypoints/MobileDataSimStateChangedListenerImpl;

    invoke-static {p0}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/entrypoints/MobileDataSimStateChangedListenerImpl;->-$$Nest$fgetmNetworkControl(Lcom/motorola/server/enterprise/connectivity/networkcontrol/entrypoints/MobileDataSimStateChangedListenerImpl;)Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkControl;

    move-result-object p0

    invoke-direct {p2, p0}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataOnChangeSimState;-><init>(Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkControl;)V

    invoke-virtual {p2, p1}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataOnChangeSimState;->execute(I)V

    return-void
.end method
