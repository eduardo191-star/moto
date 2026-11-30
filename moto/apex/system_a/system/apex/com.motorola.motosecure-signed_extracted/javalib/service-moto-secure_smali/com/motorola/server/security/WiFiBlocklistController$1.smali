.class Lcom/motorola/server/security/WiFiBlocklistController$1;
.super Landroid/net/ConnectivityManager$NetworkCallback;
.source "WiFiBlocklistController.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/security/WiFiBlocklistController;


# direct methods
.method constructor <init>(Lcom/motorola/server/security/WiFiBlocklistController;)V
    .registers 2

    .line 262
    iput-object p1, p0, Lcom/motorola/server/security/WiFiBlocklistController$1;->this$0:Lcom/motorola/server/security/WiFiBlocklistController;

    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onCapabilitiesChanged(Landroid/net/Network;Landroid/net/NetworkCapabilities;)V
    .registers 5

    .line 266
    invoke-super {p0, p1, p2}, Landroid/net/ConnectivityManager$NetworkCallback;->onCapabilitiesChanged(Landroid/net/Network;Landroid/net/NetworkCapabilities;)V

    .line 267
    invoke-static {}, Lcom/motorola/server/security/WiFiBlocklistController;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Default net onCapabilitiesChanged"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    .line 268
    invoke-virtual {p2, v0}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 269
    iget-object v0, p0, Lcom/motorola/server/security/WiFiBlocklistController$1;->this$0:Lcom/motorola/server/security/WiFiBlocklistController;

    invoke-static {v0, p1, p2}, Lcom/motorola/server/security/WiFiBlocklistController;->-$$Nest$monWifiStateChange(Lcom/motorola/server/security/WiFiBlocklistController;Landroid/net/Network;Landroid/net/NetworkCapabilities;)V

    .line 272
    :cond_18
    iget-object p0, p0, Lcom/motorola/server/security/WiFiBlocklistController$1;->this$0:Lcom/motorola/server/security/WiFiBlocklistController;

    invoke-static {p0, p1}, Lcom/motorola/server/security/WiFiBlocklistController;->-$$Nest$mupdateDefaultNet(Lcom/motorola/server/security/WiFiBlocklistController;Landroid/net/Network;)V

    return-void
.end method

.method public onLost(Landroid/net/Network;)V
    .registers 4

    .line 277
    invoke-super {p0, p1}, Landroid/net/ConnectivityManager$NetworkCallback;->onLost(Landroid/net/Network;)V

    .line 278
    invoke-static {}, Lcom/motorola/server/security/WiFiBlocklistController;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Default net onLost"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 280
    iget-object p0, p0, Lcom/motorola/server/security/WiFiBlocklistController$1;->this$0:Lcom/motorola/server/security/WiFiBlocklistController;

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/motorola/server/security/WiFiBlocklistController;->-$$Nest$monWifiStateChange(Lcom/motorola/server/security/WiFiBlocklistController;Landroid/net/Network;Landroid/net/NetworkCapabilities;)V

    return-void
.end method
