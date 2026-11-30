.class public final synthetic Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

.field public final synthetic f$1:Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda10;->f$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    iput-object p2, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda10;->f$1:Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda10;->f$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda10;->f$1:Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;

    invoke-static {v0, p0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->$r8$lambda$cFG0H1Wn2-ZuUi_4oU5frjvEpFA(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)V

    return-void
.end method
