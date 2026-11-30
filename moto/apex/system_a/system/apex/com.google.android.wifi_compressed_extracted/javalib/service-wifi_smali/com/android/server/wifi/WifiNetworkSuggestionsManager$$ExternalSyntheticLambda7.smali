.class public final synthetic Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    check-cast p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;

    invoke-static {p1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->$r8$lambda$3GXutFYYHzjYAz6dIl7TJI1p-M0(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)Z

    move-result p0

    return p0
.end method
