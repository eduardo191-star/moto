.class Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle$1;
.super Landroid/text/style/URLSpan;
.source "WifiDialogManager.java"


# instance fields
.field final synthetic this$1:Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;

.field final synthetic val$messageUrl:Ljava/lang/String;

.field final synthetic val$this$0:Lcom/android/server/wifi/WifiDialogManager;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;Ljava/lang/String;Lcom/android/server/wifi/WifiDialogManager;Ljava/lang/String;)V
    .registers 5

    .line 646
    iput-object p1, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle$1;->this$1:Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;

    iput-object p3, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle$1;->val$this$0:Lcom/android/server/wifi/WifiDialogManager;

    iput-object p4, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle$1;->val$messageUrl:Ljava/lang/String;

    invoke-direct {p0, p2}, Landroid/text/style/URLSpan;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 649
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    .line 650
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle$1;->val$messageUrl:Ljava/lang/String;

    .line 651
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    move-result-object v0

    const/high16 v1, 0x10000000

    .line 652
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "com.android.browser.application_id"

    .line 653
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 654
    sget-object v1, Landroid/os/UserHandle;->CURRENT:Landroid/os/UserHandle;

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->startActivityAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 655
    iget-object p0, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle$1;->this$1:Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->dismissDialog()V

    return-void
.end method
