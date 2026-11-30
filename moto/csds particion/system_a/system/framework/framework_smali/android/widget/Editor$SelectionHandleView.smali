.class public final Landroid/widget/Editor$SelectionHandleView;
.super Landroid/widget/Editor$HandleView;
.source "Editor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/widget/Editor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "SelectionHandleView"
.end annotation


# instance fields
.field private final greylist-max-o mHandleType:I

.field private greylist-max-o mInWord:Z

.field private greylist-max-o mLanguageDirectionChanged:Z

.field private greylist-max-o mPrevX:F

.field private final greylist-max-o mTextViewEdgeSlop:F

.field private final greylist-max-o mTextViewLocation:[I

.field private greylist-max-o mTouchWordDelta:F

.field final synthetic blacklist this$0:Landroid/widget/Editor;


# direct methods
.method public constructor blacklist <init>(Landroid/widget/Editor;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;II)V
    .registers 12
    .param p1, "this$0"    # Landroid/widget/Editor;
    .param p2, "drawableLtr"    # Landroid/graphics/drawable/Drawable;
    .param p3, "drawableRtl"    # Landroid/graphics/drawable/Drawable;
    .param p4, "id"    # I
    .param p5, "handleType"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 6118
    iput-object p1, p0, Landroid/widget/Editor$SelectionHandleView;->this$0:Landroid/widget/Editor;

    .line 6119
    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    invoke-direct/range {v0 .. v5}, Landroid/widget/Editor$HandleView;-><init>(Landroid/widget/Editor;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;ILandroid/widget/Editor$HandleView-IA;)V

    .line 6104
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/widget/Editor$SelectionHandleView;->mInWord:Z

    .line 6110
    iput-boolean v0, p0, Landroid/widget/Editor$SelectionHandleView;->mLanguageDirectionChanged:Z

    .line 6115
    const/4 v0, 0x2

    new-array v0, v0, [I

    iput-object v0, p0, Landroid/widget/Editor$SelectionHandleView;->mTextViewLocation:[I

    .line 6120
    iput p5, p0, Landroid/widget/Editor$SelectionHandleView;->mHandleType:I

    .line 6121
    invoke-static {p1}, Landroid/widget/Editor;->-$$Nest$fgetmTextView(Landroid/widget/Editor;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    .line 6122
    .local v0, "viewConfiguration":Landroid/view/ViewConfiguration;
    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v1

    mul-int/lit8 v1, v1, 0x4

    int-to-float v1, v1

    iput v1, p0, Landroid/widget/Editor$SelectionHandleView;->mTextViewEdgeSlop:F

    .line 6123
    return-void
.end method

.method private greylist-max-o getHorizontal(Landroid/text/Layout;IZ)F
    .registers 12
    .param p1, "layout"    # Landroid/text/Layout;
    .param p2, "offset"    # I
    .param p3, "startHandle"    # Z

    .line 6442
    iget-object v0, p0, Landroid/widget/Editor$SelectionHandleView;->this$0:Landroid/widget/Editor;

    invoke-static {v0}, Landroid/widget/Editor;->-$$Nest$fgetmTextView(Landroid/widget/Editor;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, p2, v1}, Landroid/widget/TextView;->originalToTransformed(II)I

    move-result v0

    .line 6444
    .local v0, "offsetTransformed":I
    invoke-virtual {p1, v0}, Landroid/text/Layout;->getLineForOffset(I)I

    move-result v2

    .line 6446
    .local v2, "line":I
    const/4 v3, 0x0

    if-eqz p3, :cond_14

    move v4, v0

    goto :goto_1a

    :cond_14
    add-int/lit8 v4, v0, -0x1

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 6447
    .local v4, "offsetToCheck":I
    :goto_1a
    invoke-virtual {p1, v4}, Landroid/text/Layout;->isRtlCharAt(I)Z

    move-result v5

    .line 6448
    .local v5, "isRtlChar":Z
    invoke-virtual {p1, v2}, Landroid/text/Layout;->getParagraphDirection(I)I

    move-result v6

    const/4 v7, -0x1

    if-ne v6, v7, :cond_26

    goto :goto_27

    :cond_26
    move v1, v3

    .line 6449
    .local v1, "isRtlParagraph":Z
    :goto_27
    if-eq v5, v1, :cond_2e

    .line 6450
    invoke-virtual {p1, v0}, Landroid/text/Layout;->getSecondaryHorizontal(I)F

    move-result v3

    return v3

    .line 6452
    :cond_2e
    invoke-virtual {p1, v0}, Landroid/text/Layout;->getPrimaryHorizontal(I)F

    move-result v3

    return v3
.end method

.method private greylist-max-o isStartHandle()Z
    .registers 2

    .line 6126
    iget v0, p0, Landroid/widget/Editor$SelectionHandleView;->mHandleType:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method private greylist-max-o positionAndAdjustForCrossingHandles(IZ)V
    .registers 15
    .param p1, "offset"    # I
    .param p2, "fromTouchScreen"    # Z

    .line 6377
    invoke-direct {p0}, Landroid/widget/Editor$SelectionHandleView;->isStartHandle()Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Landroid/widget/Editor$SelectionHandleView;->this$0:Landroid/widget/Editor;

    invoke-static {v0}, Landroid/widget/Editor;->-$$Nest$fgetmTextView(Landroid/widget/Editor;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->getSelectionEnd()I

    move-result v0

    goto :goto_1b

    :cond_11
    iget-object v0, p0, Landroid/widget/Editor$SelectionHandleView;->this$0:Landroid/widget/Editor;

    invoke-static {v0}, Landroid/widget/Editor;->-$$Nest$fgetmTextView(Landroid/widget/Editor;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->getSelectionStart()I

    move-result v0

    .line 6378
    .local v0, "anotherHandleOffset":I
    :goto_1b
    invoke-direct {p0}, Landroid/widget/Editor$SelectionHandleView;->isStartHandle()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_24

    if-ge p1, v0, :cond_2c

    .line 6379
    :cond_24
    invoke-direct {p0}, Landroid/widget/Editor$SelectionHandleView;->isStartHandle()Z

    move-result v1

    if-nez v1, :cond_aa

    if-gt p1, v0, :cond_aa

    .line 6380
    :cond_2c
    const/4 v1, 0x0

    iput v1, p0, Landroid/widget/Editor$SelectionHandleView;->mTouchWordDelta:F

    .line 6381
    iget-object v1, p0, Landroid/widget/Editor$SelectionHandleView;->this$0:Landroid/widget/Editor;

    invoke-static {v1}, Landroid/widget/Editor;->-$$Nest$fgetmTextView(Landroid/widget/Editor;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/TextView;->getLayout()Landroid/text/Layout;

    move-result-object v1

    .line 6382
    .local v1, "layout":Landroid/text/Layout;
    const/4 v3, 0x1

    if-eqz v1, :cond_9f

    if-eq p1, v0, :cond_9f

    .line 6383
    invoke-virtual {p0, v1, p1}, Landroid/widget/Editor$SelectionHandleView;->getHorizontal(Landroid/text/Layout;I)F

    move-result v4

    .line 6384
    .local v4, "horiz":F
    nop

    .line 6385
    invoke-direct {p0}, Landroid/widget/Editor$SelectionHandleView;->isStartHandle()Z

    move-result v5

    .line 6384
    xor-int/2addr v5, v3

    invoke-direct {p0, v1, v0, v5}, Landroid/widget/Editor$SelectionHandleView;->getHorizontal(Landroid/text/Layout;IZ)F

    move-result v5

    .line 6386
    .local v5, "anotherHandleHoriz":F
    iget v6, p0, Landroid/widget/Editor$SelectionHandleView;->mPreviousOffset:I

    invoke-virtual {p0, v1, v6}, Landroid/widget/Editor$SelectionHandleView;->getHorizontal(Landroid/text/Layout;I)F

    move-result v6

    .line 6387
    .local v6, "currentHoriz":F
    cmpg-float v7, v6, v5

    if-gez v7, :cond_5a

    cmpg-float v7, v4, v5

    if-ltz v7, :cond_62

    :cond_5a
    cmpl-float v7, v6, v5

    if-lez v7, :cond_9f

    cmpl-float v7, v4, v5

    if-lez v7, :cond_9f

    .line 6391
    :cond_62
    invoke-virtual {p0}, Landroid/widget/Editor$SelectionHandleView;->getCurrentCursorOffset()I

    move-result v7

    .line 6392
    .local v7, "currentOffset":I
    invoke-direct {p0}, Landroid/widget/Editor$SelectionHandleView;->isStartHandle()Z

    move-result v8

    if-eqz v8, :cond_6e

    .line 6393
    move v8, v7

    goto :goto_74

    :cond_6e
    add-int/lit8 v8, v7, -0x1

    invoke-static {v8, v2}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 6394
    .local v8, "offsetToGetRunRange":I
    :goto_74
    iget-object v9, p0, Landroid/widget/Editor$SelectionHandleView;->this$0:Landroid/widget/Editor;

    invoke-static {v9}, Landroid/widget/Editor;->-$$Nest$fgetmTextView(Landroid/widget/Editor;)Landroid/widget/TextView;

    move-result-object v9

    invoke-virtual {v9, v8, v3}, Landroid/widget/TextView;->originalToTransformed(II)I

    move-result v9

    invoke-virtual {v1, v9}, Landroid/text/Layout;->getRunRange(I)J

    move-result-wide v9

    .line 6396
    .local v9, "range":J
    invoke-direct {p0}, Landroid/widget/Editor$SelectionHandleView;->isStartHandle()Z

    move-result v11

    if-eqz v11, :cond_8d

    .line 6397
    invoke-static {v9, v10}, Landroid/text/TextUtils;->unpackRangeStartFromLong(J)I

    move-result p1

    goto :goto_91

    .line 6399
    :cond_8d
    invoke-static {v9, v10}, Landroid/text/TextUtils;->unpackRangeEndFromLong(J)I

    move-result p1

    .line 6401
    :goto_91
    iget-object v11, p0, Landroid/widget/Editor$SelectionHandleView;->this$0:Landroid/widget/Editor;

    invoke-static {v11}, Landroid/widget/Editor;->-$$Nest$fgetmTextView(Landroid/widget/Editor;)Landroid/widget/TextView;

    move-result-object v11

    invoke-virtual {v11, p1, v3}, Landroid/widget/TextView;->transformedToOriginal(II)I

    move-result p1

    .line 6403
    invoke-virtual {p0, p1, v2, p2}, Landroid/widget/Editor$SelectionHandleView;->positionAtCursorOffset(IZZ)V

    .line 6404
    return-void

    .line 6408
    .end local v4    # "horiz":F
    .end local v5    # "anotherHandleHoriz":F
    .end local v6    # "currentHoriz":F
    .end local v7    # "currentOffset":I
    .end local v8    # "offsetToGetRunRange":I
    .end local v9    # "range":J
    :cond_9f
    iget-object v4, p0, Landroid/widget/Editor$SelectionHandleView;->this$0:Landroid/widget/Editor;

    invoke-direct {p0}, Landroid/widget/Editor$SelectionHandleView;->isStartHandle()Z

    move-result v5

    xor-int/2addr v3, v5

    invoke-static {v4, v0, v3}, Landroid/widget/Editor;->-$$Nest$mgetNextCursorOffset(Landroid/widget/Editor;IZ)I

    move-result p1

    .line 6410
    .end local v1    # "layout":Landroid/text/Layout;
    :cond_aa
    invoke-virtual {p0, p1, v2, p2}, Landroid/widget/Editor$SelectionHandleView;->positionAtCursorOffset(IZZ)V

    .line 6411
    return-void
.end method

.method private greylist-max-o positionNearEdgeOfScrollingView(FZ)Z
    .registers 8
    .param p1, "x"    # F
    .param p2, "atRtl"    # Z

    .line 6414
    iget-object v0, p0, Landroid/widget/Editor$SelectionHandleView;->this$0:Landroid/widget/Editor;

    invoke-static {v0}, Landroid/widget/Editor;->-$$Nest$fgetmTextView(Landroid/widget/Editor;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Landroid/widget/Editor$SelectionHandleView;->mTextViewLocation:[I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->getLocationOnScreen([I)V

    .line 6416
    invoke-direct {p0}, Landroid/widget/Editor$SelectionHandleView;->isStartHandle()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne p2, v0, :cond_39

    .line 6417
    iget-object v0, p0, Landroid/widget/Editor$SelectionHandleView;->mTextViewLocation:[I

    aget v0, v0, v2

    iget-object v3, p0, Landroid/widget/Editor$SelectionHandleView;->this$0:Landroid/widget/Editor;

    invoke-static {v3}, Landroid/widget/Editor;->-$$Nest$fgetmTextView(Landroid/widget/Editor;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/TextView;->getWidth()I

    move-result v3

    add-int/2addr v0, v3

    iget-object v3, p0, Landroid/widget/Editor$SelectionHandleView;->this$0:Landroid/widget/Editor;

    invoke-static {v3}, Landroid/widget/Editor;->-$$Nest$fgetmTextView(Landroid/widget/Editor;)Landroid/widget/TextView;

    move-result-object v3

    .line 6418
    invoke-virtual {v3}, Landroid/widget/TextView;->getPaddingRight()I

    move-result v3

    sub-int/2addr v0, v3

    .line 6419
    .local v0, "rightEdge":I
    int-to-float v3, v0

    iget v4, p0, Landroid/widget/Editor$SelectionHandleView;->mTextViewEdgeSlop:F

    sub-float/2addr v3, v4

    cmpl-float v3, p1, v3

    if-lez v3, :cond_36

    goto :goto_37

    :cond_36
    move v1, v2

    :goto_37
    move v0, v1

    .line 6420
    .local v0, "nearEdge":Z
    goto :goto_53

    .line 6421
    .end local v0    # "nearEdge":Z
    :cond_39
    iget-object v0, p0, Landroid/widget/Editor$SelectionHandleView;->mTextViewLocation:[I

    aget v0, v0, v2

    iget-object v3, p0, Landroid/widget/Editor$SelectionHandleView;->this$0:Landroid/widget/Editor;

    invoke-static {v3}, Landroid/widget/Editor;->-$$Nest$fgetmTextView(Landroid/widget/Editor;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/TextView;->getPaddingLeft()I

    move-result v3

    add-int/2addr v0, v3

    .line 6422
    .local v0, "leftEdge":I
    int-to-float v3, v0

    iget v4, p0, Landroid/widget/Editor$SelectionHandleView;->mTextViewEdgeSlop:F

    add-float/2addr v3, v4

    cmpg-float v3, p1, v3

    if-gez v3, :cond_51

    goto :goto_52

    :cond_51
    move v1, v2

    :goto_52
    move v0, v1

    .line 6424
    .local v0, "nearEdge":Z
    :goto_53
    return v0
.end method


# virtual methods
.method public greylist-max-o getCurrentCursorOffset()I
    .registers 2

    .line 6145
    invoke-direct {p0}, Landroid/widget/Editor$SelectionHandleView;->isStartHandle()Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Landroid/widget/Editor$SelectionHandleView;->this$0:Landroid/widget/Editor;

    invoke-static {v0}, Landroid/widget/Editor;->-$$Nest$fgetmTextView(Landroid/widget/Editor;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->getSelectionStart()I

    move-result v0

    goto :goto_1b

    :cond_11
    iget-object v0, p0, Landroid/widget/Editor$SelectionHandleView;->this$0:Landroid/widget/Editor;

    invoke-static {v0}, Landroid/widget/Editor;->-$$Nest$fgetmTextView(Landroid/widget/Editor;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->getSelectionEnd()I

    move-result v0

    :goto_1b
    return v0
.end method

.method public greylist-max-o getHorizontal(Landroid/text/Layout;I)F
    .registers 4
    .param p1, "layout"    # Landroid/text/Layout;
    .param p2, "offset"    # I

    .line 6438
    invoke-direct {p0}, Landroid/widget/Editor$SelectionHandleView;->isStartHandle()Z

    move-result v0

    invoke-direct {p0, p1, p2, v0}, Landroid/widget/Editor$SelectionHandleView;->getHorizontal(Landroid/text/Layout;IZ)F

    move-result v0

    return v0
.end method

.method protected greylist-max-o getHorizontalGravity(Z)I
    .registers 3
    .param p1, "isRtlRun"    # Z

    .line 6140
    invoke-direct {p0}, Landroid/widget/Editor$SelectionHandleView;->isStartHandle()Z

    move-result v0

    if-ne p1, v0, :cond_8

    const/4 v0, 0x3

    goto :goto_9

    :cond_8
    const/4 v0, 0x5

    :goto_9
    return v0
.end method

.method protected greylist-max-o getHotspotX(Landroid/graphics/drawable/Drawable;Z)I
    .registers 4
    .param p1, "drawable"    # Landroid/graphics/drawable/Drawable;
    .param p2, "isRtlRun"    # Z

    .line 6131
    invoke-direct {p0}, Landroid/widget/Editor$SelectionHandleView;->isStartHandle()Z

    move-result v0

    if-ne p2, v0, :cond_d

    .line 6132
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x4

    return v0

    .line 6134
    :cond_d
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    mul-int/lit8 v0, v0, 0x3

    div-int/lit8 v0, v0, 0x4

    return v0
.end method

.method protected greylist-max-o getMagnifierHandleTrigger()I
    .registers 2

    .line 6485
    invoke-direct {p0}, Landroid/widget/Editor$SelectionHandleView;->isStartHandle()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 6486
    const/4 v0, 0x1

    goto :goto_9

    .line 6487
    :cond_8
    const/4 v0, 0x2

    .line 6485
    :goto_9
    return v0
.end method

.method protected greylist-max-o getOffsetAtCoordinate(Landroid/text/Layout;IF)I
    .registers 16
    .param p1, "layout"    # Landroid/text/Layout;
    .param p2, "line"    # I
    .param p3, "x"    # F

    .line 6457
    iget-object v0, p0, Landroid/widget/Editor$SelectionHandleView;->this$0:Landroid/widget/Editor;

    invoke-static {v0}, Landroid/widget/Editor;->-$$Nest$fgetmTextView(Landroid/widget/Editor;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->convertToLocalHorizontalCoordinate(F)F

    move-result v0

    .line 6458
    .local v0, "localX":F
    const/4 v1, 0x1

    invoke-virtual {p1, p2, v0, v1}, Landroid/text/Layout;->getOffsetForHorizontal(IFZ)I

    move-result v2

    .line 6459
    .local v2, "primaryOffset":I
    invoke-virtual {p1, v2}, Landroid/text/Layout;->isLevelBoundary(I)Z

    move-result v3

    if-nez v3, :cond_20

    .line 6460
    iget-object v3, p0, Landroid/widget/Editor$SelectionHandleView;->this$0:Landroid/widget/Editor;

    invoke-static {v3}, Landroid/widget/Editor;->-$$Nest$fgetmTextView(Landroid/widget/Editor;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v3, v2, v1}, Landroid/widget/TextView;->transformedToOriginal(II)I

    move-result v1

    return v1

    .line 6463
    :cond_20
    const/4 v3, 0x0

    invoke-virtual {p1, p2, v0, v3}, Landroid/text/Layout;->getOffsetForHorizontal(IFZ)I

    move-result v4

    .line 6464
    .local v4, "secondaryOffset":I
    iget-object v5, p0, Landroid/widget/Editor$SelectionHandleView;->this$0:Landroid/widget/Editor;

    invoke-static {v5}, Landroid/widget/Editor;->-$$Nest$fgetmTextView(Landroid/widget/Editor;)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {p0}, Landroid/widget/Editor$SelectionHandleView;->getCurrentCursorOffset()I

    move-result v6

    invoke-virtual {v5, v6, v1}, Landroid/widget/TextView;->originalToTransformed(II)I

    move-result v5

    .line 6466
    .local v5, "currentOffset":I
    sub-int v6, v2, v5

    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v6

    .line 6467
    .local v6, "primaryDiff":I
    sub-int v7, v4, v5

    invoke-static {v7}, Ljava/lang/Math;->abs(I)I

    move-result v7

    .line 6469
    .local v7, "secondaryDiff":I
    if-ge v6, v7, :cond_43

    .line 6470
    move v3, v2

    .local v3, "offset":I
    goto :goto_67

    .line 6471
    .end local v3    # "offset":I
    :cond_43
    if-le v6, v7, :cond_47

    .line 6472
    move v3, v4

    .restart local v3    # "offset":I
    goto :goto_67

    .line 6474
    .end local v3    # "offset":I
    :cond_47
    invoke-direct {p0}, Landroid/widget/Editor$SelectionHandleView;->isStartHandle()Z

    move-result v8

    if-eqz v8, :cond_4f

    .line 6475
    move v8, v5

    goto :goto_55

    :cond_4f
    add-int/lit8 v8, v5, -0x1

    invoke-static {v8, v3}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 6476
    .local v8, "offsetToCheck":I
    :goto_55
    invoke-virtual {p1, v8}, Landroid/text/Layout;->isRtlCharAt(I)Z

    move-result v9

    .line 6477
    .local v9, "isRtlChar":Z
    invoke-virtual {p1, p2}, Landroid/text/Layout;->getParagraphDirection(I)I

    move-result v10

    const/4 v11, -0x1

    if-ne v10, v11, :cond_61

    move v3, v1

    .line 6478
    .local v3, "isRtlParagraph":Z
    :cond_61
    if-ne v9, v3, :cond_65

    move v10, v2

    goto :goto_66

    :cond_65
    move v10, v4

    :goto_66
    move v3, v10

    .line 6480
    .end local v8    # "offsetToCheck":I
    .end local v9    # "isRtlChar":Z
    .local v3, "offset":I
    :goto_67
    iget-object v8, p0, Landroid/widget/Editor$SelectionHandleView;->this$0:Landroid/widget/Editor;

    invoke-static {v8}, Landroid/widget/Editor;->-$$Nest$fgetmTextView(Landroid/widget/Editor;)Landroid/widget/TextView;

    move-result-object v8

    invoke-virtual {v8, v3, v1}, Landroid/widget/TextView;->transformedToOriginal(II)I

    move-result v1

    return v1
.end method

.method protected greylist-max-o isAtRtlRun(Landroid/text/Layout;I)Z
    .registers 6
    .param p1, "layout"    # Landroid/text/Layout;
    .param p2, "offset"    # I

    .line 6429
    iget-object v0, p0, Landroid/widget/Editor$SelectionHandleView;->this$0:Landroid/widget/Editor;

    invoke-static {v0}, Landroid/widget/Editor;->-$$Nest$fgetmTextView(Landroid/widget/Editor;)Landroid/widget/TextView;

    move-result-object v0

    .line 6430
    const/4 v1, 0x0

    invoke-virtual {v0, p2, v1}, Landroid/widget/TextView;->transformedToOriginal(II)I

    move-result v0

    .line 6431
    .local v0, "transformedOffset":I
    invoke-direct {p0}, Landroid/widget/Editor$SelectionHandleView;->isStartHandle()Z

    move-result v2

    if-eqz v2, :cond_13

    move v1, v0

    goto :goto_19

    .line 6432
    :cond_13
    add-int/lit8 v2, v0, -0x1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    :goto_19
    nop

    .line 6433
    .local v1, "offsetToCheck":I
    invoke-virtual {p1, v1}, Landroid/text/Layout;->isRtlCharAt(I)Z

    move-result v2

    return v2
.end method

.method public whitelist onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 4
    .param p1, "event"    # Landroid/view/MotionEvent;

    .line 6348
    iget-object v0, p0, Landroid/widget/Editor$SelectionHandleView;->this$0:Landroid/widget/Editor;

    invoke-static {v0}, Landroid/widget/Editor;->-$$Nest$fgetmTextView(Landroid/widget/Editor;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->isFromPrimePointer(Landroid/view/MotionEvent;Z)Z

    move-result v0

    if-nez v0, :cond_e

    .line 6349
    return v1

    .line 6351
    :cond_e
    invoke-super {p0, p1}, Landroid/widget/Editor$HandleView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    .line 6353
    .local v0, "superResult":Z
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    packed-switch v1, :pswitch_data_2e

    goto :goto_2d

    .line 6363
    :pswitch_1a
    invoke-virtual {p0, p1}, Landroid/widget/Editor$SelectionHandleView;->updateMagnifier(Landroid/view/MotionEvent;)V

    .line 6364
    goto :goto_2d

    .line 6368
    :pswitch_1e
    invoke-virtual {p0}, Landroid/widget/Editor$SelectionHandleView;->dismissMagnifier()V

    goto :goto_2d

    .line 6357
    :pswitch_22
    const/4 v1, 0x0

    iput v1, p0, Landroid/widget/Editor$SelectionHandleView;->mTouchWordDelta:F

    .line 6358
    const/high16 v1, -0x40800000    # -1.0f

    iput v1, p0, Landroid/widget/Editor$SelectionHandleView;->mPrevX:F

    .line 6359
    invoke-virtual {p0, p1}, Landroid/widget/Editor$SelectionHandleView;->updateMagnifier(Landroid/view/MotionEvent;)V

    .line 6360
    nop

    .line 6372
    :goto_2d
    return v0

    :pswitch_data_2e
    .packed-switch 0x0
        :pswitch_22
        :pswitch_1e
        :pswitch_1a
        :pswitch_1e
    .end packed-switch
.end method

.method protected greylist-max-o positionAtCursorOffset(IZZ)V
    .registers 5
    .param p1, "offset"    # I
    .param p2, "forceUpdatePosition"    # Z
    .param p3, "fromTouchScreen"    # Z

    .line 6342
    invoke-super {p0, p1, p2, p3}, Landroid/widget/Editor$HandleView;->positionAtCursorOffset(IZZ)V

    .line 6343
    const/4 v0, -0x1

    if-eq p1, v0, :cond_14

    iget-object v0, p0, Landroid/widget/Editor$SelectionHandleView;->this$0:Landroid/widget/Editor;

    invoke-static {v0}, Landroid/widget/Editor;->-$$Nest$mgetWordIteratorWithText(Landroid/widget/Editor;)Landroid/text/method/WordIterator;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/text/method/WordIterator;->isBoundary(I)Z

    move-result v0

    if-nez v0, :cond_14

    const/4 v0, 0x1

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    :goto_15
    iput-boolean v0, p0, Landroid/widget/Editor$SelectionHandleView;->mInWord:Z

    .line 6344
    return-void
.end method

.method protected greylist-max-o updatePosition(FFZ)V
    .registers 27
    .param p1, "x"    # F
    .param p2, "y"    # F
    .param p3, "fromTouchScreen"    # Z

    .line 6165
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    iget-object v4, v0, Landroid/widget/Editor$SelectionHandleView;->this$0:Landroid/widget/Editor;

    invoke-static {v4}, Landroid/widget/Editor;->-$$Nest$fgetmTextView(Landroid/widget/Editor;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v4}, Landroid/widget/TextView;->getLayout()Landroid/text/Layout;

    move-result-object v4

    .line 6166
    .local v4, "layout":Landroid/text/Layout;
    if-nez v4, :cond_22

    .line 6169
    iget-object v5, v0, Landroid/widget/Editor$SelectionHandleView;->this$0:Landroid/widget/Editor;

    invoke-static {v5}, Landroid/widget/Editor;->-$$Nest$fgetmTextView(Landroid/widget/Editor;)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v5, v1, v2}, Landroid/widget/TextView;->getOffsetForPosition(FF)I

    move-result v5

    invoke-direct {v0, v5, v3}, Landroid/widget/Editor$SelectionHandleView;->positionAndAdjustForCrossingHandles(IZ)V

    .line 6171
    return-void

    .line 6174
    :cond_22
    iget v5, v0, Landroid/widget/Editor$SelectionHandleView;->mPreviousLineTouched:I

    const/4 v6, -0x1

    if-ne v5, v6, :cond_33

    .line 6175
    iget-object v5, v0, Landroid/widget/Editor$SelectionHandleView;->this$0:Landroid/widget/Editor;

    invoke-static {v5}, Landroid/widget/Editor;->-$$Nest$fgetmTextView(Landroid/widget/Editor;)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->getLineAtCoordinate(F)I

    move-result v5

    iput v5, v0, Landroid/widget/Editor$SelectionHandleView;->mPreviousLineTouched:I

    .line 6178
    :cond_33
    const/4 v5, 0x0

    .line 6180
    .local v5, "positionCursor":Z
    invoke-direct/range {p0 .. p0}, Landroid/widget/Editor$SelectionHandleView;->isStartHandle()Z

    move-result v7

    if-eqz v7, :cond_45

    iget-object v7, v0, Landroid/widget/Editor$SelectionHandleView;->this$0:Landroid/widget/Editor;

    invoke-static {v7}, Landroid/widget/Editor;->-$$Nest$fgetmTextView(Landroid/widget/Editor;)Landroid/widget/TextView;

    move-result-object v7

    invoke-virtual {v7}, Landroid/widget/TextView;->getSelectionEnd()I

    move-result v7

    goto :goto_4f

    :cond_45
    iget-object v7, v0, Landroid/widget/Editor$SelectionHandleView;->this$0:Landroid/widget/Editor;

    invoke-static {v7}, Landroid/widget/Editor;->-$$Nest$fgetmTextView(Landroid/widget/Editor;)Landroid/widget/TextView;

    move-result-object v7

    invoke-virtual {v7}, Landroid/widget/TextView;->getSelectionStart()I

    move-result v7

    .line 6181
    .local v7, "anotherHandleOffset":I
    :goto_4f
    iget-object v8, v0, Landroid/widget/Editor$SelectionHandleView;->this$0:Landroid/widget/Editor;

    iget v9, v0, Landroid/widget/Editor$SelectionHandleView;->mPreviousLineTouched:I

    invoke-virtual {v8, v4, v9, v2}, Landroid/widget/Editor;->getCurrentLineAdjustedForSlop(Landroid/text/Layout;IF)I

    move-result v8

    .line 6182
    .local v8, "currLine":I
    invoke-virtual {v0, v4, v8, v1}, Landroid/widget/Editor$SelectionHandleView;->getOffsetAtCoordinate(Landroid/text/Layout;IF)I

    move-result v9

    .line 6184
    .local v9, "initialOffset":I
    invoke-direct/range {p0 .. p0}, Landroid/widget/Editor$SelectionHandleView;->isStartHandle()Z

    move-result v10

    if-eqz v10, :cond_63

    if-ge v9, v7, :cond_6b

    .line 6185
    :cond_63
    invoke-direct/range {p0 .. p0}, Landroid/widget/Editor$SelectionHandleView;->isStartHandle()Z

    move-result v10

    if-nez v10, :cond_73

    if-gt v9, v7, :cond_73

    .line 6188
    :cond_6b
    invoke-virtual {v0, v4, v7}, Landroid/widget/Editor$SelectionHandleView;->getLineForOffset(Landroid/text/Layout;I)I

    move-result v8

    .line 6189
    invoke-virtual {v0, v4, v8, v1}, Landroid/widget/Editor$SelectionHandleView;->getOffsetAtCoordinate(Landroid/text/Layout;IF)I

    move-result v9

    .line 6192
    :cond_73
    move v10, v9

    .line 6193
    .local v10, "offset":I
    iget-object v11, v0, Landroid/widget/Editor$SelectionHandleView;->this$0:Landroid/widget/Editor;

    invoke-static {v11, v10}, Landroid/widget/Editor;->-$$Nest$mgetWordEnd(Landroid/widget/Editor;I)I

    move-result v11

    .line 6194
    .local v11, "wordEnd":I
    iget-object v12, v0, Landroid/widget/Editor$SelectionHandleView;->this$0:Landroid/widget/Editor;

    invoke-static {v12, v10}, Landroid/widget/Editor;->-$$Nest$mgetWordStart(Landroid/widget/Editor;I)I

    move-result v12

    .line 6196
    .local v12, "wordStart":I
    iget v13, v0, Landroid/widget/Editor$SelectionHandleView;->mPrevX:F

    const/high16 v14, -0x40800000    # -1.0f

    cmpl-float v13, v13, v14

    if-nez v13, :cond_8a

    .line 6197
    iput v1, v0, Landroid/widget/Editor$SelectionHandleView;->mPrevX:F

    .line 6200
    :cond_8a
    invoke-virtual/range {p0 .. p0}, Landroid/widget/Editor$SelectionHandleView;->getCurrentCursorOffset()I

    move-result v13

    .line 6201
    .local v13, "currentOffset":I
    invoke-virtual {v0, v4, v13}, Landroid/widget/Editor$SelectionHandleView;->isAtRtlRun(Landroid/text/Layout;I)Z

    move-result v14

    .line 6202
    .local v14, "rtlAtCurrentOffset":Z
    invoke-virtual {v0, v4, v10}, Landroid/widget/Editor$SelectionHandleView;->isAtRtlRun(Landroid/text/Layout;I)Z

    move-result v15

    .line 6203
    .local v15, "atRtl":Z
    iget-object v6, v0, Landroid/widget/Editor$SelectionHandleView;->this$0:Landroid/widget/Editor;

    invoke-static {v6}, Landroid/widget/Editor;->-$$Nest$fgetmTextView(Landroid/widget/Editor;)Landroid/widget/TextView;

    move-result-object v6

    .line 6204
    const/4 v2, 0x1

    invoke-virtual {v6, v10, v2}, Landroid/widget/TextView;->originalToTransformed(II)I

    move-result v6

    .line 6203
    invoke-virtual {v4, v6}, Landroid/text/Layout;->isLevelBoundary(I)Z

    move-result v6

    .line 6209
    .local v6, "isLvlBoundary":Z
    if-nez v6, :cond_2cf

    if-eqz v14, :cond_b2

    if-eqz v15, :cond_ac

    goto :goto_b2

    :cond_ac
    :goto_ac
    move/from16 v19, v5

    move/from16 v21, v6

    goto/16 :goto_2d3

    :cond_b2
    :goto_b2
    if-nez v14, :cond_b7

    if-eqz v15, :cond_b7

    goto :goto_ac

    .line 6218
    :cond_b7
    iget-boolean v2, v0, Landroid/widget/Editor$SelectionHandleView;->mLanguageDirectionChanged:Z

    move/from16 v19, v5

    .end local v5    # "positionCursor":Z
    .local v19, "positionCursor":Z
    const/4 v5, 0x0

    if-eqz v2, :cond_c7

    .line 6221
    invoke-direct {v0, v10, v3}, Landroid/widget/Editor$SelectionHandleView;->positionAndAdjustForCrossingHandles(IZ)V

    .line 6222
    const/4 v2, 0x0

    iput v2, v0, Landroid/widget/Editor$SelectionHandleView;->mTouchWordDelta:F

    .line 6223
    iput-boolean v5, v0, Landroid/widget/Editor$SelectionHandleView;->mLanguageDirectionChanged:Z

    .line 6224
    return-void

    .line 6228
    :cond_c7
    iget v2, v0, Landroid/widget/Editor$SelectionHandleView;->mPrevX:F

    sub-float v2, v1, v2

    .line 6229
    .local v2, "xDiff":F
    invoke-direct/range {p0 .. p0}, Landroid/widget/Editor$SelectionHandleView;->isStartHandle()Z

    move-result v20

    if-eqz v20, :cond_d9

    .line 6230
    iget v5, v0, Landroid/widget/Editor$SelectionHandleView;->mPreviousLineTouched:I

    if-ge v8, v5, :cond_d7

    const/4 v5, 0x1

    goto :goto_d8

    :cond_d7
    const/4 v5, 0x0

    .local v5, "isExpanding":Z
    :goto_d8
    goto :goto_e0

    .line 6232
    .end local v5    # "isExpanding":Z
    :cond_d9
    iget v5, v0, Landroid/widget/Editor$SelectionHandleView;->mPreviousLineTouched:I

    if-le v8, v5, :cond_df

    const/4 v5, 0x1

    goto :goto_e0

    :cond_df
    const/4 v5, 0x0

    .line 6234
    .restart local v5    # "isExpanding":Z
    :goto_e0
    move/from16 v21, v6

    .end local v6    # "isLvlBoundary":Z
    .local v21, "isLvlBoundary":Z
    invoke-direct/range {p0 .. p0}, Landroid/widget/Editor$SelectionHandleView;->isStartHandle()Z

    move-result v6

    if-ne v15, v6, :cond_f5

    .line 6235
    const/4 v6, 0x0

    cmpl-float v18, v2, v6

    if-lez v18, :cond_f0

    const/16 v18, 0x1

    goto :goto_f2

    :cond_f0
    const/16 v18, 0x0

    :goto_f2
    or-int v5, v5, v18

    goto :goto_fe

    .line 6237
    :cond_f5
    const/4 v6, 0x0

    cmpg-float v22, v2, v6

    if-gez v22, :cond_fc

    const/4 v6, 0x1

    goto :goto_fd

    :cond_fc
    const/4 v6, 0x0

    :goto_fd
    or-int/2addr v5, v6

    .line 6240
    :goto_fe
    iget-object v6, v0, Landroid/widget/Editor$SelectionHandleView;->this$0:Landroid/widget/Editor;

    invoke-static {v6}, Landroid/widget/Editor;->-$$Nest$fgetmTextView(Landroid/widget/Editor;)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v6}, Landroid/widget/TextView;->getHorizontallyScrolling()Z

    move-result v6

    if-eqz v6, :cond_174

    .line 6241
    invoke-direct {v0, v1, v15}, Landroid/widget/Editor$SelectionHandleView;->positionNearEdgeOfScrollingView(FZ)Z

    move-result v6

    if-eqz v6, :cond_171

    .line 6242
    invoke-direct/range {p0 .. p0}, Landroid/widget/Editor$SelectionHandleView;->isStartHandle()Z

    move-result v6

    if-eqz v6, :cond_126

    iget-object v6, v0, Landroid/widget/Editor$SelectionHandleView;->this$0:Landroid/widget/Editor;

    invoke-static {v6}, Landroid/widget/Editor;->-$$Nest$fgetmTextView(Landroid/widget/Editor;)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v6}, Landroid/widget/TextView;->getScrollX()I

    move-result v6

    if-nez v6, :cond_123

    goto :goto_126

    :cond_123
    move/from16 v16, v2

    goto :goto_13f

    .line 6243
    :cond_126
    :goto_126
    invoke-direct/range {p0 .. p0}, Landroid/widget/Editor$SelectionHandleView;->isStartHandle()Z

    move-result v6

    if-nez v6, :cond_16e

    iget-object v6, v0, Landroid/widget/Editor$SelectionHandleView;->this$0:Landroid/widget/Editor;

    invoke-static {v6}, Landroid/widget/Editor;->-$$Nest$fgetmTextView(Landroid/widget/Editor;)Landroid/widget/TextView;

    move-result-object v6

    .line 6244
    move/from16 v16, v2

    if-eqz v15, :cond_138

    const/4 v2, -0x1

    goto :goto_139

    :cond_138
    const/4 v2, 0x1

    .end local v2    # "xDiff":F
    .local v16, "xDiff":F
    :goto_139
    invoke-virtual {v6, v2}, Landroid/widget/TextView;->canScrollHorizontally(I)Z

    move-result v2

    if-eqz v2, :cond_176

    :goto_13f
    if-eqz v5, :cond_151

    .line 6245
    invoke-direct/range {p0 .. p0}, Landroid/widget/Editor$SelectionHandleView;->isStartHandle()Z

    move-result v2

    if-eqz v2, :cond_149

    if-lt v10, v13, :cond_153

    .line 6246
    :cond_149
    invoke-direct/range {p0 .. p0}, Landroid/widget/Editor$SelectionHandleView;->isStartHandle()Z

    move-result v2

    if-nez v2, :cond_151

    if-gt v10, v13, :cond_153

    :cond_151
    if-nez v5, :cond_176

    .line 6251
    :cond_153
    const/4 v2, 0x0

    iput v2, v0, Landroid/widget/Editor$SelectionHandleView;->mTouchWordDelta:F

    .line 6252
    invoke-direct/range {p0 .. p0}, Landroid/widget/Editor$SelectionHandleView;->isStartHandle()Z

    move-result v2

    if-ne v15, v2, :cond_163

    .line 6253
    iget v2, v0, Landroid/widget/Editor$SelectionHandleView;->mPreviousOffset:I

    invoke-virtual {v4, v2}, Landroid/text/Layout;->getOffsetToRightOf(I)I

    move-result v2

    goto :goto_169

    .line 6254
    :cond_163
    iget v2, v0, Landroid/widget/Editor$SelectionHandleView;->mPreviousOffset:I

    invoke-virtual {v4, v2}, Landroid/text/Layout;->getOffsetToLeftOf(I)I

    move-result v2

    :goto_169
    nop

    .line 6255
    .local v2, "nextOffset":I
    invoke-direct {v0, v2, v3}, Landroid/widget/Editor$SelectionHandleView;->positionAndAdjustForCrossingHandles(IZ)V

    .line 6256
    return-void

    .line 6243
    .end local v16    # "xDiff":F
    .local v2, "xDiff":F
    :cond_16e
    move/from16 v16, v2

    .end local v2    # "xDiff":F
    .restart local v16    # "xDiff":F
    goto :goto_176

    .line 6241
    .end local v16    # "xDiff":F
    .restart local v2    # "xDiff":F
    :cond_171
    move/from16 v16, v2

    .end local v2    # "xDiff":F
    .restart local v16    # "xDiff":F
    goto :goto_176

    .line 6240
    .end local v16    # "xDiff":F
    .restart local v2    # "xDiff":F
    :cond_174
    move/from16 v16, v2

    .line 6260
    .end local v2    # "xDiff":F
    .restart local v16    # "xDiff":F
    :cond_176
    :goto_176
    if-eqz v5, :cond_22b

    .line 6262
    invoke-direct/range {p0 .. p0}, Landroid/widget/Editor$SelectionHandleView;->isStartHandle()Z

    move-result v2

    if-eqz v2, :cond_180

    move v2, v12

    goto :goto_181

    :cond_180
    move v2, v11

    .line 6263
    .local v2, "wordBoundary":I
    :goto_181
    iget-boolean v6, v0, Landroid/widget/Editor$SelectionHandleView;->mInWord:Z

    if-eqz v6, :cond_194

    .line 6264
    invoke-direct/range {p0 .. p0}, Landroid/widget/Editor$SelectionHandleView;->isStartHandle()Z

    move-result v6

    if-eqz v6, :cond_190

    iget v6, v0, Landroid/widget/Editor$SelectionHandleView;->mPrevLine:I

    if-ge v8, v6, :cond_19d

    goto :goto_194

    :cond_190
    iget v6, v0, Landroid/widget/Editor$SelectionHandleView;->mPrevLine:I

    if-le v8, v6, :cond_19d

    .line 6265
    :cond_194
    :goto_194
    invoke-virtual {v0, v4, v2}, Landroid/widget/Editor$SelectionHandleView;->isAtRtlRun(Landroid/text/Layout;I)Z

    move-result v6

    if-ne v15, v6, :cond_19d

    const/16 v17, 0x1

    goto :goto_19f

    :cond_19d
    const/16 v17, 0x0

    :goto_19f
    move/from16 v6, v17

    .line 6266
    .local v6, "snapToWord":Z
    if-eqz v6, :cond_1fd

    .line 6270
    move/from16 v22, v5

    .end local v5    # "isExpanding":Z
    .local v22, "isExpanding":Z
    invoke-virtual {v0, v4, v2}, Landroid/widget/Editor$SelectionHandleView;->getLineForOffset(Landroid/text/Layout;I)I

    move-result v5

    if-eq v5, v8, :cond_1bb

    .line 6271
    invoke-direct/range {p0 .. p0}, Landroid/widget/Editor$SelectionHandleView;->isStartHandle()Z

    move-result v5

    if-eqz v5, :cond_1b6

    .line 6272
    invoke-virtual {v4, v8}, Landroid/text/Layout;->getLineStart(I)I

    move-result v5

    goto :goto_1ba

    :cond_1b6
    invoke-virtual {v4, v8}, Landroid/text/Layout;->getLineEnd(I)I

    move-result v5

    :goto_1ba
    move v2, v5

    .line 6274
    :cond_1bb
    invoke-direct/range {p0 .. p0}, Landroid/widget/Editor$SelectionHandleView;->isStartHandle()Z

    move-result v5

    if-eqz v5, :cond_1c8

    .line 6275
    sub-int v5, v11, v2

    div-int/lit8 v5, v5, 0x2

    sub-int v5, v11, v5

    goto :goto_1cd

    .line 6276
    :cond_1c8
    sub-int v5, v2, v12

    div-int/lit8 v5, v5, 0x2

    add-int/2addr v5, v12

    :goto_1cd
    nop

    .line 6277
    .local v5, "offsetThresholdToSnap":I
    invoke-direct/range {p0 .. p0}, Landroid/widget/Editor$SelectionHandleView;->isStartHandle()Z

    move-result v17

    if-eqz v17, :cond_1e4

    if-le v10, v5, :cond_1dd

    move/from16 v17, v2

    .end local v2    # "wordBoundary":I
    .local v17, "wordBoundary":I
    iget v2, v0, Landroid/widget/Editor$SelectionHandleView;->mPrevLine:I

    if-ge v8, v2, :cond_1e6

    goto :goto_1df

    .end local v17    # "wordBoundary":I
    .restart local v2    # "wordBoundary":I
    :cond_1dd
    move/from16 v17, v2

    .line 6281
    .end local v2    # "wordBoundary":I
    .restart local v17    # "wordBoundary":I
    :goto_1df
    move v2, v12

    move v10, v2

    move/from16 v2, v17

    .end local v10    # "offset":I
    .local v2, "offset":I
    goto :goto_1ff

    .line 6277
    .end local v17    # "wordBoundary":I
    .local v2, "wordBoundary":I
    .restart local v10    # "offset":I
    :cond_1e4
    move/from16 v17, v2

    .line 6282
    .end local v2    # "wordBoundary":I
    .restart local v17    # "wordBoundary":I
    :cond_1e6
    invoke-direct/range {p0 .. p0}, Landroid/widget/Editor$SelectionHandleView;->isStartHandle()Z

    move-result v2

    if-nez v2, :cond_1f7

    if-ge v10, v5, :cond_1f2

    iget v2, v0, Landroid/widget/Editor$SelectionHandleView;->mPrevLine:I

    if-le v8, v2, :cond_1f7

    .line 6286
    :cond_1f2
    move v2, v11

    move v10, v2

    move/from16 v2, v17

    .end local v10    # "offset":I
    .local v2, "offset":I
    goto :goto_1ff

    .line 6288
    .end local v2    # "offset":I
    .restart local v10    # "offset":I
    :cond_1f7
    iget v2, v0, Landroid/widget/Editor$SelectionHandleView;->mPreviousOffset:I

    move v10, v2

    move/from16 v2, v17

    .end local v10    # "offset":I
    .restart local v2    # "offset":I
    goto :goto_1ff

    .line 6266
    .end local v17    # "wordBoundary":I
    .end local v22    # "isExpanding":Z
    .local v2, "wordBoundary":I
    .local v5, "isExpanding":Z
    .restart local v10    # "offset":I
    :cond_1fd
    move/from16 v22, v5

    .line 6291
    .end local v5    # "isExpanding":Z
    .restart local v22    # "isExpanding":Z
    :goto_1ff
    invoke-direct/range {p0 .. p0}, Landroid/widget/Editor$SelectionHandleView;->isStartHandle()Z

    move-result v5

    if-eqz v5, :cond_207

    if-lt v10, v9, :cond_20f

    .line 6292
    :cond_207
    invoke-direct/range {p0 .. p0}, Landroid/widget/Editor$SelectionHandleView;->isStartHandle()Z

    move-result v5

    if-nez v5, :cond_223

    if-le v10, v9, :cond_223

    .line 6293
    :cond_20f
    invoke-virtual {v0, v4, v10}, Landroid/widget/Editor$SelectionHandleView;->getHorizontal(Landroid/text/Layout;I)F

    move-result v5

    .line 6294
    .local v5, "adjustedX":F
    move/from16 v17, v2

    .end local v2    # "wordBoundary":I
    .restart local v17    # "wordBoundary":I
    iget-object v2, v0, Landroid/widget/Editor$SelectionHandleView;->this$0:Landroid/widget/Editor;

    invoke-static {v2}, Landroid/widget/Editor;->-$$Nest$fgetmTextView(Landroid/widget/Editor;)Landroid/widget/TextView;

    move-result-object v2

    .line 6295
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->convertToLocalHorizontalCoordinate(F)F

    move-result v2

    sub-float/2addr v2, v5

    iput v2, v0, Landroid/widget/Editor$SelectionHandleView;->mTouchWordDelta:F

    .line 6296
    .end local v5    # "adjustedX":F
    goto :goto_228

    .line 6292
    .end local v17    # "wordBoundary":I
    .restart local v2    # "wordBoundary":I
    :cond_223
    move/from16 v17, v2

    .line 6297
    .end local v2    # "wordBoundary":I
    .restart local v17    # "wordBoundary":I
    const/4 v2, 0x0

    iput v2, v0, Landroid/widget/Editor$SelectionHandleView;->mTouchWordDelta:F

    .line 6299
    :goto_228
    const/4 v5, 0x1

    .line 6300
    .end local v6    # "snapToWord":Z
    .end local v17    # "wordBoundary":I
    .end local v19    # "positionCursor":Z
    .local v5, "positionCursor":Z
    goto/16 :goto_2c5

    .line 6301
    .end local v22    # "isExpanding":Z
    .local v5, "isExpanding":Z
    .restart local v19    # "positionCursor":Z
    :cond_22b
    move/from16 v22, v5

    .end local v5    # "isExpanding":Z
    .restart local v22    # "isExpanding":Z
    iget v2, v0, Landroid/widget/Editor$SelectionHandleView;->mTouchWordDelta:F

    sub-float v2, v1, v2

    .line 6302
    invoke-virtual {v0, v4, v8, v2}, Landroid/widget/Editor$SelectionHandleView;->getOffsetAtCoordinate(Landroid/text/Layout;IF)I

    move-result v2

    .line 6303
    .local v2, "adjustedOffset":I
    invoke-direct/range {p0 .. p0}, Landroid/widget/Editor$SelectionHandleView;->isStartHandle()Z

    move-result v5

    if-eqz v5, :cond_24a

    .line 6304
    iget v5, v0, Landroid/widget/Editor$SelectionHandleView;->mPreviousOffset:I

    if-gt v2, v5, :cond_247

    iget v5, v0, Landroid/widget/Editor$SelectionHandleView;->mPrevLine:I

    if-le v8, v5, :cond_244

    goto :goto_247

    :cond_244
    const/16 v17, 0x0

    goto :goto_258

    :cond_247
    :goto_247
    const/16 v17, 0x1

    goto :goto_258

    .line 6305
    :cond_24a
    iget v5, v0, Landroid/widget/Editor$SelectionHandleView;->mPreviousOffset:I

    if-lt v2, v5, :cond_256

    iget v5, v0, Landroid/widget/Editor$SelectionHandleView;->mPrevLine:I

    if-ge v8, v5, :cond_253

    goto :goto_256

    :cond_253
    const/16 v17, 0x0

    goto :goto_258

    :cond_256
    :goto_256
    const/16 v17, 0x1

    :goto_258
    move/from16 v5, v17

    .line 6306
    .local v5, "shrinking":Z
    if-eqz v5, :cond_29a

    .line 6308
    iget v6, v0, Landroid/widget/Editor$SelectionHandleView;->mPrevLine:I

    if-eq v8, v6, :cond_294

    .line 6310
    invoke-direct/range {p0 .. p0}, Landroid/widget/Editor$SelectionHandleView;->isStartHandle()Z

    move-result v6

    if-eqz v6, :cond_268

    move v6, v12

    goto :goto_269

    :cond_268
    move v6, v11

    .line 6311
    .end local v10    # "offset":I
    .local v6, "offset":I
    :goto_269
    invoke-direct/range {p0 .. p0}, Landroid/widget/Editor$SelectionHandleView;->isStartHandle()Z

    move-result v10

    if-eqz v10, :cond_271

    if-lt v6, v9, :cond_279

    .line 6312
    :cond_271
    invoke-direct/range {p0 .. p0}, Landroid/widget/Editor$SelectionHandleView;->isStartHandle()Z

    move-result v10

    if-nez v10, :cond_28d

    if-le v6, v9, :cond_28d

    .line 6313
    :cond_279
    invoke-virtual {v0, v4, v6}, Landroid/widget/Editor$SelectionHandleView;->getHorizontal(Landroid/text/Layout;I)F

    move-result v10

    .line 6314
    .local v10, "adjustedX":F
    move/from16 v17, v5

    .end local v5    # "shrinking":Z
    .local v17, "shrinking":Z
    iget-object v5, v0, Landroid/widget/Editor$SelectionHandleView;->this$0:Landroid/widget/Editor;

    invoke-static {v5}, Landroid/widget/Editor;->-$$Nest$fgetmTextView(Landroid/widget/Editor;)Landroid/widget/TextView;

    move-result-object v5

    .line 6315
    invoke-virtual {v5, v1}, Landroid/widget/TextView;->convertToLocalHorizontalCoordinate(F)F

    move-result v5

    sub-float/2addr v5, v10

    iput v5, v0, Landroid/widget/Editor$SelectionHandleView;->mTouchWordDelta:F

    .line 6316
    .end local v10    # "adjustedX":F
    goto :goto_292

    .line 6312
    .end local v17    # "shrinking":Z
    .restart local v5    # "shrinking":Z
    :cond_28d
    move/from16 v17, v5

    .line 6317
    .end local v5    # "shrinking":Z
    .restart local v17    # "shrinking":Z
    const/4 v5, 0x0

    iput v5, v0, Landroid/widget/Editor$SelectionHandleView;->mTouchWordDelta:F

    .line 6322
    :goto_292
    move v10, v6

    goto :goto_298

    .line 6320
    .end local v6    # "offset":I
    .end local v17    # "shrinking":Z
    .restart local v5    # "shrinking":Z
    .local v10, "offset":I
    :cond_294
    move/from16 v17, v5

    .end local v5    # "shrinking":Z
    .restart local v17    # "shrinking":Z
    move v5, v2

    move v10, v5

    .line 6322
    :goto_298
    const/4 v5, 0x1

    .end local v19    # "positionCursor":Z
    .local v5, "positionCursor":Z
    goto :goto_2c5

    .line 6323
    .end local v17    # "shrinking":Z
    .local v5, "shrinking":Z
    .restart local v19    # "positionCursor":Z
    :cond_29a
    move/from16 v17, v5

    .end local v5    # "shrinking":Z
    .restart local v17    # "shrinking":Z
    invoke-direct/range {p0 .. p0}, Landroid/widget/Editor$SelectionHandleView;->isStartHandle()Z

    move-result v5

    if-eqz v5, :cond_2a6

    iget v5, v0, Landroid/widget/Editor$SelectionHandleView;->mPreviousOffset:I

    if-lt v2, v5, :cond_2b0

    .line 6324
    :cond_2a6
    invoke-direct/range {p0 .. p0}, Landroid/widget/Editor$SelectionHandleView;->isStartHandle()Z

    move-result v5

    if-nez v5, :cond_2c3

    iget v5, v0, Landroid/widget/Editor$SelectionHandleView;->mPreviousOffset:I

    if-le v2, v5, :cond_2c3

    .line 6327
    :cond_2b0
    iget-object v5, v0, Landroid/widget/Editor$SelectionHandleView;->this$0:Landroid/widget/Editor;

    invoke-static {v5}, Landroid/widget/Editor;->-$$Nest$fgetmTextView(Landroid/widget/Editor;)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v5, v1}, Landroid/widget/TextView;->convertToLocalHorizontalCoordinate(F)F

    move-result v5

    iget v6, v0, Landroid/widget/Editor$SelectionHandleView;->mPreviousOffset:I

    .line 6328
    invoke-virtual {v0, v4, v6}, Landroid/widget/Editor$SelectionHandleView;->getHorizontal(Landroid/text/Layout;I)F

    move-result v6

    sub-float/2addr v5, v6

    iput v5, v0, Landroid/widget/Editor$SelectionHandleView;->mTouchWordDelta:F

    .line 6332
    .end local v2    # "adjustedOffset":I
    .end local v17    # "shrinking":Z
    :cond_2c3
    move/from16 v5, v19

    .end local v19    # "positionCursor":Z
    .local v5, "positionCursor":Z
    :goto_2c5
    if-eqz v5, :cond_2cc

    .line 6333
    iput v8, v0, Landroid/widget/Editor$SelectionHandleView;->mPreviousLineTouched:I

    .line 6334
    invoke-direct {v0, v10, v3}, Landroid/widget/Editor$SelectionHandleView;->positionAndAdjustForCrossingHandles(IZ)V

    .line 6336
    :cond_2cc
    iput v1, v0, Landroid/widget/Editor$SelectionHandleView;->mPrevX:F

    .line 6337
    return-void

    .line 6209
    .end local v16    # "xDiff":F
    .end local v21    # "isLvlBoundary":Z
    .end local v22    # "isExpanding":Z
    .local v6, "isLvlBoundary":Z
    :cond_2cf
    move/from16 v19, v5

    move/from16 v21, v6

    .line 6212
    .end local v5    # "positionCursor":Z
    .end local v6    # "isLvlBoundary":Z
    .restart local v19    # "positionCursor":Z
    .restart local v21    # "isLvlBoundary":Z
    :goto_2d3
    const/4 v2, 0x1

    iput-boolean v2, v0, Landroid/widget/Editor$SelectionHandleView;->mLanguageDirectionChanged:Z

    .line 6213
    const/4 v2, 0x0

    iput v2, v0, Landroid/widget/Editor$SelectionHandleView;->mTouchWordDelta:F

    .line 6214
    invoke-direct {v0, v10, v3}, Landroid/widget/Editor$SelectionHandleView;->positionAndAdjustForCrossingHandles(IZ)V

    .line 6215
    return-void
.end method

.method protected greylist-max-o updateSelection(I)V
    .registers 4
    .param p1, "offset"    # I

    .line 6150
    invoke-direct {p0}, Landroid/widget/Editor$SelectionHandleView;->isStartHandle()Z

    move-result v0

    if-eqz v0, :cond_20

    .line 6151
    iget-object v0, p0, Landroid/widget/Editor$SelectionHandleView;->this$0:Landroid/widget/Editor;

    invoke-static {v0}, Landroid/widget/Editor;->-$$Nest$fgetmTextView(Landroid/widget/Editor;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    check-cast v0, Landroid/text/Spannable;

    iget-object v1, p0, Landroid/widget/Editor$SelectionHandleView;->this$0:Landroid/widget/Editor;

    invoke-static {v1}, Landroid/widget/Editor;->-$$Nest$fgetmTextView(Landroid/widget/Editor;)Landroid/widget/TextView;

    move-result-object v1

    .line 6152
    invoke-virtual {v1}, Landroid/widget/TextView;->getSelectionEnd()I

    move-result v1

    .line 6151
    invoke-static {v0, p1, v1}, Landroid/text/Selection;->setSelection(Landroid/text/Spannable;II)V

    goto :goto_39

    .line 6154
    :cond_20
    iget-object v0, p0, Landroid/widget/Editor$SelectionHandleView;->this$0:Landroid/widget/Editor;

    invoke-static {v0}, Landroid/widget/Editor;->-$$Nest$fgetmTextView(Landroid/widget/Editor;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    check-cast v0, Landroid/text/Spannable;

    iget-object v1, p0, Landroid/widget/Editor$SelectionHandleView;->this$0:Landroid/widget/Editor;

    invoke-static {v1}, Landroid/widget/Editor;->-$$Nest$fgetmTextView(Landroid/widget/Editor;)Landroid/widget/TextView;

    move-result-object v1

    .line 6155
    invoke-virtual {v1}, Landroid/widget/TextView;->getSelectionStart()I

    move-result v1

    .line 6154
    invoke-static {v0, v1, p1}, Landroid/text/Selection;->setSelection(Landroid/text/Spannable;II)V

    .line 6157
    :goto_39
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/widget/Editor$SelectionHandleView;->updateDrawable(Z)V

    .line 6158
    iget-object v0, p0, Landroid/widget/Editor$SelectionHandleView;->this$0:Landroid/widget/Editor;

    invoke-static {v0}, Landroid/widget/Editor;->-$$Nest$fgetmTextActionMode(Landroid/widget/Editor;)Landroid/view/ActionMode;

    move-result-object v0

    if-eqz v0, :cond_4a

    .line 6159
    iget-object v0, p0, Landroid/widget/Editor$SelectionHandleView;->this$0:Landroid/widget/Editor;

    invoke-static {v0}, Landroid/widget/Editor;->-$$Nest$minvalidateActionMode(Landroid/widget/Editor;)V

    .line 6161
    :cond_4a
    return-void
.end method
