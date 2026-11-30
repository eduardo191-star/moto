.class public Lcom/android/server/wifi/WakeupNotificationFactory;
.super Ljava/lang/Object;
.source "WakeupNotificationFactory.java"


# instance fields
.field private final mContext:Landroid/net/wifi/WifiContext;

.field private final mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;


# direct methods
.method constructor <init>(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/FrameworkFacade;)V
    .registers 3

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    iput-object p1, p0, Lcom/android/server/wifi/WakeupNotificationFactory;->mContext:Landroid/net/wifi/WifiContext;

    .line 49
    iput-object p2, p0, Lcom/android/server/wifi/WakeupNotificationFactory;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    return-void
.end method

.method private getPrivateBroadcast(Ljava/lang/String;)Landroid/app/PendingIntent;
    .registers 5

    .line 84
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/android/server/wifi/WakeupNotificationFactory;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {p1}, Landroid/net/wifi/WifiContext;->getServiceWifiPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 85
    iget-object v0, p0, Lcom/android/server/wifi/WakeupNotificationFactory;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object p0, p0, Lcom/android/server/wifi/WakeupNotificationFactory;->mContext:Landroid/net/wifi/WifiContext;

    const/4 v1, 0x0

    const/high16 v2, 0xc000000

    invoke-virtual {v0, p0, v1, p1, v2}, Lcom/android/server/wifi/FrameworkFacade;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public createOnboardingNotification()Landroid/app/Notification;
    .registers 8

    .line 56
    iget-object v0, p0, Lcom/android/server/wifi/WakeupNotificationFactory;->mContext:Landroid/net/wifi/WifiContext;

    const v1, 0x7f0800c0

    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiContext;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    .line 57
    iget-object v1, p0, Lcom/android/server/wifi/WakeupNotificationFactory;->mContext:Landroid/net/wifi/WifiContext;

    const v2, 0x7f0800bf

    invoke-virtual {v1, v2}, Landroid/net/wifi/WifiContext;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    .line 58
    iget-object v2, p0, Lcom/android/server/wifi/WakeupNotificationFactory;->mContext:Landroid/net/wifi/WifiContext;

    const v3, 0x7f0800be

    invoke-virtual {v2, v3}, Landroid/net/wifi/WifiContext;->getText(I)Ljava/lang/CharSequence;

    move-result-object v2

    .line 59
    iget-object v3, p0, Lcom/android/server/wifi/WakeupNotificationFactory;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v3}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    iget-object v4, p0, Lcom/android/server/wifi/WakeupNotificationFactory;->mContext:Landroid/net/wifi/WifiContext;

    .line 60
    invoke-virtual {v4}, Landroid/net/wifi/WifiContext;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v4

    const v5, 0x106001c

    invoke-virtual {v3, v5, v4}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v3

    .line 62
    new-instance v4, Landroid/app/Notification$Action$Builder;

    const-string v5, "com.android.server.wifi.wakeup.TURN_OFF_WIFI_WAKE"

    .line 63
    invoke-direct {p0, v5}, Lcom/android/server/wifi/WakeupNotificationFactory;->getPrivateBroadcast(Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v5

    const/4 v6, 0x0

    invoke-direct {v4, v6, v2, v5}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 64
    invoke-virtual {v4}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object v2

    .line 66
    iget-object v4, p0, Lcom/android/server/wifi/WakeupNotificationFactory;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v5, p0, Lcom/android/server/wifi/WakeupNotificationFactory;->mContext:Landroid/net/wifi/WifiContext;

    const-string v6, "NETWORK_STATUS"

    invoke-virtual {v4, v5, v6}, Lcom/android/server/wifi/FrameworkFacade;->makeNotificationBuilder(Landroid/content/Context;Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object v4

    iget-object v5, p0, Lcom/android/server/wifi/WakeupNotificationFactory;->mContext:Landroid/net/wifi/WifiContext;

    .line 68
    invoke-virtual {v5}, Landroid/net/wifi/WifiContext;->getWifiOverlayApkPkgName()Ljava/lang/String;

    move-result-object v5

    const/high16 v6, 0x7f030000

    invoke-static {v5, v6}, Landroid/graphics/drawable/Icon;->createWithResource(Ljava/lang/String;I)Landroid/graphics/drawable/Icon;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/app/Notification$Builder;->setSmallIcon(Landroid/graphics/drawable/Icon;)Landroid/app/Notification$Builder;

    move-result-object v4

    .line 70
    invoke-virtual {v4, v0}, Landroid/app/Notification$Builder;->setTicker(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v4

    .line 71
    invoke-virtual {v4, v0}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 72
    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    const-string v1, "com.android.server.wifi.wakeup.OPEN_WIFI_PREFERENCES"

    .line 73
    invoke-direct {p0, v1}, Lcom/android/server/wifi/WakeupNotificationFactory;->getPrivateBroadcast(Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v0

    const-string v1, "com.android.server.wifi.wakeup.DISMISS_NOTIFICATION"

    .line 74
    invoke-direct {p0, v1}, Lcom/android/server/wifi/WakeupNotificationFactory;->getPrivateBroadcast(Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/app/Notification$Builder;->setDeleteIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 75
    invoke-virtual {p0, v2}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    move-result-object p0

    const/4 v0, 0x0

    .line 76
    invoke-virtual {p0, v0}, Landroid/app/Notification$Builder;->setShowWhen(Z)Landroid/app/Notification$Builder;

    move-result-object p0

    const/4 v0, 0x1

    .line 77
    invoke-virtual {p0, v0}, Landroid/app/Notification$Builder;->setLocalOnly(Z)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 78
    invoke-virtual {p0, v3}, Landroid/app/Notification$Builder;->setColor(I)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 79
    invoke-virtual {p0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p0

    return-object p0
.end method
