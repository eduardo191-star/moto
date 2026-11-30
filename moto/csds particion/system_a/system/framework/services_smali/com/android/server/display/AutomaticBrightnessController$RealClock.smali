.class Lcom/android/server/display/AutomaticBrightnessController$RealClock;
.super Ljava/lang/Object;
.source "AutomaticBrightnessController.java"

# interfaces
.implements Lcom/android/server/display/AutomaticBrightnessController$Clock;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/display/AutomaticBrightnessController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "RealClock"
.end annotation


# instance fields
.field private final mOffloadControlsDozeBrightness:Z


# direct methods
.method constructor <init>(Z)V
    .registers 2
    .param p1, "offloadControlsDozeBrightness"    # Z

    .line 1756
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1757
    iput-boolean p1, p0, Lcom/android/server/display/AutomaticBrightnessController$RealClock;->mOffloadControlsDozeBrightness:Z

    .line 1758
    return-void
.end method


# virtual methods
.method public getSensorEventScaleTime()J
    .registers 3

    .line 1766
    iget-boolean v0, p0, Lcom/android/server/display/AutomaticBrightnessController$RealClock;->mOffloadControlsDozeBrightness:Z

    if-eqz v0, :cond_9

    .line 1767
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    goto :goto_d

    :cond_9
    invoke-virtual {p0}, Lcom/android/server/display/AutomaticBrightnessController$RealClock;->uptimeMillis()J

    move-result-wide v0

    .line 1766
    :goto_d
    return-wide v0
.end method

.method public uptimeMillis()J
    .registers 3

    .line 1762
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    return-wide v0
.end method
