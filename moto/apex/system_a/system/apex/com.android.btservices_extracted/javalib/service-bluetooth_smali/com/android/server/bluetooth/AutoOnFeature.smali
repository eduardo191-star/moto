.class public final Lcom/android/server/bluetooth/AutoOnFeature;
.super Ljava/lang/Object;
.source "AutoOnFeature.kt"


# static fields
.field private static final TAG:Ljava/lang/String; = "AutoOnFeature"

.field private static final USER_SETTINGS_KEY:Ljava/lang/String; = "bluetooth_automatic_turn_on"

.field private static timer:Lcom/android/server/bluetooth/Timer;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public static final getTimer()Lcom/android/server/bluetooth/Timer;
    .registers 1

    .line 152
    sget-object v0, Lcom/android/server/bluetooth/AutoOnFeature;->timer:Lcom/android/server/bluetooth/Timer;

    return-object v0
.end method

.method public static synthetic getTimer$annotations()V
    .registers 0
    .annotation build Lcom/android/bluetooth/x/androidx/annotation/VisibleForTesting;
    .end annotation

    .line 0
    return-void
.end method

.method public static final getUSER_SETTINGS_KEY()Ljava/lang/String;
    .registers 1

    .line 254
    sget-object v0, Lcom/android/server/bluetooth/AutoOnFeature;->USER_SETTINGS_KEY:Ljava/lang/String;

    return-object v0
.end method

.method public static synthetic getUSER_SETTINGS_KEY$annotations()V
    .registers 0
    .annotation build Lcom/android/bluetooth/x/androidx/annotation/VisibleForTesting;
    .end annotation

    .line 0
    return-void
.end method

.method private static final isFeatureEnabledForUser(Landroid/content/ContentResolver;)Z
    .registers 3

    .line 262
    sget-object v0, Lcom/android/server/bluetooth/AutoOnFeature;->USER_SETTINGS_KEY:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_b

    move v1, v0

    :cond_b
    return v1
.end method

.method private static final isFeatureSupportedForUser(Landroid/content/ContentResolver;)Z
    .registers 3

    .line 271
    sget-object v0, Lcom/android/server/bluetooth/AutoOnFeature;->USER_SETTINGS_KEY:Ljava/lang/String;

    const/4 v1, -0x1

    invoke-static {p0, v0, v1}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    if-eq p0, v1, :cond_b

    const/4 p0, 0x1

    goto :goto_c

    :cond_b
    const/4 p0, 0x0

    :goto_c
    return p0
.end method

