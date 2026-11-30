.class public Lcom/android/server/bluetooth/BluetoothNotificationManager;
.super Ljava/lang/Object;
.source "BluetoothNotificationManager.java"


# static fields
.field public static final APM_NOTIFICATION_CHANNEL:Ljava/lang/String; = "apm_notification_channel"

.field private static final APM_NOTIFICATION_GROUP:Ljava/lang/String; = "apm_notification_group"

.field private static final HELP_PAGE_URL:Ljava/lang/String; = "https://support.google.com/pixelphone/answer/12639358"

.field private static final NOTIFICATION_TAG:Ljava/lang/String; = "com.android.bluetooth"

.field private static final TAG:Ljava/lang/String; = "BluetoothNotificationManager"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private mInitialized:Z

.field private mNotificationManager:Landroid/app/NotificationManager;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 50
    iput-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothNotificationManager;->mInitialized:Z

    .line 58
    iput-object p1, p0, Lcom/android/server/bluetooth/BluetoothNotificationManager;->mContext:Landroid/content/Context;

    return-void
.end method

.method private cleanAllBtNotification()V
    .registers 7

    .line 106
    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothNotificationManager;->getActiveNotifications()[Landroid/service/notification/StatusBarNotification;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v1, :cond_20

    aget-object v3, v0, v2

    .line 107
    invoke-virtual {v3}, Landroid/service/notification/StatusBarNotification;->getTag()Ljava/lang/String;

    move-result-object v4

    const-string v5, "com.android.bluetooth"

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1d

    .line 108
    invoke-virtual {v3}, Landroid/service/notification/StatusBarNotification;->getId()I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/android/server/bluetooth/BluetoothNotificationManager;->cancel(I)V

    :cond_1d
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_20
    return-void
.end method

.method private getNotificationManagerForCurrentUser()Landroid/app/NotificationManager;
    .registers 6

    .line 62
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 64
    :try_start_4
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothNotificationManager;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Landroid/os/UserHandle;->CURRENT:Landroid/os/UserHandle;

    const/4 v4, 0x0

    invoke-virtual {p0, v2, v4, v3}, Landroid/content/Context;->createPackageContextAsUser(Ljava/lang/String;ILandroid/os/UserHandle;)Landroid/content/Context;

    move-result-object p0

    const-class v2, Landroid/app/NotificationManager;

    .line 65
    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;
    :try_end_19
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_4 .. :try_end_19} :catch_1f
    .catchall {:try_start_4 .. :try_end_19} :catchall_1d

    .line 69
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p0

    :catchall_1d
    move-exception p0

    goto :goto_3f

    :catch_1f
    move-exception p0

    .line 67
    :try_start_20
    const-string v2, "BluetoothNotificationManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Failed to get NotificationManager for current user: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/content/pm/PackageManager$NameNotFoundException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3a
    .catchall {:try_start_20 .. :try_end_3a} :catchall_1d

    .line 69
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const/4 p0, 0x0

    return-object p0

    :goto_3f
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 70
    throw p0
.end method


# virtual methods
.method public cancel(I)V
    .registers 3

    .line 160
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothNotificationManager;->mNotificationManager:Landroid/app/NotificationManager;

    if-nez p0, :cond_5

    return-void

    .line 163
    :cond_5
    const-string v0, "com.android.bluetooth"

    invoke-virtual {p0, v0, p1}, Landroid/app/NotificationManager;->cancel(Ljava/lang/String;I)V

    return-void
.end method

.method public createNotificationChannels()V
    .registers 6

    .line 78
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothNotificationManager;->mNotificationManager:Landroid/app/NotificationManager;

    if-eqz v0, :cond_7

    .line 80
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothNotificationManager;->cleanAllBtNotification()V

    .line 82
    :cond_7
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothNotificationManager;->getNotificationManagerForCurrentUser()Landroid/app/NotificationManager;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/bluetooth/BluetoothNotificationManager;->mNotificationManager:Landroid/app/NotificationManager;

    if-nez v0, :cond_10

    return-void

    .line 86
    :cond_10
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 88
    new-instance v1, Landroid/app/NotificationChannel;

    const-string v2, "apm_notification_group"

    const/4 v3, 0x4

    const-string v4, "apm_notification_channel"

    invoke-direct {v1, v4, v2, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 92
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 94
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 96
    :try_start_26
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothNotificationManager;->mNotificationManager:Landroid/app/NotificationManager;

    invoke-virtual {p0, v0}, Landroid/app/NotificationManager;->createNotificationChannels(Ljava/util/List;)V
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_26 .. :try_end_2b} :catch_31
    .catchall {:try_start_26 .. :try_end_2b} :catchall_2f

    .line 101
    :goto_2b
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    goto :goto_50

    :catchall_2f
    move-exception p0

    goto :goto_51

    :catch_31
    move-exception p0

    .line 98
    :try_start_32
    const-string v0, "BluetoothNotificationManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Error Message: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 99
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_4f
    .catchall {:try_start_32 .. :try_end_4f} :catchall_2f

    goto :goto_2b

    :goto_50
    return-void

    .line 101
    :goto_51
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 102
    throw p0
