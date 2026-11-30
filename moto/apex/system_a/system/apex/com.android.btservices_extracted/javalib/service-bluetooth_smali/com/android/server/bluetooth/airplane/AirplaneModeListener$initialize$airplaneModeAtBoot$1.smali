.class final Lcom/android/server/bluetooth/airplane/AirplaneModeListener$initialize$airplaneModeAtBoot$1;
.super Lkotlin/jvm/internal/Lambda;
.source "ModeListener.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/bluetooth/airplane/AirplaneModeListener;->initialize(Landroid/os/Looper;Landroid/content/ContentResolver;Lcom/android/server/bluetooth/BluetoothAdapterState;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/time/TimeSource;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Ljava/lang/Boolean;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic $mediaCallback:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $modeCallback:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $notificationCallback:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $state:Lcom/android/server/bluetooth/BluetoothAdapterState;

.field final synthetic $systemResolver:Landroid/content/ContentResolver;

.field final synthetic $timeSource:Lkotlin/time/TimeSource;

.field final synthetic $userCallback:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Landroid/content/Context;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/android/server/bluetooth/BluetoothAdapterState;Lkotlin/jvm/functions/Function0;Landroid/content/ContentResolver;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/time/TimeSource;Lkotlin/jvm/functions/Function1;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/bluetooth/BluetoothAdapterState;",
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroid/content/ContentResolver;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "+",
            "Landroid/content/Context;",
            ">;",
            "Lkotlin/time/TimeSource;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 0
    iput-object p1, p0, Lcom/android/server/bluetooth/airplane/AirplaneModeListener$initialize$airplaneModeAtBoot$1;->$state:Lcom/android/server/bluetooth/BluetoothAdapterState;

    iput-object p2, p0, Lcom/android/server/bluetooth/airplane/AirplaneModeListener$initialize$airplaneModeAtBoot$1;->$mediaCallback:Lkotlin/jvm/functions/Function0;

    iput-object p3, p0, Lcom/android/server/bluetooth/airplane/AirplaneModeListener$initialize$airplaneModeAtBoot$1;->$systemResolver:Landroid/content/ContentResolver;

    iput-object p4, p0, Lcom/android/server/bluetooth/airplane/AirplaneModeListener$initialize$airplaneModeAtBoot$1;->$notificationCallback:Lkotlin/jvm/functions/Function1;

    iput-object p5, p0, Lcom/android/server/bluetooth/airplane/AirplaneModeListener$initialize$airplaneModeAtBoot$1;->$userCallback:Lkotlin/jvm/functions/Function0;

    iput-object p6, p0, Lcom/android/server/bluetooth/airplane/AirplaneModeListener$initialize$airplaneModeAtBoot$1;->$timeSource:Lkotlin/time/TimeSource;

    iput-object p7, p0, Lcom/android/server/bluetooth/airplane/AirplaneModeListener$initialize$airplaneModeAtBoot$1;->$modeCallback:Lkotlin/jvm/functions/Function1;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 77
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/server/bluetooth/airplane/AirplaneModeListener$initialize$airplaneModeAtBoot$1;->invoke(Z)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final invoke(Z)V
    .registers 14

    .line 83
    invoke-static {}, Lcom/android/server/bluetooth/airplane/AirplaneModeListener;->isOn()Z

    move-result v0

    .line 84
    iget-object v1, p0, Lcom/android/server/bluetooth/airplane/AirplaneModeListener$initialize$airplaneModeAtBoot$1;->$state:Lcom/android/server/bluetooth/BluetoothAdapterState;

    const/16 v2, 0xb

    const/16 v3, 0xd

    const/16 v4, 0xc

    filled-new-array {v4, v2, v3}, [I

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/server/bluetooth/BluetoothAdapterState;->oneOf([I)Z

    move-result v5

    if-eqz v5, :cond_26

    .line 85
    iget-object v1, p0, Lcom/android/server/bluetooth/airplane/AirplaneModeListener$initialize$airplaneModeAtBoot$1;->$mediaCallback:Lkotlin/jvm/functions/Function0;

    invoke-interface {v1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_26

    const/4 v1, 0x1

    goto :goto_27

    :cond_26
    const/4 v1, 0x0

    .line 89
    :goto_27
    iget-object v6, p0, Lcom/android/server/bluetooth/airplane/AirplaneModeListener$initialize$airplaneModeAtBoot$1;->$systemResolver:Landroid/content/ContentResolver;

    .line 91
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    .line 92
    iget-object v9, p0, Lcom/android/server/bluetooth/airplane/AirplaneModeListener$initialize$airplaneModeAtBoot$1;->$notificationCallback:Lkotlin/jvm/functions/Function1;

    .line 93
    iget-object v10, p0, Lcom/android/server/bluetooth/airplane/AirplaneModeListener$initialize$airplaneModeAtBoot$1;->$userCallback:Lkotlin/jvm/functions/Function0;

    move v7, p1

    move v11, v1

    .line 88
    # invokes: Lcom/android/server/bluetooth/airplane/AirplaneModeListener;->airplaneModeValueOverride(Landroid/content/ContentResolver;ZLjava/lang/Boolean;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Z)Z
    invoke-static/range {v6 .. v11}, Lcom/android/server/bluetooth/airplane/AirplaneModeListener;->access$airplaneModeValueOverride(Landroid/content/ContentResolver;ZLjava/lang/Boolean;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Z)Z

    move-result v2

    .line 87
    invoke-static {v2}, Lcom/android/server/bluetooth/airplane/AirplaneModeListener;->access$setOn$p(Z)V

    .line 97
    sget-object v3, Lcom/android/server/bluetooth/airplane/AirplaneMetricSession;->Companion:Lcom/android/server/bluetooth/airplane/AirplaneMetricSession$Companion;

    .line 100
    iget-object v6, p0, Lcom/android/server/bluetooth/airplane/AirplaneModeListener$initialize$airplaneModeAtBoot$1;->$notificationCallback:Lkotlin/jvm/functions/Function1;

    .line 101
    iget-object v7, p0, Lcom/android/server/bluetooth/airplane/AirplaneModeListener$initialize$airplaneModeAtBoot$1;->$userCallback:Lkotlin/jvm/functions/Function0;

    .line 103
    iget-object v2, p0, Lcom/android/server/bluetooth/airplane/AirplaneModeListener$initialize$airplaneModeAtBoot$1;->$timeSource:Lkotlin/time/TimeSource;

    invoke-interface {v2}, Lkotlin/time/TimeSource;->markNow()Lkotlin/time/TimeMark;

    move-result-object v9

    move v4, p1

    move v8, v1

    .line 97
    invoke-virtual/range {v3 .. v9}, Lcom/android/server/bluetooth/airplane/AirplaneMetricSession$Companion;->handleModeChange(ZZLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;ZLkotlin/time/TimeMark;)V

    .line 106
    invoke-static {}, Lcom/android/server/bluetooth/airplane/AirplaneModeListener;->isOn()Z

    move-result p1

    const-string v1, "AirplaneModeListener"

    if-ne v0, p1, :cond_6e

    .line 107
    sget-object p0, Lcom/android/server/bluetooth/Log;->Companion:Lcom/android/server/bluetooth/Log$Companion;

    invoke-static {}, Lcom/android/server/bluetooth/airplane/AirplaneModeListener;->isOn()Z

    move-result p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Ignore airplane mode change because is already: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Lcom/android/server/bluetooth/Log$Companion;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 111
    :cond_6e
    sget-object p1, Lcom/android/server/bluetooth/Log;->Companion:Lcom/android/server/bluetooth/Log$Companion;

    invoke-static {}, Lcom/android/server/bluetooth/airplane/AirplaneModeListener;->isOn()Z

    move-result v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Trigger callback with state: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v1, v0}, Lcom/android/server/bluetooth/Log$Companion;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 112
    iget-object p0, p0, Lcom/android/server/bluetooth/airplane/AirplaneModeListener$initialize$airplaneModeAtBoot$1;->$modeCallback:Lkotlin/jvm/functions/Function1;

    invoke-static {}, Lcom/android/server/bluetooth/airplane/AirplaneModeListener;->isOn()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
