.class Lcom/android/server/wifi/WifiNetworkSuggestionsManager$2;
.super Ljava/lang/Object;
.source "WifiNetworkSuggestionsManager.java"

# interfaces
.implements Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

.field final synthetic val$packageName:Ljava/lang/String;

.field final synthetic val$uid:I


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;ILjava/lang/String;)V
    .registers 4

    .line 1699
    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$2;->this$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    iput p2, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$2;->val$uid:I

    iput-object p3, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$2;->val$packageName:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancelled()V
    .registers 1

    .line 1718
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$2;->this$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    invoke-static {p0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->-$$Nest$mhandleUserDismissAction(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;)V

    return-void
.end method

.method public onNegativeButtonClicked()V
    .registers 3

    .line 1707
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$2;->this$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    iget v1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$2;->val$uid:I

    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$2;->val$packageName:Ljava/lang/String;

    invoke-static {v0, v1, p0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->-$$Nest$mhandleUserDisallowAction(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;ILjava/lang/String;)V

    return-void
.end method

.method public onNeutralButtonClicked()V
    .registers 1

    .line 1713
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$2;->this$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    invoke-static {p0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->-$$Nest$mhandleUserDismissAction(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;)V

    return-void
.end method

.method public onPositiveButtonClicked()V
    .registers 3

    .line 1702
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$2;->this$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    iget v1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$2;->val$uid:I

    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$2;->val$packageName:Ljava/lang/String;

    invoke-static {v0, v1, p0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->-$$Nest$mhandleUserAllowAction(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;ILjava/lang/String;)V

    return-void
.end method
