.class public Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility;
.super Ljava/lang/Object;
.source "WifiScanAlwaysAvailableSettingsCompatibility.java"


# static fields
.field public static final SETTINGS_GLOBAL_WIFI_SCAN_ALWAYS_AVAILABLE:Ljava/lang/String; = "wifi_scan_always_enabled"


# instance fields
.field private final mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

.field private final mContentResolver:Landroid/content/ContentResolver;

.field private final mContext:Landroid/content/Context;

.field private final mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

.field private final mHandler:Landroid/os/Handler;

.field private final mWifiSettingsStore:Lcom/android/server/wifi/WifiSettingsStore;


# direct methods
.method static bridge synthetic -$$Nest$fgetmActiveModeWarden(Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility;)Lcom/android/server/wifi/ActiveModeWarden;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmContentResolver(Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility;)Landroid/content/ContentResolver;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility;->mContentResolver:Landroid/content/ContentResolver;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmFrameworkFacade(Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility;)Lcom/android/server/wifi/FrameworkFacade;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiSettingsStore(Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility;)Lcom/android/server/wifi/WifiSettingsStore;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility;->mWifiSettingsStore:Lcom/android/server/wifi/WifiSettingsStore;

    return-object p0
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;Lcom/android/server/wifi/WifiSettingsStore;Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/FrameworkFacade;)V
    .registers 6

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    iput-object p1, p0, Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility;->mContext:Landroid/content/Context;

    .line 56
    iput-object p2, p0, Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility;->mHandler:Landroid/os/Handler;

    .line 57
    iput-object p3, p0, Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility;->mWifiSettingsStore:Lcom/android/server/wifi/WifiSettingsStore;

    .line 58
    iput-object p4, p0, Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    .line 59
    iput-object p5, p0, Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    .line 62
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility;->mContentResolver:Landroid/content/ContentResolver;

    return-void
.end method


# virtual methods
.method public handleWifiScanAlwaysAvailableToggled(Z)V
    .registers 4

    .line 99
    iget-object v0, p0, Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object p0, p0, Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility;->mContentResolver:Landroid/content/ContentResolver;

    const-string v1, "wifi_scan_always_enabled"

    invoke-virtual {v0, p0, v1, p1}, Lcom/android/server/wifi/FrameworkFacade;->setIntegerSetting(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    return-void
.end method

.method public initialize()V
    .registers 4

    .line 69
    new-instance v0, Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility$1;

    iget-object v1, p0, Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility;->mHandler:Landroid/os/Handler;

    invoke-direct {v0, p0, v1}, Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility$1;-><init>(Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility;Landroid/os/Handler;)V

    .line 89
    iget-object p0, p0, Lcom/android/server/wifi/WifiScanAlwaysAvailableSettingsCompatibility;->mContentResolver:Landroid/content/ContentResolver;

    const-string v1, "wifi_scan_always_enabled"

    .line 90
    invoke-static {v1}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x0

    .line 89
    invoke-virtual {p0, v1, v2, v0}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    return-void
.end method
