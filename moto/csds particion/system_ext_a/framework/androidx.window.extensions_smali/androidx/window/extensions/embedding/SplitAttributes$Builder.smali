.class public final Landroidx/window/extensions/embedding/SplitAttributes$Builder;
.super Ljava/lang/Object;
.source "SplitAttributes.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/window/extensions/embedding/SplitAttributes;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private mAnimationBackground:Landroidx/window/extensions/embedding/AnimationBackground;

.field private mDividerAttributes:Landroidx/window/extensions/embedding/DividerAttributes;

.field private mLayoutDirection:I

.field private mSplitType:Landroidx/window/extensions/embedding/SplitAttributes$SplitType;

.field private mWindowAttributes:Landroidx/window/extensions/embedding/WindowAttributes;


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 492
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 475
    new-instance v0, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$RatioSplitType;

    const/high16 v1, 0x3f000000    # 0.5f

    invoke-direct {v0, v1}, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$RatioSplitType;-><init>(F)V

    iput-object v0, p0, Landroidx/window/extensions/embedding/SplitAttributes$Builder;->mSplitType:Landroidx/window/extensions/embedding/SplitAttributes$SplitType;

    .line 477
    const/4 v0, 0x3

    iput v0, p0, Landroidx/window/extensions/embedding/SplitAttributes$Builder;->mLayoutDirection:I

    .line 480
    sget-object v0, Landroidx/window/extensions/embedding/AnimationBackground;->ANIMATION_BACKGROUND_DEFAULT:Landroidx/window/extensions/embedding/AnimationBackground;

    iput-object v0, p0, Landroidx/window/extensions/embedding/SplitAttributes$Builder;->mAnimationBackground:Landroidx/window/extensions/embedding/AnimationBackground;

    .line 484
    new-instance v0, Landroidx/window/extensions/embedding/WindowAttributes;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Landroidx/window/extensions/embedding/WindowAttributes;-><init>(I)V

    iput-object v0, p0, Landroidx/window/extensions/embedding/SplitAttributes$Builder;->mWindowAttributes:Landroidx/window/extensions/embedding/WindowAttributes;

    .line 493
    return-void
.end method

.method public constructor <init>(Landroidx/window/extensions/embedding/SplitAttributes;)V
    .registers 4
    .param p1, "original"    # Landroidx/window/extensions/embedding/SplitAttributes;
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .line 501
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 475
    new-instance v0, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$RatioSplitType;

    const/high16 v1, 0x3f000000    # 0.5f

    invoke-direct {v0, v1}, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$RatioSplitType;-><init>(F)V

    iput-object v0, p0, Landroidx/window/extensions/embedding/SplitAttributes$Builder;->mSplitType:Landroidx/window/extensions/embedding/SplitAttributes$SplitType;

    .line 477
    const/4 v0, 0x3

    iput v0, p0, Landroidx/window/extensions/embedding/SplitAttributes$Builder;->mLayoutDirection:I

    .line 480
    sget-object v0, Landroidx/window/extensions/embedding/AnimationBackground;->ANIMATION_BACKGROUND_DEFAULT:Landroidx/window/extensions/embedding/AnimationBackground;

    iput-object v0, p0, Landroidx/window/extensions/embedding/SplitAttributes$Builder;->mAnimationBackground:Landroidx/window/extensions/embedding/AnimationBackground;

    .line 484
    new-instance v0, Landroidx/window/extensions/embedding/WindowAttributes;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Landroidx/window/extensions/embedding/WindowAttributes;-><init>(I)V

    iput-object v0, p0, Landroidx/window/extensions/embedding/SplitAttributes$Builder;->mWindowAttributes:Landroidx/window/extensions/embedding/WindowAttributes;

    .line 502
    # getter for: Landroidx/window/extensions/embedding/SplitAttributes;->mSplitType:Landroidx/window/extensions/embedding/SplitAttributes$SplitType;
    invoke-static {p1}, Landroidx/window/extensions/embedding/SplitAttributes;->access$000(Landroidx/window/extensions/embedding/SplitAttributes;)Landroidx/window/extensions/embedding/SplitAttributes$SplitType;

    move-result-object v0

    iput-object v0, p0, Landroidx/window/extensions/embedding/SplitAttributes$Builder;->mSplitType:Landroidx/window/extensions/embedding/SplitAttributes$SplitType;

    .line 503
    # getter for: Landroidx/window/extensions/embedding/SplitAttributes;->mLayoutDirection:I
    invoke-static {p1}, Landroidx/window/extensions/embedding/SplitAttributes;->access$100(Landroidx/window/extensions/embedding/SplitAttributes;)I

    move-result v0

    iput v0, p0, Landroidx/window/extensions/embedding/SplitAttributes$Builder;->mLayoutDirection:I

    .line 504
    # getter for: Landroidx/window/extensions/embedding/SplitAttributes;->mAnimationBackground:Landroidx/window/extensions/embedding/AnimationBackground;
    invoke-static {p1}, Landroidx/window/extensions/embedding/SplitAttributes;->access$200(Landroidx/window/extensions/embedding/SplitAttributes;)Landroidx/window/extensions/embedding/AnimationBackground;

    move-result-object v0

    iput-object v0, p0, Landroidx/window/extensions/embedding/SplitAttributes$Builder;->mAnimationBackground:Landroidx/window/extensions/embedding/AnimationBackground;

    .line 505
    # getter for: Landroidx/window/extensions/embedding/SplitAttributes;->mWindowAttributes:Landroidx/window/extensions/embedding/WindowAttributes;
    invoke-static {p1}, Landroidx/window/extensions/embedding/SplitAttributes;->access$300(Landroidx/window/extensions/embedding/SplitAttributes;)Landroidx/window/extensions/embedding/WindowAttributes;

    move-result-object v0

    iput-object v0, p0, Landroidx/window/extensions/embedding/SplitAttributes$Builder;->mWindowAttributes:Landroidx/window/extensions/embedding/WindowAttributes;

    .line 506
    # getter for: Landroidx/window/extensions/embedding/SplitAttributes;->mDividerAttributes:Landroidx/window/extensions/embedding/DividerAttributes;
    invoke-static {p1}, Landroidx/window/extensions/embedding/SplitAttributes;->access$400(Landroidx/window/extensions/embedding/SplitAttributes;)Landroidx/window/extensions/embedding/DividerAttributes;

    move-result-object v0

    iput-object v0, p0, Landroidx/window/extensions/embedding/SplitAttributes$Builder;->mDividerAttributes:Landroidx/window/extensions/embedding/DividerAttributes;

    .line 507
    return-void
