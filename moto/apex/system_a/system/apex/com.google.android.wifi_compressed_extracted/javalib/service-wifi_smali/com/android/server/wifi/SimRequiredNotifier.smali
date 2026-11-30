.class public Lcom/android/server/wifi/SimRequiredNotifier;
.super Ljava/lang/Object;
.source "SimRequiredNotifier.java"


# instance fields
.field private final mContext:Landroid/net/wifi/WifiContext;

.field private final mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

.field private final mNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;


# direct methods
.method public constructor <init>(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/FrameworkFacade;Lcom/android/server/wifi/WifiNotificationManager;)V
    .registers 4

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput-object p1, p0, Lcom/android/server/wifi/SimRequiredNotifier;->mContext:Landroid/net/wifi/WifiContext;

    .line 44
    iput-object p2, p0, Lcom/android/server/wifi/SimRequiredNotifier;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    .line 45
    iput-object p3, p0, Lcom/android/server/wifi/SimRequiredNotifier;->mNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

    return-void
.end method

.method private showNotification(Ljava/lang/String;Ljava/lang/String;)V
    .registers 9

    .line 69
    iget-object v0, p0, Lcom/android/server/wifi/SimRequiredNotifier;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v1, p0, Lcom/android/server/wifi/SimRequiredNotifier;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/FrameworkFacade;->getSettingsPackageName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_b

    return-void

    .line 71
    :cond_b
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.WIRELESS_SETTINGS"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v2, 0x10000000

    .line 72
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v1

    .line 73
    invoke-virtual {v1, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 75
    iget-object v1, p0, Lcom/android/server/wifi/SimRequiredNotifier;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v1}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f080095

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 77
    iget-object v2, p0, Lcom/android/server/wifi/SimRequiredNotifier;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v2}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    .line 79
    const-string v3, ""

    if-nez p1, :cond_34

    move-object p1, v3

    :cond_34
    if-nez p2, :cond_37

    move-object p2, v3

    .line 80
    :cond_37
    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    const p2, 0x7f080094

    .line 77
    invoke-virtual {v2, p2, p1}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 81
    iget-object p2, p0, Lcom/android/server/wifi/SimRequiredNotifier;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v2, p0, Lcom/android/server/wifi/SimRequiredNotifier;->mContext:Landroid/net/wifi/WifiContext;

    const-string v3, "NETWORK_ALERTS"

    invoke-virtual {p2, v2, v3}, Lcom/android/server/wifi/FrameworkFacade;->makeNotificationBuilder(Landroid/content/Context;Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object p2

    const/4 v2, 0x1

    .line 83
    invoke-virtual {p2, v2}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object p2

    const/4 v3, 0x0

    .line 84
    invoke-virtual {p2, v3}, Landroid/app/Notification$Builder;->setShowWhen(Z)Landroid/app/Notification$Builder;

    move-result-object p2

    .line 85
    invoke-virtual {p2, v2}, Landroid/app/Notification$Builder;->setLocalOnly(Z)Landroid/app/Notification$Builder;

    move-result-object p2

    iget-object v2, p0, Lcom/android/server/wifi/SimRequiredNotifier;->mContext:Landroid/net/wifi/WifiContext;

    .line 86
    invoke-virtual {v2}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    iget-object v4, p0, Lcom/android/server/wifi/SimRequiredNotifier;->mContext:Landroid/net/wifi/WifiContext;

    .line 87
    invoke-virtual {v4}, Landroid/net/wifi/WifiContext;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v4

    const v5, 0x106001c

    .line 86
    invoke-virtual {v2, v5, v4}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v2

    invoke-virtual {p2, v2}, Landroid/app/Notification$Builder;->setColor(I)Landroid/app/Notification$Builder;

    move-result-object p2

    .line 88
    invoke-virtual {p2, v1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p2

    .line 89
    invoke-virtual {p2, v1}, Landroid/app/Notification$Builder;->setTicker(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p2

    .line 90
    invoke-virtual {p2, p1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p2

    new-instance v1, Landroid/app/Notification$BigTextStyle;

    invoke-direct {v1}, Landroid/app/Notification$BigTextStyle;-><init>()V

    .line 91
    invoke-virtual {v1, p1}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    move-result-object p1

    iget-object p2, p0, Lcom/android/server/wifi/SimRequiredNotifier;->mContext:Landroid/net/wifi/WifiContext;

    .line 92
    invoke-virtual {p2}, Landroid/net/wifi/WifiContext;->getWifiOverlayApkPkgName()Ljava/lang/String;

    move-result-object p2

    const v1, 0x7f030001

    invoke-static {p2, v1}, Landroid/graphics/drawable/Icon;->createWithResource(Ljava/lang/String;I)Landroid/graphics/drawable/Icon;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setSmallIcon(Landroid/graphics/drawable/Icon;)Landroid/app/Notification$Builder;

    move-result-object p1

    iget-object p2, p0, Lcom/android/server/wifi/SimRequiredNotifier;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v1, p0, Lcom/android/server/wifi/SimRequiredNotifier;->mContext:Landroid/net/wifi/WifiContext;

    const/high16 v2, 0xc000000

    .line 94
    invoke-virtual {p2, v1, v3, v0, v2}, Lcom/android/server/wifi/FrameworkFacade;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 97
    iget-object p0, p0, Lcom/android/server/wifi/SimRequiredNotifier;->mNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

    const/16 p2, 0x3c

    invoke-virtual {p1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    invoke-virtual {p0, p2, p1}, Lcom/android/server/wifi/WifiNotificationManager;->notify(ILandroid/app/Notification;)V

    return-void
.end method


# virtual methods
.method public dismissSimRequiredNotification()V
    .registers 2

    .line 65
    iget-object p0, p0, Lcom/android/server/wifi/SimRequiredNotifier;->mNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

    const/16 v0, 0x3c

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiNotificationManager;->cancel(I)V

    return-void
.end method

.method public showSimRequiredNotification(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)V
    .registers 4

    .line 53
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 54
    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->providerFriendlyName:Ljava/lang/String;

    goto :goto_b

    .line 56
    :cond_9
    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 58
    :goto_b
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SimRequiredNotifier;->showNotification(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
