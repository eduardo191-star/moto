.class Lcom/android/server/wifi/WifiDialogManager$1;
.super Landroid/content/BroadcastReceiver;
.source "WifiDialogManager.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiDialogManager;


# direct methods
.method public static synthetic $r8$lambda$1p0tmfFMcpgmczzcLWfh4x0S5M4(Lcom/android/server/wifi/WifiDialogManager$1;Landroid/content/Intent;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiDialogManager$1;->lambda$onReceive$0(Landroid/content/Intent;)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/WifiDialogManager;)V
    .registers 2

    .line 88
    iput-object p1, p0, Lcom/android/server/wifi/WifiDialogManager$1;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method private synthetic lambda$onReceive$0(Landroid/content/Intent;)V
    .registers 6

    .line 93
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 94
    iget-object v1, p0, Lcom/android/server/wifi/WifiDialogManager$1;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    invoke-static {v1}, Lcom/android/server/wifi/WifiDialogManager;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/WifiDialogManager;)Z

    move-result v1

    const-string v2, "WifiDialogManager"

    if-eqz v1, :cond_1f

    .line 95
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Received action: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 97
    :cond_1f
    const-string v1, "android.intent.action.USER_PRESENT"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_43

    .line 101
    iget-object p0, p0, Lcom/android/server/wifi/WifiDialogManager$1;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    invoke-static {p0}, Lcom/android/server/wifi/WifiDialogManager;->-$$Nest$fgetmActiveLegacySimpleDialogs(Lcom/android/server/wifi/WifiDialogManager;)Landroid/util/ArraySet;

    move-result-object p0

    invoke-virtual {p0}, Landroid/util/ArraySet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_31
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_7c

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;

    const/16 v0, 0x7d9

    .line 102
    invoke-virtual {p1, v0}, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->changeWindowType(I)V

    goto :goto_31

    .line 105
    :cond_43
    const-string v1, "android.intent.action.CLOSE_SYSTEM_DIALOGS"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7c

    .line 106
    const-string v0, "android.net.wifi.extra.CLOSE_SYSTEM_DIALOGS_EXCEPT_WIFI"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_55

    goto :goto_7c

    .line 111
    :cond_55
    iget-object p1, p0, Lcom/android/server/wifi/WifiDialogManager$1;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    invoke-static {p1}, Lcom/android/server/wifi/WifiDialogManager;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/WifiDialogManager;)Z

    move-result p1

    if-eqz p1, :cond_62

    .line 112
    const-string p1, "ACTION_CLOSE_SYSTEM_DIALOGS received, cancelling all legacy dialogs."

    invoke-static {v2, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 118
    :cond_62
    iget-object p0, p0, Lcom/android/server/wifi/WifiDialogManager$1;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    invoke-static {p0}, Lcom/android/server/wifi/WifiDialogManager;->-$$Nest$fgetmActiveLegacySimpleDialogs(Lcom/android/server/wifi/WifiDialogManager;)Landroid/util/ArraySet;

    move-result-object p0

    invoke-virtual {p0}, Landroid/util/ArraySet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_6c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_7c

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;

    .line 119
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->cancelDialog()V

    goto :goto_6c

    :cond_7c
    :goto_7c
    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 91
    iget-object p1, p0, Lcom/android/server/wifi/WifiDialogManager$1;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    invoke-static {p1}, Lcom/android/server/wifi/WifiDialogManager;->-$$Nest$fgetmWifiThreadRunner(Lcom/android/server/wifi/WifiDialogManager;)Lcom/android/server/wifi/WifiThreadRunner;

    move-result-object p1

    new-instance v0, Lcom/android/server/wifi/WifiDialogManager$1$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p2}, Lcom/android/server/wifi/WifiDialogManager$1$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/WifiDialogManager$1;Landroid/content/Intent;)V

    const-string p0, "WifiDialogManager#onReceive"

    invoke-virtual {p1, v0, p0}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return-void
.end method
