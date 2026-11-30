.class Lcom/android/server/wifi/aware/WifiAwareStateManager$1;
.super Landroid/content/BroadcastReceiver;
.source "WifiAwareStateManager.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;


# direct methods
.method public static synthetic $r8$lambda$Lh3KUs7P0Sr8SUFlQ3x_mL8pX-Q(Lcom/android/server/wifi/aware/WifiAwareStateManager$1;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager$1;->lambda$onReceive$1()V

    return-void
.end method

.method public static synthetic $r8$lambda$nT66q6xo9vUzQ04N2Ce_ftAW8V0(Lcom/android/server/wifi/aware/WifiAwareStateManager$1;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager$1;->lambda$onReceive$0()V

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/aware/WifiAwareStateManager;)V
    .registers 2

    .line 741
    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$1;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method private synthetic lambda$onReceive$0()V
    .registers 1

    .line 750
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$1;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->reconfigure()V

    return-void
.end method

.method private synthetic lambda$onReceive$1()V
    .registers 1

    .line 754
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$1;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->reconfigure()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 744
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 745
    iget-object p2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$1;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Z

    move-result p2

    if-eqz p2, :cond_1f

    .line 746
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "BroadcastReceiver: action="

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "WifiAwareStateManager"

    invoke-static {v0, p2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 748
    :cond_1f
    const-string p2, "android.intent.action.SCREEN_ON"

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_2f

    const-string p2, "android.intent.action.SCREEN_OFF"

    .line 749
    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3d

    .line 750
    :cond_2f
    iget-object p2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$1;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmHandler(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Landroid/os/Handler;

    move-result-object p2

    new-instance v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$1$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager$1$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/aware/WifiAwareStateManager$1;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 753
    :cond_3d
    const-string p2, "android.os.action.DEVICE_IDLE_MODE_CHANGED"

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_53

    .line 754
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$1;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmHandler(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcom/android/server/wifi/aware/WifiAwareStateManager$1$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager$1$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/aware/WifiAwareStateManager$1;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_53
    return-void
.end method
