.class public final Lcom/android/server/bluetooth/airplane/AirplaneMetricSession$Companion;
.super Ljava/lang/Object;
.source "ModeListener.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/bluetooth/airplane/AirplaneMetricSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nModeListener.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ModeListener.kt\ncom/android/server/bluetooth/airplane/AirplaneMetricSession$Companion\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,353:1\n1#2:354\n*E\n"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 232
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/bluetooth/airplane/AirplaneMetricSession$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final handleModeChange(ZZLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;ZLkotlin/time/TimeMark;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZZ",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "+",
            "Landroid/content/Context;",
            ">;Z",
            "Lkotlin/time/TimeMark;",
            ")V"
        }
    .end annotation

    const-string p0, "sendAirplaneModeNotification"

    invoke-static {p3, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "getUser"

    invoke-static {p4, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "startTime"

    invoke-static {p6, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p1, :cond_1a

    .line 245
    new-instance p0, Lcom/android/server/bluetooth/airplane/AirplaneMetricSession;

    invoke-direct {p0, p2, p3, p5, p6}, Lcom/android/server/bluetooth/airplane/AirplaneMetricSession;-><init>(ZLkotlin/jvm/functions/Function1;ZLkotlin/time/TimeMark;)V

    .line 244
    invoke-static {p0}, Lcom/android/server/bluetooth/airplane/AirplaneMetricSession;->access$setSession$cp(Lcom/android/server/bluetooth/airplane/AirplaneMetricSession;)V

    goto :goto_27

    .line 252
    :cond_1a
    # getter for: Lcom/android/server/bluetooth/airplane/AirplaneMetricSession;->session:Lcom/android/server/bluetooth/airplane/AirplaneMetricSession;
    invoke-static {}, Lcom/android/server/bluetooth/airplane/AirplaneMetricSession;->access$getSession$cp()Lcom/android/server/bluetooth/airplane/AirplaneMetricSession;

    move-result-object p0

    if-eqz p0, :cond_23

    invoke-virtual {p0, p4, p2}, Lcom/android/server/bluetooth/airplane/AirplaneMetricSession;->terminate(Lkotlin/jvm/functions/Function0;Z)V

    :cond_23
    const/4 p0, 0x0

    .line 253
    invoke-static {p0}, Lcom/android/server/bluetooth/airplane/AirplaneMetricSession;->access$setSession$cp(Lcom/android/server/bluetooth/airplane/AirplaneMetricSession;)V

    :goto_27
    return-void
.end method

.method public final notifyUserToggledBluetooth(Landroid/content/ContentResolver;Landroid/content/Context;Z)V
    .registers 4

    const-string p0, "resolver"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "userContext"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 262
    # getter for: Lcom/android/server/bluetooth/airplane/AirplaneMetricSession;->session:Lcom/android/server/bluetooth/airplane/AirplaneMetricSession;
    invoke-static {}, Lcom/android/server/bluetooth/airplane/AirplaneMetricSession;->access$getSession$cp()Lcom/android/server/bluetooth/airplane/AirplaneMetricSession;

    move-result-object p0

    if-eqz p0, :cond_13

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/bluetooth/airplane/AirplaneMetricSession;->notifyUserToggledBluetooth(Landroid/content/ContentResolver;Landroid/content/Context;Z)V

    :cond_13
    return-void
.end method
