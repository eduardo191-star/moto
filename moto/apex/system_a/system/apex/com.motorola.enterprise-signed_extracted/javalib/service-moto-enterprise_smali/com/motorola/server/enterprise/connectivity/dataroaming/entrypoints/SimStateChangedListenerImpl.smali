.class public Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;
.super Ljava/lang/Object;
.source "SimStateChangedListenerImpl.java"

# interfaces
.implements Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/SimStateChangedListener;


# static fields
.field private static final TAG:Ljava/lang/String; = "SimStateChangedListenerImpl"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mDao:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mDataRoamingByApp:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;

.field private final mDataRoamingChangedListener:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;

.field private final mEnhancedRoamingChangedListener:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;

.field private final mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

.field private mReceiver:Landroid/content/BroadcastReceiver;


# direct methods
.method static bridge synthetic -$$Nest$fgetmDao(Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;->mDao:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDataRoamingByApp(Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;)Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;->mDataRoamingByApp:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDataRoamingChangedListener(Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;)Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;->mDataRoamingChangedListener:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmEnhancedRoamingChangedListener(Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;)Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;->mEnhancedRoamingChangedListener:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLogger(Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;)Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;)V
    .registers 7

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;->mContext:Landroid/content/Context;

    .line 45
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;->mDao:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 46
    iput-object p3, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;->mDataRoamingByApp:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;

    .line 47
    iput-object p4, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;->mDataRoamingChangedListener:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;

    .line 48
    iput-object p5, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    .line 49
    iput-object p6, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;->mEnhancedRoamingChangedListener:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;

    return-void
.end method


# virtual methods
.method public registerListener()V
    .registers 4

    .line 54
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;->mReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_5

    return-void

    .line 57
    :cond_5
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    sget-object v1, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;->TAG:Ljava/lang/String;

    const-string v2, "registering receiver"

    invoke-interface {v0, v1, v2}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 59
    new-instance v0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl$SimCardStateChangedReceiver;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl$SimCardStateChangedReceiver;-><init>(Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl$SimCardStateChangedReceiver-IA;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;->mReceiver:Landroid/content/BroadcastReceiver;

    .line 61
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 62
    const-string v1, "android.intent.action.SIM_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 63
    const-string v1, "android.intent.action.ACTION_DEFAULT_DATA_SUBSCRIPTION_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 65
    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;->mContext:Landroid/content/Context;

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;->mReceiver:Landroid/content/BroadcastReceiver;

    const/4 v2, 0x2

    invoke-virtual {v1, p0, v0, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    return-void
.end method

.method public unregisterListener()V
    .registers 4

    .line 71
    :try_start_0
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    .line 72
    iput-object v0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;->mReceiver:Landroid/content/BroadcastReceiver;
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_a} :catch_b

    goto :goto_15

    :catch_b
    move-exception v0

    .line 74
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    sget-object v1, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;->TAG:Ljava/lang/String;

    const-string v2, "Error during receiver unregistering"

    invoke-interface {p0, v1, v2, v0}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_15
    return-void
.end method
