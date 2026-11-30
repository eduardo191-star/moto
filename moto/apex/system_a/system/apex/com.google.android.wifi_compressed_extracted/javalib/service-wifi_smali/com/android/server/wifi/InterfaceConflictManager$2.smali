.class Lcom/android/server/wifi/InterfaceConflictManager$2;
.super Ljava/lang/Object;
.source "InterfaceConflictManager.java"

# interfaces
.implements Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/InterfaceConflictManager;

.field final synthetic val$createIfaceType:I

.field final synthetic val$handleResult:Ljava/util/function/Consumer;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/InterfaceConflictManager;ILjava/util/function/Consumer;)V
    .registers 4

    .line 451
    iput-object p1, p0, Lcom/android/server/wifi/InterfaceConflictManager$2;->this$0:Lcom/android/server/wifi/InterfaceConflictManager;

    iput p2, p0, Lcom/android/server/wifi/InterfaceConflictManager$2;->val$createIfaceType:I

    iput-object p3, p0, Lcom/android/server/wifi/InterfaceConflictManager$2;->val$handleResult:Ljava/util/function/Consumer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancelled()V
    .registers 1

    .line 473
    invoke-virtual {p0}, Lcom/android/server/wifi/InterfaceConflictManager$2;->onNegativeButtonClicked()V

    return-void
.end method

.method public onNegativeButtonClicked()V
    .registers 5

    .line 461
    iget-object v0, p0, Lcom/android/server/wifi/InterfaceConflictManager$2;->this$0:Lcom/android/server/wifi/InterfaceConflictManager;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "User rejected request for "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/InterfaceConflictManager$2;->this$0:Lcom/android/server/wifi/InterfaceConflictManager;

    iget v3, p0, Lcom/android/server/wifi/InterfaceConflictManager$2;->val$createIfaceType:I

    invoke-static {v2, v3}, Lcom/android/server/wifi/InterfaceConflictManager;->-$$Nest$mgetInterfaceName(Lcom/android/server/wifi/InterfaceConflictManager;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/wifi/InterfaceConflictManager;->-$$Nest$mlocalLog(Lcom/android/server/wifi/InterfaceConflictManager;Ljava/lang/String;)V

    .line 463
    iget-object p0, p0, Lcom/android/server/wifi/InterfaceConflictManager$2;->val$handleResult:Ljava/util/function/Consumer;

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {p0, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method public onNeutralButtonClicked()V
    .registers 1

    .line 468
    invoke-virtual {p0}, Lcom/android/server/wifi/InterfaceConflictManager$2;->onNegativeButtonClicked()V

    return-void
.end method

.method public onPositiveButtonClicked()V
    .registers 5

    .line 454
    iget-object v0, p0, Lcom/android/server/wifi/InterfaceConflictManager$2;->this$0:Lcom/android/server/wifi/InterfaceConflictManager;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "User approved request for "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/InterfaceConflictManager$2;->this$0:Lcom/android/server/wifi/InterfaceConflictManager;

    iget v3, p0, Lcom/android/server/wifi/InterfaceConflictManager$2;->val$createIfaceType:I

    invoke-static {v2, v3}, Lcom/android/server/wifi/InterfaceConflictManager;->-$$Nest$mgetInterfaceName(Lcom/android/server/wifi/InterfaceConflictManager;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/wifi/InterfaceConflictManager;->-$$Nest$mlocalLog(Lcom/android/server/wifi/InterfaceConflictManager;Ljava/lang/String;)V

    .line 456
    iget-object p0, p0, Lcom/android/server/wifi/InterfaceConflictManager$2;->val$handleResult:Ljava/util/function/Consumer;

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {p0, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method
