.class Lcom/mediatek/server/display/MtkWifiDisplayController$3;
.super Landroid/content/BroadcastReceiver;
.source "MtkWifiDisplayController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/server/display/MtkWifiDisplayController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mediatek/server/display/MtkWifiDisplayController;


# direct methods
.method constructor <init>(Lcom/mediatek/server/display/MtkWifiDisplayController;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/server/display/MtkWifiDisplayController;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 257
    iput-object p1, p0, Lcom/mediatek/server/display/MtkWifiDisplayController$3;->this$0:Lcom/mediatek/server/display/MtkWifiDisplayController;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 14
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 260
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 263
    .local v0, "action":Ljava/lang/String;
    const-string v1, "android.net.wifi.STATE_CHANGE"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8e

    .line 264
    const-string v1, "networkInfo"

    invoke-virtual {p2, v1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Landroid/net/NetworkInfo;

    .line 269
    .local v1, "info":Landroid/net/NetworkInfo;
    iget-object v2, p0, Lcom/mediatek/server/display/MtkWifiDisplayController$3;->this$0:Lcom/mediatek/server/display/MtkWifiDisplayController;

    invoke-static {v2}, Lcom/mediatek/server/display/MtkWifiDisplayController;->-$$Nest$fgetmController(Lcom/mediatek/server/display/MtkWifiDisplayController;)Lcom/android/server/display/WifiDisplayController;

    move-result-object v2

    iget-object v2, v2, Lcom/android/server/display/WifiDisplayController;->mConnectedDevice:Landroid/net/wifi/p2p/WifiP2pDevice;

    if-eqz v2, :cond_8e

    .line 270
    invoke-virtual {v1}, Landroid/net/NetworkInfo;->getState()Landroid/net/NetworkInfo$State;

    move-result-object v2

    .line 271
    .local v2, "state":Landroid/net/NetworkInfo$State;
    sget-object v3, Landroid/net/NetworkInfo$State;->DISCONNECTED:Landroid/net/NetworkInfo$State;

    const-string v4, "MtkWifiDisplayController"

    const/4 v5, 0x1

    if-ne v2, v3, :cond_6b

    iget-object v3, p0, Lcom/mediatek/server/display/MtkWifiDisplayController$3;->this$0:Lcom/mediatek/server/display/MtkWifiDisplayController;

    iget-boolean v3, v3, Lcom/mediatek/server/display/MtkWifiDisplayController;->mStopWifiScan:Z

    if-ne v3, v5, :cond_6b

    .line 272
    const-string v3, "Resume WiFi scan/reconnect if WiFi is disconnected"

    invoke-static {v4, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 273
    iget-object v3, p0, Lcom/mediatek/server/display/MtkWifiDisplayController$3;->this$0:Lcom/mediatek/server/display/MtkWifiDisplayController;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Lcom/mediatek/server/display/MtkWifiDisplayController;->stopWifiScan(Z)V

    .line 274
    iget-object v3, p0, Lcom/mediatek/server/display/MtkWifiDisplayController$3;->this$0:Lcom/mediatek/server/display/MtkWifiDisplayController;

    invoke-static {v3}, Lcom/mediatek/server/display/MtkWifiDisplayController;->-$$Nest$fgetmAlarmManager(Lcom/mediatek/server/display/MtkWifiDisplayController;)Landroid/app/AlarmManager;

    move-result-object v3

    iget-object v4, p0, Lcom/mediatek/server/display/MtkWifiDisplayController$3;->this$0:Lcom/mediatek/server/display/MtkWifiDisplayController;

    invoke-static {v4}, Lcom/mediatek/server/display/MtkWifiDisplayController;->-$$Nest$fgetmWifiScanTimerListener(Lcom/mediatek/server/display/MtkWifiDisplayController;)Landroid/app/AlarmManager$OnAlarmListener;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/app/AlarmManager;->cancel(Landroid/app/AlarmManager$OnAlarmListener;)V

    .line 275
    iget-object v3, p0, Lcom/mediatek/server/display/MtkWifiDisplayController$3;->this$0:Lcom/mediatek/server/display/MtkWifiDisplayController;

    invoke-static {v3}, Lcom/mediatek/server/display/MtkWifiDisplayController;->-$$Nest$fgetmAlarmManager(Lcom/mediatek/server/display/MtkWifiDisplayController;)Landroid/app/AlarmManager;

    move-result-object v4

    .line 276
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    const-wide/32 v7, 0x186a0

    add-long v6, v5, v7

    iget-object v3, p0, Lcom/mediatek/server/display/MtkWifiDisplayController$3;->this$0:Lcom/mediatek/server/display/MtkWifiDisplayController;

    invoke-static {v3}, Lcom/mediatek/server/display/MtkWifiDisplayController;->-$$Nest$fgetmWifiScanTimerListener(Lcom/mediatek/server/display/MtkWifiDisplayController;)Landroid/app/AlarmManager$OnAlarmListener;

    move-result-object v9

    iget-object v3, p0, Lcom/mediatek/server/display/MtkWifiDisplayController$3;->this$0:Lcom/mediatek/server/display/MtkWifiDisplayController;

    invoke-static {v3}, Lcom/mediatek/server/display/MtkWifiDisplayController;->-$$Nest$fgetmHandler(Lcom/mediatek/server/display/MtkWifiDisplayController;)Landroid/os/Handler;

    move-result-object v10

    .line 275
    const/4 v5, 0x2

    const-string v8, "Set WiFi scan timer"

    invoke-virtual/range {v4 .. v10}, Landroid/app/AlarmManager;->set(IJLjava/lang/String;Landroid/app/AlarmManager$OnAlarmListener;Landroid/os/Handler;)V

    goto :goto_8e

    .line 279
    :cond_6b
    sget-object v3, Landroid/net/NetworkInfo$State;->CONNECTED:Landroid/net/NetworkInfo$State;

    if-ne v2, v3, :cond_8e

    iget-object v3, p0, Lcom/mediatek/server/display/MtkWifiDisplayController$3;->this$0:Lcom/mediatek/server/display/MtkWifiDisplayController;

    iget-boolean v3, v3, Lcom/mediatek/server/display/MtkWifiDisplayController;->mStopWifiScan:Z

    if-nez v3, :cond_8e

    .line 280
    const-string v3, "Stop WiFi scan/reconnect if WiFi is connected"

    invoke-static {v4, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 281
    iget-object v3, p0, Lcom/mediatek/server/display/MtkWifiDisplayController$3;->this$0:Lcom/mediatek/server/display/MtkWifiDisplayController;

    invoke-static {v3}, Lcom/mediatek/server/display/MtkWifiDisplayController;->-$$Nest$fgetmAlarmManager(Lcom/mediatek/server/display/MtkWifiDisplayController;)Landroid/app/AlarmManager;

    move-result-object v3

    iget-object v4, p0, Lcom/mediatek/server/display/MtkWifiDisplayController$3;->this$0:Lcom/mediatek/server/display/MtkWifiDisplayController;

    invoke-static {v4}, Lcom/mediatek/server/display/MtkWifiDisplayController;->-$$Nest$fgetmWifiScanTimerListener(Lcom/mediatek/server/display/MtkWifiDisplayController;)Landroid/app/AlarmManager$OnAlarmListener;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/app/AlarmManager;->cancel(Landroid/app/AlarmManager$OnAlarmListener;)V

    .line 282
    iget-object v3, p0, Lcom/mediatek/server/display/MtkWifiDisplayController$3;->this$0:Lcom/mediatek/server/display/MtkWifiDisplayController;

    invoke-virtual {v3, v5}, Lcom/mediatek/server/display/MtkWifiDisplayController;->stopWifiScan(Z)V

    .line 286
    .end local v1    # "info":Landroid/net/NetworkInfo;
    .end local v2    # "state":Landroid/net/NetworkInfo$State;
    :cond_8e
    :goto_8e
    return-void
.end method
