.class final Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ImsiProtectedOrUserApprovedListener;
.super Ljava/lang/Object;
.source "WifiNetworkSuggestionsManager.java"

# interfaces
.implements Lcom/android/server/wifi/WifiCarrierInfoManager$OnImsiProtectedOrUserApprovedListener;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;)V
    .registers 2

    .line 666
    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ImsiProtectedOrUserApprovedListener;->this$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;Lcom/android/server/wifi/WifiNetworkSuggestionsManager-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ImsiProtectedOrUserApprovedListener;-><init>(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;)V

    return-void
.end method


# virtual methods
.method public onImsiProtectedOrUserApprovalChanged(IZ)V
    .registers 3

    .line 671
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ImsiProtectedOrUserApprovedListener;->this$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    invoke-static {p0, p1, p2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->-$$Nest$mrestoreInitialAutojoinForCarrierId(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;IZ)V

    return-void
.end method
