.class public final synthetic Lcom/android/server/wifi/NetworkSuggestionNominator$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Landroid/net/wifi/WifiConfiguration;


# direct methods
.method public synthetic constructor <init>(Landroid/net/wifi/WifiConfiguration;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/NetworkSuggestionNominator$$ExternalSyntheticLambda1;->f$0:Landroid/net/wifi/WifiConfiguration;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/NetworkSuggestionNominator$$ExternalSyntheticLambda1;->f$0:Landroid/net/wifi/WifiConfiguration;

    check-cast p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;

    invoke-static {p0, p1}, Lcom/android/server/wifi/NetworkSuggestionNominator;->$r8$lambda$qj8x3CEExZBMpZ85Rkxx21Olg1A(Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)Z

    move-result p0

    return p0
.end method
