.class public Lcom/mediatek/boostfwk/utils/AnimationTimeUtils;
.super Ljava/lang/Object;
.source "AnimationTimeUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/boostfwk/utils/AnimationTimeUtils$AnimationState;
    }
.end annotation


# static fields
.field private static blacklist sAnimationStateNano:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Lcom/mediatek/boostfwk/utils/AnimationTimeUtils$AnimationState;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 52
    new-instance v0, Lcom/mediatek/boostfwk/utils/AnimationTimeUtils$1;

    invoke-direct {v0}, Lcom/mediatek/boostfwk/utils/AnimationTimeUtils$1;-><init>()V

    sput-object v0, Lcom/mediatek/boostfwk/utils/AnimationTimeUtils;->sAnimationStateNano:Ljava/lang/ThreadLocal;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist currentAnimationTimeNanos()J
    .registers 5

    .line 85
    sget-object v0, Lcom/mediatek/boostfwk/utils/AnimationTimeUtils;->sAnimationStateNano:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/boostfwk/utils/AnimationTimeUtils$AnimationState;

    .line 86
    .local v0, "state":Lcom/mediatek/boostfwk/utils/AnimationTimeUtils$AnimationState;
    iget-boolean v1, v0, Lcom/mediatek/boostfwk/utils/AnimationTimeUtils$AnimationState;->animationClockLocked:Z

    if-eqz v1, :cond_15

    .line 88
    iget-wide v1, v0, Lcom/mediatek/boostfwk/utils/AnimationTimeUtils$AnimationState;->currentVsyncTimeNanos:J

    iget-wide v3, v0, Lcom/mediatek/boostfwk/utils/AnimationTimeUtils$AnimationState;->lastReportedTimeNanos:J

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    return-wide v1

    .line 91
    :cond_15
    invoke-static {}, Landroid/os/SystemClock;->uptimeNanos()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/mediatek/boostfwk/utils/AnimationTimeUtils$AnimationState;->lastReportedTimeNanos:J

    .line 92
    iget-wide v1, v0, Lcom/mediatek/boostfwk/utils/AnimationTimeUtils$AnimationState;->lastReportedTimeNanos:J

    return-wide v1
.end method

.method public static blacklist lockAnimationClockNanos(J)V
    .registers 4
    .param p0, "vsyncNanos"    # J

    .line 64
    sget-object v0, Lcom/mediatek/boostfwk/utils/AnimationTimeUtils;->sAnimationStateNano:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/boostfwk/utils/AnimationTimeUtils$AnimationState;

    .line 65
    .local v0, "state":Lcom/mediatek/boostfwk/utils/AnimationTimeUtils$AnimationState;
    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/mediatek/boostfwk/utils/AnimationTimeUtils$AnimationState;->animationClockLocked:Z

    .line 66
    iput-wide p0, v0, Lcom/mediatek/boostfwk/utils/AnimationTimeUtils$AnimationState;->currentVsyncTimeNanos:J

    .line 67
    return-void
.end method

.method public static blacklist unlockAnimationClockNanos()V
    .registers 2

    .line 76
    sget-object v0, Lcom/mediatek/boostfwk/utils/AnimationTimeUtils;->sAnimationStateNano:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/boostfwk/utils/AnimationTimeUtils$AnimationState;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/mediatek/boostfwk/utils/AnimationTimeUtils$AnimationState;->animationClockLocked:Z

    .line 77
    return-void
.end method
