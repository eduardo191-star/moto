.class public final Lcom/android/server/bluetooth/airplane/AirplaneModeListener;
.super Ljava/lang/Object;
.source "ModeListener.kt"


# static fields
.field public static final APM_BT_ENABLED_NOTIFICATION:Ljava/lang/String; = "apm_bt_enabled_notification"

.field public static final APM_BT_NOTIFICATION:Ljava/lang/String; = "apm_bt_notification"

.field public static final APM_ENHANCEMENT:Ljava/lang/String; = "apm_enhancement_enabled"

.field public static final APM_USER_TOGGLED_BLUETOOTH:Ljava/lang/String; = "apm_user_toggled_bluetooth"

.field public static final APM_WIFI_BT_NOTIFICATION:Ljava/lang/String; = "apm_wifi_bt_notification"

.field public static final BLUETOOTH_APM_STATE:Ljava/lang/String; = "bluetooth_apm_state"

.field private static final DEFAULT_APM_ENHANCEMENT_STATE:I = 0x1

.field private static final TAG:Ljava/lang/String; = "AirplaneModeListener"

.field public static final WIFI_APM_STATE:Ljava/lang/String; = "wifi_apm_state"

.field private static isOn:Z


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public static final synthetic access$airplaneModeValueOverride(Landroid/content/ContentResolver;ZLjava/lang/Boolean;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Z)Z
    .registers 6

    .line 1
    invoke-static/range {p0 .. p5}, Lcom/android/server/bluetooth/airplane/AirplaneModeListener;->airplaneModeValueOverride(Landroid/content/ContentResolver;ZLjava/lang/Boolean;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Z)Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$isApmEnhancementEnabled(Landroid/content/ContentResolver;)Z
    .registers 1

    .line 1
    invoke-static {p0}, Lcom/android/server/bluetooth/airplane/AirplaneModeListener;->isApmEnhancementEnabled(Landroid/content/ContentResolver;)Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$setOn$p(Z)V
    .registers 1

    .line 1
    sput-boolean p0, Lcom/android/server/bluetooth/airplane/AirplaneModeListener;->isOn:Z

    return-void
.end method

.method public static final synthetic access$setUserSettingsSecure(Landroid/content/Context;Ljava/lang/String;I)Z
    .registers 3

    .line 1
    invoke-static {p0, p1, p2}, Lcom/android/server/bluetooth/airplane/AirplaneModeListener;->setUserSettingsSecure(Landroid/content/Context;Ljava/lang/String;I)Z

    move-result p0

    return p0
.end method

