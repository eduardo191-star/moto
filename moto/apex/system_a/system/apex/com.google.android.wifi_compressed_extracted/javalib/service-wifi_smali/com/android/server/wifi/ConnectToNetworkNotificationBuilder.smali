.class public Lcom/android/server/wifi/ConnectToNetworkNotificationBuilder;
.super Ljava/lang/Object;
.source "ConnectToNetworkNotificationBuilder.java"


# instance fields
.field private final mContext:Landroid/net/wifi/WifiContext;

.field private final mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;


# direct methods
.method public constructor <init>(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/FrameworkFacade;)V
    .registers 3

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    iput-object p1, p0, Lcom/android/server/wifi/ConnectToNetworkNotificationBuilder;->mContext:Landroid/net/wifi/WifiContext;

    .line 64
    iput-object p2, p0, Lcom/android/server/wifi/ConnectToNetworkNotificationBuilder;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    return-void
.end method

.method private createNotificationBuilder(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;)Landroid/app/Notification$Builder;
    .registers 7

    .line 171
    iget-object v0, p0, Lcom/android/server/wifi/ConnectToNetworkNotificationBuilder;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v1, p0, Lcom/android/server/wifi/ConnectToNetworkNotificationBuilder;->mContext:Landroid/net/wifi/WifiContext;

    const-string v2, "NETWORK_AVAILABLE"

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/FrameworkFacade;->makeNotificationBuilder(Landroid/content/Context;Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ConnectToNetworkNotificationBuilder;->mContext:Landroid/net/wifi/WifiContext;

    .line 173
    invoke-virtual {v1}, Landroid/net/wifi/WifiContext;->getWifiOverlayApkPkgName()Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f030001

    invoke-static {v1, v2}, Landroid/graphics/drawable/Icon;->createWithResource(Ljava/lang/String;I)Landroid/graphics/drawable/Icon;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setSmallIcon(Landroid/graphics/drawable/Icon;)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 175
    invoke-virtual {v0, p1}, Landroid/app/Notification$Builder;->setTicker(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 176
    invoke-virtual {v0, p1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 177
    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    const-string p2, "com.android.server.wifi.ConnectToNetworkNotification.USER_DISMISSED_NOTIFICATION"

    .line 178
    invoke-direct {p0, p2, p3}, Lcom/android/server/wifi/ConnectToNetworkNotificationBuilder;->getPrivateBroadcast(Ljava/lang/String;Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setDeleteIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p1

    const/4 p2, 0x0

    .line 179
    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setShowWhen(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    const/4 p2, 0x1

    .line 180
    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setLocalOnly(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    iget-object p2, p0, Lcom/android/server/wifi/ConnectToNetworkNotificationBuilder;->mContext:Landroid/net/wifi/WifiContext;

    .line 181
    invoke-virtual {p2}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    iget-object p0, p0, Lcom/android/server/wifi/ConnectToNetworkNotificationBuilder;->mContext:Landroid/net/wifi/WifiContext;

    .line 183
    invoke-virtual {p0}, Landroid/net/wifi/WifiContext;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p0

    const p3, 0x106001c

    .line 181
    invoke-virtual {p2, p3, p0}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/app/Notification$Builder;->setColor(I)Landroid/app/Notification$Builder;

    move-result-object p0

    return-object p0
.end method

.method private getNotifierRequestCode(Ljava/lang/String;)I
    .registers 2

    .line 162
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    const-string p0, "WifiOpenNetworkNotifier"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_d

    const/4 p0, 0x0

    return p0

    :cond_d
    const/4 p0, 0x1

    return p0
.end method

.method private getPrivateBroadcast(Ljava/lang/String;Ljava/lang/String;)Landroid/app/PendingIntent;
    .registers 5

    .line 187
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/android/server/wifi/ConnectToNetworkNotificationBuilder;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {p1}, Landroid/net/wifi/WifiContext;->getServiceWifiPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    if-eqz p2, :cond_1b

    .line 190
    const-string v0, "com.android.server.wifi.ConnectToNetworkNotification.AVAILABLE_NETWORK_NOTIFIER_TAG"

    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 191
    invoke-direct {p0, p2}, Lcom/android/server/wifi/ConnectToNetworkNotificationBuilder;->getNotifierRequestCode(Ljava/lang/String;)I

    move-result p2

    goto :goto_1c

    :cond_1b
    const/4 p2, 0x0

    .line 193
    :goto_1c
    iget-object v0, p0, Lcom/android/server/wifi/ConnectToNetworkNotificationBuilder;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object p0, p0, Lcom/android/server/wifi/ConnectToNetworkNotificationBuilder;->mContext:Landroid/net/wifi/WifiContext;

    const/high16 v1, 0xc000000

    invoke-virtual {v0, p0, p2, p1, v1}, Lcom/android/server/wifi/FrameworkFacade;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public createConnectToAvailableNetworkNotification(Ljava/lang/String;Landroid/net/wifi/ScanResult;)Landroid/app/Notification;
    .registers 10

    .line 80
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    const-string v0, "WifiOpenNetworkNotifier"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_18

    .line 85
    const-string p0, "Unknown network notifier."

    invoke-virtual {p0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "ConnectToNetworkNotificationBuilder"

    invoke-static {p1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 82
    :cond_18
    iget-object v0, p0, Lcom/android/server/wifi/ConnectToNetworkNotificationBuilder;->mContext:Landroid/net/wifi/WifiContext;

    const v2, 0x7f08001e

    invoke-virtual {v0, v2}, Landroid/net/wifi/WifiContext;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    .line 89
    new-instance v2, Landroid/app/Notification$Action$Builder;

    iget-object v3, p0, Lcom/android/server/wifi/ConnectToNetworkNotificationBuilder;->mContext:Landroid/net/wifi/WifiContext;

    .line 91
    invoke-virtual {v3}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f08001c

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v3

    const-string v4, "com.android.server.wifi.ConnectToNetworkNotification.CONNECT_TO_NETWORK"

    .line 92
    invoke-direct {p0, v4, p1}, Lcom/android/server/wifi/ConnectToNetworkNotificationBuilder;->getPrivateBroadcast(Ljava/lang/String;Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v4

    invoke-direct {v2, v1, v3, v4}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 94
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v3

    if-eqz v3, :cond_43

    const/4 v3, 0x1

    .line 95
    invoke-virtual {v2, v3}, Landroid/app/Notification$Action$Builder;->setAuthenticationRequired(Z)Landroid/app/Notification$Action$Builder;

    .line 97
    :cond_43
    invoke-virtual {v2}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object v2

    .line 98
    new-instance v3, Landroid/app/Notification$Action$Builder;

    iget-object v4, p0, Lcom/android/server/wifi/ConnectToNetworkNotificationBuilder;->mContext:Landroid/net/wifi/WifiContext;

    .line 99
    invoke-virtual {v4}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f08001b

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v4

    .line 100
    const-string v5, "com.android.server.wifi.ConnectToNetworkNotification.PICK_WIFI_NETWORK"

    invoke-direct {p0, v5, p1}, Lcom/android/server/wifi/ConnectToNetworkNotificationBuilder;->getPrivateBroadcast(Ljava/lang/String;Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v6

    invoke-direct {v3, v1, v4, v6}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    invoke-virtual {v3}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object v1

    .line 101
    iget-object p2, p2, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    .line 102
    invoke-direct {p0, v0, p2, p1}, Lcom/android/server/wifi/ConnectToNetworkNotificationBuilder;->createNotificationBuilder(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object p2

    .line 103
    invoke-direct {p0, v5, p1}, Lcom/android/server/wifi/ConnectToNetworkNotificationBuilder;->getPrivateBroadcast(Ljava/lang/String;Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 104
    invoke-virtual {p0, v2}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 105
    invoke-virtual {p0, v1}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 108
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result p1

    if-nez p1, :cond_83

    const/4 p1, -0x1

    .line 109
    invoke-virtual {p0, p1}, Landroid/app/Notification$Builder;->setVisibility(I)Landroid/app/Notification$Builder;

    .line 111
    :cond_83
    invoke-virtual {p0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p0

    return-object p0
.end method

.method public createNetworkConnectedNotification(Ljava/lang/String;Landroid/net/wifi/ScanResult;)Landroid/app/Notification;
    .registers 5

    .line 138
    iget-object v0, p0, Lcom/android/server/wifi/ConnectToNetworkNotificationBuilder;->mContext:Landroid/net/wifi/WifiContext;

    const v1, 0x7f08001f

    .line 139
    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiContext;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    iget-object p2, p2, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    .line 138
    invoke-direct {p0, v0, p2, p1}, Lcom/android/server/wifi/ConnectToNetworkNotificationBuilder;->createNotificationBuilder(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 141
    invoke-virtual {p0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p0

    return-object p0
.end method

.method public createNetworkConnectingNotification(Ljava/lang/String;Landroid/net/wifi/ScanResult;)Landroid/app/Notification;
    .registers 5

    .line 123
    iget-object v0, p0, Lcom/android/server/wifi/ConnectToNetworkNotificationBuilder;->mContext:Landroid/net/wifi/WifiContext;

    const v1, 0x7f080020

    .line 124
    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiContext;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    iget-object p2, p2, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    .line 123
    invoke-direct {p0, v0, p2, p1}, Lcom/android/server/wifi/ConnectToNetworkNotificationBuilder;->createNotificationBuilder(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object p0

    const/4 p1, 0x0

    const/4 p2, 0x1

    .line 126
    invoke-virtual {p0, p1, p1, p2}, Landroid/app/Notification$Builder;->setProgress(IIZ)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 127
    invoke-virtual {p0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p0

    return-object p0
.end method

.method public createNetworkFailedNotification(Ljava/lang/String;)Landroid/app/Notification;
    .registers 5

    .line 151
    iget-object v0, p0, Lcom/android/server/wifi/ConnectToNetworkNotificationBuilder;->mContext:Landroid/net/wifi/WifiContext;

    const v1, 0x7f080021

    .line 152
    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiContext;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ConnectToNetworkNotificationBuilder;->mContext:Landroid/net/wifi/WifiContext;

    const v2, 0x7f08001d

    .line 153
    invoke-virtual {v1, v2}, Landroid/net/wifi/WifiContext;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    .line 151
    invoke-direct {p0, v0, v1, p1}, Lcom/android/server/wifi/ConnectToNetworkNotificationBuilder;->createNotificationBuilder(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object v0

    const-string v1, "com.android.server.wifi.ConnectToNetworkNotification.PICK_NETWORK_AFTER_FAILURE"

    .line 155
    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/ConnectToNetworkNotificationBuilder;->getPrivateBroadcast(Ljava/lang/String;Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object p0

    .line 154
    invoke-virtual {v0, p0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p0

    const/4 p1, 0x1

    .line 157
    invoke-virtual {p0, p1}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 158
    invoke-virtual {p0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p0

    return-object p0
.end method
