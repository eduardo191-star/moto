.class public final Lcom/android/server/bluetooth/satellite/SatelliteModeListener;
.super Ljava/lang/Object;
.source "ModeListener.kt"


# static fields
.field public static final SETTINGS_SATELLITE_MODE_ENABLED:Ljava/lang/String; = "satellite_mode_enabled"

.field public static final SETTINGS_SATELLITE_MODE_RADIOS:Ljava/lang/String; = "satellite_mode_radios"

.field private static final TAG:Ljava/lang/String; = "SatelliteModeListener"

.field private static isOn:Z


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public static final synthetic access$setOn$p(Z)V
    .registers 1

    .line 1
    sput-boolean p0, Lcom/android/server/bluetooth/satellite/SatelliteModeListener;->isOn:Z

    return-void
.end method

.method public static final initialize(Landroid/os/Looper;Landroid/content/ContentResolver;Lkotlin/jvm/functions/Function1;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/Looper;",
            "Landroid/content/ContentResolver;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "looper"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "resolver"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "callback"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 47
    new-instance v0, Lcom/android/server/bluetooth/satellite/SatelliteModeListener$initialize$1;

    invoke-direct {v0, p2}, Lcom/android/server/bluetooth/satellite/SatelliteModeListener$initialize$1;-><init>(Lkotlin/jvm/functions/Function1;)V

    const-string p2, "satellite_mode_radios"

    const-string v1, "satellite_mode_enabled"

    invoke-static {p0, p1, p2, v1, v0}, Lcom/android/server/bluetooth/RadioModeListenerKt;->initializeRadioModeListener(Landroid/os/Looper;Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)Z

    move-result p0

    .line 46
    sput-boolean p0, Lcom/android/server/bluetooth/satellite/SatelliteModeListener;->isOn:Z

    .line 63
    sget-object p0, Lcom/android/server/bluetooth/Log;->Companion:Lcom/android/server/bluetooth/Log$Companion;

    sget-boolean p1, Lcom/android/server/bluetooth/satellite/SatelliteModeListener;->isOn:Z

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Initialized successfully with state: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "SatelliteModeListener"

    invoke-virtual {p0, p2, p1}, Lcom/android/server/bluetooth/Log$Companion;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static final isOn()Z
    .registers 1

    .line 41
    sget-boolean v0, Lcom/android/server/bluetooth/satellite/SatelliteModeListener;->isOn:Z

    return v0
.end method
