.class Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl$SimCardStateChangedReceiver;
.super Landroid/content/BroadcastReceiver;
.source "SimStateChangedListenerImpl.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;


# direct methods
.method private constructor <init>(Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;)V
    .registers 2

    .line 78
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl$SimCardStateChangedReceiver;->this$0:Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl$SimCardStateChangedReceiver-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl$SimCardStateChangedReceiver;-><init>(Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 9

    .line 81
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "android.intent.action.SIM_STATE_CHANGED"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_34

    .line 82
    new-instance p1, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnSimStateChanged;

    iget-object p2, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl$SimCardStateChangedReceiver;->this$0:Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;

    invoke-static {p2}, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;->-$$Nest$fgetmDataRoamingByApp(Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;)Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;

    move-result-object v1

    iget-object p2, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl$SimCardStateChangedReceiver;->this$0:Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;

    invoke-static {p2}, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;->-$$Nest$fgetmDao(Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    move-result-object v2

    iget-object p2, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl$SimCardStateChangedReceiver;->this$0:Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;

    invoke-static {p2}, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;->-$$Nest$fgetmDataRoamingChangedListener(Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;)Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;

    move-result-object v3

    iget-object p2, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl$SimCardStateChangedReceiver;->this$0:Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;

    invoke-static {p2}, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;->-$$Nest$fgetmLogger(Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;)Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    move-result-object v4

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl$SimCardStateChangedReceiver;->this$0:Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;

    invoke-static {p0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;->-$$Nest$fgetmEnhancedRoamingChangedListener(Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;)Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;

    move-result-object v5

    move-object v0, p1

    invoke-direct/range {v0 .. v5}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnSimStateChanged;-><init>(Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;)V

    .line 83
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnSimStateChanged;->execute()V

    goto :goto_60

    .line 84
    :cond_34
    const-string p1, "android.intent.action.ACTION_DEFAULT_DATA_SUBSCRIPTION_CHANGED"

    .line 85
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    .line 84
    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_60

    .line 86
    new-instance p1, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnDefaultDataSubscriptionChanged;

    iget-object p2, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl$SimCardStateChangedReceiver;->this$0:Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;

    invoke-static {p2}, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;->-$$Nest$fgetmDao(Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    move-result-object p2

    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl$SimCardStateChangedReceiver;->this$0:Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;

    invoke-static {v0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;->-$$Nest$fgetmDataRoamingChangedListener(Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;)Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;

    move-result-object v0

    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl$SimCardStateChangedReceiver;->this$0:Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;

    invoke-static {v1}, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;->-$$Nest$fgetmLogger(Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;)Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    move-result-object v1

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl$SimCardStateChangedReceiver;->this$0:Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;

    invoke-static {p0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;->-$$Nest$fgetmEnhancedRoamingChangedListener(Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;)Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;

    move-result-object p0

    invoke-direct {p1, p2, v0, v1, p0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnDefaultDataSubscriptionChanged;-><init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;)V

    .line 87
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnDefaultDataSubscriptionChanged;->execute()V

    :cond_60
    :goto_60
    return-void
.end method
