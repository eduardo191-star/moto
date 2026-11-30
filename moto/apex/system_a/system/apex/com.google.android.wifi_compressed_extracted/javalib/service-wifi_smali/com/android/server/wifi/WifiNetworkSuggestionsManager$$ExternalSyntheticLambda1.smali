.class public final synthetic Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    check-cast p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->$r8$lambda$YqR6RJmi1hDSi_AWb_x4f234NYE(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;)Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0
.end method
