.class final Lcom/android/server/bluetooth/airplane/AirplaneMetricSession;
.super Ljava/lang/Object;
.source "ModeListener.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/bluetooth/airplane/AirplaneMetricSession$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/android/server/bluetooth/airplane/AirplaneMetricSession$Companion;

.field private static session:Lcom/android/server/bluetooth/airplane/AirplaneMetricSession;


# instance fields
.field private final isBluetoothOnAfterApmToggle:Z

.field private final isBluetoothOnBeforeApmToggle:Z

.field private final isMediaProfileConnectedBeforeApmToggle:Z

.field private final sendAirplaneModeNotification:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final sessionStartTime:Lkotlin/time/TimeMark;

.field private userToggledBluetoothDuringApm:Z

.field private userToggledBluetoothDuringApmWithinMinute:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 0
    new-instance v0, Lcom/android/server/bluetooth/airplane/AirplaneMetricSession$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/server/bluetooth/airplane/AirplaneMetricSession$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/android/server/bluetooth/airplane/AirplaneMetricSession;->Companion:Lcom/android/server/bluetooth/airplane/AirplaneMetricSession$Companion;

    return-void
.end method

.method public constructor <init>(ZLkotlin/jvm/functions/Function1;ZLkotlin/time/TimeMark;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;Z",
            "Lkotlin/time/TimeMark;",
            ")V"
        }
    .end annotation

    const-string v0, "sendAirplaneModeNotification"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sessionStartTime"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 225
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 227
    iput-boolean p1, p0, Lcom/android/server/bluetooth/airplane/AirplaneMetricSession;->isBluetoothOnBeforeApmToggle:Z

    .line 228
    iput-object p2, p0, Lcom/android/server/bluetooth/airplane/AirplaneMetricSession;->sendAirplaneModeNotification:Lkotlin/jvm/functions/Function1;

    .line 229
    iput-boolean p3, p0, Lcom/android/server/bluetooth/airplane/AirplaneMetricSession;->isMediaProfileConnectedBeforeApmToggle:Z

    .line 230
    iput-object p4, p0, Lcom/android/server/bluetooth/airplane/AirplaneMetricSession;->sessionStartTime:Lkotlin/time/TimeMark;

    .line 266
    invoke-static {}, Lcom/android/server/bluetooth/airplane/AirplaneModeListener;->isOn()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lcom/android/server/bluetooth/airplane/AirplaneMetricSession;->isBluetoothOnAfterApmToggle:Z

    return-void
.end method

.method public static final synthetic access$getSession$cp()Lcom/android/server/bluetooth/airplane/AirplaneMetricSession;
    .registers 1

    .line 225
    sget-object v0, Lcom/android/server/bluetooth/airplane/AirplaneMetricSession;->session:Lcom/android/server/bluetooth/airplane/AirplaneMetricSession;

    return-object v0
.end method

.method public static final synthetic access$setSession$cp(Lcom/android/server/bluetooth/airplane/AirplaneMetricSession;)V
    .registers 1

    .line 225
    sput-object p0, Lcom/android/server/bluetooth/airplane/AirplaneMetricSession;->session:Lcom/android/server/bluetooth/airplane/AirplaneMetricSession;

    return-void
.end method


