.class Lcom/mediatek/boostfwk/utils/AnimationTimeUtils$AnimationState;
.super Ljava/lang/Object;
.source "AnimationTimeUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/boostfwk/utils/AnimationTimeUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "AnimationState"
.end annotation


# instance fields
.field blacklist animationClockLocked:Z

.field blacklist currentVsyncTimeNanos:J

.field blacklist lastReportedTimeNanos:J


# direct methods
.method private constructor blacklist <init>()V
    .registers 1

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor blacklist <init>(Lcom/mediatek/boostfwk/utils/AnimationTimeUtils$AnimationState-IA;)V
    .registers 2

    invoke-direct {p0}, Lcom/mediatek/boostfwk/utils/AnimationTimeUtils$AnimationState;-><init>()V

    return-void
.end method
