.class Lcom/android/server/wifi/rtt/RttServiceImpl$5;
.super Landroid/content/BroadcastReceiver;
.source "RttServiceImpl.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/rtt/RttServiceImpl;)V
    .registers 2

    .line 453
    iput-object p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$5;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 456
    iget-object p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$5;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/rtt/RttServiceImpl;)Z

    move-result p1

    if-eqz p1, :cond_1b

    .line 457
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "onReceive: MODE_CHANGED_ACTION: intent="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "RttServiceImpl"

    invoke-static {p2, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 459
    :cond_1b
    iget-object p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$5;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmWifiPermissionsUtil(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isLocationModeEnabled()Z

    move-result p1

    .line 462
    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$5;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    if-eqz p1, :cond_2d

    .line 460
    invoke-virtual {p0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->enableIfPossible()V

    return-void

    .line 462
    :cond_2d
    invoke-virtual {p0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->disable()V

    return-void
.end method