.method private static final airplaneModeValueOverride(Landroid/content/ContentResolver;ZLjava/lang/Boolean;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Z)Z
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/ContentResolver;",
            "Z",
            "Ljava/lang/Boolean;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "+",
            "Landroid/content/Context;",
            ">;Z)Z"
        }
    .end annotation

    if-eqz p1, :cond_50

    .line 160
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_b

    goto :goto_50

    .line 164
    :cond_b
    invoke-static {p0}, Lcom/android/server/bluetooth/airplane/AirplaneModeListener;->isApmEnhancementEnabled(Landroid/content/ContentResolver;)Z

    move-result p1

    const/4 p2, 0x1

    const/4 v0, 0x0

    const-string v1, "AirplaneModeListener"

    if-eqz p1, :cond_40

    invoke-interface {p4}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/Context;

    invoke-static {p1}, Lcom/android/server/bluetooth/airplane/AirplaneModeListener;->hasUserToggledApm(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_40

    .line 166
    invoke-static {p4}, Lcom/android/server/bluetooth/airplane/AirplaneModeListener;->isBluetoothOnAPM(Lkotlin/jvm/functions/Function0;)Z

    move-result p1

    if-eqz p1, :cond_3f

    .line 167
    sget-object p1, Lcom/android/server/bluetooth/Log;->Companion:Lcom/android/server/bluetooth/Log$Companion;

    const-string p2, "Bluetooth stay on during airplane mode because of last user action"

    invoke-virtual {p1, v1, p2}, Lcom/android/server/bluetooth/Log$Companion;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 169
    invoke-static {p0, p4}, Lcom/android/server/bluetooth/airplane/AirplaneModeListener;->isWifiOnApm(Landroid/content/ContentResolver;Lkotlin/jvm/functions/Function0;)Z

    move-result p0

    if-eqz p3, :cond_3e

    if-eqz p0, :cond_39

    .line 171
    const-string p0, "apm_wifi_bt_notification"

    goto :goto_3b

    :cond_39
    const-string p0, "apm_bt_notification"

    .line 170
    :goto_3b
    invoke-interface {p3, p0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3e
    return v0

    :cond_3f
    return p2

    :cond_40
    if-eqz p5, :cond_4f

    .line 186
    sget-object p1, Lcom/android/server/bluetooth/Log;->Companion:Lcom/android/server/bluetooth/Log$Companion;

    const-string p2, "Bluetooth stay on during airplane mode because media profile are connected"

    invoke-virtual {p1, v1, p2}, Lcom/android/server/bluetooth/Log$Companion;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 187
    sget-object p1, Lcom/android/server/bluetooth/airplane/ToastNotification;->Companion:Lcom/android/server/bluetooth/airplane/ToastNotification$Companion;

    invoke-virtual {p1, p0, p4}, Lcom/android/server/bluetooth/airplane/ToastNotification$Companion;->displayIfNeeded(Landroid/content/ContentResolver;Lkotlin/jvm/functions/Function0;)V

    return v0

    :cond_4f
    return p2

    :cond_50
    :goto_50
    return p1
.end method

.method public static final hasUserToggledApm(Landroid/content/Context;)Z
    .registers 3

    const-string v0, "userContext"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 348
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "apm_user_toggled_bluetooth"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_14

    move v1, v0

    :cond_14
    return v1
.end method

.method public static final initialize(Landroid/os/Looper;Landroid/content/ContentResolver;Lcom/android/server/bluetooth/BluetoothAdapterState;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/time/TimeSource;)V
    .registers 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/Looper;",
            "Landroid/content/ContentResolver;",
            "Lcom/android/server/bluetooth/BluetoothAdapterState;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "+",
            "Landroid/content/Context;",
            ">;",
            "Lkotlin/time/TimeSource;",
            ")V"
        }
    .end annotation

    move-object v0, p0

    move-object v9, p1

    const-string v1, "looper"

    invoke-static {p0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "systemResolver"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "state"

    move-object/from16 v2, p2

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "modeCallback"

    move-object/from16 v8, p3

    invoke-static {v8, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "notificationCallback"

    move-object/from16 v10, p4

    invoke-static {v10, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "mediaCallback"

    move-object/from16 v3, p5

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "userCallback"

    move-object/from16 v11, p6

    invoke-static {v11, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "timeSource"

    move-object/from16 v12, p7

    invoke-static {v12, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x1

    .line 73
    const-string v4, "apm_enhancement_enabled"

    invoke-static {p1, v4, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    .line 70
    invoke-static {p1, v4, v1}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 77
    new-instance v13, Lcom/android/server/bluetooth/airplane/AirplaneModeListener$initialize$airplaneModeAtBoot$1;

    move-object v1, v13

    move-object v4, p1

    move-object/from16 v5, p4

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    invoke-direct/range {v1 .. v8}, Lcom/android/server/bluetooth/airplane/AirplaneModeListener$initialize$airplaneModeAtBoot$1;-><init>(Lcom/android/server/bluetooth/BluetoothAdapterState;Lkotlin/jvm/functions/Function0;Landroid/content/ContentResolver;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/time/TimeSource;Lkotlin/jvm/functions/Function1;)V

    const-string v1, "airplane_mode_radios"

    const-string v2, "airplane_mode_on"

    invoke-static {p0, p1, v1, v2, v13}, Lcom/android/server/bluetooth/RadioModeListenerKt;->initializeRadioModeListener(Landroid/os/Looper;Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)Z

    move-result v6

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    move-object v0, p1

    move v1, v6

    move-object/from16 v4, p6

    .line 117
    invoke-static/range {v0 .. v5}, Lcom/android/server/bluetooth/airplane/AirplaneModeListener;->airplaneModeValueOverride(Landroid/content/ContentResolver;ZLjava/lang/Boolean;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Z)Z

    move-result v0

    .line 116
    sput-boolean v0, Lcom/android/server/bluetooth/airplane/AirplaneModeListener;->isOn:Z

    .line 127
    sget-object v2, Lcom/android/server/bluetooth/airplane/AirplaneMetricSession;->Companion:Lcom/android/server/bluetooth/airplane/AirplaneMetricSession$Companion;

    const/4 v7, 0x0

    .line 133
    invoke-interface/range {p7 .. p7}, Lkotlin/time/TimeSource;->markNow()Lkotlin/time/TimeMark;

    move-result-object v8

    const/4 v4, 0x0

    move v3, v6

    move-object/from16 v5, p4

    move-object/from16 v6, p6

    .line 127
    invoke-virtual/range {v2 .. v8}, Lcom/android/server/bluetooth/airplane/AirplaneMetricSession$Companion;->handleModeChange(ZZLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;ZLkotlin/time/TimeMark;)V

    .line 135
    sget-object v0, Lcom/android/server/bluetooth/Log;->Companion:Lcom/android/server/bluetooth/Log$Companion;

    sget-boolean v1, Lcom/android/server/bluetooth/airplane/AirplaneModeListener;->isOn:Z

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Initialized successfully with state: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "AirplaneModeListener"

    invoke-virtual {v0, v2, v1}, Lcom/android/server/bluetooth/Log$Companion;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static final isApmEnhancementEnabled(Landroid/content/ContentResolver;)Z
    .registers 3

    .line 339
    const-string v0, "apm_enhancement_enabled"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    if-ne p0, v1, :cond_a

    goto :goto_b

    :cond_a
    const/4 v1, 0x0

    :goto_b
    return v1
.end method

.method private static final isBluetoothOnAPM(Lkotlin/jvm/functions/Function0;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function0<",
            "+",
            "Landroid/content/Context;",
            ">;)Z"
        }
    .end annotation

    .line 352
    invoke-interface {p0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "bluetooth_apm_state"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_15

    move v1, v0

    :cond_15
    return v1
.end method

.method public static final isOn()Z
    .registers 1

    .line 40
    sget-boolean v0, Lcom/android/server/bluetooth/airplane/AirplaneModeListener;->isOn:Z

    return v0
.end method

.method private static final isWifiOnApm(Landroid/content/ContentResolver;Lkotlin/jvm/functions/Function0;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/ContentResolver;",
            "Lkotlin/jvm/functions/Function0<",
            "+",
            "Landroid/content/Context;",
            ">;)Z"
        }
    .end annotation

    .line 343
    const-string v0, "wifi_on"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    if-eqz p0, :cond_1d

    .line 344
    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string p1, "wifi_apm_state"

    invoke-static {p0, p1, v1}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    const/4 p1, 0x1

    if-ne p0, p1, :cond_1d

    move v1, p1

    :cond_1d
    return v1
.end method

.method public static final notifyUserToggledBluetooth(Landroid/content/ContentResolver;Landroid/content/Context;Z)V
    .registers 4

    const-string v0, "resolver"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "userContext"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 144
    sget-object v0, Lcom/android/server/bluetooth/airplane/AirplaneMetricSession;->Companion:Lcom/android/server/bluetooth/airplane/AirplaneMetricSession$Companion;

    invoke-virtual {v0, p0, p1, p2}, Lcom/android/server/bluetooth/airplane/AirplaneMetricSession$Companion;->notifyUserToggledBluetooth(Landroid/content/ContentResolver;Landroid/content/Context;Z)V

    return-void
.end method

.method private static final setUserSettingsSecure(Landroid/content/Context;Ljava/lang/String;I)Z
    .registers 3

    .line 332
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-static {p0, p1, p2}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result p0

    return p0
.end method
