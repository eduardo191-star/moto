.class public final Landroidx/window/extensions/embedding/SplitAttributes;
.super Ljava/lang/Object;
.source "SplitAttributes.java"


# annotations
.annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
    level = 0x2
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/window/extensions/embedding/SplitAttributes$LayoutDirection;,
        Landroidx/window/extensions/embedding/SplitAttributes$SplitType;,
        Landroidx/window/extensions/embedding/SplitAttributes$Builder;
    }
.end annotation


# instance fields
.field private final mAnimationBackground:Landroidx/window/extensions/embedding/AnimationBackground;

.field private final mDividerAttributes:Landroidx/window/extensions/embedding/DividerAttributes;

.field private final mLayoutDirection:I

.field private final mSplitType:Landroidx/window/extensions/embedding/SplitAttributes$SplitType;

.field private final mWindowAttributes:Landroidx/window/extensions/embedding/WindowAttributes;


# direct methods
.method constructor <init>(Landroidx/window/extensions/embedding/SplitAttributes$SplitType;ILandroidx/window/extensions/embedding/AnimationBackground;Landroidx/window/extensions/embedding/WindowAttributes;Landroidx/window/extensions/embedding/DividerAttributes;)V
    .registers 6
    .param p1, "splitType"    # Landroidx/window/extensions/embedding/SplitAttributes$SplitType;
    .param p2, "layoutDirection"    # I
    .param p3, "animationBackground"    # Landroidx/window/extensions/embedding/AnimationBackground;
    .param p4, "attributes"    # Landroidx/window/extensions/embedding/WindowAttributes;
    .param p5, "dividerAttributes"    # Landroidx/window/extensions/embedding/DividerAttributes;

    .line 412
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 413
    iput-object p1, p0, Landroidx/window/extensions/embedding/SplitAttributes;->mSplitType:Landroidx/window/extensions/embedding/SplitAttributes$SplitType;

    .line 414
    iput p2, p0, Landroidx/window/extensions/embedding/SplitAttributes;->mLayoutDirection:I

    .line 415
    iput-object p3, p0, Landroidx/window/extensions/embedding/SplitAttributes;->mAnimationBackground:Landroidx/window/extensions/embedding/AnimationBackground;

    .line 416
    iput-object p4, p0, Landroidx/window/extensions/embedding/SplitAttributes;->mWindowAttributes:Landroidx/window/extensions/embedding/WindowAttributes;

    .line 417
    iput-object p5, p0, Landroidx/window/extensions/embedding/SplitAttributes;->mDividerAttributes:Landroidx/window/extensions/embedding/DividerAttributes;

    .line 418
    return-void
.end method

.method static synthetic access$000(Landroidx/window/extensions/embedding/SplitAttributes;)Landroidx/window/extensions/embedding/SplitAttributes$SplitType;
    .registers 2
    .param p0, "x0"    # Landroidx/window/extensions/embedding/SplitAttributes;

    .line 71
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitAttributes;->mSplitType:Landroidx/window/extensions/embedding/SplitAttributes$SplitType;

    return-object v0
.end method

.method static synthetic access$100(Landroidx/window/extensions/embedding/SplitAttributes;)I
    .registers 2
    .param p0, "x0"    # Landroidx/window/extensions/embedding/SplitAttributes;

    .line 71
    iget v0, p0, Landroidx/window/extensions/embedding/SplitAttributes;->mLayoutDirection:I

    return v0
.end method

.method static synthetic access$200(Landroidx/window/extensions/embedding/SplitAttributes;)Landroidx/window/extensions/embedding/AnimationBackground;
    .registers 2
    .param p0, "x0"    # Landroidx/window/extensions/embedding/SplitAttributes;

    .line 71
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitAttributes;->mAnimationBackground:Landroidx/window/extensions/embedding/AnimationBackground;

    return-object v0
.end method

.method static synthetic access$300(Landroidx/window/extensions/embedding/SplitAttributes;)Landroidx/window/extensions/embedding/WindowAttributes;
    .registers 2
    .param p0, "x0"    # Landroidx/window/extensions/embedding/SplitAttributes;

    .line 71
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitAttributes;->mWindowAttributes:Landroidx/window/extensions/embedding/WindowAttributes;

    return-object v0
.end method

.method static synthetic access$400(Landroidx/window/extensions/embedding/SplitAttributes;)Landroidx/window/extensions/embedding/DividerAttributes;
    .registers 2
    .param p0, "x0"    # Landroidx/window/extensions/embedding/SplitAttributes;

    .line 71
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitAttributes;->mDividerAttributes:Landroidx/window/extensions/embedding/DividerAttributes;

    return-object v0
.end method

