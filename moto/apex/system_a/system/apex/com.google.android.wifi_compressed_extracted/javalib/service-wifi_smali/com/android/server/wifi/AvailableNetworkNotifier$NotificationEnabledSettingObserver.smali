.class Lcom/android/server/wifi/AvailableNetworkNotifier$NotificationEnabledSettingObserver;
.super Landroid/database/ContentObserver;
.source "AvailableNetworkNotifier.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/AvailableNetworkNotifier;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/AvailableNetworkNotifier;Landroid/os/Handler;)V
    .registers 3

    .line 628
    iput-object p1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier$NotificationEnabledSettingObserver;->this$0:Lcom/android/server/wifi/AvailableNetworkNotifier;

    .line 629
    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method

.method private getValue()Z
    .registers 5

    .line 651
    iget-object v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier$NotificationEnabledSettingObserver;->this$0:Lcom/android/server/wifi/AvailableNetworkNotifier;

    invoke-static {v0}, Lcom/android/server/wifi/AvailableNetworkNotifier;->-$$Nest$fgetmFrameworkFacade(Lcom/android/server/wifi/AvailableNetworkNotifier;)Lcom/android/server/wifi/FrameworkFacade;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier$NotificationEnabledSettingObserver;->this$0:Lcom/android/server/wifi/AvailableNetworkNotifier;

    invoke-static {v1}, Lcom/android/server/wifi/AvailableNetworkNotifier;->-$$Nest$fgetmContext(Lcom/android/server/wifi/AvailableNetworkNotifier;)Landroid/net/wifi/WifiContext;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/AvailableNetworkNotifier$NotificationEnabledSettingObserver;->this$0:Lcom/android/server/wifi/AvailableNetworkNotifier;

    invoke-static {v2}, Lcom/android/server/wifi/AvailableNetworkNotifier;->-$$Nest$fgetmToggleSettingsName(Lcom/android/server/wifi/AvailableNetworkNotifier;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    .line 652
    invoke-virtual {v0, v1, v2, v3}, Lcom/android/server/wifi/FrameworkFacade;->getIntegerSetting(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v3, :cond_1a

    goto :goto_1b

    :cond_1a
    const/4 v3, 0x0

    .line 653
    :goto_1b
    iget-object v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier$NotificationEnabledSettingObserver;->this$0:Lcom/android/server/wifi/AvailableNetworkNotifier;

    invoke-static {v0}, Lcom/android/server/wifi/AvailableNetworkNotifier;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/AvailableNetworkNotifier;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier$NotificationEnabledSettingObserver;->this$0:Lcom/android/server/wifi/AvailableNetworkNotifier;

    invoke-static {v1}, Lcom/android/server/wifi/AvailableNetworkNotifier;->-$$Nest$fgetmTag(Lcom/android/server/wifi/AvailableNetworkNotifier;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, v3}, Lcom/android/server/wifi/WifiMetrics;->setIsWifiNetworksAvailableNotificationEnabled(Ljava/lang/String;Z)V

    .line 654
    iget-object p0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier$NotificationEnabledSettingObserver;->this$0:Lcom/android/server/wifi/AvailableNetworkNotifier;

    invoke-static {p0}, Lcom/android/server/wifi/AvailableNetworkNotifier;->-$$Nest$fgetmTag(Lcom/android/server/wifi/AvailableNetworkNotifier;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Settings toggle enabled="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v3
.end method


# virtual methods
.method public onChange(Z)V
    .registers 3

    .line 640
    invoke-super {p0, p1}, Landroid/database/ContentObserver;->onChange(Z)V

    .line 641
    iget-object p1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier$NotificationEnabledSettingObserver;->this$0:Lcom/android/server/wifi/AvailableNetworkNotifier;

    invoke-direct {p0}, Lcom/android/server/wifi/AvailableNetworkNotifier$NotificationEnabledSettingObserver;->getValue()Z

    move-result v0

    invoke-static {p1, v0}, Lcom/android/server/wifi/AvailableNetworkNotifier;->-$$Nest$fputmSettingEnabled(Lcom/android/server/wifi/AvailableNetworkNotifier;Z)V

    .line 643
    iget-object p1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier$NotificationEnabledSettingObserver;->this$0:Lcom/android/server/wifi/AvailableNetworkNotifier;

    invoke-static {p1}, Lcom/android/server/wifi/AvailableNetworkNotifier;->-$$Nest$fgetmFeatureFlags(Lcom/android/server/wifi/AvailableNetworkNotifier;)Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    .line 647
    iget-object p0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier$NotificationEnabledSettingObserver;->this$0:Lcom/android/server/wifi/AvailableNetworkNotifier;

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/AvailableNetworkNotifier;->clearPendingNotification(Z)V

    return-void
.end method

.method public register()V
    .registers 5

    .line 633
    iget-object v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier$NotificationEnabledSettingObserver;->this$0:Lcom/android/server/wifi/AvailableNetworkNotifier;

    invoke-static {v0}, Lcom/android/server/wifi/AvailableNetworkNotifier;->-$$Nest$fgetmFrameworkFacade(Lcom/android/server/wifi/AvailableNetworkNotifier;)Lcom/android/server/wifi/FrameworkFacade;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier$NotificationEnabledSettingObserver;->this$0:Lcom/android/server/wifi/AvailableNetworkNotifier;

    invoke-static {v1}, Lcom/android/server/wifi/AvailableNetworkNotifier;->-$$Nest$fgetmContext(Lcom/android/server/wifi/AvailableNetworkNotifier;)Landroid/net/wifi/WifiContext;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/AvailableNetworkNotifier$NotificationEnabledSettingObserver;->this$0:Lcom/android/server/wifi/AvailableNetworkNotifier;

    invoke-static {v2}, Lcom/android/server/wifi/AvailableNetworkNotifier;->-$$Nest$fgetmToggleSettingsName(Lcom/android/server/wifi/AvailableNetworkNotifier;)Ljava/lang/String;

    move-result-object v2

    .line 634
    invoke-static {v2}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    const/4 v3, 0x1

    .line 633
    invoke-virtual {v0, v1, v2, v3, p0}, Lcom/android/server/wifi/FrameworkFacade;->registerContentObserver(Landroid/content/Context;Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 635
    iget-object v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier$NotificationEnabledSettingObserver;->this$0:Lcom/android/server/wifi/AvailableNetworkNotifier;

    invoke-direct {p0}, Lcom/android/server/wifi/AvailableNetworkNotifier$NotificationEnabledSettingObserver;->getValue()Z

    move-result p0

    invoke-static {v0, p0}, Lcom/android/server/wifi/AvailableNetworkNotifier;->-$$Nest$fputmSettingEnabled(Lcom/android/server/wifi/AvailableNetworkNotifier;Z)V

    return-void
.end method
