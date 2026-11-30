.class Lcom/android/server/wifi/AvailableNetworkNotifier$AvailableNetworkNotifierStoreData;
.super Ljava/lang/Object;
.source "AvailableNetworkNotifier.java"

# interfaces
.implements Lcom/android/server/wifi/SsidSetStoreData$DataSource;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/AvailableNetworkNotifier;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/AvailableNetworkNotifier;)V
    .registers 2

    .line 614
    iput-object p1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier$AvailableNetworkNotifierStoreData;->this$0:Lcom/android/server/wifi/AvailableNetworkNotifier;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/AvailableNetworkNotifier;Lcom/android/server/wifi/AvailableNetworkNotifier-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/AvailableNetworkNotifier$AvailableNetworkNotifierStoreData;-><init>(Lcom/android/server/wifi/AvailableNetworkNotifier;)V

    return-void
.end method


# virtual methods
.method public getSsids()Ljava/util/Set;
    .registers 2

    .line 617
    new-instance v0, Landroid/util/ArraySet;

    iget-object p0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier$AvailableNetworkNotifierStoreData;->this$0:Lcom/android/server/wifi/AvailableNetworkNotifier;

    invoke-static {p0}, Lcom/android/server/wifi/AvailableNetworkNotifier;->-$$Nest$fgetmBlocklistedSsids(Lcom/android/server/wifi/AvailableNetworkNotifier;)Ljava/util/Set;

    move-result-object p0

    invoke-direct {v0, p0}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public setSsids(Ljava/util/Set;)V
    .registers 3

    .line 622
    iget-object v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier$AvailableNetworkNotifierStoreData;->this$0:Lcom/android/server/wifi/AvailableNetworkNotifier;

    invoke-static {v0}, Lcom/android/server/wifi/AvailableNetworkNotifier;->-$$Nest$fgetmBlocklistedSsids(Lcom/android/server/wifi/AvailableNetworkNotifier;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 623
    iget-object p1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier$AvailableNetworkNotifierStoreData;->this$0:Lcom/android/server/wifi/AvailableNetworkNotifier;

    invoke-static {p1}, Lcom/android/server/wifi/AvailableNetworkNotifier;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/AvailableNetworkNotifier;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object p1

    iget-object v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier$AvailableNetworkNotifierStoreData;->this$0:Lcom/android/server/wifi/AvailableNetworkNotifier;

    invoke-static {v0}, Lcom/android/server/wifi/AvailableNetworkNotifier;->-$$Nest$fgetmTag(Lcom/android/server/wifi/AvailableNetworkNotifier;)Ljava/lang/String;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier$AvailableNetworkNotifierStoreData;->this$0:Lcom/android/server/wifi/AvailableNetworkNotifier;

    invoke-static {p0}, Lcom/android/server/wifi/AvailableNetworkNotifier;->-$$Nest$fgetmBlocklistedSsids(Lcom/android/server/wifi/AvailableNetworkNotifier;)Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->size()I

    move-result p0

    invoke-virtual {p1, v0, p0}, Lcom/android/server/wifi/WifiMetrics;->setNetworkRecommenderBlocklistSize(Ljava/lang/String;I)V

    return-void
.end method