.method private layoutDirectionToString()Ljava/lang/String;
    .registers 4

    .line 635
    iget v0, p0, Landroidx/window/extensions/embedding/SplitAttributes;->mLayoutDirection:I

    packed-switch v0, :pswitch_data_30

    .line 647
    :pswitch_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid layout direction:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Landroidx/window/extensions/embedding/SplitAttributes;->mLayoutDirection:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 645
    :pswitch_20
    const-string v0, "BOTTOM_TO_TOP"

    return-object v0

    .line 643
    :pswitch_23
    const-string v0, "TOP_TO_BOTTOM"

    return-object v0

    .line 641
    :pswitch_26
    const-string v0, "LOCALE"

    return-object v0

    .line 639
    :pswitch_29
    const-string v0, "RIGHT_TO_LEFT"

    return-object v0

    .line 637
    :pswitch_2c
    const-string v0, "LEFT_TO_RIGHT"

    return-object v0

    nop

    :pswitch_data_30
    .packed-switch 0x0
        :pswitch_2c
        :pswitch_29
        :pswitch_5
        :pswitch_26
        :pswitch_23
        :pswitch_20
    .end packed-switch
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 606
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 607
    :cond_4
    instance-of v1, p1, Landroidx/window/extensions/embedding/SplitAttributes;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 608
    :cond_a
    move-object v1, p1

    check-cast v1, Landroidx/window/extensions/embedding/SplitAttributes;

    .line 609
    .local v1, "that":Landroidx/window/extensions/embedding/SplitAttributes;
    iget v3, p0, Landroidx/window/extensions/embedding/SplitAttributes;->mLayoutDirection:I

    iget v4, v1, Landroidx/window/extensions/embedding/SplitAttributes;->mLayoutDirection:I

    if-ne v3, v4, :cond_3c

    iget-object v3, p0, Landroidx/window/extensions/embedding/SplitAttributes;->mSplitType:Landroidx/window/extensions/embedding/SplitAttributes$SplitType;

    iget-object v4, v1, Landroidx/window/extensions/embedding/SplitAttributes;->mSplitType:Landroidx/window/extensions/embedding/SplitAttributes$SplitType;

    invoke-virtual {v3, v4}, Landroidx/window/extensions/embedding/SplitAttributes$SplitType;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3c

    iget-object v3, p0, Landroidx/window/extensions/embedding/SplitAttributes;->mAnimationBackground:Landroidx/window/extensions/embedding/AnimationBackground;

    iget-object v4, v1, Landroidx/window/extensions/embedding/SplitAttributes;->mAnimationBackground:Landroidx/window/extensions/embedding/AnimationBackground;

    .line 610
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3c

    iget-object v3, p0, Landroidx/window/extensions/embedding/SplitAttributes;->mWindowAttributes:Landroidx/window/extensions/embedding/WindowAttributes;

    iget-object v4, v1, Landroidx/window/extensions/embedding/SplitAttributes;->mWindowAttributes:Landroidx/window/extensions/embedding/WindowAttributes;

    .line 611
    invoke-virtual {v3, v4}, Landroidx/window/extensions/embedding/WindowAttributes;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3c

    iget-object v3, p0, Landroidx/window/extensions/embedding/SplitAttributes;->mDividerAttributes:Landroidx/window/extensions/embedding/DividerAttributes;

    iget-object v4, v1, Landroidx/window/extensions/embedding/SplitAttributes;->mDividerAttributes:Landroidx/window/extensions/embedding/DividerAttributes;

    .line 612
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3c

    goto :goto_3d

    :cond_3c
    move v0, v2

    .line 609
    :goto_3d
    return v0
.end method

.method public getAnimationBackground()Landroidx/window/extensions/embedding/AnimationBackground;
    .registers 2
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x5
    .end annotation

    .line 447
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitAttributes;->mAnimationBackground:Landroidx/window/extensions/embedding/AnimationBackground;

    return-object v0
.end method

.method public getDividerAttributes()Landroidx/window/extensions/embedding/DividerAttributes;
    .registers 2
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .line 464
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitAttributes;->mDividerAttributes:Landroidx/window/extensions/embedding/DividerAttributes;

    return-object v0
.end method

.method public getLayoutDirection()I
    .registers 2

    .line 427
    iget v0, p0, Landroidx/window/extensions/embedding/SplitAttributes;->mLayoutDirection:I

    return v0
.end method

.method public getSplitType()Landroidx/window/extensions/embedding/SplitAttributes$SplitType;
    .registers 2

    .line 437
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitAttributes;->mSplitType:Landroidx/window/extensions/embedding/SplitAttributes$SplitType;

    return-object v0
.end method

.method public getWindowAttributes()Landroidx/window/extensions/embedding/WindowAttributes;
    .registers 2
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x5
    .end annotation

    .line 457
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitAttributes;->mWindowAttributes:Landroidx/window/extensions/embedding/WindowAttributes;

    return-object v0
.end method

.method public hashCode()I
    .registers 6

    .line 617
    iget v0, p0, Landroidx/window/extensions/embedding/SplitAttributes;->mLayoutDirection:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitAttributes;->mSplitType:Landroidx/window/extensions/embedding/SplitAttributes$SplitType;

    iget-object v2, p0, Landroidx/window/extensions/embedding/SplitAttributes;->mAnimationBackground:Landroidx/window/extensions/embedding/AnimationBackground;

    iget-object v3, p0, Landroidx/window/extensions/embedding/SplitAttributes;->mWindowAttributes:Landroidx/window/extensions/embedding/WindowAttributes;

    iget-object v4, p0, Landroidx/window/extensions/embedding/SplitAttributes;->mDividerAttributes:Landroidx/window/extensions/embedding/DividerAttributes;

    filled-new-array {v0, v1, v2, v3, v4}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 624
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Landroidx/window/extensions/embedding/SplitAttributes;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "{layoutDir="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 625
    invoke-direct {p0}, Landroidx/window/extensions/embedding/SplitAttributes;->layoutDirectionToString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", splitType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitAttributes;->mSplitType:Landroidx/window/extensions/embedding/SplitAttributes$SplitType;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", animationBackground="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitAttributes;->mAnimationBackground:Landroidx/window/extensions/embedding/AnimationBackground;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", windowAttributes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitAttributes;->mWindowAttributes:Landroidx/window/extensions/embedding/WindowAttributes;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", dividerAttributes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitAttributes;->mDividerAttributes:Landroidx/window/extensions/embedding/DividerAttributes;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 624
    return-object v0
.end method
