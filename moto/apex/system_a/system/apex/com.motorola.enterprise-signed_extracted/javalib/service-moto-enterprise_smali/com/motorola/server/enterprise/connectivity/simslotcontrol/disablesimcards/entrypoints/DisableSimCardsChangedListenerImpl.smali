.class public Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/entrypoints/DisableSimCardsChangedListenerImpl;
.super Ljava/lang/Object;
.source "DisableSimCardsChangedListenerImpl.java"

# interfaces
.implements Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private mReceiver:Landroid/content/BroadcastReceiver;

.field private final mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;


# direct methods
.method static bridge synthetic -$$Nest$fgetmMotoDevicePolicyDataDAO(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/entrypoints/DisableSimCardsChangedListenerImpl;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/entrypoints/DisableSimCardsChangedListenerImpl;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSimSlotControl(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/entrypoints/DisableSimCardsChangedListenerImpl;)Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/entrypoints/DisableSimCardsChangedListenerImpl;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    return-object p0
.end method

.method public constructor <init>(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V
    .registers 4

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/entrypoints/DisableSimCardsChangedListenerImpl;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    .line 29
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/entrypoints/DisableSimCardsChangedListenerImpl;->mContext:Landroid/content/Context;

    .line 30
    iput-object p3, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/entrypoints/DisableSimCardsChangedListenerImpl;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    return-void
.end method


# virtual methods
.method public registerListener()V
    .registers 4

    .line 35
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/entrypoints/DisableSimCardsChangedListenerImpl;->mReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_5

    return-void

    .line 39
    :cond_5
    new-instance v0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/entrypoints/DisableSimCardsChangedListenerImpl$SimStateChangedReceiver;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/entrypoints/DisableSimCardsChangedListenerImpl$SimStateChangedReceiver;-><init>(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/entrypoints/DisableSimCardsChangedListenerImpl;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/entrypoints/DisableSimCardsChangedListenerImpl$SimStateChangedReceiver-IA;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/entrypoints/DisableSimCardsChangedListenerImpl;->mReceiver:Landroid/content/BroadcastReceiver;

    .line 41
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 42
    const-string v1, "android.intent.action.SIM_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 44
    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/entrypoints/DisableSimCardsChangedListenerImpl;->mContext:Landroid/content/Context;

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/entrypoints/DisableSimCardsChangedListenerImpl;->mReceiver:Landroid/content/BroadcastReceiver;

    const/4 v2, 0x2

    invoke-virtual {v1, p0, v0, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    return-void
.end method

.method public unregisterListener()V
    .registers 3

    .line 49
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/entrypoints/DisableSimCardsChangedListenerImpl;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/entrypoints/DisableSimCardsChangedListenerImpl;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    .line 50
    iput-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/entrypoints/DisableSimCardsChangedListenerImpl;->mReceiver:Landroid/content/BroadcastReceiver;

    return-void
.end method
