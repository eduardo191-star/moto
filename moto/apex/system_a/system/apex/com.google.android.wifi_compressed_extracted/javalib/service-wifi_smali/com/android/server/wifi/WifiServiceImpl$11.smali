.class Lcom/android/server/wifi/WifiServiceImpl$11;
.super Ljava/lang/Object;
.source "WifiServiceImpl.java"

# interfaces
.implements Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiServiceImpl;

.field final synthetic val$packageName:Ljava/lang/String;

.field final synthetic val$pid:I

.field final synthetic val$uid:I


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;Ljava/lang/String;II)V
    .registers 5

    .line 1813
    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$11;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    iput-object p2, p0, Lcom/android/server/wifi/WifiServiceImpl$11;->val$packageName:Ljava/lang/String;

    iput p3, p0, Lcom/android/server/wifi/WifiServiceImpl$11;->val$uid:I

    iput p4, p0, Lcom/android/server/wifi/WifiServiceImpl$11;->val$pid:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancelled()V
    .registers 4

    .line 1836
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$11;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmLog(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiLog;

    move-result-object v0

    const-string v1, "setWifiEnabled dialog cancelled for package=% uid=%"

    invoke-interface {v0, v1}, Lcom/android/server/wifi/WifiLog;->info(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/WifiServiceImpl$11;->val$packageName:Ljava/lang/String;

    .line 1837
    invoke-interface {v0, v1}, Lcom/android/server/wifi/WifiLog$LogMessage;->c(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object v0

    iget v1, p0, Lcom/android/server/wifi/WifiServiceImpl$11;->val$uid:I

    int-to-long v1, v1

    invoke-interface {v0, v1, v2}, Lcom/android/server/wifi/WifiLog$LogMessage;->c(J)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/wifi/WifiLog$LogMessage;->flush()V

    .line 1838
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$11;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmWifiEnableRequestDialogHandles(Lcom/android/server/wifi/WifiServiceImpl;)Landroid/util/SparseArray;

    move-result-object v0

    iget p0, p0, Lcom/android/server/wifi/WifiServiceImpl$11;->val$uid:I

    invoke-virtual {v0, p0}, Landroid/util/SparseArray;->delete(I)V

    return-void
.end method

.method public onNegativeButtonClicked()V
    .registers 4

    .line 1824
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$11;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmLog(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiLog;

    move-result-object v0

    const-string v1, "setWifiEnabled dialog declined for package=% uid=%"

    invoke-interface {v0, v1}, Lcom/android/server/wifi/WifiLog;->info(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/WifiServiceImpl$11;->val$packageName:Ljava/lang/String;

    .line 1825
    invoke-interface {v0, v1}, Lcom/android/server/wifi/WifiLog$LogMessage;->c(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object v0

    iget v1, p0, Lcom/android/server/wifi/WifiServiceImpl$11;->val$uid:I

    int-to-long v1, v1

    invoke-interface {v0, v1, v2}, Lcom/android/server/wifi/WifiLog$LogMessage;->c(J)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/wifi/WifiLog$LogMessage;->flush()V

    .line 1826
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$11;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmWifiEnableRequestDialogHandles(Lcom/android/server/wifi/WifiServiceImpl;)Landroid/util/SparseArray;

    move-result-object v0

    iget p0, p0, Lcom/android/server/wifi/WifiServiceImpl$11;->val$uid:I

    invoke-virtual {v0, p0}, Landroid/util/SparseArray;->delete(I)V

    return-void
.end method

.method public onNeutralButtonClicked()V
    .registers 1

    .line 0
    return-void
.end method

.method public onPositiveButtonClicked()V
    .registers 9

    .line 1816
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$11;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmLog(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiLog;

    move-result-object v0

    const-string v1, "setWifiEnabled dialog accepted for package=% uid=%"

    invoke-interface {v0, v1}, Lcom/android/server/wifi/WifiLog;->info(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/WifiServiceImpl$11;->val$packageName:Ljava/lang/String;

    .line 1817
    invoke-interface {v0, v1}, Lcom/android/server/wifi/WifiLog$LogMessage;->c(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object v0

    iget v1, p0, Lcom/android/server/wifi/WifiServiceImpl$11;->val$uid:I

    int-to-long v1, v1

    invoke-interface {v0, v1, v2}, Lcom/android/server/wifi/WifiLog$LogMessage;->c(J)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/wifi/WifiLog$LogMessage;->flush()V

    .line 1818
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$11;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmWifiEnableRequestDialogHandles(Lcom/android/server/wifi/WifiServiceImpl;)Landroid/util/SparseArray;

    move-result-object v0

    iget v1, p0, Lcom/android/server/wifi/WifiServiceImpl$11;->val$uid:I

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->delete(I)V

    .line 1819
    iget-object v2, p0, Lcom/android/server/wifi/WifiServiceImpl$11;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    iget-object v3, p0, Lcom/android/server/wifi/WifiServiceImpl$11;->val$packageName:Ljava/lang/String;

    iget v5, p0, Lcom/android/server/wifi/WifiServiceImpl$11;->val$uid:I

    iget v6, p0, Lcom/android/server/wifi/WifiServiceImpl$11;->val$pid:I

    const/4 v7, 0x0

    const/4 v4, 0x1

    invoke-static/range {v2 .. v7}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$msetWifiEnabledInternal(Lcom/android/server/wifi/WifiServiceImpl;Ljava/lang/String;ZIIZ)V

    return-void
.end method
