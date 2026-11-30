.class Lcom/android/server/wifi/WifiShellCommand$16;
.super Landroid/net/wifi/aware/DiscoverySessionCallback;
.source "WifiShellCommand.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiShellCommand;

.field final synthetic val$bootMethods:Ljava/lang/String;

.field final synthetic val$pairingEnabled:Z

.field final synthetic val$pairingPw:Ljava/lang/String;


# direct methods
.method public static synthetic $r8$lambda$64UFE1EK2rxpp2Zc6FODsGy8z0w(Ljava/lang/String;)V
    .registers 5

    .line 2777
    invoke-static {}, Lcom/android/server/wifi/WifiShellCommand;->-$$Nest$sfgetsDiscoverySession()Landroid/net/wifi/aware/DiscoverySession;

    move-result-object v0

    invoke-static {}, Lcom/android/server/wifi/WifiShellCommand;->-$$Nest$sfgetsPeerHandle()Landroid/net/wifi/aware/PeerHandle;

    move-result-object v1

    const-string v2, "test"

    const/16 v3, 0x10

    .line 2778
    invoke-virtual {v0, v1, v2, v3, p0}, Landroid/net/wifi/aware/DiscoverySession;->initiatePairingRequest(Landroid/net/wifi/aware/PeerHandle;Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/WifiShellCommand;ZLjava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 2741
    iput-object p1, p0, Lcom/android/server/wifi/WifiShellCommand$16;->this$0:Lcom/android/server/wifi/WifiShellCommand;

    iput-boolean p2, p0, Lcom/android/server/wifi/WifiShellCommand$16;->val$pairingEnabled:Z

    iput-object p3, p0, Lcom/android/server/wifi/WifiShellCommand$16;->val$bootMethods:Ljava/lang/String;

    iput-object p4, p0, Lcom/android/server/wifi/WifiShellCommand$16;->val$pairingPw:Ljava/lang/String;

    invoke-direct {p0}, Landroid/net/wifi/aware/DiscoverySessionCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onBootstrappingSucceeded(Landroid/net/wifi/aware/PeerHandle;I)V
    .registers 4

    .line 2772
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget p1, p1, Landroid/net/wifi/aware/PeerHandle;->peerId:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " onBootstrappingSucceeded: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "ShellCommand"

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2774
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result p1

    if-nez p1, :cond_22

    return-void

    .line 2777
    :cond_22
    iget-object p1, p0, Lcom/android/server/wifi/WifiShellCommand$16;->this$0:Lcom/android/server/wifi/WifiShellCommand;

    invoke-static {p1}, Lcom/android/server/wifi/WifiShellCommand;->-$$Nest$fgetmWifiThreadRunner(Lcom/android/server/wifi/WifiShellCommand;)Lcom/android/server/wifi/WifiThreadRunner;

    move-result-object p1

    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand$16;->val$pairingPw:Ljava/lang/String;

    new-instance p2, Lcom/android/server/wifi/WifiShellCommand$16$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lcom/android/server/wifi/WifiShellCommand$16$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onMessageReceived(Landroid/net/wifi/aware/PeerHandle;[B)V
    .registers 3

    .line 2786
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, p2}, Ljava/lang/String;-><init>([B)V

    const-string p2, "onMessageReceived: "

    invoke-virtual {p2, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p2, "ShellCommand"

    invoke-static {p2, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2788
    invoke-static {p1}, Lcom/android/server/wifi/WifiShellCommand;->-$$Nest$sfputsPeerHandle(Landroid/net/wifi/aware/PeerHandle;)V

    return-void
.end method

.method public onPairingSetupSucceeded(Landroid/net/wifi/aware/PeerHandle;Ljava/lang/String;)V
    .registers 3

    .line 2761
    const-string p0, "ShellCommand"

    const-string p1, "onPairingSetupSucceeded"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onPairingVerificationSucceed(Landroid/net/wifi/aware/PeerHandle;Ljava/lang/String;)V
    .registers 3

    .line 2767
    const-string p0, "ShellCommand"

    const-string p1, "onPairingVerificationSucceed"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onServiceDiscovered(Landroid/net/wifi/aware/ServiceDiscoveryInfo;)V
    .registers 4

    .line 2749
    invoke-virtual {p1}, Landroid/net/wifi/aware/ServiceDiscoveryInfo;->getPeerHandle()Landroid/net/wifi/aware/PeerHandle;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/wifi/WifiShellCommand;->-$$Nest$sfputsPeerHandle(Landroid/net/wifi/aware/PeerHandle;)V

    .line 2750
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onServiceDiscovered "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/android/server/wifi/WifiShellCommand;->-$$Nest$sfgetsPeerHandle()Landroid/net/wifi/aware/PeerHandle;

    move-result-object v1

    iget v1, v1, Landroid/net/wifi/aware/PeerHandle;->peerId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ShellCommand"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2751
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiShellCommand$16;->val$pairingEnabled:Z

    if-eqz v0, :cond_41

    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-eqz v0, :cond_41

    .line 2752
    invoke-virtual {p1}, Landroid/net/wifi/aware/ServiceDiscoveryInfo;->getPairedAlias()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_41

    .line 2753
    invoke-static {}, Lcom/android/server/wifi/WifiShellCommand;->-$$Nest$sfgetsDiscoverySession()Landroid/net/wifi/aware/DiscoverySession;

    move-result-object p1

    invoke-static {}, Lcom/android/server/wifi/WifiShellCommand;->-$$Nest$sfgetsPeerHandle()Landroid/net/wifi/aware/PeerHandle;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand$16;->val$bootMethods:Ljava/lang/String;

    .line 2755
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    .line 2753
    invoke-virtual {p1, v0, p0}, Landroid/net/wifi/aware/DiscoverySession;->initiateBootstrappingRequest(Landroid/net/wifi/aware/PeerHandle;I)V

    :cond_41
    return-void
.end method

.method public onSubscribeStarted(Landroid/net/wifi/aware/SubscribeDiscoverySession;)V
    .registers 3

    .line 2744
    const-string p0, "ShellCommand"

    const-string v0, "onSubscribeStarted"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2745
    invoke-static {p1}, Lcom/android/server/wifi/WifiShellCommand;->-$$Nest$sfputsDiscoverySession(Landroid/net/wifi/aware/DiscoverySession;)V

    return-void
.end method
