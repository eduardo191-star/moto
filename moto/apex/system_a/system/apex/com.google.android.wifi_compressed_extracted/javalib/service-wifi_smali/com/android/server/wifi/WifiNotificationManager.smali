.class public Lcom/android/server/wifi/WifiNotificationManager;
.super Ljava/lang/Object;
.source "WifiNotificationManager.java"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private mNotificationManager:Landroid/app/NotificationManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput-object p1, p0, Lcom/android/server/wifi/WifiNotificationManager;->mContext:Landroid/content/Context;

    return-void
.end method

.method private cleanAllWifiNotification()V
    .registers 7

    .line 114
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiNotificationManager;->getActiveNotifications()[Landroid/service/notification/StatusBarNotification;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v1, :cond_28

    aget-object v3, v0, v2

    .line 115
    const-string v4, "com.android.wifi"

    invoke-virtual {v3}, Landroid/service/notification/StatusBarNotification;->getTag()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_25

    .line 116
    invoke-virtual {v3}, Landroid/service/notification/StatusBarNotification;->getId()I

    move-result v4

    const/16 v5, 0x49

    if-eq v4, v5, :cond_25

    .line 117
    invoke-virtual {v3}, Landroid/service/notification/StatusBarNotification;->getId()I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/android/server/wifi/WifiNotificationManager;->cancel(I)V

    :cond_25
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_28
    return-void
.end method

.method private getNotificationManagerForCurrentUser()Landroid/app/NotificationManager;
    .registers 4

    .line 56
    :try_start_0
    iget-object p0, p0, Lcom/android/server/wifi/WifiNotificationManager;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Landroid/os/UserHandle;->CURRENT:Landroid/os/UserHandle;

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2, v1}, Landroid/content/Context;->createPackageContextAsUser(Ljava/lang/String;ILandroid/os/UserHandle;)Landroid/content/Context;

    move-result-object p0

    const-class v0, Landroid/app/NotificationManager;

    .line 57
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;
    :try_end_15
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_15} :catch_16

    return-object p0

    :catch_16
    move-exception p0

    .line 59
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to get NotificationManager for current user: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/pm/PackageManager$NameNotFoundException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "WifiNotificationManager"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public cancel(I)V
    .registers 3

    .line 136
    iget-object p0, p0, Lcom/android/server/wifi/WifiNotificationManager;->mNotificationManager:Landroid/app/NotificationManager;

    if-nez p0, :cond_5

    return-void

    .line 139
    :cond_5
    const-string v0, "com.android.wifi"

    invoke-virtual {p0, v0, p1}, Landroid/app/NotificationManager;->cancel(Ljava/lang/String;I)V

    return-void
.end method

.method public createNotificationChannels()V
    .registers 8

    .line 70
    iget-object v0, p0, Lcom/android/server/wifi/WifiNotificationManager;->mNotificationManager:Landroid/app/NotificationManager;

    if-eqz v0, :cond_7

    .line 72
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNotificationManager;->cleanAllWifiNotification()V

    .line 74
    :cond_7
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNotificationManager;->getNotificationManagerForCurrentUser()Landroid/app/NotificationManager;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/WifiNotificationManager;->mNotificationManager:Landroid/app/NotificationManager;

    if-nez v0, :cond_10

    return-void

    .line 78
    :cond_10
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 79
    new-instance v1, Landroid/app/NotificationChannel;

    iget-object v2, p0, Lcom/android/server/wifi/WifiNotificationManager;->mContext:Landroid/content/Context;

    .line 81
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f080018

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "NETWORK_STATUS"

    const/4 v4, 0x2

    invoke-direct {v1, v3, v2, v4}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 84
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 86
    new-instance v1, Landroid/app/NotificationChannel;

    iget-object v2, p0, Lcom/android/server/wifi/WifiNotificationManager;->mContext:Landroid/content/Context;

    .line 88
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f080016

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "NETWORK_ALERTS"

    const/4 v5, 0x4

    invoke-direct {v1, v3, v2, v5}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    const/4 v2, 0x1

    .line 91
    invoke-virtual {v1, v2}, Landroid/app/NotificationChannel;->setBlockable(Z)V

    .line 92
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 94
    new-instance v1, Landroid/app/NotificationChannel;

    iget-object v3, p0, Lcom/android/server/wifi/WifiNotificationManager;->mContext:Landroid/content/Context;

    .line 96
    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v6, 0x7f080017

    invoke-virtual {v3, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-string v6, "NETWORK_AVAILABLE"

    invoke-direct {v1, v6, v3, v4}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 99
    invoke-virtual {v1, v2}, Landroid/app/NotificationChannel;->setBlockable(Z)V

    .line 100
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 102
    new-instance v1, Landroid/app/NotificationChannel;

    iget-object v3, p0, Lcom/android/server/wifi/WifiNotificationManager;->mContext:Landroid/content/Context;

    .line 104
    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f080015

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "APM_ALERTS"

    invoke-direct {v1, v4, v3, v5}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 107
    invoke-virtual {v1, v2}, Landroid/app/NotificationChannel;->setBlockable(Z)V

    .line 108
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 110
    iget-object p0, p0, Lcom/android/server/wifi/WifiNotificationManager;->mNotificationManager:Landroid/app/NotificationManager;

    invoke-virtual {p0, v0}, Landroid/app/NotificationManager;->createNotificationChannels(Ljava/util/List;)V

    return-void
.end method

.method public getActiveNotifications()[Landroid/service/notification/StatusBarNotification;
    .registers 1

    .line 146
    iget-object p0, p0, Lcom/android/server/wifi/WifiNotificationManager;->mNotificationManager:Landroid/app/NotificationManager;

    if-nez p0, :cond_8

    const/4 p0, 0x0

    .line 147
    new-array p0, p0, [Landroid/service/notification/StatusBarNotification;

    return-object p0

    .line 149
    :cond_8
    invoke-virtual {p0}, Landroid/app/NotificationManager;->getActiveNotifications()[Landroid/service/notification/StatusBarNotification;

    move-result-object p0

    return-object p0
.end method

.method public notify(ILandroid/app/Notification;)V
    .registers 4

    .line 126
    iget-object p0, p0, Lcom/android/server/wifi/WifiNotificationManager;->mNotificationManager:Landroid/app/NotificationManager;

    if-nez p0, :cond_5

    return-void

    .line 129
    :cond_5
    const-string v0, "com.android.wifi"

    invoke-virtual {p0, v0, p1, p2}, Landroid/app/NotificationManager;->notify(Ljava/lang/String;ILandroid/app/Notification;)V

    return-void
.end method
