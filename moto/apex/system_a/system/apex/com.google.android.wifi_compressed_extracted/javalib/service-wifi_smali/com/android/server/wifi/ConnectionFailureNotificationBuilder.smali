.class public Lcom/android/server/wifi/ConnectionFailureNotificationBuilder;
.super Ljava/lang/Object;
.source "ConnectionFailureNotificationBuilder.java"


# instance fields
.field private final mContext:Landroid/net/wifi/WifiContext;

.field private final mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;


# direct methods
.method public constructor <init>(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/FrameworkFacade;)V
    .registers 3

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    iput-object p1, p0, Lcom/android/server/wifi/ConnectionFailureNotificationBuilder;->mContext:Landroid/net/wifi/WifiContext;

    .line 48
    iput-object p2, p0, Lcom/android/server/wifi/ConnectionFailureNotificationBuilder;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    return-void
.end method


# virtual methods
.method public buildNoMacRandomizationSupportNotification(Landroid/net/wifi/WifiConfiguration;)Landroid/app/Notification;
    .registers 8

    .line 58
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 59
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getSsidAndSecurityTypeString()Ljava/lang/String;

    move-result-object v1

    .line 60
    iget-object v2, p0, Lcom/android/server/wifi/ConnectionFailureNotificationBuilder;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v2}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f080039

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 62
    iget-object v2, p0, Lcom/android/server/wifi/ConnectionFailureNotificationBuilder;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v2}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f080038

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 65
    new-instance v3, Landroid/content/Intent;

    const-string v4, "com.android.server.wifi.ACTION_SHOW_SET_RANDOMIZATION_DETAILS"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/android/server/wifi/ConnectionFailureNotificationBuilder;->mContext:Landroid/net/wifi/WifiContext;

    .line 66
    invoke-virtual {v4}, Landroid/net/wifi/WifiContext;->getServiceWifiPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v3

    .line 67
    const-string v4, "com.android.server.wifi.RANDOMIZATION_SETTINGS_NETWORK_ID"

    iget p1, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v3, v4, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 68
    const-string p1, "com.android.server.wifi.RANDOMIZATION_SETTINGS_NETWORK_SSID"

    invoke-virtual {v3, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 69
    iget-object p1, p0, Lcom/android/server/wifi/ConnectionFailureNotificationBuilder;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v1, p0, Lcom/android/server/wifi/ConnectionFailureNotificationBuilder;->mContext:Landroid/net/wifi/WifiContext;

    const/high16 v4, 0xc000000

    const/4 v5, 0x0

    invoke-virtual {p1, v1, v5, v3, v4}, Lcom/android/server/wifi/FrameworkFacade;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    .line 73
    iget-object v1, p0, Lcom/android/server/wifi/ConnectionFailureNotificationBuilder;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v3, p0, Lcom/android/server/wifi/ConnectionFailureNotificationBuilder;->mContext:Landroid/net/wifi/WifiContext;

    const-string v4, "NETWORK_ALERTS"

    invoke-virtual {v1, v3, v4}, Lcom/android/server/wifi/FrameworkFacade;->makeNotificationBuilder(Landroid/content/Context;Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object v1

    iget-object v3, p0, Lcom/android/server/wifi/ConnectionFailureNotificationBuilder;->mContext:Landroid/net/wifi/WifiContext;

    .line 75
    invoke-virtual {v3}, Landroid/net/wifi/WifiContext;->getWifiOverlayApkPkgName()Ljava/lang/String;

    move-result-object v3

    const v4, 0x7f030001

    invoke-static {v3, v4}, Landroid/graphics/drawable/Icon;->createWithResource(Ljava/lang/String;I)Landroid/graphics/drawable/Icon;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/app/Notification$Builder;->setSmallIcon(Landroid/graphics/drawable/Icon;)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 77
    invoke-virtual {v1, v0}, Landroid/app/Notification$Builder;->setTicker(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 78
    invoke-virtual {v1, v0}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 79
    invoke-virtual {v0, v2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 80
    invoke-virtual {v0, p1}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 81
    invoke-virtual {p1, v5}, Landroid/app/Notification$Builder;->setShowWhen(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    const/4 v0, 0x1

    .line 82
    invoke-virtual {p1, v0}, Landroid/app/Notification$Builder;->setLocalOnly(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    iget-object v1, p0, Lcom/android/server/wifi/ConnectionFailureNotificationBuilder;->mContext:Landroid/net/wifi/WifiContext;

    .line 83
    invoke-virtual {v1}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget-object p0, p0, Lcom/android/server/wifi/ConnectionFailureNotificationBuilder;->mContext:Landroid/net/wifi/WifiContext;

    .line 84
    invoke-virtual {p0}, Landroid/net/wifi/WifiContext;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p0

    const v2, 0x106001c

    .line 83
    invoke-virtual {v1, v2, p0}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/app/Notification$Builder;->setColor(I)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 85
    invoke-virtual {p0, v0}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 86
    invoke-virtual {p0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p0

    return-object p0
.end method
