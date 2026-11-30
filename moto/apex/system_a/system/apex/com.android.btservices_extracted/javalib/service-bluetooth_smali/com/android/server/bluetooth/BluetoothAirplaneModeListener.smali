.class Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;
.super Landroid/os/Handler;
.source "BluetoothAirplaneModeListener.java"


# static fields
.field public static final APM_BT_ENABLED_NOTIFICATION:Ljava/lang/String; = "apm_bt_enabled_notification"

.field public static final APM_BT_NOTIFICATION:Ljava/lang/String; = "apm_bt_notification"

.field public static final APM_ENHANCEMENT:Ljava/lang/String; = "apm_enhancement_enabled"

.field public static final APM_USER_TOGGLED_BLUETOOTH:Ljava/lang/String; = "apm_user_toggled_bluetooth"

.field public static final APM_WIFI_BT_NOTIFICATION:Ljava/lang/String; = "apm_wifi_bt_notification"

.field public static final BLUETOOTH_APM_STATE:Ljava/lang/String; = "bluetooth_apm_state"

.field private static final BLUETOOTH_OFF_APM:I = 0x0

.field private static final BLUETOOTH_ON_APM:I = 0x1

.field static final MAX_TOAST_COUNT:I = 0xa
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field public static final NOTIFICATION_NOT_SHOWN:I = 0x0

.field public static final NOTIFICATION_SHOWN:I = 0x1

.field private static final TAG:Ljava/lang/String; = "BluetoothAirplaneModeListener"

.field static final TOAST_COUNT:Ljava/lang/String; = "bluetooth_airplane_toast_count"
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field public static final UNUSED:I = 0x0

.field public static final USED:I = 0x1

.field public static final WIFI_APM_STATE:Ljava/lang/String; = "wifi_apm_state"


# instance fields
.field private mAirplaneHelper:Lcom/android/server/bluetooth/BluetoothModeChangeHelper;

.field private mApmEnabledTime:J

.field private final mBluetoothManager:Lcom/android/server/bluetooth/BluetoothManagerService;

.field private final mContext:Landroid/content/Context;

.field private final mFeatureFlags:Lcom/android/bluetooth/flags/FeatureFlags;

.field private mIsAirplaneModeOn:Z

.field private mIsBluetoothOnAfterApmToggle:Z

.field private mIsBluetoothOnBeforeApmToggle:Z

.field private mIsMediaProfileConnectedBeforeApmToggle:Z

.field private final mNotificationManager:Lcom/android/server/bluetooth/BluetoothNotificationManager;

.field mToastCount:I
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field private mUserToggledBluetoothDuringApm:Z

.field private mUserToggledBluetoothDuringApmWithinMinute:Z


