.class Lcom/android/server/wifi/InterfaceConflictManager$1;
.super Landroid/content/BroadcastReceiver;
.source "InterfaceConflictManager.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/InterfaceConflictManager;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/InterfaceConflictManager;)V
    .registers 2

    .line 114
    iput-object p1, p0, Lcom/android/server/wifi/InterfaceConflictManager$1;->this$0:Lcom/android/server/wifi/InterfaceConflictManager;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 117
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 118
    const-string v0, "android.net.wifi.p2p.CONNECTION_STATE_CHANGE"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_27

    .line 119
    const-string p1, "networkInfo"

    invoke-virtual {p2, p1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/net/NetworkInfo;

    .line 121
    invoke-virtual {p1}, Landroid/net/NetworkInfo;->getDetailedState()Landroid/net/NetworkInfo$DetailedState;

    move-result-object p1

    sget-object p2, Landroid/net/NetworkInfo$DetailedState;->CONNECTED:Landroid/net/NetworkInfo$DetailedState;

    .line 124
    iget-object p0, p0, Lcom/android/server/wifi/InterfaceConflictManager$1;->this$0:Lcom/android/server/wifi/InterfaceConflictManager;

    if-ne p1, p2, :cond_23

    const/4 p1, 0x1

    .line 122
    invoke-static {p0, p1}, Lcom/android/server/wifi/InterfaceConflictManager;->-$$Nest$fputmIsP2pConnected(Lcom/android/server/wifi/InterfaceConflictManager;Z)V

    return-void

    :cond_23
    const/4 p1, 0x0

    .line 124
    invoke-static {p0, p1}, Lcom/android/server/wifi/InterfaceConflictManager;->-$$Nest$fputmIsP2pConnected(Lcom/android/server/wifi/InterfaceConflictManager;Z)V

    :cond_27
    return-void
.end method
