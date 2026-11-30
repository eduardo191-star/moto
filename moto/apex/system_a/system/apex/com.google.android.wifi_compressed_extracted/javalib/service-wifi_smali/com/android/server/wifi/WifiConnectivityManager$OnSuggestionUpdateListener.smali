.class Lcom/android/server/wifi/WifiConnectivityManager$OnSuggestionUpdateListener;
.super Ljava/lang/Object;
.source "WifiConnectivityManager.java"

# interfaces
.implements Lcom/android/server/wifi/WifiNetworkSuggestionsManager$OnSuggestionUpdateListener;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiConnectivityManager;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/WifiConnectivityManager;)V
    .registers 2

    .line 1468
    iput-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$OnSuggestionUpdateListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiConnectivityManager;Lcom/android/server/wifi/WifiConnectivityManager-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager$OnSuggestionUpdateListener;-><init>(Lcom/android/server/wifi/WifiConnectivityManager;)V

    return-void
.end method


# virtual methods
.method public onSuggestionsAddedOrUpdated(Ljava/util/List;)V
    .registers 2

    .line 1472
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager$OnSuggestionUpdateListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$mtriggerScanOnNetworkChanges(Lcom/android/server/wifi/WifiConnectivityManager;)V

    return-void
.end method

.method public onSuggestionsRemoved(Ljava/util/List;)V
    .registers 2

    .line 1477
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager$OnSuggestionUpdateListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$mtriggerScanOnNetworkChanges(Lcom/android/server/wifi/WifiConnectivityManager;)V

    return-void
.end method
