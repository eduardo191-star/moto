.class public Lcom/android/server/wifi/EapFailureNotifier;
.super Ljava/lang/Object;
.source "EapFailureNotifier.java"


# static fields
.field static final CONFIG_EAP_FAILURE_DISABLE_DURATION:Ljava/lang/String; = "config_wifiDisableReasonAuthenticationFailureCarrierSpecificDurationMs"

.field static final CONFIG_EAP_FAILURE_DISABLE_THRESHOLD:Ljava/lang/String; = "config_wifiDisableReasonAuthenticationFailureCarrierSpecificThreshold"

.field static final ERROR_MESSAGE_OVERLAY_PREFIX:Ljava/lang/String; = "wifi_eap_error_message_code_"

.field static final ERROR_MESSAGE_OVERLAY_UNKNOWN_ERROR_CODE:Ljava/lang/String; = "wifi_eap_error_message_unknown_error_code"


# instance fields
.field private final mContext:Landroid/net/wifi/WifiContext;

.field private mCurrentShownSsid:Ljava/lang/String;

.field private final mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

.field private final mNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

.field private final mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

.field private final mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;


# direct methods
.method public constructor <init>(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/FrameworkFacade;Lcom/android/server/wifi/WifiCarrierInfoManager;Lcom/android/server/wifi/WifiNotificationManager;Lcom/android/server/wifi/WifiGlobals;)V
    .registers 6

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    iput-object p1, p0, Lcom/android/server/wifi/EapFailureNotifier;->mContext:Landroid/net/wifi/WifiContext;

    .line 72
    iput-object p2, p0, Lcom/android/server/wifi/EapFailureNotifier;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    .line 73
    iput-object p3, p0, Lcom/android/server/wifi/EapFailureNotifier;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    .line 74
    iput-object p4, p0, Lcom/android/server/wifi/EapFailureNotifier;->mNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

    .line 75
    iput-object p5, p0, Lcom/android/server/wifi/EapFailureNotifier;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    return-void
.end method

