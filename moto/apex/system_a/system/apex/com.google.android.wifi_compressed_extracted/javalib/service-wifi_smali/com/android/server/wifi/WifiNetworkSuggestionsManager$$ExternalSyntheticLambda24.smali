.class public final synthetic Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda24;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda24;->f$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda24;->f$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    check-cast p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;

    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->$r8$lambda$tSettd17beKdpNZkZ_4Rc3mGvdg(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)Z

    move-result p0

    return p0
.end method
