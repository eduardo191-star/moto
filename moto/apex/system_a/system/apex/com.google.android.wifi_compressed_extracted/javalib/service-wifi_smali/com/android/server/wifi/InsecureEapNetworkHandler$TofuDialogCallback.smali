.class Lcom/android/server/wifi/InsecureEapNetworkHandler$TofuDialogCallback;
.super Ljava/lang/Object;
.source "InsecureEapNetworkHandler.java"

# interfaces
.implements Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/InsecureEapNetworkHandler;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/InsecureEapNetworkHandler;)V
    .registers 2

    .line 681
    iput-object p1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler$TofuDialogCallback;->this$0:Lcom/android/server/wifi/InsecureEapNetworkHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancelled()V
    .registers 3

    .line 712
    iget-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler$TofuDialogCallback;->this$0:Lcom/android/server/wifi/InsecureEapNetworkHandler;

    invoke-static {v0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->-$$Nest$fgetmCurrentTofuConfig(Lcom/android/server/wifi/InsecureEapNetworkHandler;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 715
    :cond_9
    const-string v0, "InsecureEapNetworkHandler"

    const-string v1, "User input canceled"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 716
    iget-object p0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler$TofuDialogCallback;->this$0:Lcom/android/server/wifi/InsecureEapNetworkHandler;

    invoke-static {p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->-$$Nest$fgetmCurrentTofuConfig(Lcom/android/server/wifi/InsecureEapNetworkHandler;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    iget-object v0, v0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->handleReject(Ljava/lang/String;)V

    return-void
.end method

.method public onNegativeButtonClicked()V
    .registers 3

    .line 693
    iget-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler$TofuDialogCallback;->this$0:Lcom/android/server/wifi/InsecureEapNetworkHandler;

    invoke-static {v0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->-$$Nest$fgetmCurrentTofuConfig(Lcom/android/server/wifi/InsecureEapNetworkHandler;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 696
    :cond_9
    const-string v0, "InsecureEapNetworkHandler"

    const-string v1, "User rejected the server certificate"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 697
    iget-object p0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler$TofuDialogCallback;->this$0:Lcom/android/server/wifi/InsecureEapNetworkHandler;

    invoke-static {p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->-$$Nest$fgetmCurrentTofuConfig(Lcom/android/server/wifi/InsecureEapNetworkHandler;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    iget-object v0, v0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->handleReject(Ljava/lang/String;)V

    return-void
.end method

.method public onNeutralButtonClicked()V
    .registers 3

    .line 703
    iget-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler$TofuDialogCallback;->this$0:Lcom/android/server/wifi/InsecureEapNetworkHandler;

    invoke-static {v0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->-$$Nest$fgetmCurrentTofuConfig(Lcom/android/server/wifi/InsecureEapNetworkHandler;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 706
    :cond_9
    const-string v0, "InsecureEapNetworkHandler"

    const-string v1, "User input neutral"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 707
    iget-object p0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler$TofuDialogCallback;->this$0:Lcom/android/server/wifi/InsecureEapNetworkHandler;

    invoke-static {p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->-$$Nest$fgetmCurrentTofuConfig(Lcom/android/server/wifi/InsecureEapNetworkHandler;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    iget-object v0, v0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->handleReject(Ljava/lang/String;)V

    return-void
.end method

.method public onPositiveButtonClicked()V
    .registers 3

    .line 684
    iget-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler$TofuDialogCallback;->this$0:Lcom/android/server/wifi/InsecureEapNetworkHandler;

    invoke-static {v0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->-$$Nest$fgetmCurrentTofuConfig(Lcom/android/server/wifi/InsecureEapNetworkHandler;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 687
    :cond_9
    const-string v0, "InsecureEapNetworkHandler"

    const-string v1, "User accepted the server certificate"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 688
    iget-object p0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler$TofuDialogCallback;->this$0:Lcom/android/server/wifi/InsecureEapNetworkHandler;

    invoke-static {p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->-$$Nest$fgetmCurrentTofuConfig(Lcom/android/server/wifi/InsecureEapNetworkHandler;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    iget-object v0, v0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->handleAccept(Ljava/lang/String;)V

    return-void
.end method
