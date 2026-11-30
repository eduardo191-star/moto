.class Lcom/android/server/wifi/NetworkSuggestionNominator$PerNetworkSuggestionMatchMetaInfo;
.super Ljava/lang/Object;
.source "NetworkSuggestionNominator.java"


# instance fields
.field public final extWifiNetworkSuggestion:Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;

.field public final matchingScanDetail:Lcom/android/server/wifi/ScanDetail;

.field public wCmConfiguredNetwork:Landroid/net/wifi/WifiConfiguration;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/NetworkSuggestionNominator;Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/ScanDetail;)V
    .registers 5

    .line 401
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 402
    iput-object p2, p0, Lcom/android/server/wifi/NetworkSuggestionNominator$PerNetworkSuggestionMatchMetaInfo;->extWifiNetworkSuggestion:Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;

    .line 403
    iput-object p3, p0, Lcom/android/server/wifi/NetworkSuggestionNominator$PerNetworkSuggestionMatchMetaInfo;->wCmConfiguredNetwork:Landroid/net/wifi/WifiConfiguration;

    .line 404
    iput-object p4, p0, Lcom/android/server/wifi/NetworkSuggestionNominator$PerNetworkSuggestionMatchMetaInfo;->matchingScanDetail:Lcom/android/server/wifi/ScanDetail;

    return-void
.end method
