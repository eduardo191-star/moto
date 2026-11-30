.class Lcom/android/server/wifi/NetworkSuggestionNominator$MatchMetaInfo;
.super Ljava/lang/Object;
.source "NetworkSuggestionNominator.java"


# instance fields
.field private mAppInfos:Landroid/util/SparseArray;

.field final synthetic this$0:Lcom/android/server/wifi/NetworkSuggestionNominator;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/NetworkSuggestionNominator;)V
    .registers 2

    .line 449
    iput-object p1, p0, Lcom/android/server/wifi/NetworkSuggestionNominator$MatchMetaInfo;->this$0:Lcom/android/server/wifi/NetworkSuggestionNominator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 450
    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/NetworkSuggestionNominator$MatchMetaInfo;->mAppInfos:Landroid/util/SparseArray;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/NetworkSuggestionNominator;Lcom/android/server/wifi/NetworkSuggestionNominator-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/NetworkSuggestionNominator$MatchMetaInfo;-><init>(Lcom/android/server/wifi/NetworkSuggestionNominator;)V

    return-void
.end method


# virtual methods
.method public findConnectableNetworksAndHighestPriority(Lcom/android/server/wifi/WifiNetworkSelector$NetworkNominator$OnConnectableListener;)V
    .registers 8

    const/4 v0, 0x0

    .line 480
    :goto_1
    iget-object v1, p0, Lcom/android/server/wifi/NetworkSuggestionNominator$MatchMetaInfo;->mAppInfos:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_52

    .line 481
    iget-object v1, p0, Lcom/android/server/wifi/NetworkSuggestionNominator$MatchMetaInfo;->mAppInfos:Landroid/util/SparseArray;

    .line 482
    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/NetworkSuggestionNominator$PerAppMatchMetaInfo;

    invoke-virtual {v1}, Lcom/android/server/wifi/NetworkSuggestionNominator$PerAppMatchMetaInfo;->getHighestPriorityNetworks()Ljava/util/List;

    move-result-object v1

    .line 483
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_19
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/NetworkSuggestionNominator$PerNetworkSuggestionMatchMetaInfo;

    .line 484
    iget-object v3, p0, Lcom/android/server/wifi/NetworkSuggestionNominator$MatchMetaInfo;->this$0:Lcom/android/server/wifi/NetworkSuggestionNominator;

    invoke-static {v3}, Lcom/android/server/wifi/NetworkSuggestionNominator;->-$$Nest$fgetmLocalLog(Lcom/android/server/wifi/NetworkSuggestionNominator;)Lcom/android/wifi/x/android/util/LocalLog;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "network suggestion candidate "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, v2, Lcom/android/server/wifi/NetworkSuggestionNominator$PerNetworkSuggestionMatchMetaInfo;->wCmConfiguredNetwork:Landroid/net/wifi/WifiConfiguration;

    invoke-static {v5}, Lcom/android/server/wifi/WifiNetworkSelector;->toNetworkString(Landroid/net/wifi/WifiConfiguration;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " nominated"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/android/wifi/x/android/util/LocalLog;->log(Ljava/lang/String;)V

    .line 486
    iget-object v3, v2, Lcom/android/server/wifi/NetworkSuggestionNominator$PerNetworkSuggestionMatchMetaInfo;->matchingScanDetail:Lcom/android/server/wifi/ScanDetail;

    iget-object v2, v2, Lcom/android/server/wifi/NetworkSuggestionNominator$PerNetworkSuggestionMatchMetaInfo;->wCmConfiguredNetwork:Landroid/net/wifi/WifiConfiguration;

    invoke-interface {p1, v3, v2}, Lcom/android/server/wifi/WifiNetworkSelector$NetworkNominator$OnConnectableListener;->onConnectable(Lcom/android/server/wifi/ScanDetail;Landroid/net/wifi/WifiConfiguration;)V

    goto :goto_19

    :cond_4f
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_52
    return-void
.end method

.method public isEmpty()Z
    .registers 1

    .line 471
    iget-object p0, p0, Lcom/android/server/wifi/NetworkSuggestionNominator$MatchMetaInfo;->mAppInfos:Landroid/util/SparseArray;

    invoke-virtual {p0}, Landroid/util/SparseArray;->size()I

    move-result p0

    if-nez p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method public put(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/ScanDetail;)V
    .registers 9

    .line 460
    iget-object v0, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->perAppInfo:Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    iget-object v0, v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->packageName:Ljava/lang/String;

    iget-object v1, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget v1, v1, Landroid/net/wifi/WifiNetworkSuggestion;->priorityGroup:I

    .line 461
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    .line 460
    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    .line 462
    iget-object v1, p0, Lcom/android/server/wifi/NetworkSuggestionNominator$MatchMetaInfo;->mAppInfos:Landroid/util/SparseArray;

    new-instance v2, Lcom/android/server/wifi/NetworkSuggestionNominator$PerAppMatchMetaInfo;

    iget-object v3, p0, Lcom/android/server/wifi/NetworkSuggestionNominator$MatchMetaInfo;->this$0:Lcom/android/server/wifi/NetworkSuggestionNominator;

    const/4 v4, 0x0

    invoke-direct {v2, v3, v4}, Lcom/android/server/wifi/NetworkSuggestionNominator$PerAppMatchMetaInfo;-><init>(Lcom/android/server/wifi/NetworkSuggestionNominator;Lcom/android/server/wifi/NetworkSuggestionNominator-IA;)V

    invoke-virtual {v1, v0, v2}, Landroid/util/SparseArray;->get(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/NetworkSuggestionNominator$PerAppMatchMetaInfo;

    .line 463
    invoke-virtual {v1, p1, p2, p3}, Lcom/android/server/wifi/NetworkSuggestionNominator$PerAppMatchMetaInfo;->put(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/ScanDetail;)V

    .line 464
    iget-object p0, p0, Lcom/android/server/wifi/NetworkSuggestionNominator$MatchMetaInfo;->mAppInfos:Landroid/util/SparseArray;

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method