# direct methods
.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsAirplaneModeOn(Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mIsAirplaneModeOn:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmIsAirplaneModeOn(Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mIsAirplaneModeOn:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smisGlobalAirplaneModeOn(Landroid/content/Context;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->isGlobalAirplaneModeOn(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method constructor <init>(Lcom/android/server/bluetooth/BluetoothManagerService;Landroid/os/Looper;Landroid/content/Context;Lcom/android/server/bluetooth/BluetoothNotificationManager;Lcom/android/bluetooth/flags/FeatureFlags;)V
    .registers 8

    .line 108
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    const/4 p2, 0x0

    .line 80
    iput-boolean p2, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mIsBluetoothOnBeforeApmToggle:Z

    .line 82
    iput-boolean p2, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mIsBluetoothOnAfterApmToggle:Z

    .line 84
    iput-boolean p2, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mUserToggledBluetoothDuringApm:Z

    .line 86
    iput-boolean p2, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mUserToggledBluetoothDuringApmWithinMinute:Z

    .line 88
    iput-boolean p2, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mIsMediaProfileConnectedBeforeApmToggle:Z

    const-wide/16 v0, 0x0

    .line 90
    iput-wide v0, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mApmEnabledTime:J

    .line 100
    iput p2, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mToastCount:I

    .line 110
    iput-object p1, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mBluetoothManager:Lcom/android/server/bluetooth/BluetoothManagerService;

    .line 111
    iput-object p5, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mFeatureFlags:Lcom/android/bluetooth/flags/FeatureFlags;

    .line 112
    iput-object p4, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mNotificationManager:Lcom/android/server/bluetooth/BluetoothNotificationManager;

    .line 113
    iput-object p3, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mContext:Landroid/content/Context;

    .line 117
    invoke-virtual {p3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string p4, "airplane_mode_radios"

    .line 116
    invoke-static {p1, p4}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_3a

    .line 118
    const-string p4, "bluetooth"

    .line 119
    invoke-virtual {p1, p4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_3a

    .line 120
    sget-object p1, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->TAG:Ljava/lang/String;

    const-string p3, "BluetoothAirplaneModeListener: blocked by AIRPLANE_MODE_RADIOS"

    invoke-static {p1, p3}, Lcom/android/server/bluetooth/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 121
    iput-boolean p2, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mIsAirplaneModeOn:Z

    return-void

    .line 125
    :cond_3a
    invoke-static {p3}, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->isGlobalAirplaneModeOn(Landroid/content/Context;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mIsAirplaneModeOn:Z

    .line 127
    invoke-virtual {p3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string p2, "airplane_mode_on"

    .line 129
    invoke-static {p2}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    new-instance p3, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener$1;

    invoke-direct {p3, p0, p0}, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener$1;-><init>(Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;Landroid/os/Handler;)V

    const/4 p0, 0x1

    .line 128
    invoke-virtual {p1, p2, p0, p3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    return-void
.end method

.method private displayUserNotificationIfNeeded()V
    .registers 4

    .line 221
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->isApmEnhancementEnabled()Z

    move-result v0

    if-eqz v0, :cond_4e

    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->isBluetoothToggledOnApm()Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_4e

    .line 227
    :cond_d
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mFeatureFlags:Lcom/android/bluetooth/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/bluetooth/flags/FeatureFlags;->airplaneRessourcesInApp()Z

    .line 235
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->isWifiEnabledOnApm()Z

    move-result v0

    if-eqz v0, :cond_30

    const-string v0, "apm_wifi_bt_notification"

    invoke-direct {p0, v0}, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->isFirstTimeNotification(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_30

    .line 237
    :try_start_20
    const-string v1, "bluetooth_and_wifi_stays_on_title"

    const-string v2, "bluetooth_and_wifi_stays_on_message"

    invoke-virtual {p0, v1, v2, v0}, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->sendApmNotification(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_27
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_27} :catch_28

    goto :goto_4d

    .line 242
    :catch_28
    sget-object p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->TAG:Ljava/lang/String;

    const-string v0, "APM enhancement BT and Wi-Fi stays on notification not shown"

    invoke-static {p0, v0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4d

    .line 244
    :cond_30
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->isWifiEnabledOnApm()Z

    move-result v0

    if-nez v0, :cond_4d

    const-string v0, "apm_bt_notification"

    invoke-direct {p0, v0}, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->isFirstTimeNotification(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4d

    .line 246
    :try_start_3e
    const-string v1, "bluetooth_stays_on_title"

    const-string v2, "bluetooth_stays_on_message"

    invoke-virtual {p0, v1, v2, v0}, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->sendApmNotification(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_45
    .catch Ljava/lang/Exception; {:try_start_3e .. :try_end_45} :catch_46

    goto :goto_4d

    .line 251
    :catch_46
    sget-object p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->TAG:Ljava/lang/String;

    const-string v0, "APM enhancement BT stays on notification not shown"

    invoke-static {p0, v0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4d
    :goto_4d
    return-void

    .line 222
    :cond_4e
    :goto_4e
    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->shouldPopToast()Z

    move-result v0

    if-eqz v0, :cond_59

    .line 223
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mAirplaneHelper:Lcom/android/server/bluetooth/BluetoothModeChangeHelper;

    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothModeChangeHelper;->showToastMessage()V

    :cond_59
    return-void
.end method

.method private isApmEnhancementEnabled()Z
    .registers 2

    .line 285
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mAirplaneHelper:Lcom/android/server/bluetooth/BluetoothModeChangeHelper;

    const-string v0, "apm_enhancement_enabled"

    invoke-virtual {p0, v0}, Lcom/android/server/bluetooth/BluetoothModeChangeHelper;->getSettingsInt(Ljava/lang/String;)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_c

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method private isBluetoothToggledOnApm()Z
    .registers 3

    .line 289
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mAirplaneHelper:Lcom/android/server/bluetooth/BluetoothModeChangeHelper;

    const-string v0, "apm_user_toggled_bluetooth"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/android/server/bluetooth/BluetoothModeChangeHelper;->getSettingsSecureInt(Ljava/lang/String;I)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_d

    move v1, v0

    :cond_d
    return v1
.end method

.method private isFirstTimeNotification(Ljava/lang/String;)Z
    .registers 5

    .line 356
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 358
    :try_start_4
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mAirplaneHelper:Lcom/android/server/bluetooth/BluetoothModeChangeHelper;

    const/4 v2, 0x0

    invoke-virtual {p0, p1, v2}, Lcom/android/server/bluetooth/BluetoothModeChangeHelper;->getSettingsSecureInt(Ljava/lang/String;I)I

    move-result p0
    :try_end_b
    .catchall {:try_start_4 .. :try_end_b} :catchall_12

    if-nez p0, :cond_e

    const/4 v2, 0x1

    .line 361
    :cond_e
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return v2

    :catchall_12
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 362
    throw p0
.end method

.method private static isGlobalAirplaneModeOn(Landroid/content/Context;)Z
    .registers 4

    .line 151
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothServerProxy;->getInstance()Lcom/android/server/bluetooth/BluetoothServerProxy;

    move-result-object v0

    .line 153
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 152
    const-string v1, "airplane_mode_on"

    const/4 v2, 0x0

    invoke-virtual {v0, p0, v1, v2}, Lcom/android/server/bluetooth/BluetoothServerProxy;->settingsGlobalGetInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_13

    move v2, v0

    :cond_13
    return v2
.end method

.method private isWifiEnabledOnApm()Z
    .registers 3

    .line 293
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mAirplaneHelper:Lcom/android/server/bluetooth/BluetoothModeChangeHelper;

    const-string v1, "wifi_on"

    invoke-virtual {v0, v1}, Lcom/android/server/bluetooth/BluetoothModeChangeHelper;->getSettingsInt(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_17

    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mAirplaneHelper:Lcom/android/server/bluetooth/BluetoothModeChangeHelper;

    const-string v0, "wifi_apm_state"

    .line 294
    invoke-virtual {p0, v0, v1}, Lcom/android/server/bluetooth/BluetoothModeChangeHelper;->getSettingsSecureInt(Ljava/lang/String;I)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_17

    move v1, v0

    :cond_17
    return v1
.end method

.method private setSettingsSecureInt(Ljava/lang/String;I)V
    .registers 7

    .line 368
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 370
    :try_start_4
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mContext:Landroid/content/Context;

    .line 372
    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result v2

    invoke-static {v2}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v2

    const/4 v3, 0x0

    .line 371
    invoke-virtual {p0, v2, v3}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object p0

    .line 373
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-static {p0, p1, p2}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    :try_end_1a
    .catchall {:try_start_4 .. :try_end_1a} :catchall_1e

    .line 375
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_1e
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 376
    throw p0
.end method


# virtual methods
.method handleAirplaneModeChange(Z)V
    .registers 13
    .annotation build Landroid/annotation/RequiresPermission;
        value = "android.permission.BLUETOOTH_PRIVILEGED"
    .end annotation

    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 183
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mAirplaneHelper:Lcom/android/server/bluetooth/BluetoothModeChangeHelper;

    if-nez v0, :cond_5

    return-void

    :cond_5
    if-eqz p1, :cond_38

    .line 187
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mApmEnabledTime:J

    .line 188
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mAirplaneHelper:Lcom/android/server/bluetooth/BluetoothModeChangeHelper;

    invoke-virtual {v0}, Lcom/android/server/bluetooth/BluetoothModeChangeHelper;->isBluetoothOn()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mIsBluetoothOnBeforeApmToggle:Z

    .line 189
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mBluetoothManager:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-virtual {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isMediaProfileConnected()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mIsMediaProfileConnectedBeforeApmToggle:Z

    .line 191
    invoke-virtual {p0, v0}, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->shouldSkipAirplaneModeChange(Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mIsBluetoothOnAfterApmToggle:Z

    if-eqz v0, :cond_55

    .line 193
    sget-object p1, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->TAG:Ljava/lang/String;

    const-string v0, "Ignore airplane mode change"

    invoke-static {p1, v0}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 197
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mAirplaneHelper:Lcom/android/server/bluetooth/BluetoothModeChangeHelper;

    const-string v0, "bluetooth_on"

    const/4 v1, 0x2

    invoke-virtual {p1, v0, v1}, Lcom/android/server/bluetooth/BluetoothModeChangeHelper;->setSettingsInt(Ljava/lang/String;I)V

    .line 200
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->displayUserNotificationIfNeeded()V

    return-void

    .line 204
    :cond_38
    iget-boolean v4, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mIsBluetoothOnBeforeApmToggle:Z

    iget-boolean v5, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mIsBluetoothOnAfterApmToggle:Z

    .line 209
    invoke-virtual {v0}, Lcom/android/server/bluetooth/BluetoothModeChangeHelper;->isBluetoothOn()Z

    move-result v6

    .line 210
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->isBluetoothToggledOnApm()Z

    move-result v7

    iget-boolean v8, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mUserToggledBluetoothDuringApm:Z

    iget-boolean v9, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mUserToggledBluetoothDuringApmWithinMinute:Z

    iget-boolean v10, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mIsMediaProfileConnectedBeforeApmToggle:Z

    const/16 v2, 0x209

    const/4 v3, 0x1

    .line 204
    invoke-static/range {v2 .. v10}, Lcom/android/bluetooth/BluetoothStatsLog;->write(IIZZZZZZZ)V

    const/4 v0, 0x0

    .line 214
    iput-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mUserToggledBluetoothDuringApm:Z

    .line 215
    iput-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mUserToggledBluetoothDuringApmWithinMinute:Z

    .line 217
    :cond_55
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mBluetoothManager:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-virtual {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->onAirplaneModeChanged(Z)Lkotlin/Unit;

    return-void
.end method

.method isAirplaneModeOn()Z
    .registers 1

    .line 159
    iget-boolean p0, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mIsAirplaneModeOn:Z

    return p0
.end method

.method public notifyUserToggledBluetooth(Z)V
    .registers 8

    .line 318
    iget-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mIsAirplaneModeOn:Z

    if-nez v0, :cond_5

    return-void

    .line 322
    :cond_5
    iget-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mUserToggledBluetoothDuringApm:Z

    const/4 v1, 0x1

    if-nez v0, :cond_1d

    .line 324
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mApmEnabledTime:J

    sub-long/2addr v2, v4

    const-wide/32 v4, 0xea60

    cmp-long v0, v2, v4

    if-gez v0, :cond_1a

    move v0, v1

    goto :goto_1b

    :cond_1a
    const/4 v0, 0x0

    :goto_1b
    iput-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mUserToggledBluetoothDuringApmWithinMinute:Z

    .line 326
    :cond_1d
    iput-boolean v1, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mUserToggledBluetoothDuringApm:Z

    .line 327
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->isApmEnhancementEnabled()Z

    move-result v0

    if-eqz v0, :cond_5b

    .line 328
    const-string v0, "bluetooth_apm_state"

    invoke-direct {p0, v0, p1}, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->setSettingsSecureInt(Ljava/lang/String;I)V

    .line 329
    const-string v0, "apm_user_toggled_bluetooth"

    invoke-direct {p0, v0, v1}, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->setSettingsSecureInt(Ljava/lang/String;I)V

    .line 330
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mFeatureFlags:Lcom/android/bluetooth/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/bluetooth/flags/FeatureFlags;->airplaneRessourcesInApp()Z

    if-eqz p1, :cond_5b

    .line 336
    const-string p1, "apm_bt_enabled_notification"

    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->isFirstTimeNotification(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5b

    .line 338
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 340
    :try_start_42
    const-string v2, "bluetooth_enabled_apm_title"

    const-string v3, "bluetooth_enabled_apm_message"

    invoke-virtual {p0, v2, v3, p1}, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->sendApmNotification(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_49
    .catch Ljava/lang/Exception; {:try_start_42 .. :try_end_49} :catch_4f
    .catchall {:try_start_42 .. :try_end_49} :catchall_4d

    .line 347
    :goto_49
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    goto :goto_5b

    :catchall_4d
    move-exception p0

    goto :goto_57

    .line 345
    :catch_4f
    :try_start_4f
    sget-object p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->TAG:Ljava/lang/String;

    const-string p1, "APM enhancement BT enabled notification not shown"

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_56
    .catchall {:try_start_4f .. :try_end_56} :catchall_4d

    goto :goto_49

    .line 347
    :goto_57
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 348
    throw p0

    :cond_5b
    :goto_5b
    return-void
.end method

.method public sendApmNotification(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/pm/PackageManager$NameNotFoundException;
        }
    .end annotation

    .line 300
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mAirplaneHelper:Lcom/android/server/bluetooth/BluetoothModeChangeHelper;

    invoke-virtual {v0}, Lcom/android/server/bluetooth/BluetoothModeChangeHelper;->getBluetoothPackageName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_10

    .line 302
    sget-object p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->TAG:Ljava/lang/String;

    const-string p1, "Unable to find Bluetooth package name with APM notification resources"

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 307
    :cond_10
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mContext:Landroid/content/Context;

    .line 308
    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object v1

    .line 309
    const-string v2, "string"

    invoke-virtual {v1, p1, v2, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 310
    invoke-virtual {v1, p2, v2, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    .line 311
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mNotificationManager:Lcom/android/server/bluetooth/BluetoothNotificationManager;

    .line 312
    invoke-virtual {v1, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    .line 311
    invoke-virtual {v0, p1, p2}, Lcom/android/server/bluetooth/BluetoothNotificationManager;->sendApmNotification(Ljava/lang/String;Ljava/lang/String;)V

    .line 313
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mAirplaneHelper:Lcom/android/server/bluetooth/BluetoothModeChangeHelper;

    const/4 p1, 0x1

    invoke-virtual {p0, p3, p1}, Lcom/android/server/bluetooth/BluetoothModeChangeHelper;->setSettingsSecureInt(Ljava/lang/String;I)V

    return-void
.end method

.method shouldPopToast()Z
    .registers 4
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 172
    iget v0, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mToastCount:I

    const/16 v1, 0xa

    if-lt v0, v1, :cond_8

    const/4 p0, 0x0

    return p0

    :cond_8
    const/4 v1, 0x1

    add-int/2addr v0, v1

    .line 175
    iput v0, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mToastCount:I

    .line 176
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mAirplaneHelper:Lcom/android/server/bluetooth/BluetoothModeChangeHelper;

    const-string v2, "bluetooth_airplane_toast_count"

    invoke-virtual {p0, v2, v0}, Lcom/android/server/bluetooth/BluetoothModeChangeHelper;->setSettingsInt(Ljava/lang/String;I)V

    return v1
.end method

.method shouldSkipAirplaneModeChange(Z)Z
    .registers 6
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 259
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->isApmEnhancementEnabled()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_10

    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->isBluetoothToggledOnApm()Z

    move-result v0

    if-eqz v0, :cond_10

    move v0, v2

    goto :goto_11

    :cond_10
    move v0, v1

    :goto_11
    if-nez v0, :cond_1e

    .line 263
    iget-object v3, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mAirplaneHelper:Lcom/android/server/bluetooth/BluetoothModeChangeHelper;

    invoke-virtual {v3}, Lcom/android/server/bluetooth/BluetoothModeChangeHelper;->isBluetoothOn()Z

    move-result v3

    if-eqz v3, :cond_1e

    if-eqz p1, :cond_1e

    return v2

    :cond_1e
    if-eqz v0, :cond_31

    .line 268
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mAirplaneHelper:Lcom/android/server/bluetooth/BluetoothModeChangeHelper;

    .line 269
    invoke-virtual {p1}, Lcom/android/server/bluetooth/BluetoothModeChangeHelper;->isBluetoothOn()Z

    move-result p1

    if-eqz p1, :cond_31

    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mAirplaneHelper:Lcom/android/server/bluetooth/BluetoothModeChangeHelper;

    .line 270
    invoke-virtual {p1}, Lcom/android/server/bluetooth/BluetoothModeChangeHelper;->isBluetoothOnAPM()Z

    move-result p1

    if-eqz p1, :cond_31

    return v2

    .line 275
    :cond_31
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->isApmEnhancementEnabled()Z

    move-result p1

    if-eqz p1, :cond_4e

    .line 276
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->isBluetoothToggledOnApm()Z

    move-result p1

    if-nez p1, :cond_4e

    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mAirplaneHelper:Lcom/android/server/bluetooth/BluetoothModeChangeHelper;

    .line 277
    invoke-virtual {p1}, Lcom/android/server/bluetooth/BluetoothModeChangeHelper;->isBluetoothOn()Z

    move-result p1

    if-eqz p1, :cond_4e

    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mAirplaneHelper:Lcom/android/server/bluetooth/BluetoothModeChangeHelper;

    .line 278
    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothModeChangeHelper;->isBluetoothOnAPM()Z

    move-result p0

    if-eqz p0, :cond_4e

    return v2

    :cond_4e
    return v1
.end method

.method start(Lcom/android/server/bluetooth/BluetoothModeChangeHelper;)V
    .registers 4
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 165
    sget-object v0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->TAG:Ljava/lang/String;

    const-string v1, "start"

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 166
    iput-object p1, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mAirplaneHelper:Lcom/android/server/bluetooth/BluetoothModeChangeHelper;

    .line 167
    const-string v0, "bluetooth_airplane_toast_count"

    invoke-virtual {p1, v0}, Lcom/android/server/bluetooth/BluetoothModeChangeHelper;->getSettingsInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->mToastCount:I

    return-void
.end method
