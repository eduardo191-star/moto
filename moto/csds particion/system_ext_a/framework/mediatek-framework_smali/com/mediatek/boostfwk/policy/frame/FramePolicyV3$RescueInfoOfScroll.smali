.class Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;
.super Ljava/lang/Object;
.source "FramePolicyV3.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "RescueInfoOfScroll"
.end annotation


# instance fields
.field private blacklist endTime:J

.field private blacklist mBufferFilterFrameDropCount:I

.field private blacklist mFrameCount:I

.field private blacklist mOIHintCount:I

.field private blacklist mOIRescueCount:I

.field private blacklist mRescueCount:I

.field private blacklist mTraversalDropCount:I

.field private blacklist mTraversalOverCount:I

.field private blacklist statrtTime:J


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmBufferFilterFrameDropCount(Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;)I
    .registers 1

    iget p0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;->mBufferFilterFrameDropCount:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmOIHintCount(Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;)I
    .registers 1

    iget p0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;->mOIHintCount:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmOIRescueCount(Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;)I
    .registers 1

    iget p0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;->mOIRescueCount:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmRescueCount(Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;)I
    .registers 1

    iget p0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;->mRescueCount:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmTraversalDropCount(Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;)I
    .registers 1

    iget p0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;->mTraversalDropCount:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmTraversalOverCount(Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;)I
    .registers 1

    iget p0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;->mTraversalOverCount:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmBufferFilterFrameDropCount(Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;I)V
    .registers 2

    iput p1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;->mBufferFilterFrameDropCount:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmOIHintCount(Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;I)V
    .registers 2

    iput p1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;->mOIHintCount:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmOIRescueCount(Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;I)V
    .registers 2

    iput p1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;->mOIRescueCount:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmRescueCount(Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;I)V
    .registers 2

    iput p1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;->mRescueCount:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmTraversalDropCount(Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;I)V
    .registers 2

    iput p1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;->mTraversalDropCount:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmTraversalOverCount(Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;I)V
    .registers 2

    iput p1, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;->mTraversalOverCount:I

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 2

    .line 233
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 236
    const/4 v0, 0x0

    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;->mFrameCount:I

    .line 237
    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;->mRescueCount:I

    .line 238
    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;->mOIRescueCount:I

    .line 239
    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;->mOIHintCount:I

    .line 240
    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;->mTraversalDropCount:I

    .line 241
    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;->mTraversalOverCount:I

    .line 242
    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;->mBufferFilterFrameDropCount:I

    return-void
.end method

.method synthetic constructor blacklist <init>(Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll-IA;)V
    .registers 2

    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$RescueInfoOfScroll;-><init>()V

    return-void
.end method
