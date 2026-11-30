.class Lcom/android/server/wifi/WifiConfigManager$2;
.super Lcom/android/server/wifi/WifiConfigurationUtil$WifiConfigurationComparator;
.source "WifiConfigManager.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiConfigManager;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiConfigManager;)V
    .registers 2

    .line 304
    iput-object p1, p0, Lcom/android/server/wifi/WifiConfigManager$2;->this$0:Lcom/android/server/wifi/WifiConfigManager;

    invoke-direct {p0}, Lcom/android/server/wifi/WifiConfigurationUtil$WifiConfigurationComparator;-><init>()V

    return-void
.end method


# virtual methods
.method public compareNetworksWithSameStatus(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;)I
    .registers 4

    .line 307
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager$2;->this$0:Lcom/android/server/wifi/WifiConfigManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiConfigManager;->-$$Nest$fgetmLruConnectionTracker(Lcom/android/server/wifi/WifiConfigManager;)Lcom/android/server/wifi/util/LruConnectionTracker;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/util/LruConnectionTracker;->getAgeIndexOfNetwork(Landroid/net/wifi/WifiConfiguration;)I

    move-result v0

    .line 308
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigManager$2;->this$0:Lcom/android/server/wifi/WifiConfigManager;

    invoke-static {p0}, Lcom/android/server/wifi/WifiConfigManager;->-$$Nest$fgetmLruConnectionTracker(Lcom/android/server/wifi/WifiConfigManager;)Lcom/android/server/wifi/util/LruConnectionTracker;

    move-result-object p0

    invoke-virtual {p0, p2}, Lcom/android/server/wifi/util/LruConnectionTracker;->getAgeIndexOfNetwork(Landroid/net/wifi/WifiConfiguration;)I

    move-result p0

    if-eq v0, p0, :cond_1b

    .line 310
    invoke-static {v0, p0}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0

    .line 313
    :cond_1b
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object p0

    .line 314
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getSeenInLastQualifiedNetworkSelection()Z

    move-result p0

    .line 316
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object p1

    .line 317
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getSeenInLastQualifiedNetworkSelection()Z

    move-result p1

    .line 318
    invoke-static {p1, p0}, Ljava/lang/Boolean;->compare(ZZ)I

    move-result p0

    return p0
.end method
