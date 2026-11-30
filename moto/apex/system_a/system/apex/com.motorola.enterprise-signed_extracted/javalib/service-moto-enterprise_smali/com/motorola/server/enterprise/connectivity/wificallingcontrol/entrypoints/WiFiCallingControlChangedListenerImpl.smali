.class public Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/entrypoints/WiFiCallingControlChangedListenerImpl;
.super Ljava/lang/Object;
.source "WiFiCallingControlChangedListenerImpl.java"

# interfaces
.implements Lcom/motorola/server/enterprise/common/domain/interfaces/SimStateChangedListener;


# instance fields
.field private final LOG_TAG:Ljava/lang/String;

.field private final mContext:Landroid/content/Context;

.field private final mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

.field private final mPolicyFieldsStorage:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/PolicyFieldsStorage;

.field private mReceiver:Landroid/content/BroadcastReceiver;

.field private final mWifiCallingControl:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControl;


# direct methods
.method static bridge synthetic -$$Nest$fgetmLogger(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/entrypoints/WiFiCallingControlChangedListenerImpl;)Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/entrypoints/WiFiCallingControlChangedListenerImpl;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPolicyFieldsStorage(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/entrypoints/WiFiCallingControlChangedListenerImpl;)Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/PolicyFieldsStorage;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/entrypoints/WiFiCallingControlChangedListenerImpl;->mPolicyFieldsStorage:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/PolicyFieldsStorage;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiCallingControl(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/entrypoints/WiFiCallingControlChangedListenerImpl;)Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControl;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/entrypoints/WiFiCallingControlChangedListenerImpl;->mWifiCallingControl:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControl;

    return-object p0
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/PolicyFieldsStorage;Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControl;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V
    .registers 6

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    const-class v0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/entrypoints/WiFiCallingControlChangedListenerImpl;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/entrypoints/WiFiCallingControlChangedListenerImpl;->LOG_TAG:Ljava/lang/String;

    .line 35
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/entrypoints/WiFiCallingControlChangedListenerImpl;->mContext:Landroid/content/Context;

    .line 36
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/entrypoints/WiFiCallingControlChangedListenerImpl;->mPolicyFieldsStorage:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/PolicyFieldsStorage;

    .line 37
    iput-object p3, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/entrypoints/WiFiCallingControlChangedListenerImpl;->mWifiCallingControl:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControl;

    .line 38
    iput-object p4, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/entrypoints/WiFiCallingControlChangedListenerImpl;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    return-void
.end method


# virtual methods
.method public registerListener()V
    .registers 4

    .line 43
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/entrypoints/WiFiCallingControlChangedListenerImpl;->mReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_5

    return-void

    .line 47
    :cond_5
    new-instance v0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/entrypoints/WiFiCallingControlChangedListenerImpl$SimStateChangedReceiver;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/entrypoints/WiFiCallingControlChangedListenerImpl$SimStateChangedReceiver;-><init>(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/entrypoints/WiFiCallingControlChangedListenerImpl;Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/entrypoints/WiFiCallingControlChangedListenerImpl$SimStateChangedReceiver-IA;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/entrypoints/WiFiCallingControlChangedListenerImpl;->mReceiver:Landroid/content/BroadcastReceiver;

    .line 49
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 50
    const-string v1, "android.intent.action.SIM_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 52
    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/entrypoints/WiFiCallingControlChangedListenerImpl;->mContext:Landroid/content/Context;

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/entrypoints/WiFiCallingControlChangedListenerImpl;->mReceiver:Landroid/content/BroadcastReceiver;

    const/4 v2, 0x2

    invoke-virtual {v1, p0, v0, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    return-void
.end method

.method public unregisterListener()V
    .registers 3

    .line 57
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/entrypoints/WiFiCallingControlChangedListenerImpl;->mReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_15

    .line 58
    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/entrypoints/WiFiCallingControlChangedListenerImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    .line 59
    iput-object v0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/entrypoints/WiFiCallingControlChangedListenerImpl;->mReceiver:Landroid/content/BroadcastReceiver;

    .line 61
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/entrypoints/WiFiCallingControlChangedListenerImpl;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/entrypoints/WiFiCallingControlChangedListenerImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "unregister broadcast change sim card"

    invoke-interface {v0, p0, v1}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_15
    return-void
.end method
