.class Lcom/android/server/wifi/WifiNetworkSuggestionsManager$OnNetworkUpdateListener;
.super Ljava/lang/Object;
.source "WifiNetworkSuggestionsManager.java"

# interfaces
.implements Lcom/android/server/wifi/WifiConfigManager$OnNetworkUpdateListener;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;)V
    .registers 2

    .line 181
    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;Lcom/android/server/wifi/WifiNetworkSuggestionsManager-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$OnNetworkUpdateListener;-><init>(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;)V

    return-void
.end method


# virtual methods
.method public onConnectChoiceRemoved(Ljava/lang/String;)V
    .registers 2

    if-nez p1, :cond_3

    return-void

    .line 195
    :cond_3
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->-$$Nest$monUserConnectChoiceRemoveForSuggestion(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;Ljava/lang/String;)V

    return-void
.end method

.method public onConnectChoiceSet(Ljava/util/List;Ljava/lang/String;I)V
    .registers 4

    .line 187
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    invoke-static {p0, p1, p2, p3}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->-$$Nest$monUserConnectChoiceSetForSuggestion(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;Ljava/util/Collection;Ljava/lang/String;I)V

    return-void
.end method

.method public onSecurityParamsUpdate(Landroid/net/wifi/WifiConfiguration;Ljava/util/List;)V
    .registers 4

    if-eqz p1, :cond_11

    if-eqz p2, :cond_11

    .line 201
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_11

    .line 206
    :cond_b
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    invoke-static {p0, p1, p2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->-$$Nest$monSecurityParamsUpdateForSuggestion(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;Landroid/net/wifi/WifiConfiguration;Ljava/util/List;)V

    return-void

    .line 202
    :cond_11
    :goto_11
    const-string p0, "WifiNetworkSuggestionsManager"

    const-string p1, "onSecurityParamsUpdate: must have valid config and securityParams"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