# virtual methods
.method public final notifyUserToggledBluetooth(Landroid/content/ContentResolver;Landroid/content/Context;Z)V
    .registers 8

    const-string v0, "resolver"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "userContext"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 275
    iget-boolean v0, p0, Lcom/android/server/bluetooth/airplane/AirplaneMetricSession;->userToggledBluetoothDuringApm:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    .line 276
    iput-boolean v1, p0, Lcom/android/server/bluetooth/airplane/AirplaneMetricSession;->userToggledBluetoothDuringApm:Z

    if-eqz v0, :cond_27

    .line 279
    iget-object v0, p0, Lcom/android/server/bluetooth/airplane/AirplaneMetricSession;->sessionStartTime:Lkotlin/time/TimeMark;

    sget-object v2, Lkotlin/time/Duration;->Companion:Lkotlin/time/Duration$Companion;

    sget-object v2, Lkotlin/time/DurationUnit;->MINUTES:Lkotlin/time/DurationUnit;

    invoke-static {v1, v2}, Lkotlin/time/DurationKt;->toDuration(ILkotlin/time/DurationUnit;)J

    move-result-wide v2

    invoke-interface {v0, v2, v3}, Lkotlin/time/TimeMark;->plus-LRDsOJo(J)Lkotlin/time/TimeMark;

    move-result-object v0

    .line 280
    invoke-interface {v0}, Lkotlin/time/TimeMark;->hasPassedNow()Z

    move-result v0

    xor-int/2addr v0, v1

    iput-boolean v0, p0, Lcom/android/server/bluetooth/airplane/AirplaneMetricSession;->userToggledBluetoothDuringApmWithinMinute:Z

    .line 283
    :cond_27
    # invokes: Lcom/android/server/bluetooth/airplane/AirplaneModeListener;->isApmEnhancementEnabled(Landroid/content/ContentResolver;)Z
    invoke-static {p1}, Lcom/android/server/bluetooth/airplane/AirplaneModeListener;->access$isApmEnhancementEnabled(Landroid/content/ContentResolver;)Z

    move-result p1

    if-eqz p1, :cond_40

    .line 285
    const-string p1, "bluetooth_apm_state"

    # invokes: Lcom/android/server/bluetooth/airplane/AirplaneModeListener;->setUserSettingsSecure(Landroid/content/Context;Ljava/lang/String;I)Z
    invoke-static {p2, p1, p3}, Lcom/android/server/bluetooth/airplane/AirplaneModeListener;->access$setUserSettingsSecure(Landroid/content/Context;Ljava/lang/String;I)Z

    .line 286
    const-string p1, "apm_user_toggled_bluetooth"

    # invokes: Lcom/android/server/bluetooth/airplane/AirplaneModeListener;->setUserSettingsSecure(Landroid/content/Context;Ljava/lang/String;I)Z
    invoke-static {p2, p1, v1}, Lcom/android/server/bluetooth/airplane/AirplaneModeListener;->access$setUserSettingsSecure(Landroid/content/Context;Ljava/lang/String;I)Z

    if-eqz p3, :cond_40

    .line 289
    iget-object p0, p0, Lcom/android/server/bluetooth/airplane/AirplaneMetricSession;->sendAirplaneModeNotification:Lkotlin/jvm/functions/Function1;

    const-string p1, "apm_bt_enabled_notification"

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_40
    return-void
.end method

.method public final terminate(Lkotlin/jvm/functions/Function0;Z)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function0<",
            "+",
            "Landroid/content/Context;",
            ">;Z)V"
        }
    .end annotation

    const-string v0, "getUser"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 299
    iget-boolean v3, p0, Lcom/android/server/bluetooth/airplane/AirplaneMetricSession;->isBluetoothOnBeforeApmToggle:Z

    .line 300
    iget-boolean v4, p0, Lcom/android/server/bluetooth/airplane/AirplaneMetricSession;->isBluetoothOnAfterApmToggle:Z

    .line 302
    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/Context;

    invoke-static {p1}, Lcom/android/server/bluetooth/airplane/AirplaneModeListener;->hasUserToggledApm(Landroid/content/Context;)Z

    move-result v6

    .line 303
    iget-boolean v7, p0, Lcom/android/server/bluetooth/airplane/AirplaneMetricSession;->userToggledBluetoothDuringApm:Z

    .line 304
    iget-boolean v8, p0, Lcom/android/server/bluetooth/airplane/AirplaneMetricSession;->userToggledBluetoothDuringApmWithinMinute:Z

    .line 305
    iget-boolean v9, p0, Lcom/android/server/bluetooth/airplane/AirplaneMetricSession;->isMediaProfileConnectedBeforeApmToggle:Z

    const/16 v1, 0x209

    const/4 v2, 0x1

    move v5, p2

    .line 296
    invoke-static/range {v1 .. v9}, Lcom/android/bluetooth/BluetoothStatsLog;->write(IIZZZZZZZ)V

    return-void
.end method