.end method


# virtual methods
.method public build()Landroidx/window/extensions/embedding/SplitAttributes;
    .registers 8

    .line 599
    new-instance v6, Landroidx/window/extensions/embedding/SplitAttributes;

    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitAttributes$Builder;->mSplitType:Landroidx/window/extensions/embedding/SplitAttributes$SplitType;

    iget v2, p0, Landroidx/window/extensions/embedding/SplitAttributes$Builder;->mLayoutDirection:I

    iget-object v3, p0, Landroidx/window/extensions/embedding/SplitAttributes$Builder;->mAnimationBackground:Landroidx/window/extensions/embedding/AnimationBackground;

    iget-object v4, p0, Landroidx/window/extensions/embedding/SplitAttributes$Builder;->mWindowAttributes:Landroidx/window/extensions/embedding/WindowAttributes;

    iget-object v5, p0, Landroidx/window/extensions/embedding/SplitAttributes$Builder;->mDividerAttributes:Landroidx/window/extensions/embedding/DividerAttributes;

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Landroidx/window/extensions/embedding/SplitAttributes;-><init>(Landroidx/window/extensions/embedding/SplitAttributes$SplitType;ILandroidx/window/extensions/embedding/AnimationBackground;Landroidx/window/extensions/embedding/WindowAttributes;Landroidx/window/extensions/embedding/DividerAttributes;)V

    return-object v6
.end method

.method public setAnimationBackground(Landroidx/window/extensions/embedding/AnimationBackground;)Landroidx/window/extensions/embedding/SplitAttributes$Builder;
    .registers 2
    .param p1, "background"    # Landroidx/window/extensions/embedding/AnimationBackground;
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x5
    .end annotation

    .line 563
    iput-object p1, p0, Landroidx/window/extensions/embedding/SplitAttributes$Builder;->mAnimationBackground:Landroidx/window/extensions/embedding/AnimationBackground;

    .line 564
    return-object p0
.end method

.method public setDividerAttributes(Landroidx/window/extensions/embedding/DividerAttributes;)Landroidx/window/extensions/embedding/SplitAttributes$Builder;
    .registers 2
    .param p1, "dividerAttributes"    # Landroidx/window/extensions/embedding/DividerAttributes;
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .line 586
    iput-object p1, p0, Landroidx/window/extensions/embedding/SplitAttributes$Builder;->mDividerAttributes:Landroidx/window/extensions/embedding/DividerAttributes;

    .line 587
    return-object p0
.end method

.method public setLayoutDirection(I)Landroidx/window/extensions/embedding/SplitAttributes$Builder;
    .registers 2
    .param p1, "layoutDirection"    # I

    .line 544
    iput p1, p0, Landroidx/window/extensions/embedding/SplitAttributes$Builder;->mLayoutDirection:I

    .line 545
    return-object p0
.end method

.method public setSplitType(Landroidx/window/extensions/embedding/SplitAttributes$SplitType;)Landroidx/window/extensions/embedding/SplitAttributes$Builder;
    .registers 2
    .param p1, "splitType"    # Landroidx/window/extensions/embedding/SplitAttributes$SplitType;

    .line 520
    iput-object p1, p0, Landroidx/window/extensions/embedding/SplitAttributes$Builder;->mSplitType:Landroidx/window/extensions/embedding/SplitAttributes$SplitType;

    .line 521
    return-object p0
.end method

.method public setWindowAttributes(Landroidx/window/extensions/embedding/WindowAttributes;)Landroidx/window/extensions/embedding/SplitAttributes$Builder;
    .registers 2
    .param p1, "attributes"    # Landroidx/window/extensions/embedding/WindowAttributes;
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x5
    .end annotation

    .line 578
    iput-object p1, p0, Landroidx/window/extensions/embedding/SplitAttributes$Builder;->mWindowAttributes:Landroidx/window/extensions/embedding/WindowAttributes;

    .line 579
    return-object p0
.end method
