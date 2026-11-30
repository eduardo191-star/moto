.class Lcom/android/server/wifi/NetworkSuggestionNominator$PerAppMatchMetaInfo;
.super Ljava/lang/Object;
.source "NetworkSuggestionNominator.java"


# instance fields
.field public final networkInfos:Ljava/util/List;

.field final synthetic this$0:Lcom/android/server/wifi/NetworkSuggestionNominator;


# direct methods
.method public static synthetic $r8$lambda$M8dhIPrkHNLquz-onjiFqHoa-5w(Lcom/android/server/wifi/NetworkSuggestionNominator$PerNetworkSuggestionMatchMetaInfo;)Ljava/util/List;
    .registers 1

    .line 432
    filled-new-array {p0}, [Lcom/android/server/wifi/NetworkSuggestionNominator$PerNetworkSuggestionMatchMetaInfo;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$nFwxHHkZKHKoQFykjESKsof5uKs(Lcom/android/server/wifi/NetworkSuggestionNominator$PerNetworkSuggestionMatchMetaInfo;)Ljava/lang/Integer;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/wifi/NetworkSuggestionNominator$PerAppMatchMetaInfo;->lambda$getHighestPriorityNetworks$0(Lcom/android/server/wifi/NetworkSuggestionNominator$PerNetworkSuggestionMatchMetaInfo;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$yuq6rn-ajylcBtLcZJjQRkCsbBI(Ljava/util/List;Ljava/util/List;)Ljava/util/List;
    .registers 3

    .line 434
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 436
    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-object v0
.end method

.method private constructor <init>(Lcom/android/server/wifi/NetworkSuggestionNominator;)V
    .registers 2

    .line 408
    iput-object p1, p0, Lcom/android/server/wifi/NetworkSuggestionNominator$PerAppMatchMetaInfo;->this$0:Lcom/android/server/wifi/NetworkSuggestionNominator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 409
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/NetworkSuggestionNominator$PerAppMatchMetaInfo;->networkInfos:Ljava/util/List;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/NetworkSuggestionNominator;Lcom/android/server/wifi/NetworkSuggestionNominator-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/NetworkSuggestionNominator$PerAppMatchMetaInfo;-><init>(Lcom/android/server/wifi/NetworkSuggestionNominator;)V

    return-void
.end method

.method private static synthetic lambda$getHighestPriorityNetworks$0(Lcom/android/server/wifi/NetworkSuggestionNominator$PerNetworkSuggestionMatchMetaInfo;)Ljava/lang/Integer;
    .registers 1

    .line 431
    iget-object p0, p0, Lcom/android/server/wifi/NetworkSuggestionNominator$PerNetworkSuggestionMatchMetaInfo;->extWifiNetworkSuggestion:Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;

    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object p0, p0, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iget p0, p0, Landroid/net/wifi/WifiConfiguration;->priority:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getHighestPriorityNetworks()Ljava/util/List;
    .registers 4

    .line 428
    iget-object p0, p0, Lcom/android/server/wifi/NetworkSuggestionNominator$PerAppMatchMetaInfo;->networkInfos:Ljava/util/List;

    .line 429
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/wifi/NetworkSuggestionNominator$PerAppMatchMetaInfo$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/server/wifi/NetworkSuggestionNominator$PerAppMatchMetaInfo$$ExternalSyntheticLambda0;-><init>()V

    new-instance v1, Lcom/android/server/wifi/NetworkSuggestionNominator$PerAppMatchMetaInfo$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lcom/android/server/wifi/NetworkSuggestionNominator$PerAppMatchMetaInfo$$ExternalSyntheticLambda1;-><init>()V

    new-instance v2, Lcom/android/server/wifi/NetworkSuggestionNominator$PerAppMatchMetaInfo$$ExternalSyntheticLambda2;

    invoke-direct {v2}, Lcom/android/server/wifi/NetworkSuggestionNominator$PerAppMatchMetaInfo$$ExternalSyntheticLambda2;-><init>()V

    .line 430
    invoke-static {v0, v1, v2}, Ljava/util/stream/Collectors;->toMap(Ljava/util/function/Function;Ljava/util/function/Function;Ljava/util/function/BinaryOperator;)Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Map;

    .line 439
    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2f

    .line 440
    const-string p0, "NetworkSuggestionNominator"

    const-string v0, "Unexepectedly got empty"

    invoke-static {p0, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 441
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0

    .line 445
    :cond_2f
    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    .line 444
    invoke-static {v0}, Ljava/util/Collections;->max(Ljava/util/Collection;)Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public put(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/ScanDetail;)V
    .registers 6

    .line 417
    iget-object v0, p0, Lcom/android/server/wifi/NetworkSuggestionNominator$PerAppMatchMetaInfo;->networkInfos:Ljava/util/List;

    new-instance v1, Lcom/android/server/wifi/NetworkSuggestionNominator$PerNetworkSuggestionMatchMetaInfo;

    iget-object p0, p0, Lcom/android/server/wifi/NetworkSuggestionNominator$PerAppMatchMetaInfo;->this$0:Lcom/android/server/wifi/NetworkSuggestionNominator;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/android/server/wifi/NetworkSuggestionNominator$PerNetworkSuggestionMatchMetaInfo;-><init>(Lcom/android/server/wifi/NetworkSuggestionNominator;Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/ScanDetail;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method
