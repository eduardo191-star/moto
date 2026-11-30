.class public Lcom/android/server/wifi/ConnectionFailureNotifier;
.super Ljava/lang/Object;
.source "ConnectionFailureNotifier.java"


# instance fields
.field private final mConnectionFailureNotificationBuilder:Lcom/android/server/wifi/ConnectionFailureNotificationBuilder;

.field private final mContext:Landroid/net/wifi/WifiContext;

.field private final mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

.field private final mHandler:Landroid/os/Handler;

.field private final mNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

.field private final mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

.field private final mWifiConnectivityManager:Lcom/android/server/wifi/WifiConnectivityManager;

.field private final mWifiDialogManager:Lcom/android/server/wifi/WifiDialogManager;


# direct methods
.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/server/wifi/ConnectionFailureNotifier;)Landroid/net/wifi/WifiContext;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ConnectionFailureNotifier;->mContext:Landroid/net/wifi/WifiContext;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmFrameworkFacade(Lcom/android/server/wifi/ConnectionFailureNotifier;)Lcom/android/server/wifi/FrameworkFacade;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ConnectionFailureNotifier;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiConfigManager(Lcom/android/server/wifi/ConnectionFailureNotifier;)Lcom/android/server/wifi/WifiConfigManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ConnectionFailureNotifier;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiConnectivityManager(Lcom/android/server/wifi/ConnectionFailureNotifier;)Lcom/android/server/wifi/WifiConnectivityManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ConnectionFailureNotifier;->mWifiConnectivityManager:Lcom/android/server/wifi/WifiConnectivityManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mshowRandomizationSettingsDialog(Lcom/android/server/wifi/ConnectionFailureNotifier;ILjava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/ConnectionFailureNotifier;->showRandomizationSettingsDialog(ILjava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/FrameworkFacade;Lcom/android/server/wifi/WifiConfigManager;Lcom/android/server/wifi/WifiConnectivityManager;Landroid/os/Handler;Lcom/android/server/wifi/WifiNotificationManager;Lcom/android/server/wifi/ConnectionFailureNotificationBuilder;Lcom/android/server/wifi/WifiDialogManager;)V
    .registers 9

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    iput-object p1, p0, Lcom/android/server/wifi/ConnectionFailureNotifier;->mContext:Landroid/net/wifi/WifiContext;

    .line 60
    iput-object p2, p0, Lcom/android/server/wifi/ConnectionFailureNotifier;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    .line 61
    iput-object p3, p0, Lcom/android/server/wifi/ConnectionFailureNotifier;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 62
    iput-object p4, p0, Lcom/android/server/wifi/ConnectionFailureNotifier;->mWifiConnectivityManager:Lcom/android/server/wifi/WifiConnectivityManager;

    .line 63
    iput-object p6, p0, Lcom/android/server/wifi/ConnectionFailureNotifier;->mNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

    .line 64
    iput-object p8, p0, Lcom/android/server/wifi/ConnectionFailureNotifier;->mWifiDialogManager:Lcom/android/server/wifi/WifiDialogManager;

    .line 65
    iput-object p5, p0, Lcom/android/server/wifi/ConnectionFailureNotifier;->mHandler:Landroid/os/Handler;

    .line 66
    iput-object p7, p0, Lcom/android/server/wifi/ConnectionFailureNotifier;->mConnectionFailureNotificationBuilder:Lcom/android/server/wifi/ConnectionFailureNotificationBuilder;

    .line 68
    new-instance p2, Landroid/content/IntentFilter;

    invoke-direct {p2}, Landroid/content/IntentFilter;-><init>()V

    .line 69
    const-string p3, "com.android.server.wifi.ACTION_SHOW_SET_RANDOMIZATION_DETAILS"

    invoke-virtual {p2, p3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 71
    new-instance p3, Lcom/android/server/wifi/ConnectionFailureNotifier$1;

    invoke-direct {p3, p0}, Lcom/android/server/wifi/ConnectionFailureNotifier$1;-><init>(Lcom/android/server/wifi/ConnectionFailureNotifier;)V

    invoke-virtual {p1, p3, p2}, Landroid/net/wifi/WifiContext;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method private showRandomizationSettingsDialog(ILjava/lang/String;)V
    .registers 6

    .line 112
    iget-object v0, p0, Lcom/android/server/wifi/ConnectionFailureNotifier;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v0}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 113
    iget-object v1, p0, Lcom/android/server/wifi/ConnectionFailureNotifier;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {v1, p1}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p1

    if-eqz p1, :cond_68

    .line 118
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getSsidAndSecurityTypeString()Ljava/lang/String;

    move-result-object v1

    .line 117
    invoke-static {p2, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_19

    goto :goto_68

    .line 125
    :cond_19
    new-instance p2, Lcom/android/server/wifi/ConnectionFailureNotifier$2;

    invoke-direct {p2, p0, p1}, Lcom/android/server/wifi/ConnectionFailureNotifier$2;-><init>(Lcom/android/server/wifi/ConnectionFailureNotifier;Landroid/net/wifi/WifiConfiguration;)V

    .line 167
    iget-object v1, p0, Lcom/android/server/wifi/ConnectionFailureNotifier;->mWifiDialogManager:Lcom/android/server/wifi/WifiDialogManager;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiDialogManager;->createSimpleDialogBuilder()Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;

    move-result-object v1

    const v2, 0x7f080042

    .line 168
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->setTitle(Ljava/lang/String;)Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;

    move-result-object v1

    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const v2, 0x7f08003f

    .line 169
    invoke-virtual {v0, v2, p1}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->setMessage(Ljava/lang/String;)Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;

    move-result-object p1

    const v1, 0x7f08003d

    .line 172
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 171
    invoke-virtual {p1, v1}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->setPositiveButtonText(Ljava/lang/String;)Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;

    move-result-object p1

    const/high16 v1, 0x1040000

    .line 173
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->setNegativeButtonText(Ljava/lang/String;)Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;

    move-result-object p1

    new-instance v0, Lcom/android/server/wifi/WifiThreadRunner;

    iget-object p0, p0, Lcom/android/server/wifi/ConnectionFailureNotifier;->mHandler:Landroid/os/Handler;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/WifiThreadRunner;-><init>(Landroid/os/Handler;)V

    .line 174
    invoke-virtual {p1, p2, v0}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->setCallback(Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;Lcom/android/server/wifi/WifiThreadRunner;)Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;

    move-result-object p0

    .line 175
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->build()Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

    move-result-object p0

    .line 176
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;->launchDialog()V

    return-void

    :cond_68
    :goto_68
    const p1, 0x7f080040

    .line 119
    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 121
    iget-object p2, p0, Lcom/android/server/wifi/ConnectionFailureNotifier;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object p0, p0, Lcom/android/server/wifi/ConnectionFailureNotifier;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {p2, p0, p1}, Lcom/android/server/wifi/FrameworkFacade;->showToast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public showFailedToConnectDueToNoRandomizedMacSupportNotification(I)V
    .registers 3

    .line 97
    iget-object v0, p0, Lcom/android/server/wifi/ConnectionFailureNotifier;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p1

    if-nez p1, :cond_9

    return-void

    .line 101
    :cond_9
    iget-object v0, p0, Lcom/android/server/wifi/ConnectionFailureNotifier;->mConnectionFailureNotificationBuilder:Lcom/android/server/wifi/ConnectionFailureNotificationBuilder;

    .line 102
    invoke-virtual {v0, p1}, Lcom/android/server/wifi/ConnectionFailureNotificationBuilder;->buildNoMacRandomizationSupportNotification(Landroid/net/wifi/WifiConfiguration;)Landroid/app/Notification;

    move-result-object p1

    .line 103
    iget-object p0, p0, Lcom/android/server/wifi/ConnectionFailureNotifier;->mNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

    const/16 v0, 0x38

    invoke-virtual {p0, v0, p1}, Lcom/android/server/wifi/WifiNotificationManager;->notify(ILandroid/app/Notification;)V

    return-void
.end method