.end method

.method public getActiveNotifications()[Landroid/service/notification/StatusBarNotification;
    .registers 1

    .line 170
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothNotificationManager;->mNotificationManager:Landroid/app/NotificationManager;

    if-nez p0, :cond_8

    const/4 p0, 0x0

    .line 171
    new-array p0, p0, [Landroid/service/notification/StatusBarNotification;

    return-object p0

    .line 173
    :cond_8
    invoke-virtual {p0}, Landroid/app/NotificationManager;->getActiveNotifications()[Landroid/service/notification/StatusBarNotification;

    move-result-object p0

    return-object p0
.end method

.method public notify(ILandroid/app/Notification;)V
    .registers 4

    .line 117
    iget-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothNotificationManager;->mInitialized:Z

    if-nez v0, :cond_a

    .line 118
    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothNotificationManager;->createNotificationChannels()V

    const/4 v0, 0x1

    .line 119
    iput-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothNotificationManager;->mInitialized:Z

    .line 121
    :cond_a
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothNotificationManager;->mNotificationManager:Landroid/app/NotificationManager;

    if-nez p0, :cond_f

    return-void

    .line 124
    :cond_f
    const-string v0, "com.android.bluetooth"

    invoke-virtual {p0, v0, p1, p2}, Landroid/app/NotificationManager;->notify(Ljava/lang/String;ILandroid/app/Notification;)V

    return-void
.end method

.method public sendApmNotification(Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    .line 131
    iget-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothNotificationManager;->mInitialized:Z

    const/4 v1, 0x1

    if-nez v0, :cond_a

    .line 132
    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothNotificationManager;->createNotificationChannels()V

    .line 133
    iput-boolean v1, p0, Lcom/android/server/bluetooth/BluetoothNotificationManager;->mInitialized:Z

    .line 136
    :cond_a
    new-instance v0, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "https://support.google.com/pixelphone/answer/12639358"

    .line 137
    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    move-result-object v0

    const/high16 v2, 0x10000000

    .line 138
    invoke-virtual {v0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    .line 139
    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothNotificationManager;->mContext:Landroid/content/Context;

    sget-object v3, Landroid/os/UserHandle;->CURRENT:Landroid/os/UserHandle;

    const/4 v4, 0x0

    .line 140
    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object v2

    const/high16 v3, 0x8000000

    const/high16 v4, 0x4000000

    .line 139
    invoke-static {v2, v3, v0, v4}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 143
    new-instance v2, Landroid/app/Notification$Builder;

    iget-object v3, p0, Lcom/android/server/bluetooth/BluetoothNotificationManager;->mContext:Landroid/content/Context;

    const-string v4, "apm_notification_channel"

    invoke-direct {v2, v3, v4}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 144
    invoke-virtual {v2, v1}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object v2

    .line 145
    invoke-virtual {v2, v1}, Landroid/app/Notification$Builder;->setLocalOnly(Z)Landroid/app/Notification$Builder;

    move-result-object v2

    .line 146
    invoke-virtual {v2, p1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 147
    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 148
    invoke-virtual {p1, v0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 149
    invoke-virtual {p1, v1}, Landroid/app/Notification$Builder;->setVisibility(I)Landroid/app/Notification$Builder;

    move-result-object p1

    new-instance v0, Landroid/app/Notification$BigTextStyle;

    invoke-direct {v0}, Landroid/app/Notification$BigTextStyle;-><init>()V

    .line 150
    invoke-virtual {v0, p2}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    move-result-object p1

    const p2, 0x1080080

    .line 151
    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 152
    invoke-virtual {p1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    const/16 p2, 0x4a

    .line 153
    invoke-virtual {p0, p2, p1}, Lcom/android/server/bluetooth/BluetoothNotificationManager;->notify(ILandroid/app/Notification;)V

    return-void
.end method
