.class Lcom/android/server/wifi/aware/WifiAwareNativeManager$1;
.super Ljava/lang/Object;
.source "WifiAwareNativeManager.java"

# interfaces
.implements Lcom/android/server/wifi/HalDeviceManager$ManagerStatusListener;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/aware/WifiAwareNativeManager;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/aware/WifiAwareNativeManager;)V
    .registers 2

    .line 99
    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager$1;->this$0:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onStatusChanged()V
    .registers 3

    .line 102
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager$1;->this$0:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    invoke-static {v0}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/aware/WifiAwareNativeManager;)Z

    move-result v0

    if-eqz v0, :cond_f

    const-string v0, "WifiAwareNativeManager"

    const-string v1, "onStatusChanged"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    :cond_f
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager$1;->this$0:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    invoke-static {v0}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->-$$Nest$fgetmHalDeviceManager(Lcom/android/server/wifi/aware/WifiAwareNativeManager;)Lcom/android/server/wifi/HalDeviceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/HalDeviceManager;->isStarted()Z

    move-result v0

    .line 108
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager$1;->this$0:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    if-eqz v0, :cond_25

    .line 106
    invoke-static {p0}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->-$$Nest$fgetmWifiAwareStateManager(Lcom/android/server/wifi/aware/WifiAwareNativeManager;)Lcom/android/server/wifi/aware/WifiAwareStateManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->tryToGetAwareCapability()V

    return-void

    .line 108
    :cond_25
    invoke-static {p0}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->-$$Nest$fgetmWifiAwareStateManager(Lcom/android/server/wifi/aware/WifiAwareNativeManager;)Lcom/android/server/wifi/aware/WifiAwareStateManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->isD2dAllowedWhenStaDisabled()Z

    move-result v0

    invoke-static {p0, v0}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->-$$Nest$mawareIsDown(Lcom/android/server/wifi/aware/WifiAwareNativeManager;Z)V

    return-void
.end method
