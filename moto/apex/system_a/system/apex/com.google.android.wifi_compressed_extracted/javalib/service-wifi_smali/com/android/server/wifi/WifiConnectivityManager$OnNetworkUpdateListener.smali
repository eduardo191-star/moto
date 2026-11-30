.class Lcom/android/server/wifi/WifiConnectivityManager$OnNetworkUpdateListener;
.super Ljava/lang/Object;
.source "WifiConnectivityManager.java"

# interfaces
.implements Lcom/android/server/wifi/WifiConfigManager$OnNetworkUpdateListener;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiConnectivityManager;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/WifiConnectivityManager;)V
    .registers 2

    .line 1442
    iput-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiConnectivityManager;Lcom/android/server/wifi/WifiConnectivityManager-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager$OnNetworkUpdateListener;-><init>(Lcom/android/server/wifi/WifiConnectivityManager;)V

    return-void
.end method


# virtual methods
.method public onNetworkAdded(Landroid/net/wifi/WifiConfiguration;)V
    .registers 2

    .line 1446
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$mtriggerScanOnNetworkChanges(Lcom/android/server/wifi/WifiConnectivityManager;)V

    return-void
.end method

.method public onNetworkEnabled(Landroid/net/wifi/WifiConfiguration;)V
    .registers 2

    .line 1450
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$mtriggerScanOnNetworkChanges(Lcom/android/server/wifi/WifiConnectivityManager;)V

    return-void
.end method

.method public onNetworkPermanentlyDisabled(Landroid/net/wifi/WifiConfiguration;I)V
    .registers 3

    .line 1464
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$mtriggerScanOnNetworkChanges(Lcom/android/server/wifi/WifiConnectivityManager;)V

    return-void
.end method

.method public onNetworkRemoved(Landroid/net/wifi/WifiConfiguration;)V
    .registers 2

    .line 1454
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$mtriggerScanOnNetworkChanges(Lcom/android/server/wifi/WifiConnectivityManager;)V

    return-void
.end method

.method public onNetworkUpdated(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;Z)V
    .registers 4

    .line 1459
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$mtriggerScanOnNetworkChanges(Lcom/android/server/wifi/WifiConnectivityManager;)V

    return-void
.end method
