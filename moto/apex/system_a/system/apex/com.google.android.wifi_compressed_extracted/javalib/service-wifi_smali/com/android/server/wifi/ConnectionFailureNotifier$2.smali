.class Lcom/android/server/wifi/ConnectionFailureNotifier$2;
.super Ljava/lang/Object;
.source "ConnectionFailureNotifier.java"

# interfaces
.implements Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/ConnectionFailureNotifier;

.field final synthetic val$config:Landroid/net/wifi/WifiConfiguration;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/ConnectionFailureNotifier;Landroid/net/wifi/WifiConfiguration;)V
    .registers 3

    .line 126
    iput-object p1, p0, Lcom/android/server/wifi/ConnectionFailureNotifier$2;->this$0:Lcom/android/server/wifi/ConnectionFailureNotifier;

    iput-object p2, p0, Lcom/android/server/wifi/ConnectionFailureNotifier$2;->val$config:Landroid/net/wifi/WifiConfiguration;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancelled()V
    .registers 1

    .line 0
    return-void
.end method

.method public onNegativeButtonClicked()V
    .registers 1

    .line 0
    return-void
.end method

.method public onNeutralButtonClicked()V
    .registers 1

    .line 0
    return-void
.end method

.method public onPositiveButtonClicked()V
    .registers 6

    .line 129
    iget-object v0, p0, Lcom/android/server/wifi/ConnectionFailureNotifier$2;->val$config:Landroid/net/wifi/WifiConfiguration;

    const/4 v1, 0x0

    iput v1, v0, Landroid/net/wifi/WifiConfiguration;->macRandomizationSetting:I

    .line 131
    iget-object v0, p0, Lcom/android/server/wifi/ConnectionFailureNotifier$2;->this$0:Lcom/android/server/wifi/ConnectionFailureNotifier;

    invoke-static {v0}, Lcom/android/server/wifi/ConnectionFailureNotifier;->-$$Nest$fgetmWifiConfigManager(Lcom/android/server/wifi/ConnectionFailureNotifier;)Lcom/android/server/wifi/WifiConfigManager;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ConnectionFailureNotifier$2;->val$config:Landroid/net/wifi/WifiConfiguration;

    const/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/WifiConfigManager;->addOrUpdateNetwork(Landroid/net/wifi/WifiConfiguration;I)Lcom/android/server/wifi/NetworkUpdateResult;

    .line 132
    iget-object v0, p0, Lcom/android/server/wifi/ConnectionFailureNotifier$2;->this$0:Lcom/android/server/wifi/ConnectionFailureNotifier;

    invoke-static {v0}, Lcom/android/server/wifi/ConnectionFailureNotifier;->-$$Nest$fgetmWifiConfigManager(Lcom/android/server/wifi/ConnectionFailureNotifier;)Lcom/android/server/wifi/WifiConfigManager;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ConnectionFailureNotifier$2;->val$config:Landroid/net/wifi/WifiConfiguration;

    iget v1, v1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    .line 133
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    .line 134
    iget v1, v0, Landroid/net/wifi/WifiConfiguration;->macRandomizationSetting:I

    .line 145
    iget-object v3, p0, Lcom/android/server/wifi/ConnectionFailureNotifier$2;->this$0:Lcom/android/server/wifi/ConnectionFailureNotifier;

    if-nez v1, :cond_5d

    .line 136
    invoke-static {v3}, Lcom/android/server/wifi/ConnectionFailureNotifier;->-$$Nest$fgetmContext(Lcom/android/server/wifi/ConnectionFailureNotifier;)Landroid/net/wifi/WifiContext;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f080041

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 138
    iget-object v3, p0, Lcom/android/server/wifi/ConnectionFailureNotifier$2;->this$0:Lcom/android/server/wifi/ConnectionFailureNotifier;

    invoke-static {v3}, Lcom/android/server/wifi/ConnectionFailureNotifier;->-$$Nest$fgetmFrameworkFacade(Lcom/android/server/wifi/ConnectionFailureNotifier;)Lcom/android/server/wifi/FrameworkFacade;

    move-result-object v3

    iget-object v4, p0, Lcom/android/server/wifi/ConnectionFailureNotifier$2;->this$0:Lcom/android/server/wifi/ConnectionFailureNotifier;

    invoke-static {v4}, Lcom/android/server/wifi/ConnectionFailureNotifier;->-$$Nest$fgetmContext(Lcom/android/server/wifi/ConnectionFailureNotifier;)Landroid/net/wifi/WifiContext;

    move-result-object v4

    invoke-virtual {v3, v4, v1}, Lcom/android/server/wifi/FrameworkFacade;->showToast(Landroid/content/Context;Ljava/lang/String;)V

    .line 139
    iget-object v1, p0, Lcom/android/server/wifi/ConnectionFailureNotifier$2;->this$0:Lcom/android/server/wifi/ConnectionFailureNotifier;

    invoke-static {v1}, Lcom/android/server/wifi/ConnectionFailureNotifier;->-$$Nest$fgetmWifiConfigManager(Lcom/android/server/wifi/ConnectionFailureNotifier;)Lcom/android/server/wifi/WifiConfigManager;

    move-result-object v1

    iget v0, v0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-virtual {v1, v0, v3, v2, v4}, Lcom/android/server/wifi/WifiConfigManager;->enableNetwork(IZILjava/lang/String;)Z

    .line 141
    iget-object p0, p0, Lcom/android/server/wifi/ConnectionFailureNotifier$2;->this$0:Lcom/android/server/wifi/ConnectionFailureNotifier;

    invoke-static {p0}, Lcom/android/server/wifi/ConnectionFailureNotifier;->-$$Nest$fgetmWifiConnectivityManager(Lcom/android/server/wifi/ConnectionFailureNotifier;)Lcom/android/server/wifi/WifiConnectivityManager;

    move-result-object p0

    sget-object v0, Lcom/android/server/wifi/ClientModeImpl;->WIFI_WORK_SOURCE:Landroid/os/WorkSource;

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->forceConnectivityScan(Landroid/os/WorkSource;)V

    return-void

    .line 145
    :cond_5d
    invoke-static {v3}, Lcom/android/server/wifi/ConnectionFailureNotifier;->-$$Nest$fgetmContext(Lcom/android/server/wifi/ConnectionFailureNotifier;)Landroid/net/wifi/WifiContext;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f08003e

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 147
    iget-object v1, p0, Lcom/android/server/wifi/ConnectionFailureNotifier$2;->this$0:Lcom/android/server/wifi/ConnectionFailureNotifier;

    invoke-static {v1}, Lcom/android/server/wifi/ConnectionFailureNotifier;->-$$Nest$fgetmFrameworkFacade(Lcom/android/server/wifi/ConnectionFailureNotifier;)Lcom/android/server/wifi/FrameworkFacade;

    move-result-object v1

    iget-object p0, p0, Lcom/android/server/wifi/ConnectionFailureNotifier$2;->this$0:Lcom/android/server/wifi/ConnectionFailureNotifier;

    invoke-static {p0}, Lcom/android/server/wifi/ConnectionFailureNotifier;->-$$Nest$fgetmContext(Lcom/android/server/wifi/ConnectionFailureNotifier;)Landroid/net/wifi/WifiContext;

    move-result-object p0

    invoke-virtual {v1, p0, v0}, Lcom/android/server/wifi/FrameworkFacade;->showToast(Landroid/content/Context;Ljava/lang/String;)V

    .line 148
    const-string p0, "ConnectionFailureNotifier"

    const-string v0, "Failed to modify mac randomization setting"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
