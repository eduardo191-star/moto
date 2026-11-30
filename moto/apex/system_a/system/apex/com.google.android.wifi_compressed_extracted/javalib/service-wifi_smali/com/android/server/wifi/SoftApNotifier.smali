.class public Lcom/android/server/wifi/SoftApNotifier;
.super Ljava/lang/Object;
.source "SoftApNotifier.java"


# static fields
.field public static final ACTION_HOTSPOT_PREFERENCES:Ljava/lang/String; = "com.android.settings.WIFI_TETHER_SETTINGS"

.field public static final NOTIFICATION_ID_SOFTAP_AUTO_DISABLED:I = 0x3a


# instance fields
.field private final mContext:Landroid/net/wifi/WifiContext;

.field private final mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

.field private final mNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;


# direct methods
.method public constructor <init>(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/FrameworkFacade;Lcom/android/server/wifi/WifiNotificationManager;)V
    .registers 4

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    iput-object p1, p0, Lcom/android/server/wifi/SoftApNotifier;->mContext:Landroid/net/wifi/WifiContext;

    .line 50
    iput-object p2, p0, Lcom/android/server/wifi/SoftApNotifier;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    .line 51
    iput-object p3, p0, Lcom/android/server/wifi/SoftApNotifier;->mNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

    return-void
.end method

.method private buildSoftApShutdownTimeoutExpiredNotification()Landroid/app/Notification;
    .registers 6

    .line 71
    iget-object v0, p0, Lcom/android/server/wifi/SoftApNotifier;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v0}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f080097

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 73
    iget-object v1, p0, Lcom/android/server/wifi/SoftApNotifier;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v1}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f080096

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 76
    iget-object v2, p0, Lcom/android/server/wifi/SoftApNotifier;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v3, p0, Lcom/android/server/wifi/SoftApNotifier;->mContext:Landroid/net/wifi/WifiContext;

    const-string v4, "NETWORK_STATUS"

    invoke-virtual {v2, v3, v4}, Lcom/android/server/wifi/FrameworkFacade;->makeNotificationBuilder(Landroid/content/Context;Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/wifi/SoftApNotifier;->mContext:Landroid/net/wifi/WifiContext;

    .line 78
    invoke-virtual {v3}, Landroid/net/wifi/WifiContext;->getWifiOverlayApkPkgName()Ljava/lang/String;

    move-result-object v3

    const/high16 v4, 0x7f030000

    invoke-static {v3, v4}, Landroid/graphics/drawable/Icon;->createWithResource(Ljava/lang/String;I)Landroid/graphics/drawable/Icon;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/app/Notification$Builder;->setSmallIcon(Landroid/graphics/drawable/Icon;)Landroid/app/Notification$Builder;

    move-result-object v2

    .line 80
    invoke-virtual {v2, v0}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v2

    .line 81
    invoke-virtual {v2, v1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 82
    invoke-direct {p0}, Lcom/android/server/wifi/SoftApNotifier;->launchWifiTetherSettings()Landroid/app/PendingIntent;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 83
    invoke-virtual {v1, v0}, Landroid/app/Notification$Builder;->setTicker(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    const/4 v1, 0x0

    .line 84
    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setShowWhen(Z)Landroid/app/Notification$Builder;

    move-result-object v0

    const/4 v1, 0x1

    .line 85
    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setLocalOnly(Z)Landroid/app/Notification$Builder;

    move-result-object v0

    iget-object v2, p0, Lcom/android/server/wifi/SoftApNotifier;->mContext:Landroid/net/wifi/WifiContext;

    .line 86
    invoke-virtual {v2}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    iget-object p0, p0, Lcom/android/server/wifi/SoftApNotifier;->mContext:Landroid/net/wifi/WifiContext;

    .line 87
    invoke-virtual {p0}, Landroid/net/wifi/WifiContext;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p0

    const v3, 0x106001c

    .line 86
    invoke-virtual {v2, v3, p0}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/app/Notification$Builder;->setColor(I)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 88
    invoke-virtual {p0, v1}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 89
    invoke-virtual {p0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p0

    return-object p0
.end method

.method private launchWifiTetherSettings()Landroid/app/PendingIntent;
    .registers 5

    .line 93
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.android.settings.WIFI_TETHER_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v1, 0x10000000

    .line 94
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/SoftApNotifier;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v2, p0, Lcom/android/server/wifi/SoftApNotifier;->mContext:Landroid/net/wifi/WifiContext;

    .line 95
    invoke-virtual {v1, v2}, Lcom/android/server/wifi/FrameworkFacade;->getSettingsPackageName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 96
    iget-object v1, p0, Lcom/android/server/wifi/SoftApNotifier;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object p0, p0, Lcom/android/server/wifi/SoftApNotifier;->mContext:Landroid/net/wifi/WifiContext;

    const/4 v2, 0x0

    const/high16 v3, 0xc000000

    invoke-virtual {v1, p0, v2, v0, v3}, Lcom/android/server/wifi/FrameworkFacade;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public dismissSoftApShutdownTimeoutExpiredNotification()V
    .registers 2

    .line 67
    iget-object p0, p0, Lcom/android/server/wifi/SoftApNotifier;->mNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

    const/16 v0, 0x3a

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiNotificationManager;->cancel(I)V

    return-void
.end method

.method public showSoftApShutdownTimeoutExpiredNotification()V
    .registers 3

    .line 58
    iget-object v0, p0, Lcom/android/server/wifi/SoftApNotifier;->mNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

    const/16 v1, 0x3a

    .line 59
    invoke-direct {p0}, Lcom/android/server/wifi/SoftApNotifier;->buildSoftApShutdownTimeoutExpiredNotification()Landroid/app/Notification;

    move-result-object p0

    .line 58
    invoke-virtual {v0, v1, p0}, Lcom/android/server/wifi/WifiNotificationManager;->notify(ILandroid/app/Notification;)V

    return-void
.end method
