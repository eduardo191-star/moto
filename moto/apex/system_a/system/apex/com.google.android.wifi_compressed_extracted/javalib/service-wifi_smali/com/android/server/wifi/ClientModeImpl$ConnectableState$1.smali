.class Lcom/android/server/wifi/ClientModeImpl$ConnectableState$1;
.super Ljava/lang/Object;
.source "ClientModeImpl.java"

# interfaces
.implements Lcom/android/server/wifi/WifiDeviceStateChangeManager$StateChangeCallback;


# instance fields
.field final synthetic this$1:Lcom/android/server/wifi/ClientModeImpl$ConnectableState;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/ClientModeImpl$ConnectableState;)V
    .registers 2

    .line 4970
    iput-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState$1;->this$1:Lcom/android/server/wifi/ClientModeImpl$ConnectableState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScreenStateChanged(Z)V
    .registers 3

    .line 4976
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState$1;->this$1:Lcom/android/server/wifi/ClientModeImpl$ConnectableState;

    const v0, 0x2005f

    if-eqz p1, :cond_e

    .line 4974
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/4 p1, 0x1

    invoke-virtual {p0, v0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(II)V

    return-void

    .line 4976
    :cond_e
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/4 p1, 0x0

    invoke-virtual {p0, v0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(II)V

    return-void
.end method
