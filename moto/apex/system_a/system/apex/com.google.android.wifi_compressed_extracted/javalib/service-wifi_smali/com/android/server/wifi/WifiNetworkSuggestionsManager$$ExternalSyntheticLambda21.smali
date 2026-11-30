.class public final synthetic Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda21;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/util/Set;

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;Ljava/lang/String;Ljava/util/Set;I)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda21;->f$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    iput-object p2, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda21;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda21;->f$2:Ljava/util/Set;

    iput p4, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda21;->f$3:I

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda21;->f$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda21;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda21;->f$2:Ljava/util/Set;

    iget p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda21;->f$3:I

    check-cast p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;

    invoke-static {v0, v1, v2, p0, p1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->$r8$lambda$3j2K2DEEqIJLg3yogHT9kuEHaec(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;Ljava/lang/String;Ljava/util/Set;ILcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)V

    return-void
.end method
