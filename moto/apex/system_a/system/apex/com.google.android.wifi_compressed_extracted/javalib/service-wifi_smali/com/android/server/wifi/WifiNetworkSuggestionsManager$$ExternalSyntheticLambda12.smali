.class public final synthetic Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda12;->f$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda12;->f$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    check-cast p1, Landroid/net/wifi/WifiNetworkSuggestion;

    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->$r8$lambda$x28dXKStmg_XhS07RqhqExiTe9E(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;Landroid/net/wifi/WifiNetworkSuggestion;)Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;

    move-result-object p0

    return-object p0
.end method
