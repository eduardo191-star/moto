.class Lcom/android/server/wifi/WifiDeviceStateChangeManager$1;
.super Ljava/lang/Object;
.source "WifiDeviceStateChangeManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiDeviceStateChangeManager;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiDeviceStateChangeManager;)V
    .registers 2

    .line 90
    iput-object p1, p0, Lcom/android/server/wifi/WifiDeviceStateChangeManager$1;->this$0:Lcom/android/server/wifi/WifiDeviceStateChangeManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 93
    iget-object v0, p0, Lcom/android/server/wifi/WifiDeviceStateChangeManager$1;->this$0:Lcom/android/server/wifi/WifiDeviceStateChangeManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->-$$Nest$fgetmPowerManager(Lcom/android/server/wifi/WifiDeviceStateChangeManager;)Landroid/os/PowerManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/PowerManager;->isInteractive()Z

    move-result v0

    .line 94
    iget-object v1, p0, Lcom/android/server/wifi/WifiDeviceStateChangeManager$1;->this$0:Lcom/android/server/wifi/WifiDeviceStateChangeManager;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ljava/time/ZoneId;->systemDefault()Ljava/time/ZoneId;

    move-result-object v3

    invoke-static {v3}, Ljava/time/LocalDateTime;->now(Ljava/time/ZoneId;)Ljava/time/LocalDateTime;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " - screenOn="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->-$$Nest$fputmLastActiveScreenStateQuery(Lcom/android/server/wifi/WifiDeviceStateChangeManager;Ljava/lang/String;)V

    .line 96
    iget-object v1, p0, Lcom/android/server/wifi/WifiDeviceStateChangeManager$1;->this$0:Lcom/android/server/wifi/WifiDeviceStateChangeManager;

    invoke-static {v1}, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->-$$Nest$fgetmLastScreenOn(Lcom/android/server/wifi/WifiDeviceStateChangeManager;)Z

    move-result v1

    .line 102
    iget-object p0, p0, Lcom/android/server/wifi/WifiDeviceStateChangeManager$1;->this$0:Lcom/android/server/wifi/WifiDeviceStateChangeManager;

    if-eq v0, v1, :cond_39

    .line 98
    invoke-static {p0, v0}, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->-$$Nest$mhandleScreenStateChanged(Lcom/android/server/wifi/WifiDeviceStateChangeManager;Z)V

    return-void

    .line 102
    :cond_39
    invoke-static {p0, v0}, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->-$$Nest$mmaybeScheduleDelayedScreenStateQuery(Lcom/android/server/wifi/WifiDeviceStateChangeManager;Z)V

    return-void
.end method
