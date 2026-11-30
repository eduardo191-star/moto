.class public Lcom/motorola/server/enterprise/connectivity/networkcontrol/entrypoints/MobileDataSimStateChangedListenerImpl;
.super Ljava/lang/Object;
.source "MobileDataSimStateChangedListenerImpl.java"

# interfaces
.implements Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;


# instance fields
.field private final LOG_TAG:Ljava/lang/String;

.field private final mContext:Landroid/content/Context;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mNetworkControl:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkControl;

.field private mReceiver:Landroid/content/BroadcastReceiver;


# direct methods
.method static bridge synthetic -$$Nest$fgetmMotoDevicePolicyDataDAO(Lcom/motorola/server/enterprise/connectivity/networkcontrol/entrypoints/MobileDataSimStateChangedListenerImpl;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/entrypoints/MobileDataSimStateChangedListenerImpl;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmNetworkControl(Lcom/motorola/server/enterprise/connectivity/networkcontrol/entrypoints/MobileDataSimStateChangedListenerImpl;)Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkControl;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/entrypoints/MobileDataSimStateChangedListenerImpl;->mNetworkControl:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkControl;

    return-object p0
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkControl;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V
    .registers 5

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    const-class v0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/entrypoints/MobileDataSimStateChangedListenerImpl;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/entrypoints/MobileDataSimStateChangedListenerImpl;->LOG_TAG:Ljava/lang/String;

    .line 33
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/entrypoints/MobileDataSimStateChangedListenerImpl;->mContext:Landroid/content/Context;

    .line 34
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/entrypoints/MobileDataSimStateChangedListenerImpl;->mNetworkControl:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkControl;

    .line 35
    iput-object p3, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/entrypoints/MobileDataSimStateChangedListenerImpl;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    return-void
.end method


# virtual methods
.method public registerListener()V
    .registers 5

    .line 40
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/entrypoints/MobileDataSimStateChangedListenerImpl;->mReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_5

    return-void

    .line 44
    :cond_5
    new-instance v0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/entrypoints/MobileDataSimStateChangedListenerImpl$SimStateChangedReceiver;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/entrypoints/MobileDataSimStateChangedListenerImpl$SimStateChangedReceiver;-><init>(Lcom/motorola/server/enterprise/connectivity/networkcontrol/entrypoints/MobileDataSimStateChangedListenerImpl;Lcom/motorola/server/enterprise/connectivity/networkcontrol/entrypoints/MobileDataSimStateChangedListenerImpl$SimStateChangedReceiver-IA;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/entrypoints/MobileDataSimStateChangedListenerImpl;->mReceiver:Landroid/content/BroadcastReceiver;

    .line 46
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 47
    const-string v1, "android.intent.action.SIM_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 49
    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/entrypoints/MobileDataSimStateChangedListenerImpl;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/entrypoints/MobileDataSimStateChangedListenerImpl;->mReceiver:Landroid/content/BroadcastReceiver;

    const/4 v3, 0x2

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 51
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_2a

    .line 52
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/entrypoints/MobileDataSimStateChangedListenerImpl;->LOG_TAG:Ljava/lang/String;

    const-string v0, "register broadcast change sim card"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2a
    return-void
.end method

.method public unregisterListener()V
    .registers 3

    .line 58
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/entrypoints/MobileDataSimStateChangedListenerImpl;->mReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_17

    .line 59
    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/entrypoints/MobileDataSimStateChangedListenerImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    .line 60
    iput-object v0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/entrypoints/MobileDataSimStateChangedListenerImpl;->mReceiver:Landroid/content/BroadcastReceiver;

    .line 62
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_17

    .line 63
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/entrypoints/MobileDataSimStateChangedListenerImpl;->LOG_TAG:Ljava/lang/String;

    const-string v0, "unregister broadcast change sim card"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_17
    return-void
.end method
