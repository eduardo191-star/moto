.class public Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/entrypoints/SingleSimStateChangedListenerImpl;
.super Ljava/lang/Object;
.source "SingleSimStateChangedListenerImpl.java"

# interfaces
.implements Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mMemoryStore:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private mReceiver:Landroid/content/BroadcastReceiver;

.field private final mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;


# direct methods
.method static bridge synthetic -$$Nest$fgetmMemoryStore(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/entrypoints/SingleSimStateChangedListenerImpl;)Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/entrypoints/SingleSimStateChangedListenerImpl;->mMemoryStore:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmMotoDevicePolicyDataDAO(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/entrypoints/SingleSimStateChangedListenerImpl;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/entrypoints/SingleSimStateChangedListenerImpl;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSimSlotControl(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/entrypoints/SingleSimStateChangedListenerImpl;)Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/entrypoints/SingleSimStateChangedListenerImpl;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    return-object p0
.end method

.method public constructor <init>(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;)V
    .registers 5

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/entrypoints/SingleSimStateChangedListenerImpl;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    .line 34
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/entrypoints/SingleSimStateChangedListenerImpl;->mContext:Landroid/content/Context;

    .line 35
    iput-object p3, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/entrypoints/SingleSimStateChangedListenerImpl;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 36
    iput-object p4, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/entrypoints/SingleSimStateChangedListenerImpl;->mMemoryStore:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;

    return-void
.end method


# virtual methods
.method public registerListener()V
    .registers 4

    .line 41
    new-instance v0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/entrypoints/SingleSimStateChangedListenerImpl$SimStateChangedReceiver;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/entrypoints/SingleSimStateChangedListenerImpl$SimStateChangedReceiver;-><init>(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/entrypoints/SingleSimStateChangedListenerImpl;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/entrypoints/SingleSimStateChangedListenerImpl$SimStateChangedReceiver-IA;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/entrypoints/SingleSimStateChangedListenerImpl;->mReceiver:Landroid/content/BroadcastReceiver;

    .line 43
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 44
    const-string v1, "android.intent.action.SIM_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 46
    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/entrypoints/SingleSimStateChangedListenerImpl;->mContext:Landroid/content/Context;

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/entrypoints/SingleSimStateChangedListenerImpl;->mReceiver:Landroid/content/BroadcastReceiver;

    const/4 v2, 0x2

    invoke-virtual {v1, p0, v0, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    return-void
.end method

.method public unregisterListener()V
    .registers 2

    .line 51
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/entrypoints/SingleSimStateChangedListenerImpl;->mContext:Landroid/content/Context;

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/entrypoints/SingleSimStateChangedListenerImpl;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, p0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method