.method public static final isUserEnabled(Landroid/content/Context;)Z
    .registers 4

    const-string v0, "context"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 113
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "getContentResolver(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/android/server/bluetooth/AutoOnFeature;->isUserSupported(Landroid/content/ContentResolver;)Z

    move-result v0

    if-eqz v0, :cond_20

    .line 116
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-static {p0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/android/server/bluetooth/AutoOnFeature;->isFeatureEnabledForUser(Landroid/content/ContentResolver;)Z

    move-result p0

    return p0

    .line 114
    :cond_20
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual {p0}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AutoOnFeature not supported for user: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static final isUserSupported(Landroid/content/ContentResolver;)Z
    .registers 2

    const-string v0, "resolver"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 110
    invoke-static {p0}, Lcom/android/server/bluetooth/AutoOnFeature;->isFeatureSupportedForUser(Landroid/content/ContentResolver;)Z

    move-result p0

    return p0
.end method

.method public static final notifyBluetoothOn(Landroid/content/Context;)V
    .registers 5

    const-string v0, "context"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 97
    sget-object v0, Lcom/android/server/bluetooth/AutoOnFeature;->timer:Lcom/android/server/bluetooth/Timer;

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Lcom/android/server/bluetooth/Timer;->cancel$vendor__mediatek__proprietary__packages__modules__Bluetooth__service__android_common_apex33__service_bluetooth()V

    :cond_c
    const/4 v0, 0x0

    .line 98
    sput-object v0, Lcom/android/server/bluetooth/AutoOnFeature;->timer:Lcom/android/server/bluetooth/Timer;

    .line 100
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "getContentResolver(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/android/server/bluetooth/AutoOnFeature;->isFeatureSupportedForUser(Landroid/content/ContentResolver;)Z

    move-result v0

    if-nez v0, :cond_54

    const/4 v0, 0x1

    .line 102
    invoke-static {p0, v0}, Lcom/android/server/bluetooth/AutoOnFeature;->setFeatureEnabledForUserUnchecked(Landroid/content/Context;Z)Z

    move-result p0

    const-string v1, "AutoOnFeature"

    if-nez p0, :cond_3e

    .line 103
    sget-object p0, Lcom/android/server/bluetooth/Log;->Companion:Lcom/android/server/bluetooth/Log$Companion;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Failed to set feature to its default value "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lcom/android/server/bluetooth/Log$Companion;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_54

    .line 105
    :cond_3e
    sget-object p0, Lcom/android/server/bluetooth/Log;->Companion:Lcom/android/server/bluetooth/Log$Companion;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Feature was set to its default value "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lcom/android/server/bluetooth/Log$Companion;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_54
    :goto_54
    return-void
.end method

.method public static final pause()V
    .registers 1

    .line 92
    sget-object v0, Lcom/android/server/bluetooth/AutoOnFeature;->timer:Lcom/android/server/bluetooth/Timer;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/android/server/bluetooth/Timer;->pause$vendor__mediatek__proprietary__packages__modules__Bluetooth__service__android_common_apex33__service_bluetooth()V

    :cond_7
    const/4 v0, 0x0

    .line 93
    sput-object v0, Lcom/android/server/bluetooth/AutoOnFeature;->timer:Lcom/android/server/bluetooth/Timer;

    return-void
.end method

.method public static final registerHiddenApiListener(Landroid/os/Looper;Landroid/content/Context;Lcom/android/server/bluetooth/BluetoothAdapterState;Lkotlin/jvm/functions/Function0;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/Looper;",
            "Landroid/content/Context;",
            "Lcom/android/server/bluetooth/BluetoothAdapterState;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "looper"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "state"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "callback_on"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 145
    sget-object v0, Lcom/android/server/bluetooth/HiddenApiListener;->Companion:Lcom/android/server/bluetooth/HiddenApiListener$Companion;

    invoke-virtual {v0, p0, p1, p2, p3}, Lcom/android/server/bluetooth/HiddenApiListener$Companion;->registerUser(Landroid/os/Looper;Landroid/content/Context;Lcom/android/server/bluetooth/BluetoothAdapterState;Lkotlin/jvm/functions/Function0;)V

    return-void
.end method

.method public static final resetAutoOnTimerForUser(Landroid/os/Looper;Landroid/content/Context;Lcom/android/server/bluetooth/BluetoothAdapterState;Lkotlin/jvm/functions/Function0;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/Looper;",
            "Landroid/content/Context;",
            "Lcom/android/server/bluetooth/BluetoothAdapterState;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "looper"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "state"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "callback_on"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 56
    sget-object v0, Lcom/android/server/bluetooth/AutoOnFeature;->timer:Lcom/android/server/bluetooth/Timer;

    if-eqz v0, :cond_1b

    invoke-virtual {v0}, Lcom/android/server/bluetooth/Timer;->cancel$vendor__mediatek__proprietary__packages__modules__Bluetooth__service__android_common_apex33__service_bluetooth()V

    :cond_1b
    const/4 v0, 0x0

    .line 57
    sput-object v0, Lcom/android/server/bluetooth/AutoOnFeature;->timer:Lcom/android/server/bluetooth/Timer;

    .line 59
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "getContentResolver(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/android/server/bluetooth/AutoOnFeature;->isFeatureEnabledForUser(Landroid/content/ContentResolver;)Z

    move-result v0

    const-string v1, "AutoOnFeature"

    if-nez v0, :cond_4a

    .line 60
    sget-object p0, Lcom/android/server/bluetooth/Log;->Companion:Lcom/android/server/bluetooth/Log$Companion;

    invoke-virtual {p1}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Not Enabled for current user: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Lcom/android/server/bluetooth/Log$Companion;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_4a
    const/16 v0, 0xc

    .line 63
    filled-new-array {v0}, [I

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/android/server/bluetooth/BluetoothAdapterState;->oneOf([I)Z

    move-result v0

    if-eqz v0, :cond_72

    .line 64
    sget-object p0, Lcom/android/server/bluetooth/Log;->Companion:Lcom/android/server/bluetooth/Log$Companion;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Bluetooth already in "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, ", no need for timer"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Lcom/android/server/bluetooth/Log$Companion;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 67
    :cond_72
    invoke-static {}, Lcom/android/server/bluetooth/satellite/SatelliteModeListener;->isOn()Z

    move-result v0

    if-eqz v0, :cond_80

    .line 68
    sget-object p0, Lcom/android/server/bluetooth/Log;->Companion:Lcom/android/server/bluetooth/Log$Companion;

    const-string p1, "Satellite prevent feature activation"

    invoke-virtual {p0, v1, p1}, Lcom/android/server/bluetooth/Log$Companion;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 71
    :cond_80
    invoke-static {}, Lcom/android/server/bluetooth/airplane/AirplaneModeListener;->isOn()Z

    move-result v0

    if-eqz v0, :cond_9b

    .line 72
    invoke-static {p1}, Lcom/android/server/bluetooth/airplane/AirplaneModeListener;->hasUserToggledApm(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_94

    .line 73
    sget-object p0, Lcom/android/server/bluetooth/Log;->Companion:Lcom/android/server/bluetooth/Log$Companion;

    const-string p1, "Airplane prevent feature activation"

    invoke-virtual {p0, v1, p1}, Lcom/android/server/bluetooth/Log$Companion;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 76
    :cond_94
    sget-object v0, Lcom/android/server/bluetooth/Log;->Companion:Lcom/android/server/bluetooth/Log$Companion;

    const-string v2, "Airplane bypassed as airplane enhanced mode has been activated previously"

    invoke-virtual {v0, v1, v2}, Lcom/android/server/bluetooth/Log$Companion;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    :cond_9b
    new-instance v0, Lcom/android/server/bluetooth/AutoOnFeature$resetAutoOnTimerForUser$receiver$1;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/android/server/bluetooth/AutoOnFeature$resetAutoOnTimerForUser$receiver$1;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/android/server/bluetooth/BluetoothAdapterState;Lkotlin/jvm/functions/Function0;)V

    .line 88
    sget-object p2, Lcom/android/server/bluetooth/Timer;->Companion:Lcom/android/server/bluetooth/Timer$Companion;

    invoke-virtual {p2, p0, p1, v0, p3}, Lcom/android/server/bluetooth/Timer$Companion;->start(Landroid/os/Looper;Landroid/content/Context;Landroid/content/BroadcastReceiver;Lkotlin/jvm/functions/Function0;)Lcom/android/server/bluetooth/Timer;

    move-result-object p0

    sput-object p0, Lcom/android/server/bluetooth/AutoOnFeature;->timer:Lcom/android/server/bluetooth/Timer;

    return-void
.end method

.method private static final setFeatureEnabledForUserUnchecked(Landroid/content/Context;Z)Z
    .registers 5

    .line 281
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/android/server/bluetooth/AutoOnFeature;->USER_SETTINGS_KEY:Ljava/lang/String;

    invoke-static {v0, v1, p1}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_29

    .line 284
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.bluetooth.action.AUTO_ON_STATE_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v2, 0x40000000    # 2.0f

    .line 285
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v1

    if-eqz p1, :cond_1d

    const/4 p1, 0x2

    goto :goto_1e

    :cond_1d
    const/4 p1, 0x1

    .line 286
    :goto_1e
    const-string v2, "android.bluetooth.extra.AUTO_ON_STATE"

    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p1

    .line 290
    const-string v1, "android.permission.BLUETOOTH_PRIVILEGED"

    .line 283
    invoke-virtual {p0, p1, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V

    :cond_29
    return v0
.end method

.method public static final setTimer(Lcom/android/server/bluetooth/Timer;)V
    .registers 1

    .line 152
    sput-object p0, Lcom/android/server/bluetooth/AutoOnFeature;->timer:Lcom/android/server/bluetooth/Timer;

    return-void
.end method

.method public static final setUserEnabled(Landroid/os/Looper;Landroid/content/Context;Lcom/android/server/bluetooth/BluetoothAdapterState;ZLkotlin/jvm/functions/Function0;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/Looper;",
            "Landroid/content/Context;",
            "Lcom/android/server/bluetooth/BluetoothAdapterState;",
            "Z",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "looper"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "state"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "callback_on"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 126
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "getContentResolver(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/android/server/bluetooth/AutoOnFeature;->isUserSupported(Landroid/content/ContentResolver;)Z

    move-result v0

    if-eqz v0, :cond_52

    .line 129
    invoke-static {p1, p3}, Lcom/android/server/bluetooth/AutoOnFeature;->setFeatureEnabledForUserUnchecked(Landroid/content/Context;Z)Z

    move-result v0

    if-eqz v0, :cond_37

    if-eqz p3, :cond_2e

    .line 133
    const-string p3, "bluetooth.value_auto_on_enabled"

    goto :goto_30

    :cond_2e
    const-string p3, "bluetooth.value_auto_on_disabled"

    .line 132
    :goto_30
    invoke-static {p3}, Lcom/android/bluetooth/x/com/android/modules/expresslog/Counter;->logIncrement(Ljava/lang/String;)V

    .line 135
    invoke-static {p0, p1, p2, p4}, Lcom/android/server/bluetooth/AutoOnFeature;->resetAutoOnTimerForUser(Landroid/os/Looper;Landroid/content/Context;Lcom/android/server/bluetooth/BluetoothAdapterState;Lkotlin/jvm/functions/Function0;)V

    return-void

    .line 130
    :cond_37
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-virtual {p1}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "AutoOnFeature database failure for user: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 127
    :cond_52
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-virtual {p1}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "AutoOnFeature not supported for user: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
