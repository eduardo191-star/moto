.class Lcom/motorola/server/security/WiFiBlocklistController$2;
.super Landroid/net/ConnectivityManager$NetworkCallback;
.source "WiFiBlocklistController.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/security/WiFiBlocklistController;


# direct methods
.method constructor <init>(Lcom/motorola/server/security/WiFiBlocklistController;)V
    .registers 2

    .line 284
    iput-object p1, p0, Lcom/motorola/server/security/WiFiBlocklistController$2;->this$0:Lcom/motorola/server/security/WiFiBlocklistController;

    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onCapabilitiesChanged(Landroid/net/Network;Landroid/net/NetworkCapabilities;)V
    .registers 5

    .line 288
    invoke-super {p0, p1, p2}, Landroid/net/ConnectivityManager$NetworkCallback;->onCapabilitiesChanged(Landroid/net/Network;Landroid/net/NetworkCapabilities;)V

    .line 289
    invoke-static {}, Lcom/motorola/server/security/WiFiBlocklistController;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Wifi onCapabilitiesChanged"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 290
    iget-object p0, p0, Lcom/motorola/server/security/WiFiBlocklistController$2;->this$0:Lcom/motorola/server/security/WiFiBlocklistController;

    invoke-static {p0, p1, p2}, Lcom/motorola/server/security/WiFiBlocklistController;->-$$Nest$monWifiStateChange(Lcom/motorola/server/security/WiFiBlocklistController;Landroid/net/Network;Landroid/net/NetworkCapabilities;)V

    return-void
.end method

.method public onLost(Landroid/net/Network;)V
    .registers 4

    .line 294
    invoke-super {p0, p1}, Landroid/net/ConnectivityManager$NetworkCallback;->onLost(Landroid/net/Network;)V

    .line 295
    invoke-static {}, Lcom/motorola/server/security/WiFiBlocklistController;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Wifi onLost"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 296
    iget-object p0, p0, Lcom/motorola/server/security/WiFiBlocklistController$2;->this$0:Lcom/motorola/server/security/WiFiBlocklistController;

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/motorola/server/security/WiFiBlocklistController;->-$$Nest$monWifiStateChange(Lcom/motorola/server/security/WiFiBlocklistController;Landroid/net/Network;Landroid/net/NetworkCapabilities;)V

    return-void
.end method
