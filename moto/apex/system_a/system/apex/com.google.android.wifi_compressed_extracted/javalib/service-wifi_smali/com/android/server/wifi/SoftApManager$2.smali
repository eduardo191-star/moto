.class Lcom/android/server/wifi/SoftApManager$2;
.super Ljava/lang/Object;
.source "SoftApManager.java"

# interfaces
.implements Lcom/android/server/wifi/WifiNative$SoftApHalCallback;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/SoftApManager;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/SoftApManager;)V
    .registers 2

    .line 324
    iput-object p1, p0, Lcom/android/server/wifi/SoftApManager$2;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConnectedClientsChanged(Ljava/lang/String;Landroid/net/MacAddress;ZI)V
    .registers 6

    if-eqz p2, :cond_1c

    .line 365
    new-instance v0, Landroid/net/wifi/WifiClient;

    if-eqz p1, :cond_7

    goto :goto_d

    .line 366
    :cond_7
    iget-object p1, p0, Lcom/android/server/wifi/SoftApManager$2;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {p1}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmApInterfaceName(Lcom/android/server/wifi/SoftApManager;)Ljava/lang/String;

    move-result-object p1

    :goto_d
    invoke-direct {v0, p2, p1, p4}, Landroid/net/wifi/WifiClient;-><init>(Landroid/net/MacAddress;Ljava/lang/String;I)V

    .line 367
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager$2;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {p0}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmStateMachine(Lcom/android/server/wifi/SoftApManager;)Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    move-result-object p0

    const/4 p1, 0x4

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p3, p2, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(IIILjava/lang/Object;)V

    return-void

    .line 370
    :cond_1c
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager$2;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {p0}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$mgetTag(Lcom/android/server/wifi/SoftApManager;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "onConnectedClientsChanged: Invalid type returned"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onFailure()V
    .registers 2

    .line 327
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager$2;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {p0}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmStateMachine(Lcom/android/server/wifi/SoftApManager;)Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    move-result-object p0

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(I)V

    return-void
.end method

.method public onInfoChanged(Ljava/lang/String;IIILandroid/net/MacAddress;Landroid/net/MacAddress;Ljava/util/List;)V
    .registers 9

    .line 342
    new-instance v0, Landroid/net/wifi/SoftApInfo;

    invoke-direct {v0}, Landroid/net/wifi/SoftApInfo;-><init>()V

    .line 343
    invoke-virtual {v0, p2}, Landroid/net/wifi/SoftApInfo;->setFrequency(I)V

    .line 344
    invoke-virtual {v0, p3}, Landroid/net/wifi/SoftApInfo;->setBandwidth(I)V

    .line 345
    invoke-virtual {v0, p4}, Landroid/net/wifi/SoftApInfo;->setWifiStandard(I)V

    if-eqz p5, :cond_13

    .line 347
    invoke-virtual {v0, p5}, Landroid/net/wifi/SoftApInfo;->setBssid(Landroid/net/MacAddress;)V

    :cond_13
    if-eqz p6, :cond_18

    .line 350
    invoke-virtual {v0, p6}, Landroid/net/wifi/SoftApInfo;->setMldAddress(Landroid/net/MacAddress;)V

    :cond_18
    if-eqz p1, :cond_1b

    goto :goto_21

    .line 353
    :cond_1b
    iget-object p1, p0, Lcom/android/server/wifi/SoftApManager$2;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {p1}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmApInterfaceName(Lcom/android/server/wifi/SoftApManager;)Ljava/lang/String;

    move-result-object p1

    .line 352
    :goto_21
    invoke-virtual {v0, p1}, Landroid/net/wifi/SoftApInfo;->setApInstanceIdentifier(Ljava/lang/String;)V

    .line 354
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result p1

    if-eqz p1, :cond_35

    if-eqz p7, :cond_35

    invoke-interface {p7}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_35

    .line 355
    invoke-virtual {v0, p7}, Landroid/net/wifi/SoftApInfo;->setVendorData(Ljava/util/List;)V

    .line 357
    :cond_35
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager$2;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {p0}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmStateMachine(Lcom/android/server/wifi/SoftApManager;)Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    move-result-object p0

    const/16 p1, 0x9

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2, p2, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(IIILjava/lang/Object;)V

    return-void
.end method

.method public onInstanceFailure(Ljava/lang/String;)V
    .registers 3

    .line 332
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager$2;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {p0}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmStateMachine(Lcom/android/server/wifi/SoftApManager;)Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    move-result-object p0

    const/4 v0, 0x2

    invoke-virtual {p0, v0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(ILjava/lang/Object;)V

    return-void
.end method
