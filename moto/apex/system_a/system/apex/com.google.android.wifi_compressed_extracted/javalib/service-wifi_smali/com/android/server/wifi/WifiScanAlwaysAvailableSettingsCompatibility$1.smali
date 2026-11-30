.class Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility$1;
.super Landroid/database/ContentObserver;
.source "WifiScanAlwaysAvailableSettingsCompatibility.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility;Landroid/os/Handler;)V
    .registers 3

    .line 69
    iput-object p1, p0, Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility$1;->this$0:Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 5

    if-eqz p1, :cond_3

    goto :goto_50

    .line 75
    :cond_3
    iget-object p1, p0, Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility$1;->this$0:Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility;

    invoke-static {p1}, Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility;->-$$Nest$fgetmFrameworkFacade(Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility;)Lcom/android/server/wifi/FrameworkFacade;

    move-result-object p1

    iget-object v0, p0, Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility$1;->this$0:Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility;

    invoke-static {v0}, Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility;->-$$Nest$fgetmContentResolver(Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility;)Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "wifi_scan_always_enabled"

    const/4 v2, 0x0

    .line 76
    invoke-virtual {p1, v0, v1, v2}, Lcom/android/server/wifi/FrameworkFacade;->getIntegerSetting(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1a

    move v2, v0

    .line 80
    :cond_1a
    iget-object p1, p0, Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility$1;->this$0:Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility;

    invoke-static {p1}, Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility;->-$$Nest$fgetmWifiSettingsStore(Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility;)Lcom/android/server/wifi/WifiSettingsStore;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiSettingsStore;->isScanAlwaysAvailableToggleEnabled()Z

    move-result p1

    if-eq p1, v2, :cond_50

    .line 82
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "settings changed, new value: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", triggering update"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "WifiScanAlwaysAvailableSettingsCompatibility"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    iget-object p1, p0, Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility$1;->this$0:Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility;

    invoke-static {p1}, Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility;->-$$Nest$fgetmWifiSettingsStore(Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility;)Lcom/android/server/wifi/WifiSettingsStore;

    move-result-object p1

    invoke-virtual {p1, v2}, Lcom/android/server/wifi/WifiSettingsStore;->handleWifiScanAlwaysAvailableToggled(Z)V

    .line 85
    iget-object p0, p0, Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility$1;->this$0:Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility;

    invoke-static {p0}, Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility;->-$$Nest$fgetmActiveModeWarden(Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility;)Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/ActiveModeWarden;->scanAlwaysModeChanged()V

    :cond_50
    :goto_50
    return-void
.end method
