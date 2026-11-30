.class public final synthetic Lcom/android/server/vibrator/VibratorManagerService$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    check-cast p1, Landroid/os/vibrator/VibrationEffectSegment;

    invoke-static {p1}, Lcom/android/server/vibrator/VibratorManagerService;->$r8$lambda$N8KybbFJeZgdBRU_ISolId0Nsn8(Landroid/os/vibrator/VibrationEffectSegment;)Z

    move-result p1

    return p1
.end method
