.class Lcom/android/server/wifi/WifiPseudonymManager$1;
.super Landroid/net/ConnectivityManager$NetworkCallback;
.source "WifiPseudonymManager.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiPseudonymManager;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiPseudonymManager;)V
    .registers 2

    .line 118
    iput-object p1, p0, Lcom/android/server/wifi/WifiPseudonymManager$1;->this$0:Lcom/android/server/wifi/WifiPseudonymManager;

    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onCapabilitiesChanged(Landroid/net/Network;Landroid/net/NetworkCapabilities;)V
    .registers 3

    const/16 p1, 0xc

    .line 122
    invoke-virtual {p2, p1}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result p1

    if-eqz p1, :cond_2e

    const/16 p1, 0x10

    .line 123
    invoke-virtual {p2, p1}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result p1

    if-eqz p1, :cond_2e

    .line 124
    iget-object p1, p0, Lcom/android/server/wifi/WifiPseudonymManager$1;->this$0:Lcom/android/server/wifi/WifiPseudonymManager;

    invoke-static {p1}, Lcom/android/server/wifi/WifiPseudonymManager;->-$$Nest$mretrieveAllNeededOobPseudonym(Lcom/android/server/wifi/WifiPseudonymManager;)V

    .line 125
    iget-object p1, p0, Lcom/android/server/wifi/WifiPseudonymManager$1;->this$0:Lcom/android/server/wifi/WifiPseudonymManager;

    invoke-static {p1}, Lcom/android/server/wifi/WifiPseudonymManager;->-$$Nest$fgetmWifiContext(Lcom/android/server/wifi/WifiPseudonymManager;)Landroid/net/wifi/WifiContext;

    move-result-object p1

    const-class p2, Landroid/net/ConnectivityManager;

    invoke-virtual {p1, p2}, Landroid/net/wifi/WifiContext;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/ConnectivityManager;

    if-eqz p1, :cond_2e

    .line 128
    iget-object p0, p0, Lcom/android/server/wifi/WifiPseudonymManager$1;->this$0:Lcom/android/server/wifi/WifiPseudonymManager;

    invoke-static {p0}, Lcom/android/server/wifi/WifiPseudonymManager;->-$$Nest$fgetmNetworkCallback(Lcom/android/server/wifi/WifiPseudonymManager;)Landroid/net/ConnectivityManager$NetworkCallback;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/net/ConnectivityManager;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V

    :cond_2e
    return-void
.end method
