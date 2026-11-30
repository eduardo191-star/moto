.class Lcom/android/server/wifi/WifiHealthMonitor$ModeChangeCallback;
.super Ljava/lang/Object;
.source "WifiHealthMonitor.java"

# interfaces
.implements Lcom/android/server/wifi/ActiveModeWarden$ModeChangeCallback;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiHealthMonitor;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/WifiHealthMonitor;)V
    .registers 2

    .line 131
    iput-object p1, p0, Lcom/android/server/wifi/WifiHealthMonitor$ModeChangeCallback;->this$0:Lcom/android/server/wifi/WifiHealthMonitor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiHealthMonitor;Lcom/android/server/wifi/WifiHealthMonitor-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiHealthMonitor$ModeChangeCallback;-><init>(Lcom/android/server/wifi/WifiHealthMonitor;)V

    return-void
.end method

.method private update()V
    .registers 2

    .line 148
    iget-object p0, p0, Lcom/android/server/wifi/WifiHealthMonitor$ModeChangeCallback;->this$0:Lcom/android/server/wifi/WifiHealthMonitor;

    invoke-static {p0}, Lcom/android/server/wifi/WifiHealthMonitor;->-$$Nest$fgetmActiveModeWarden(Lcom/android/server/wifi/WifiHealthMonitor;)Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/ActiveModeWarden;->getPrimaryClientModeManagerNullable()Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    invoke-static {p0, v0}, Lcom/android/server/wifi/WifiHealthMonitor;->-$$Nest$msetWifiEnabled(Lcom/android/server/wifi/WifiHealthMonitor;Z)V

    return-void
.end method


# virtual methods
.method public onActiveModeManagerAdded(Lcom/android/server/wifi/ActiveModeManager;)V
    .registers 2

    .line 134
    invoke-direct {p0}, Lcom/android/server/wifi/WifiHealthMonitor$ModeChangeCallback;->update()V

    return-void
.end method

.method public onActiveModeManagerRemoved(Lcom/android/server/wifi/ActiveModeManager;)V
    .registers 2

    .line 139
    invoke-direct {p0}, Lcom/android/server/wifi/WifiHealthMonitor$ModeChangeCallback;->update()V

    return-void
.end method

.method public onActiveModeManagerRoleChanged(Lcom/android/server/wifi/ActiveModeManager;)V
    .registers 2

    .line 144
    invoke-direct {p0}, Lcom/android/server/wifi/WifiHealthMonitor$ModeChangeCallback;->update()V

    return-void
.end method
