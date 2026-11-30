.class public Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/entrypoints/EsimOneProfileStateChangedListenerImpl;
.super Ljava/lang/Object;
.source "EsimOneProfileStateChangedListenerImpl.java"

# interfaces
.implements Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mEsimOneProfile:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/interfaces/EsimOneProfile;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private mReceiver:Landroid/content/BroadcastReceiver;


# direct methods
.method static bridge synthetic -$$Nest$fgetmEsimOneProfile(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/entrypoints/EsimOneProfileStateChangedListenerImpl;)Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/interfaces/EsimOneProfile;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/entrypoints/EsimOneProfileStateChangedListenerImpl;->mEsimOneProfile:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/interfaces/EsimOneProfile;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmMotoDevicePolicyDataDAO(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/entrypoints/EsimOneProfileStateChangedListenerImpl;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/entrypoints/EsimOneProfileStateChangedListenerImpl;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    return-object p0
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/interfaces/EsimOneProfile;)V
    .registers 4

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/entrypoints/EsimOneProfileStateChangedListenerImpl;->mContext:Landroid/content/Context;

    .line 32
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/entrypoints/EsimOneProfileStateChangedListenerImpl;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 33
    iput-object p3, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/entrypoints/EsimOneProfileStateChangedListenerImpl;->mEsimOneProfile:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/interfaces/EsimOneProfile;

    return-void
.end method


# virtual methods
.method public registerListener()V
    .registers 4

    .line 38
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/entrypoints/EsimOneProfileStateChangedListenerImpl;->mReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_5

    return-void

    .line 42
    :cond_5
    new-instance v0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/entrypoints/EsimOneProfileStateChangedListenerImpl$SimStateChangedReceiver;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/entrypoints/EsimOneProfileStateChangedListenerImpl$SimStateChangedReceiver;-><init>(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/entrypoints/EsimOneProfileStateChangedListenerImpl;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/entrypoints/EsimOneProfileStateChangedListenerImpl$SimStateChangedReceiver-IA;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/entrypoints/EsimOneProfileStateChangedListenerImpl;->mReceiver:Landroid/content/BroadcastReceiver;

    .line 44
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 45
    const-string v1, "android.intent.action.SIM_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 47
    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/entrypoints/EsimOneProfileStateChangedListenerImpl;->mContext:Landroid/content/Context;

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/entrypoints/EsimOneProfileStateChangedListenerImpl;->mReceiver:Landroid/content/BroadcastReceiver;

    const/4 v2, 0x2

    invoke-virtual {v1, p0, v0, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    return-void
.end method

.method public unregisterListener()V
    .registers 3

    .line 52
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/entrypoints/EsimOneProfileStateChangedListenerImpl;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/entrypoints/EsimOneProfileStateChangedListenerImpl;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    .line 53
    iput-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/entrypoints/EsimOneProfileStateChangedListenerImpl;->mReceiver:Landroid/content/BroadcastReceiver;

    return-void
.end method
