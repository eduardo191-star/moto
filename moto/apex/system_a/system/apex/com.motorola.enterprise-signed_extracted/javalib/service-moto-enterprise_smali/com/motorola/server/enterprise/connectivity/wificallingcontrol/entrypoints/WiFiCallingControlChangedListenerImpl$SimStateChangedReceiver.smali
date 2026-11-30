.class Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/entrypoints/WiFiCallingControlChangedListenerImpl$SimStateChangedReceiver;
.super Landroid/content/BroadcastReceiver;
.source "WiFiCallingControlChangedListenerImpl.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/entrypoints/WiFiCallingControlChangedListenerImpl;


# direct methods
.method private constructor <init>(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/entrypoints/WiFiCallingControlChangedListenerImpl;)V
    .registers 2

    .line 65
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/entrypoints/WiFiCallingControlChangedListenerImpl$SimStateChangedReceiver;->this$0:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/entrypoints/WiFiCallingControlChangedListenerImpl;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/entrypoints/WiFiCallingControlChangedListenerImpl;Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/entrypoints/WiFiCallingControlChangedListenerImpl$SimStateChangedReceiver-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/entrypoints/WiFiCallingControlChangedListenerImpl$SimStateChangedReceiver;-><init>(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/entrypoints/WiFiCallingControlChangedListenerImpl;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 68
    const-string p1, "ss"

    invoke-virtual {p2, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 70
    const-string p2, "LOADED"

    invoke-virtual {p2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_28

    .line 71
    new-instance p1, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged;

    iget-object p2, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/entrypoints/WiFiCallingControlChangedListenerImpl$SimStateChangedReceiver;->this$0:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/entrypoints/WiFiCallingControlChangedListenerImpl;

    invoke-static {p2}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/entrypoints/WiFiCallingControlChangedListenerImpl;->-$$Nest$fgetmPolicyFieldsStorage(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/entrypoints/WiFiCallingControlChangedListenerImpl;)Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/PolicyFieldsStorage;

    move-result-object p2

    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/entrypoints/WiFiCallingControlChangedListenerImpl$SimStateChangedReceiver;->this$0:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/entrypoints/WiFiCallingControlChangedListenerImpl;

    invoke-static {v0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/entrypoints/WiFiCallingControlChangedListenerImpl;->-$$Nest$fgetmWifiCallingControl(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/entrypoints/WiFiCallingControlChangedListenerImpl;)Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControl;

    move-result-object v0

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/entrypoints/WiFiCallingControlChangedListenerImpl$SimStateChangedReceiver;->this$0:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/entrypoints/WiFiCallingControlChangedListenerImpl;

    invoke-static {p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/entrypoints/WiFiCallingControlChangedListenerImpl;->-$$Nest$fgetmLogger(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/entrypoints/WiFiCallingControlChangedListenerImpl;)Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    move-result-object p0

    invoke-direct {p1, p2, v0, p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged;-><init>(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/PolicyFieldsStorage;Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControl;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V

    .line 72
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged;->execute()V

    :cond_28
    return-void
.end method
