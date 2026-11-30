.class public Lcom/android/server/wifi/WrongPasswordNotifier;
.super Ljava/lang/Object;
.source "WrongPasswordNotifier.java"


# static fields
.field public static final NOTIFICATION_ID:I = 0x2a


# instance fields
.field private final mContext:Landroid/net/wifi/WifiContext;

.field private final mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

.field private final mNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

.field private mWrongPasswordDetected:Z


# direct methods
.method public constructor <init>(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/FrameworkFacade;Lcom/android/server/wifi/WifiNotificationManager;)V
    .registers 4

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    iput-object p1, p0, Lcom/android/server/wifi/WrongPasswordNotifier;->mContext:Landroid/net/wifi/WifiContext;

    .line 55
    iput-object p2, p0, Lcom/android/server/wifi/WrongPasswordNotifier;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    .line 56
    iput-object p3, p0, Lcom/android/server/wifi/WrongPasswordNotifier;->mNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

    return-void
.end method

.method private dismissNotification()V
    .registers 2

    .line 128
    iget-object p0, p0, Lcom/android/server/wifi/WrongPasswordNotifier;->mNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

    const/16 v0, 0x2a

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiNotificationManager;->cancel(I)V

    return-void
.end method

.method private showNotification(Landroid/net/wifi/WifiConfiguration;)V
    .registers 7

    .line 85
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-static {v0}, Landroid/net/wifi/WifiSsid;->fromString(Ljava/lang/String;)Landroid/net/wifi/WifiSsid;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiSsid;->getUtf8Text()Ljava/lang/CharSequence;

    move-result-object v0

    if-nez v0, :cond_e

    .line 93
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 95
    :cond_e
    iget-object p1, p0, Lcom/android/server/wifi/WrongPasswordNotifier;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v1, p0, Lcom/android/server/wifi/WrongPasswordNotifier;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {p1, v1}, Lcom/android/server/wifi/FrameworkFacade;->getSettingsPackageName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_19

    return-void

    .line 97
    :cond_19
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.WIFI_SETTINGS"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 98
    invoke-virtual {v1, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string v1, "wifi_start_connect_ssid"

    .line 99
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const/high16 v1, 0x4000000

    .line 100
    invoke-virtual {p1, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 101
    iget-object v1, p0, Lcom/android/server/wifi/WrongPasswordNotifier;->mContext:Landroid/net/wifi/WifiContext;

    const v2, 0x7f080021

    invoke-virtual {v1, v2}, Landroid/net/wifi/WifiContext;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 103
    iget-object v2, p0, Lcom/android/server/wifi/WrongPasswordNotifier;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v3, p0, Lcom/android/server/wifi/WrongPasswordNotifier;->mContext:Landroid/net/wifi/WifiContext;

    const-string v4, "NETWORK_ALERTS"

    invoke-virtual {v2, v3, v4}, Lcom/android/server/wifi/FrameworkFacade;->makeNotificationBuilder(Landroid/content/Context;Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object v2

    const/4 v3, 0x1

    .line 105
    invoke-virtual {v2, v3}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object v2

    const-wide/32 v3, 0x493e0

    .line 106
    invoke-virtual {v2, v3, v4}, Landroid/app/Notification$Builder;->setTimeoutAfter(J)Landroid/app/Notification$Builder;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/wifi/WrongPasswordNotifier;->mContext:Landroid/net/wifi/WifiContext;

    .line 108
    invoke-virtual {v3}, Landroid/net/wifi/WifiContext;->getWifiOverlayApkPkgName()Ljava/lang/String;

    move-result-object v3

    const v4, 0x7f030001

    invoke-static {v3, v4}, Landroid/graphics/drawable/Icon;->createWithResource(Ljava/lang/String;I)Landroid/graphics/drawable/Icon;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/app/Notification$Builder;->setSmallIcon(Landroid/graphics/drawable/Icon;)Landroid/app/Notification$Builder;

    move-result-object v2

    .line 110
    invoke-virtual {v2, v1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 111
    invoke-virtual {v1, v0}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/WrongPasswordNotifier;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v2, p0, Lcom/android/server/wifi/WrongPasswordNotifier;->mContext:Landroid/net/wifi/WifiContext;

    const/4 v3, 0x0

    const/high16 v4, 0xc000000

    .line 112
    invoke-virtual {v1, v2, v3, p1, v4}, Lcom/android/server/wifi/FrameworkFacade;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p1

    iget-object v0, p0, Lcom/android/server/wifi/WrongPasswordNotifier;->mContext:Landroid/net/wifi/WifiContext;

    .line 115
    invoke-virtual {v0}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x106001c

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/app/Notification$Builder;->setColor(I)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 117
    iget-object p0, p0, Lcom/android/server/wifi/WrongPasswordNotifier;->mNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

    const/16 v0, 0x2a

    invoke-virtual {p1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/android/server/wifi/WifiNotificationManager;->notify(ILandroid/app/Notification;)V

    return-void
.end method


# virtual methods
.method public onNewConnectionAttempt()V
    .registers 2

    .line 73
    iget-boolean v0, p0, Lcom/android/server/wifi/WrongPasswordNotifier;->mWrongPasswordDetected:Z

    if-eqz v0, :cond_a

    .line 74
    invoke-direct {p0}, Lcom/android/server/wifi/WrongPasswordNotifier;->dismissNotification()V

    const/4 v0, 0x0

    .line 75
    iput-boolean v0, p0, Lcom/android/server/wifi/WrongPasswordNotifier;->mWrongPasswordDetected:Z

    :cond_a
    return-void
.end method

.method public onWrongPasswordError(Landroid/net/wifi/WifiConfiguration;)V
    .registers 2

    .line 65
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WrongPasswordNotifier;->showNotification(Landroid/net/wifi/WifiConfiguration;)V

    const/4 p1, 0x1

    .line 66
    iput-boolean p1, p0, Lcom/android/server/wifi/WrongPasswordNotifier;->mWrongPasswordDetected:Z

    return-void
.end method
