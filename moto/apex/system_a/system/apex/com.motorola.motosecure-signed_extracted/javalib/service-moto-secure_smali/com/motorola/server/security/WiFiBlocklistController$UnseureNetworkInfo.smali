.class Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;
.super Ljava/lang/Object;
.source "WiFiBlocklistController.java"


# instance fields
.field final HAS_BLOCKLIST_NOTIFICATION_TEXTIDS:[I

.field final NO_BLOCKLIST_NOTIFICATION_TEXTIDS:[I

.field enabledBlocklist:Z

.field ifName:Ljava/lang/String;

.field isDefaultNet:Z

.field network:Landroid/net/Network;

.field notificationId:I

.field securityType:I

.field ssid:Ljava/lang/String;

.field textIds:[I

.field final synthetic this$0:Lcom/motorola/server/security/WiFiBlocklistController;


# direct methods
.method private constructor <init>(Lcom/motorola/server/security/WiFiBlocklistController;)V
    .registers 3

    .line 129
    iput-object p1, p0, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->this$0:Lcom/motorola/server/security/WiFiBlocklistController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, -0x1

    .line 134
    iput p1, p0, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->securityType:I

    const/4 p1, 0x2

    const/4 v0, 0x3

    .line 139
    filled-new-array {p1, v0}, [I

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->NO_BLOCKLIST_NOTIFICATION_TEXTIDS:[I

    const/4 p1, 0x4

    const/4 v0, 0x5

    .line 144
    filled-new-array {p1, v0}, [I

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->HAS_BLOCKLIST_NOTIFICATION_TEXTIDS:[I

    return-void
.end method

.method synthetic constructor <init>(Lcom/motorola/server/security/WiFiBlocklistController;Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;-><init>(Lcom/motorola/server/security/WiFiBlocklistController;)V

    return-void
.end method

.method private showNotification([I)V
    .registers 12

    .line 157
    iget-object v0, p0, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->this$0:Lcom/motorola/server/security/WiFiBlocklistController;

    invoke-static {v0}, Lcom/motorola/server/security/WiFiBlocklistController;->-$$Nest$fgetmNotificationManager(Lcom/motorola/server/security/WiFiBlocklistController;)Landroid/app/NotificationManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/NotificationManager;->areNotificationsEnabled()Z

    move-result v0

    if-nez v0, :cond_16

    .line 159
    invoke-static {}, Lcom/motorola/server/security/WiFiBlocklistController;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    const-string p1, "POST_NOTIFICATIONS permission not granted"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 163
    :cond_16
    iget-object v0, p0, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->this$0:Lcom/motorola/server/security/WiFiBlocklistController;

    invoke-static {v0}, Lcom/motorola/server/security/WiFiBlocklistController;->-$$Nest$fgetmIgnoreUnsecureWifiNotification(Lcom/motorola/server/security/WiFiBlocklistController;)Z

    move-result v0

    if-eqz v0, :cond_2c

    iget-object v0, p0, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->NO_BLOCKLIST_NOTIFICATION_TEXTIDS:[I

    if-ne p1, v0, :cond_2c

    .line 164
    invoke-static {}, Lcom/motorola/server/security/WiFiBlocklistController;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    const-string p1, "educative notification has been ignored"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 169
    :cond_2c
    invoke-static {}, Lcom/motorola/server/security/WiFiBlocklistController;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "showNotification"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 170
    new-instance v0, Landroid/app/NotificationChannel;

    const/4 v1, 0x4

    const-string v2, "EnhancedConnectivityChannel"

    const-string v3, "EnhancedConnectivity"

    invoke-direct {v0, v2, v3, v1}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 172
    iget-object v1, p0, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->this$0:Lcom/motorola/server/security/WiFiBlocklistController;

    invoke-static {v1}, Lcom/motorola/server/security/WiFiBlocklistController;->-$$Nest$fgetmNotificationManager(Lcom/motorola/server/security/WiFiBlocklistController;)Landroid/app/NotificationManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 174
    new-instance v0, Landroid/app/Notification$Builder;

    iget-object v1, p0, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->this$0:Lcom/motorola/server/security/WiFiBlocklistController;

    invoke-static {v1}, Lcom/motorola/server/security/WiFiBlocklistController;->-$$Nest$fgetmContext(Lcom/motorola/server/security/WiFiBlocklistController;)Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, v2}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 175
    iget-object v1, p0, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->this$0:Lcom/motorola/server/security/WiFiBlocklistController;

    invoke-static {v1}, Lcom/motorola/server/security/WiFiBlocklistController;->-$$Nest$mgetMotoSecureProxyManager(Lcom/motorola/server/security/WiFiBlocklistController;)Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;->translateDrawableResourceId(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v1

    iget-object v4, p0, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->this$0:Lcom/motorola/server/security/WiFiBlocklistController;

    .line 177
    invoke-static {v4}, Lcom/motorola/server/security/WiFiBlocklistController;->-$$Nest$mgetMotoSecureProxyManager(Lcom/motorola/server/security/WiFiBlocklistController;)Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;

    move-result-object v4

    aget v5, p1, v2

    invoke-virtual {v4, v5}, Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;->getStringResource(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    iget-object v4, p0, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->this$0:Lcom/motorola/server/security/WiFiBlocklistController;

    .line 178
    invoke-static {v4}, Lcom/motorola/server/security/WiFiBlocklistController;->-$$Nest$mgetMotoSecureProxyManager(Lcom/motorola/server/security/WiFiBlocklistController;)Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;

    move-result-object v4

    const/4 v5, 0x1

    aget v6, p1, v5

    iget-object v7, p0, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->ssid:Ljava/lang/String;

    .line 179
    invoke-static {v7}, Landroid/net/wifi/WifiInfo;->sanitizeSsid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    .line 178
    invoke-virtual {v4, v6, v7}, Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;->getFormattedStringResource(ILjava/util/List;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    new-instance v4, Landroid/app/Notification$BigTextStyle;

    invoke-direct {v4}, Landroid/app/Notification$BigTextStyle;-><init>()V

    iget-object v6, p0, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->this$0:Lcom/motorola/server/security/WiFiBlocklistController;

    .line 181
    invoke-static {v6}, Lcom/motorola/server/security/WiFiBlocklistController;->-$$Nest$mgetMotoSecureProxyManager(Lcom/motorola/server/security/WiFiBlocklistController;)Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;

    move-result-object v6

    aget v7, p1, v5

    iget-object v8, p0, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->ssid:Ljava/lang/String;

    .line 182
    invoke-static {v8}, Landroid/net/wifi/WifiInfo;->sanitizeSsid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    filled-new-array {v8}, [Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v8

    .line 181
    invoke-virtual {v6, v7, v8}, Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;->getFormattedStringResource(ILjava/util/List;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    move-result-object v4

    .line 180
    invoke-virtual {v1, v4}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    move-result-object v1

    new-instance v4, Landroid/app/Notification$Action$Builder;

    iget-object v6, p0, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->this$0:Lcom/motorola/server/security/WiFiBlocklistController;

    .line 184
    invoke-static {v6}, Lcom/motorola/server/security/WiFiBlocklistController;->-$$Nest$mgetMotoSecureProxyManager(Lcom/motorola/server/security/WiFiBlocklistController;)Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;

    move-result-object v6

    const/4 v7, 0x6

    invoke-virtual {v6, v7}, Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;->getStringResource(I)Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->this$0:Lcom/motorola/server/security/WiFiBlocklistController;

    invoke-static {v7}, Lcom/motorola/server/security/WiFiBlocklistController;->-$$Nest$fgetmContext(Lcom/motorola/server/security/WiFiBlocklistController;)Landroid/content/Context;

    move-result-object v7

    invoke-static {}, Lcom/motorola/server/security/WiFiBlocklistController;->-$$Nest$sfgetintent_NETWORK_PROTETION_SETTINGS()Landroid/content/Intent;

    move-result-object v8

    const/high16 v9, 0x14000000

    .line 186
    invoke-static {v7, v2, v8, v9}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v7

    const/4 v8, 0x0

    invoke-direct {v4, v8, v6, v7}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 189
    invoke-virtual {v4}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object v4

    .line 183
    invoke-virtual {v1, v4}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 190
    invoke-virtual {v1, v5}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    .line 193
    iget-object v1, p0, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->NO_BLOCKLIST_NOTIFICATION_TEXTIDS:[I

    if-ne p1, v1, :cond_11f

    .line 194
    new-instance v1, Landroid/content/Intent;

    const-string v4, "com.motorola.enhancedConnectivity.unsecure_wifi.ACTION_NOTIFICATION_IGNORE"

    invoke-direct {v1, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 195
    iget-object v4, p0, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->this$0:Lcom/motorola/server/security/WiFiBlocklistController;

    invoke-static {v4}, Lcom/motorola/server/security/WiFiBlocklistController;->-$$Nest$fgetmContext(Lcom/motorola/server/security/WiFiBlocklistController;)Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 196
    new-instance v4, Landroid/app/Notification$Action$Builder;

    iget-object v5, p0, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->this$0:Lcom/motorola/server/security/WiFiBlocklistController;

    .line 197
    invoke-static {v5}, Lcom/motorola/server/security/WiFiBlocklistController;->-$$Nest$mgetMotoSecureProxyManager(Lcom/motorola/server/security/WiFiBlocklistController;)Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;

    move-result-object v5

    const/4 v6, 0x7

    invoke-virtual {v5, v6}, Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;->getStringResource(I)Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->this$0:Lcom/motorola/server/security/WiFiBlocklistController;

    invoke-static {v6}, Lcom/motorola/server/security/WiFiBlocklistController;->-$$Nest$fgetmContext(Lcom/motorola/server/security/WiFiBlocklistController;)Landroid/content/Context;

    move-result-object v6

    const/high16 v7, 0x44000000    # 512.0f

    .line 199
    invoke-static {v6, v2, v1, v7}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    invoke-direct {v4, v8, v5, v1}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 201
    invoke-virtual {v4}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object v1

    .line 196
    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    .line 205
    :cond_11f
    iget-object v1, p0, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->network:Landroid/net/Network;

    invoke-virtual {v1}, Landroid/net/Network;->getNetId()I

    move-result v1

    iput v1, p0, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->notificationId:I

    .line 206
    iput-object p1, p0, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->textIds:[I

    .line 208
    iget-object p1, p0, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->this$0:Lcom/motorola/server/security/WiFiBlocklistController;

    invoke-static {p1}, Lcom/motorola/server/security/WiFiBlocklistController;->-$$Nest$fgetmNotificationManager(Lcom/motorola/server/security/WiFiBlocklistController;)Landroid/app/NotificationManager;

    move-result-object p1

    iget p0, p0, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->notificationId:I

    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    .line 209
    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result v1

    invoke-static {v1}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v1

    .line 208
    invoke-virtual {p1, v3, p0, v0, v1}, Landroid/app/NotificationManager;->notifyAsUser(Ljava/lang/String;ILandroid/app/Notification;Landroid/os/UserHandle;)V

    return-void
.end method


# virtual methods
.method cancelNotification()V
    .registers 4

    .line 213
    iget v0, p0, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->notificationId:I

    if-nez v0, :cond_5

    return-void

    .line 214
    :cond_5
    invoke-static {}, Lcom/motorola/server/security/WiFiBlocklistController;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "cancelNotification"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 215
    iget-object v0, p0, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->this$0:Lcom/motorola/server/security/WiFiBlocklistController;

    invoke-static {v0}, Lcom/motorola/server/security/WiFiBlocklistController;->-$$Nest$fgetmNotificationManager(Lcom/motorola/server/security/WiFiBlocklistController;)Landroid/app/NotificationManager;

    move-result-object v0

    const-string v1, "EnhancedConnectivity"

    iget v2, p0, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->notificationId:I

    invoke-virtual {v0, v1, v2}, Landroid/app/NotificationManager;->cancel(Ljava/lang/String;I)V

    const/4 v0, 0x0

    .line 216
    iput v0, p0, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->notificationId:I

    const/4 v0, 0x0

    .line 217
    iput-object v0, p0, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->textIds:[I

    return-void
.end method

.method isUnSecureNetwork()Z
    .registers 2

    .line 153
    iget-object v0, p0, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->ifName:Ljava/lang/String;

    if-eqz v0, :cond_a

    iget p0, p0, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->securityType:I

    if-nez p0, :cond_a

    const/4 p0, 0x1

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :goto_b
    return p0
.end method

.method mayUpdateNotification(Z)V
    .registers 8

    .line 222
    invoke-virtual {p0}, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->isUnSecureNetwork()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_e

    iget-boolean v0, p0, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->isDefaultNet:Z

    if-eqz v0, :cond_e

    move v0, v2

    goto :goto_f

    :cond_e
    move v0, v1

    .line 223
    :goto_f
    invoke-static {}, Lcom/motorola/server/security/WiFiBlocklistController;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "mayUpdateNotification: shouldShow="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, ",UidsBlocked="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, ", net info="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 225
    iget v3, p0, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->notificationId:I

    if-eqz v3, :cond_3c

    move v1, v2

    :cond_3c
    if-eqz p1, :cond_41

    .line 227
    iget-object p1, p0, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->HAS_BLOCKLIST_NOTIFICATION_TEXTIDS:[I

    goto :goto_43

    :cond_41
    iget-object p1, p0, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->NO_BLOCKLIST_NOTIFICATION_TEXTIDS:[I

    :goto_43
    if-eq v1, v0, :cond_4f

    if-eqz v0, :cond_4b

    .line 230
    invoke-direct {p0, p1}, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->showNotification([I)V

    goto :goto_5b

    .line 232
    :cond_4b
    invoke-virtual {p0}, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->cancelNotification()V

    goto :goto_5b

    :cond_4f
    if-eqz v0, :cond_5b

    .line 234
    iget-object v0, p0, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->textIds:[I

    if-eq p1, v0, :cond_5b

    .line 236
    invoke-virtual {p0}, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->cancelNotification()V

    .line 237
    invoke-direct {p0, p1}, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->showNotification([I)V

    :cond_5b
    :goto_5b
    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 242
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "net:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->network:Landroid/net/Network;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ",ifName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->ifName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ",securityType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->securityType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",isDefault="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->isDefaultNet:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ",ssid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->ssid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ",notificationId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->notificationId:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
