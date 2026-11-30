.class Lcom/android/server/wifi/WifiShellCommand$15;
.super Landroid/net/wifi/aware/DiscoverySessionCallback;
.source "WifiShellCommand.java"


# instance fields
.field final synthetic val$pairingPw:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiShellCommand;Ljava/lang/String;)V
    .registers 3

    .line 2670
    iput-object p2, p0, Lcom/android/server/wifi/WifiShellCommand$15;->val$pairingPw:Ljava/lang/String;

    invoke-direct {p0}, Landroid/net/wifi/aware/DiscoverySessionCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onBootstrappingSucceeded(Landroid/net/wifi/aware/PeerHandle;I)V
    .registers 3

    .line 2703
    invoke-static {p1}, Lcom/android/server/wifi/WifiShellCommand;->-$$Nest$sfputsPeerHandle(Landroid/net/wifi/aware/PeerHandle;)V

    .line 2704
    const-string p0, "ShellCommand"

    const-string p1, "onBootstrappingSucceeded"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onPairingSetupRequestReceived(Landroid/net/wifi/aware/PeerHandle;I)V
    .registers 10

    .line 2680
    const-string v0, "ShellCommand"

    const-string v1, "onPairingSetupRequestReceived"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2681
    invoke-static {p1}, Lcom/android/server/wifi/WifiShellCommand;->-$$Nest$sfputsPeerHandle(Landroid/net/wifi/aware/PeerHandle;)V

    .line 2682
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 2683
    invoke-static {}, Lcom/android/server/wifi/WifiShellCommand;->-$$Nest$sfgetsDiscoverySession()Landroid/net/wifi/aware/DiscoverySession;

    move-result-object v1

    const/16 v5, 0x10

    iget-object v6, p0, Lcom/android/server/wifi/WifiShellCommand$15;->val$pairingPw:Ljava/lang/String;

    const-string v4, "test"

    move-object v3, p1

    move v2, p2

    invoke-virtual/range {v1 .. v6}, Landroid/net/wifi/aware/DiscoverySession;->acceptPairingRequest(ILandroid/net/wifi/aware/PeerHandle;Ljava/lang/String;ILjava/lang/String;)V

    :cond_1f
    return-void
.end method

.method public onPairingSetupSucceeded(Landroid/net/wifi/aware/PeerHandle;Ljava/lang/String;)V
    .registers 3

    .line 2693
    const-string p0, "ShellCommand"

    const-string p1, "onPairingSetupSucceeded"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onPairingVerificationSucceed(Landroid/net/wifi/aware/PeerHandle;Ljava/lang/String;)V
    .registers 3

    .line 2698
    const-string p0, "ShellCommand"

    const-string p1, "onPairingVerificationSucceed"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onPublishStarted(Landroid/net/wifi/aware/PublishDiscoverySession;)V
    .registers 3

    .line 2674
    const-string p0, "ShellCommand"

    const-string v0, "onPublishStarted"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2675
    invoke-static {p1}, Lcom/android/server/wifi/WifiShellCommand;->-$$Nest$sfputsDiscoverySession(Landroid/net/wifi/aware/DiscoverySession;)V

    return-void
.end method