.method private showNotification(Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    .line 160
    iget-object v0, p0, Lcom/android/server/wifi/EapFailureNotifier;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v1, p0, Lcom/android/server/wifi/EapFailureNotifier;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/FrameworkFacade;->getSettingsPackageName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_b

    return-void

    .line 162
    :cond_b
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.WIFI_SETTINGS"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 163
    invoke-virtual {v1, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 164
    iget-object v1, p0, Lcom/android/server/wifi/EapFailureNotifier;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v2, p0, Lcom/android/server/wifi/EapFailureNotifier;->mContext:Landroid/net/wifi/WifiContext;

    const-string v3, "NETWORK_ALERTS"

    invoke-virtual {v1, v2, v3}, Lcom/android/server/wifi/FrameworkFacade;->makeNotificationBuilder(Landroid/content/Context;Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object v1

    const/4 v2, 0x1

    .line 166
    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object v1

    const-wide/32 v2, 0x493e0

    .line 167
    invoke-virtual {v1, v2, v3}, Landroid/app/Notification$Builder;->setTimeoutAfter(J)Landroid/app/Notification$Builder;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/EapFailureNotifier;->mContext:Landroid/net/wifi/WifiContext;

    .line 168
    invoke-virtual {v2}, Landroid/net/wifi/WifiContext;->getWifiOverlayApkPkgName()Ljava/lang/String;

    move-result-object v2

    const v3, 0x7f030001

    invoke-static {v2, v3}, Landroid/graphics/drawable/Icon;->createWithResource(Ljava/lang/String;I)Landroid/graphics/drawable/Icon;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setSmallIcon(Landroid/graphics/drawable/Icon;)Landroid/app/Notification$Builder;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/EapFailureNotifier;->mContext:Landroid/net/wifi/WifiContext;

    const v3, 0x7f080021

    .line 170
    invoke-virtual {v2, v3}, Landroid/net/wifi/WifiContext;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 172
    invoke-virtual {v1, p1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    new-instance v2, Landroid/app/Notification$BigTextStyle;

    invoke-direct {v2}, Landroid/app/Notification$BigTextStyle;-><init>()V

    .line 173
    invoke-virtual {v2, p1}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    move-result-object p1

    iget-object v1, p0, Lcom/android/server/wifi/EapFailureNotifier;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v2, p0, Lcom/android/server/wifi/EapFailureNotifier;->mContext:Landroid/net/wifi/WifiContext;

    const/4 v3, 0x0

    const/high16 v4, 0xc000000

    .line 174
    invoke-virtual {v1, v2, v3, v0, v4}, Lcom/android/server/wifi/FrameworkFacade;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p1

    iget-object v0, p0, Lcom/android/server/wifi/EapFailureNotifier;->mContext:Landroid/net/wifi/WifiContext;

    .line 177
    invoke-virtual {v0}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x106001c

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/app/Notification$Builder;->setColor(I)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 179
    iget-object v0, p0, Lcom/android/server/wifi/EapFailureNotifier;->mNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

    const/16 v1, 0x39

    .line 180
    invoke-virtual {p1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    .line 179
    invoke-virtual {v0, v1, p1}, Lcom/android/server/wifi/WifiNotificationManager;->notify(ILandroid/app/Notification;)V

    .line 181
    iput-object p2, p0, Lcom/android/server/wifi/EapFailureNotifier;->mCurrentShownSsid:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public dismissEapFailureNotification(Ljava/lang/String;)V
    .registers 6

    .line 141
    iget-object v0, p0, Lcom/android/server/wifi/EapFailureNotifier;->mCurrentShownSsid:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_34

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_34

    iget-object v0, p0, Lcom/android/server/wifi/EapFailureNotifier;->mCurrentShownSsid:Ljava/lang/String;

    .line 142
    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_17

    goto :goto_34

    .line 145
    :cond_17
    iget-object p1, p0, Lcom/android/server/wifi/EapFailureNotifier;->mNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiNotificationManager;->getActiveNotifications()[Landroid/service/notification/StatusBarNotification;

    move-result-object p1

    .line 146
    array-length v0, p1

    const/4 v1, 0x0

    :goto_1f
    if-ge v1, v0, :cond_34

    aget-object v2, p1, v1

    .line 147
    invoke-virtual {v2}, Landroid/service/notification/StatusBarNotification;->getId()I

    move-result v2

    const/16 v3, 0x39

    if-ne v2, v3, :cond_31

    .line 148
    iget-object p0, p0, Lcom/android/server/wifi/EapFailureNotifier;->mNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

    invoke-virtual {p0, v3}, Lcom/android/server/wifi/WifiNotificationManager;->cancel(I)V

    return-void

    :cond_31
    add-int/lit8 v1, v1, 0x1

    goto :goto_1f

    :cond_34
    :goto_34
    return-void
.end method

.method public onEapFailure(ILandroid/net/wifi/WifiConfiguration;Z)Lcom/android/server/wifi/WifiBlocklistMonitor$CarrierSpecificEapFailureConfig;
    .registers 12

    const/4 v0, 0x0

    if-gez p1, :cond_4

    return-object v0

    .line 93
    :cond_4
    iget v1, p2, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_f

    .line 94
    iget-object v1, p0, Lcom/android/server/wifi/EapFailureNotifier;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getDefaultDataSimCarrierId()I

    move-result v1

    .line 96
    :cond_f
    iget-object v3, p0, Lcom/android/server/wifi/EapFailureNotifier;->mContext:Landroid/net/wifi/WifiContext;

    iget-object v4, p0, Lcom/android/server/wifi/EapFailureNotifier;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    .line 97
    invoke-virtual {v4, p2}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getBestMatchSubscriptionId(Landroid/net/wifi/WifiConfiguration;)I

    move-result v4

    .line 96
    invoke-virtual {v3, v4, v1}, Landroid/net/wifi/WifiContext;->getStringResourceWrapper(II)Landroid/net/wifi/WifiStringResourceWrapper;

    move-result-object v3

    .line 99
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "wifi_eap_error_message_code_"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p2, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/net/wifi/WifiStringResourceWrapper;->getString(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 100
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v5

    if-eqz v5, :cond_48

    if-nez v4, :cond_53

    .line 103
    iget-object v4, p2, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v5, "wifi_eap_error_message_unknown_error_code"

    invoke-virtual {v3, v5, v4}, Landroid/net/wifi/WifiStringResourceWrapper;->getString(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    goto :goto_53

    :cond_48
    if-eqz v4, :cond_53

    .line 105
    const-string v5, "IgnorePreAndroid13"

    .line 106
    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_53

    return-object v0

    .line 109
    :cond_53
    :goto_53
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_5a

    return-object v0

    .line 110
    :cond_5a
    new-instance v0, Lcom/android/server/wifi/WifiBlocklistMonitor$CarrierSpecificEapFailureConfig;

    const-string v5, "config_wifiDisableReasonAuthenticationFailureCarrierSpecificThreshold"

    const/4 v6, 0x1

    .line 112
    invoke-virtual {v3, v5, v6}, Landroid/net/wifi/WifiStringResourceWrapper;->getInt(Ljava/lang/String;I)I

    move-result v5

    const-string v7, "config_wifiDisableReasonAuthenticationFailureCarrierSpecificDurationMs"

    .line 113
    invoke-virtual {v3, v7, v2}, Landroid/net/wifi/WifiStringResourceWrapper;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-direct {v0, v5, v2, v6}, Lcom/android/server/wifi/WifiBlocklistMonitor$CarrierSpecificEapFailureConfig;-><init>(IIZ)V

    .line 115
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v2

    if-eqz v2, :cond_7b

    .line 116
    iget-object v2, p0, Lcom/android/server/wifi/EapFailureNotifier;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 117
    invoke-virtual {v2, v1, p1}, Lcom/android/server/wifi/WifiGlobals;->getCarrierSpecificEapFailureConfig(II)Lcom/android/server/wifi/WifiBlocklistMonitor$CarrierSpecificEapFailureConfig;

    move-result-object p1

    if-eqz p1, :cond_7b

    move-object v0, p1

    .line 123
    :cond_7b
    iget-object p1, p0, Lcom/android/server/wifi/EapFailureNotifier;->mNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiNotificationManager;->getActiveNotifications()[Landroid/service/notification/StatusBarNotification;

    move-result-object p1

    .line 124
    array-length v1, p1

    const/4 v2, 0x0

    :goto_83
    if-ge v2, v1, :cond_9d

    aget-object v3, p1, v2

    .line 125
    invoke-virtual {v3}, Landroid/service/notification/StatusBarNotification;->getId()I

    move-result v3

    const/16 v5, 0x39

    if-ne v3, v5, :cond_9a

    iget-object v3, p2, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    iget-object v5, p0, Lcom/android/server/wifi/EapFailureNotifier;->mCurrentShownSsid:Ljava/lang/String;

    .line 126
    invoke-static {v3, v5}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_9a

    goto :goto_a8

    :cond_9a
    add-int/lit8 v2, v2, 0x1

    goto :goto_83

    :cond_9d
    if-eqz p3, :cond_a8

    .line 131
    iget-boolean p1, v0, Lcom/android/server/wifi/WifiBlocklistMonitor$CarrierSpecificEapFailureConfig;->displayNotification:Z

    if-eqz p1, :cond_a8

    .line 132
    iget-object p1, p2, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-direct {p0, v4, p1}, Lcom/android/server/wifi/EapFailureNotifier;->showNotification(Ljava/lang/String;Ljava/lang/String;)V

    :cond_a8
    :goto_a8
    return-object v0
.end method

.method setCurrentShownSsid(Ljava/lang/String;)V
    .registers 2

    .line 189
    iput-object p1, p0, Lcom/android/server/wifi/EapFailureNotifier;->mCurrentShownSsid:Ljava/lang/String;

    return-void
.end method
