.class Lcom/android/server/wifi/rtt/RttServiceImpl$4;
.super Landroid/content/BroadcastReceiver;
.source "RttServiceImpl.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/rtt/RttServiceImpl;)V
    .registers 2

    .line 422
    iput-object p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$4;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 425
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 426
    iget-object p2, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$4;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {p2}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/rtt/RttServiceImpl;)Z

    move-result p2

    if-eqz p2, :cond_1f

    .line 427
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "BroadcastReceiver: action="

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "RttServiceImpl"

    invoke-static {v0, p2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 429
    :cond_1f
    const-string p2, "android.os.action.DEVICE_IDLE_MODE_CHANGED"

    invoke-virtual {p2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3c

    .line 430
    iget-object p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$4;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmPowerManager(Lcom/android/server/wifi/rtt/RttServiceImpl;)Landroid/os/PowerManager;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/PowerManager;->isDeviceIdleMode()Z

    move-result p1

    .line 433
    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$4;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    if-eqz p1, :cond_39

    .line 431
    invoke-virtual {p0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->disable()V

    return-void

    .line 433
    :cond_39
    invoke-virtual {p0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->enableIfPossible()V

    :cond_3c
    return-void
.end method
