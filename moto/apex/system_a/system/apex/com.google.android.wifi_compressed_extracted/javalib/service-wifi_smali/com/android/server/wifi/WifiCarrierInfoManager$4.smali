.class Lcom/android/server/wifi/WifiCarrierInfoManager$4;
.super Ljava/lang/Object;
.source "WifiCarrierInfoManager.java"

# interfaces
.implements Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

.field final synthetic val$carrierId:I

.field final synthetic val$carrierName:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiCarrierInfoManager;Ljava/lang/String;I)V
    .registers 4

    .line 2046
    iput-object p1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$4;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    iput-object p2, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$4;->val$carrierName:Ljava/lang/String;

    iput p3, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$4;->val$carrierId:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancelled()V
    .registers 1

    .line 2065
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$4;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {p0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$mhandleUserDismissAction(Lcom/android/server/wifi/WifiCarrierInfoManager;)V

    return-void
.end method

.method public onNegativeButtonClicked()V
    .registers 3

    .line 2054
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$4;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    iget-object v1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$4;->val$carrierName:Ljava/lang/String;

    iget p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$4;->val$carrierId:I

    invoke-static {v0, v1, p0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$mhandleUserDisallowCarrierExemptionAction(Lcom/android/server/wifi/WifiCarrierInfoManager;Ljava/lang/String;I)V

    return-void
.end method

.method public onNeutralButtonClicked()V
    .registers 1

    .line 2060
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$4;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {p0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$mhandleUserDismissAction(Lcom/android/server/wifi/WifiCarrierInfoManager;)V

    return-void
.end method

.method public onPositiveButtonClicked()V
    .registers 3

    .line 2049
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$4;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    iget-object v1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$4;->val$carrierName:Ljava/lang/String;

    iget p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$4;->val$carrierId:I

    invoke-static {v0, v1, p0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$mhandleUserAllowCarrierExemptionAction(Lcom/android/server/wifi/WifiCarrierInfoManager;Ljava/lang/String;I)V

    return-void
.end method
