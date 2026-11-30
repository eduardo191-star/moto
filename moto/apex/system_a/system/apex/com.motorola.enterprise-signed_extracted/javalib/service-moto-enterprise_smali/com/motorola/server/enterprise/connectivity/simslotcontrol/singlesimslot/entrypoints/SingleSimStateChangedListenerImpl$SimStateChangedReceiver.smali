.class Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/entrypoints/SingleSimStateChangedListenerImpl$SimStateChangedReceiver;
.super Landroid/content/BroadcastReceiver;
.source "SingleSimStateChangedListenerImpl.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/entrypoints/SingleSimStateChangedListenerImpl;


# direct methods
.method private constructor <init>(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/entrypoints/SingleSimStateChangedListenerImpl;)V
    .registers 2

    .line 54
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/entrypoints/SingleSimStateChangedListenerImpl$SimStateChangedReceiver;->this$0:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/entrypoints/SingleSimStateChangedListenerImpl;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/entrypoints/SingleSimStateChangedListenerImpl;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/entrypoints/SingleSimStateChangedListenerImpl$SimStateChangedReceiver-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/entrypoints/SingleSimStateChangedListenerImpl$SimStateChangedReceiver;-><init>(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/entrypoints/SingleSimStateChangedListenerImpl;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 7

    .line 57
    const-string v0, "android.telephony.extra.SLOT_INDEX"

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 58
    const-string v1, "ss"

    invoke-virtual {p2, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 60
    new-instance v1, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/SingleSimSlotOnStateChanged;

    iget-object v2, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/entrypoints/SingleSimStateChangedListenerImpl$SimStateChangedReceiver;->this$0:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/entrypoints/SingleSimStateChangedListenerImpl;

    invoke-static {v2}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/entrypoints/SingleSimStateChangedListenerImpl;->-$$Nest$fgetmSimSlotControl(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/entrypoints/SingleSimStateChangedListenerImpl;)Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    move-result-object v2

    iget-object v3, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/entrypoints/SingleSimStateChangedListenerImpl$SimStateChangedReceiver;->this$0:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/entrypoints/SingleSimStateChangedListenerImpl;

    invoke-static {v3}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/entrypoints/SingleSimStateChangedListenerImpl;->-$$Nest$fgetmMotoDevicePolicyDataDAO(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/entrypoints/SingleSimStateChangedListenerImpl;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    move-result-object v3

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/entrypoints/SingleSimStateChangedListenerImpl$SimStateChangedReceiver;->this$0:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/entrypoints/SingleSimStateChangedListenerImpl;

    invoke-static {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/entrypoints/SingleSimStateChangedListenerImpl;->-$$Nest$fgetmMemoryStore(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/entrypoints/SingleSimStateChangedListenerImpl;)Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;

    move-result-object p0

    invoke-direct {v1, v2, p1, v3, p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/SingleSimSlotOnStateChanged;-><init>(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;)V

    .line 61
    invoke-virtual {v1, v0, p2}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/SingleSimSlotOnStateChanged;->execute(ILjava/lang/String;)V

    return-void
.end method
