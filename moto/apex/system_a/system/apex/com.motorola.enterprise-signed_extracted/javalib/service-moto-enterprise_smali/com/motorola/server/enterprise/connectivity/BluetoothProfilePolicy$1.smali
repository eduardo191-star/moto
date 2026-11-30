.class Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy$1;
.super Landroid/content/BroadcastReceiver;
.source "BluetoothProfilePolicy.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;


# direct methods
.method constructor <init>(Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;)V
    .registers 2

    .line 63
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy$1;->this$0:Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    if-nez p2, :cond_3

    return-void

    .line 68
    :cond_3
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 70
    const-string v0, "android.bluetooth.adapter.action.STATE_CHANGED"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_39

    .line 71
    const-string p1, "android.bluetooth.adapter.extra.STATE"

    const/4 v0, -0x1

    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 73
    sget-boolean p2, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->DEBUG_LOG:Z

    if-eqz p2, :cond_30

    .line 74
    sget-object p2, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->LOG_TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setBlockedBtProfiles: Bluetooth State -> "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_30
    const/16 p2, 0xa

    if-ne p1, p2, :cond_39

    .line 78
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy$1;->this$0:Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;

    invoke-static {p0}, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->-$$Nest$mturnServicesBackOn(Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;)V

    :cond_39
    return-void
.end method
