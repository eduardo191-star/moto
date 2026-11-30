.class public Landroid/view/HandwritingInitiator;
.super Ljava/lang/Object;
.source "HandwritingInitiator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/view/HandwritingInitiator$HandwritingAreaTracker;,
        Landroid/view/HandwritingInitiator$State;,
        Landroid/view/HandwritingInitiator$DelegationCallback;,
        Landroid/view/HandwritingInitiator$HandwritableViewInfo;
    }
.end annotation


# instance fields
.field private blacklist mCachedHoverTarget:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field public blacklist mConnectedView:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mConnectionCount:I

.field public blacklist mFocusedView:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mHandwritingAreasTracker:Landroid/view/HandwritingInitiator$HandwritingAreaTracker;

.field private final blacklist mHandwritingSlop:I

.field private final blacklist mHandwritingTimeoutInMillis:J

.field private final blacklist mImm:Landroid/view/inputmethod/InputMethodManager;

.field private final blacklist mInitiateWithoutConnection:Z

.field private blacklist mShowHoverIconForConnectedView:Z

.field private blacklist mState:Landroid/view/HandwritingInitiator$State;

.field private final blacklist mTempLocation:[I

.field private final blacklist mTempMatrix:Landroid/graphics/Matrix;

.field private final blacklist mTempRect:Landroid/graphics/Rect;

.field private final blacklist mTempRectF:Landroid/graphics/RectF;

.field private final blacklist mTempRegion:Landroid/graphics/Region;


# direct methods
.method public static synthetic blacklist $r8$lambda$enNv4jkNW32Ldl00gpS-aH8O7UY(Landroid/view/HandwritingInitiator;Ljava/lang/ref/WeakReference;Ljava/lang/Boolean;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/view/HandwritingInitiator;->lambda$tryAcceptStylusHandwritingDelegationAsync$0(Ljava/lang/ref/WeakReference;Ljava/lang/Boolean;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmImm(Landroid/view/HandwritingInitiator;)Landroid/view/inputmethod/InputMethodManager;
    .registers 1

    iget-object p0, p0, Landroid/view/HandwritingInitiator;->mImm:Landroid/view/inputmethod/InputMethodManager;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$smisViewActive(Landroid/view/View;)Z
    .registers 1

    invoke-static {p0}, Landroid/view/HandwritingInitiator;->isViewActive(Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public constructor blacklist <init>(Landroid/view/ViewConfiguration;Landroid/view/inputmethod/InputMethodManager;)V
    .registers 5
    .param p1, "viewConfiguration"    # Landroid/view/ViewConfiguration;
    .param p2, "inputMethodManager"    # Landroid/view/inputmethod/InputMethodManager;

    .line 148
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    new-instance v0, Landroid/view/HandwritingInitiator$HandwritingAreaTracker;

    invoke-direct {v0}, Landroid/view/HandwritingInitiator$HandwritingAreaTracker;-><init>()V

    iput-object v0, p0, Landroid/view/HandwritingInitiator;->mHandwritingAreasTracker:Landroid/view/HandwritingInitiator$HandwritingAreaTracker;

    .line 85
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/view/HandwritingInitiator;->mConnectedView:Ljava/lang/ref/WeakReference;

    .line 94
    const/4 v1, 0x0

    iput v1, p0, Landroid/view/HandwritingInitiator;->mConnectionCount:I

    .line 101
    iput-object v0, p0, Landroid/view/HandwritingInitiator;->mFocusedView:Ljava/lang/ref/WeakReference;

    .line 107
    const/4 v1, 0x2

    new-array v1, v1, [I

    iput-object v1, p0, Landroid/view/HandwritingInitiator;->mTempLocation:[I

    .line 109
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    iput-object v1, p0, Landroid/view/HandwritingInitiator;->mTempRect:Landroid/graphics/Rect;

    .line 111
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Landroid/view/HandwritingInitiator;->mTempRectF:Landroid/graphics/RectF;

    .line 113
    new-instance v1, Landroid/graphics/Region;

    invoke-direct {v1}, Landroid/graphics/Region;-><init>()V

    iput-object v1, p0, Landroid/view/HandwritingInitiator;->mTempRegion:Landroid/graphics/Region;

    .line 115
    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    iput-object v1, p0, Landroid/view/HandwritingInitiator;->mTempMatrix:Landroid/graphics/Matrix;

    .line 123
    iput-object v0, p0, Landroid/view/HandwritingInitiator;->mCachedHoverTarget:Ljava/lang/ref/WeakReference;

    .line 139
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/view/HandwritingInitiator;->mShowHoverIconForConnectedView:Z

    .line 144
    invoke-static {}, Landroid/view/inputmethod/Flags;->initiationWithoutInputConnection()Z

    move-result v0

    iput-boolean v0, p0, Landroid/view/HandwritingInitiator;->mInitiateWithoutConnection:Z

    .line 149
    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledHandwritingSlop()I

    move-result v0

    iput v0, p0, Landroid/view/HandwritingInitiator;->mHandwritingSlop:I

    .line 150
    invoke-static {}, Landroid/view/ViewConfiguration;->getLongPressTimeout()I

    move-result v0

    int-to-long v0, v0

    iput-wide v0, p0, Landroid/view/HandwritingInitiator;->mHandwritingTimeoutInMillis:J

    .line 151
    iput-object p2, p0, Landroid/view/HandwritingInitiator;->mImm:Landroid/view/inputmethod/InputMethodManager;

    .line 152
    return-void
.end method

.method private blacklist clearConnectedView()V
    .registers 2

    .line 285
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/view/HandwritingInitiator;->mConnectedView:Ljava/lang/ref/WeakReference;

    .line 286
    const/4 v0, 0x0

    iput v0, p0, Landroid/view/HandwritingInitiator;->mConnectionCount:I

    .line 287
    return-void
.end method

.method private static blacklist contains(Landroid/graphics/Rect;FFFFFF)Z
    .registers 8
    .param p0, "rect"    # Landroid/graphics/Rect;
    .param p1, "x"    # F
    .param p2, "y"    # F
    .param p3, "offsetLeft"    # F
    .param p4, "offsetTop"    # F
    .param p5, "offsetRight"    # F
    .param p6, "offsetBottom"    # F

    .line 853
    iget v0, p0, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    sub-float/2addr v0, p3

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_22

    iget v0, p0, Landroid/graphics/Rect;->right:I

    int-to-float v0, v0

    add-float/2addr v0, p5

    cmpg-float v0, p1, v0

    if-gez v0, :cond_22

    iget v0, p0, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    sub-float/2addr v0, p4

    cmpl-float v0, p2, v0

    if-ltz v0, :cond_22

    iget v0, p0, Landroid/graphics/Rect;->bottom:I

    int-to-float v0, v0

    add-float/2addr v0, p6

    cmpg-float v0, p2, v0

    if-gez v0, :cond_22

    const/4 v0, 0x1

    goto :goto_23

    :cond_22
    const/4 v0, 0x0

    :goto_23
    return v0
.end method

.method private static blacklist distance(Landroid/graphics/Rect;FF)F
    .registers 10
    .param p0, "rect"    # Landroid/graphics/Rect;
    .param p1, "x"    # F
    .param p2, "y"    # F

    .line 726
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    invoke-static/range {v0 .. v6}, Landroid/view/HandwritingInitiator;->contains(Landroid/graphics/Rect;FFFFFF)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 727
    const/4 v0, 0x0

    return v0

    .line 750
    :cond_f
    iget v0, p0, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_1f

    iget v0, p0, Landroid/graphics/Rect;->right:I

    int-to-float v0, v0

    cmpg-float v0, p1, v0

    if-gez v0, :cond_1f

    .line 751
    const/4 v0, 0x0

    .local v0, "xDistance":F
    goto :goto_30

    .line 752
    .end local v0    # "xDistance":F
    :cond_1f
    iget v0, p0, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    cmpg-float v0, p1, v0

    if-gez v0, :cond_2b

    .line 753
    iget v0, p0, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    sub-float/2addr v0, p1

    .restart local v0    # "xDistance":F
    goto :goto_30

    .line 755
    .end local v0    # "xDistance":F
    :cond_2b
    iget v0, p0, Landroid/graphics/Rect;->right:I

    int-to-float v0, v0

    sub-float v0, p1, v0

    .line 759
    .restart local v0    # "xDistance":F
    :goto_30
    iget v1, p0, Landroid/graphics/Rect;->top:I

    int-to-float v1, v1

    cmpl-float v1, p2, v1

    if-ltz v1, :cond_40

    iget v1, p0, Landroid/graphics/Rect;->bottom:I

    int-to-float v1, v1

    cmpg-float v1, p2, v1

    if-gez v1, :cond_40

    .line 760
    const/4 v1, 0x0

    .local v1, "yDistance":F
    goto :goto_51

    .line 761
    .end local v1    # "yDistance":F
    :cond_40
    iget v1, p0, Landroid/graphics/Rect;->top:I

    int-to-float v1, v1

    cmpg-float v1, p2, v1

    if-gez v1, :cond_4c

    .line 762
    iget v1, p0, Landroid/graphics/Rect;->top:I

    int-to-float v1, v1

    sub-float/2addr v1, p2

    .restart local v1    # "yDistance":F
    goto :goto_51

    .line 764
    .end local v1    # "yDistance":F
    :cond_4c
    iget v1, p0, Landroid/graphics/Rect;->bottom:I

    int-to-float v1, v1

    sub-float v1, p2, v1

    .line 767
    .restart local v1    # "yDistance":F
    :goto_51
    mul-float v2, v0, v0

    mul-float v3, v1, v1

    add-float/2addr v2, v3

    return v2
.end method

.method private blacklist findBestCandidateView(FFZ)Landroid/view/View;
    .registers 20
    .param p1, "x"    # F
    .param p2, "y"    # F
    .param p3, "isHover"    # Z

    .line 677
    move-object/from16 v6, p0

    invoke-direct/range {p0 .. p0}, Landroid/view/HandwritingInitiator;->getConnectedOrFocusedView()Landroid/view/View;

    move-result-object v7

    .line 678
    .local v7, "connectedOrFocusedView":Landroid/view/View;
    if-eqz v7, :cond_3f

    .line 679
    iget-object v15, v6, Landroid/view/HandwritingInitiator;->mTempRect:Landroid/graphics/Rect;

    .line 680
    .local v15, "handwritingArea":Landroid/graphics/Rect;
    invoke-static {v7, v15}, Landroid/view/HandwritingInitiator;->getViewHandwritingArea(Landroid/view/View;Landroid/graphics/Rect;)Z

    move-result v0

    if-eqz v0, :cond_3f

    .line 681
    move-object/from16 v0, p0

    move-object v1, v15

    move/from16 v2, p1

    move/from16 v3, p2

    move-object v4, v7

    move/from16 v5, p3

    invoke-direct/range {v0 .. v5}, Landroid/view/HandwritingInitiator;->isInHandwritingArea(Landroid/graphics/Rect;FFLandroid/view/View;Z)Z

    move-result v0

    if-eqz v0, :cond_3f

    .line 682
    invoke-static {v7}, Landroid/view/HandwritingInitiator;->shouldTriggerHandwritingOrShowUnavailableMessageForView(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_3f

    .line 684
    if-nez p3, :cond_3e

    iget-object v0, v6, Landroid/view/HandwritingInitiator;->mState:Landroid/view/HandwritingInitiator$State;

    if-eqz v0, :cond_3e

    .line 685
    iget-object v0, v6, Landroid/view/HandwritingInitiator;->mState:Landroid/view/HandwritingInitiator$State;

    .line 686
    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    move-object v8, v15

    move/from16 v9, p1

    move/from16 v10, p2

    invoke-static/range {v8 .. v14}, Landroid/view/HandwritingInitiator;->contains(Landroid/graphics/Rect;FFFFFF)Z

    move-result v1

    invoke-static {v0, v1}, Landroid/view/HandwritingInitiator$State;->-$$Nest$fputmStylusDownWithinEditorBounds(Landroid/view/HandwritingInitiator$State;Z)V

    .line 688
    :cond_3e
    return-object v7

    .line 692
    .end local v15    # "handwritingArea":Landroid/graphics/Rect;
    :cond_3f
    const v0, 0x7f7fffff    # Float.MAX_VALUE

    .line 693
    .local v0, "minDistance":F
    const/4 v1, 0x0

    .line 695
    .local v1, "bestCandidate":Landroid/view/View;
    iget-object v2, v6, Landroid/view/HandwritingInitiator;->mHandwritingAreasTracker:Landroid/view/HandwritingInitiator$HandwritingAreaTracker;

    .line 696
    invoke-virtual {v2}, Landroid/view/HandwritingInitiator$HandwritingAreaTracker;->computeViewInfos()Ljava/util/List;

    move-result-object v8

    .line 697
    .local v8, "handwritableViewInfos":Ljava/util/List;, "Ljava/util/List<Landroid/view/HandwritingInitiator$HandwritableViewInfo;>;"
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    move v10, v0

    move-object v11, v1

    .end local v0    # "minDistance":F
    .end local v1    # "bestCandidate":Landroid/view/View;
    .local v10, "minDistance":F
    .local v11, "bestCandidate":Landroid/view/View;
    :goto_4f
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_a7

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Landroid/view/HandwritingInitiator$HandwritableViewInfo;

    .line 698
    .local v12, "viewInfo":Landroid/view/HandwritingInitiator$HandwritableViewInfo;
    invoke-virtual {v12}, Landroid/view/HandwritingInitiator$HandwritableViewInfo;->getView()Landroid/view/View;

    move-result-object v13

    .line 699
    .local v13, "view":Landroid/view/View;
    invoke-virtual {v12}, Landroid/view/HandwritingInitiator$HandwritableViewInfo;->getHandwritingArea()Landroid/graphics/Rect;

    move-result-object v14

    .line 700
    .local v14, "handwritingArea":Landroid/graphics/Rect;
    move-object/from16 v0, p0

    move-object v1, v14

    move/from16 v2, p1

    move/from16 v3, p2

    move-object v4, v13

    move/from16 v5, p3

    invoke-direct/range {v0 .. v5}, Landroid/view/HandwritingInitiator;->isInHandwritingArea(Landroid/graphics/Rect;FFLandroid/view/View;Z)Z

    move-result v0

    if-eqz v0, :cond_a2

    .line 701
    invoke-static {v13}, Landroid/view/HandwritingInitiator;->shouldTriggerHandwritingOrShowUnavailableMessageForView(Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_7f

    .line 702
    move/from16 v0, p1

    move/from16 v1, p2

    goto :goto_4f

    .line 705
    :cond_7f
    move/from16 v0, p1

    move/from16 v1, p2

    invoke-static {v14, v0, v1}, Landroid/view/HandwritingInitiator;->distance(Landroid/graphics/Rect;FF)F

    move-result v2

    .line 706
    .local v2, "distance":F
    const/4 v3, 0x0

    cmpl-float v3, v2, v3

    if-nez v3, :cond_99

    .line 707
    if-nez p3, :cond_98

    iget-object v3, v6, Landroid/view/HandwritingInitiator;->mState:Landroid/view/HandwritingInitiator$State;

    if-eqz v3, :cond_98

    .line 708
    iget-object v3, v6, Landroid/view/HandwritingInitiator;->mState:Landroid/view/HandwritingInitiator$State;

    const/4 v4, 0x1

    invoke-static {v3, v4}, Landroid/view/HandwritingInitiator$State;->-$$Nest$fputmStylusDownWithinEditorBounds(Landroid/view/HandwritingInitiator$State;Z)V

    .line 710
    :cond_98
    return-object v13

    .line 712
    :cond_99
    cmpg-float v3, v2, v10

    if-gez v3, :cond_a1

    .line 713
    move v3, v2

    .line 714
    .end local v10    # "minDistance":F
    .local v3, "minDistance":F
    move-object v4, v13

    move v10, v3

    move-object v11, v4

    .line 716
    .end local v2    # "distance":F
    .end local v3    # "minDistance":F
    .end local v12    # "viewInfo":Landroid/view/HandwritingInitiator$HandwritableViewInfo;
    .end local v13    # "view":Landroid/view/View;
    .end local v14    # "handwritingArea":Landroid/graphics/Rect;
    .restart local v10    # "minDistance":F
    :cond_a1
    goto :goto_4f

    .line 700
    .restart local v12    # "viewInfo":Landroid/view/HandwritingInitiator$HandwritableViewInfo;
    .restart local v13    # "view":Landroid/view/View;
    .restart local v14    # "handwritingArea":Landroid/graphics/Rect;
    :cond_a2
    move/from16 v0, p1

    move/from16 v1, p2

    goto :goto_4f

    .line 717
    .end local v12    # "viewInfo":Landroid/view/HandwritingInitiator$HandwritableViewInfo;
    .end local v13    # "view":Landroid/view/View;
    .end local v14    # "handwritingArea":Landroid/graphics/Rect;
    :cond_a7
    move/from16 v0, p1

    move/from16 v1, p2

    return-object v11
.end method

.method private static blacklist findFirstTextViewDescendent(Landroid/view/View;)Landroid/widget/TextView;
    .registers 6
    .param p0, "view"    # Landroid/view/View;

    .line 974
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_42

    move-object v0, p0

    check-cast v0, Landroid/view/ViewGroup;

    .line 976
    .local v0, "viewGroup":Landroid/view/ViewGroup;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_8
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_42

    .line 977
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 978
    .local v2, "child":Landroid/view/View;
    instance-of v3, v2, Landroid/widget/TextView;

    if-eqz v3, :cond_1a

    move-object v3, v2

    check-cast v3, Landroid/widget/TextView;

    .line 979
    .local v3, "tv":Landroid/widget/TextView;
    goto :goto_22

    .end local v3    # "tv":Landroid/widget/TextView;
    :cond_1a
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-static {v3}, Landroid/view/HandwritingInitiator;->findFirstTextViewDescendent(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object v3

    .line 980
    .local v3, "textView":Landroid/widget/TextView;
    :goto_22
    if-eqz v3, :cond_3f

    .line 981
    invoke-virtual {v3}, Landroid/widget/TextView;->isAggregatedVisible()Z

    move-result v4

    if-eqz v4, :cond_3f

    .line 982
    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_3e

    .line 983
    invoke-virtual {v3}, Landroid/widget/TextView;->getHint()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_3f

    .line 984
    :cond_3e
    return-object v3

    .line 976
    .end local v2    # "child":Landroid/view/View;
    :cond_3f
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    .line 988
    .end local v0    # "viewGroup":Landroid/view/ViewGroup;
    .end local v1    # "i":I
    .end local v3    # "textView":Landroid/widget/TextView;
    :cond_42
    const/4 v0, 0x0

    return-object v0
.end method

.method private blacklist findHoverView(Landroid/view/MotionEvent;)Landroid/view/View;
    .registers 13
    .param p1, "event"    # Landroid/view/MotionEvent;

    .line 596
    invoke-virtual {p1}, Landroid/view/MotionEvent;->isStylusPointer()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_66

    invoke-virtual {p1}, Landroid/view/MotionEvent;->isHoverEvent()Z

    move-result v0

    if-nez v0, :cond_e

    goto :goto_66

    .line 600
    :cond_e
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/16 v2, 0x9

    if-eq v0, v2, :cond_1d

    .line 601
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v2, 0x7

    if-ne v0, v2, :cond_63

    .line 602
    :cond_1d
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    .line 603
    .local v0, "hoverX":F
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result v8

    .line 605
    .local v8, "hoverY":F
    invoke-direct {p0}, Landroid/view/HandwritingInitiator;->getCachedHoverTarget()Landroid/view/View;

    move-result-object v9

    .line 606
    .local v9, "cachedHoverTarget":Landroid/view/View;
    if-eqz v9, :cond_4e

    .line 607
    iget-object v10, p0, Landroid/view/HandwritingInitiator;->mTempRect:Landroid/graphics/Rect;

    .line 608
    .local v10, "handwritingArea":Landroid/graphics/Rect;
    invoke-static {v9, v10}, Landroid/view/HandwritingInitiator;->getViewHandwritingArea(Landroid/view/View;Landroid/graphics/Rect;)Z

    move-result v2

    if-eqz v2, :cond_4e

    .line 609
    const/4 v7, 0x1

    move-object v2, p0

    move-object v3, v10

    move v4, v0

    move v5, v8

    move-object v6, v9

    invoke-direct/range {v2 .. v7}, Landroid/view/HandwritingInitiator;->isInHandwritingArea(Landroid/graphics/Rect;FFLandroid/view/View;Z)Z

    move-result v2

    if-eqz v2, :cond_4e

    .line 611
    invoke-static {v9}, Landroid/view/HandwritingInitiator;->shouldTriggerStylusHandwritingForView(Landroid/view/View;)Z

    move-result v2

    if-eqz v2, :cond_4e

    .line 612
    return-object v9

    .line 616
    .end local v10    # "handwritingArea":Landroid/graphics/Rect;
    :cond_4e
    const/4 v2, 0x1

    invoke-direct {p0, v0, v8, v2}, Landroid/view/HandwritingInitiator;->findBestCandidateView(FFZ)Landroid/view/View;

    move-result-object v2

    .line 618
    .local v2, "candidateView":Landroid/view/View;
    if-eqz v2, :cond_63

    .line 619
    invoke-static {}, Lcom/android/text/flags/Flags;->handwritingUnsupportedMessage()Z

    move-result v1

    if-nez v1, :cond_62

    .line 620
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v1, p0, Landroid/view/HandwritingInitiator;->mCachedHoverTarget:Ljava/lang/ref/WeakReference;

    .line 622
    :cond_62
    return-object v2

    .line 626
    .end local v0    # "hoverX":F
    .end local v2    # "candidateView":Landroid/view/View;
    .end local v8    # "hoverY":F
    .end local v9    # "cachedHoverTarget":Landroid/view/View;
    :cond_63
    iput-object v1, p0, Landroid/view/HandwritingInitiator;->mCachedHoverTarget:Ljava/lang/ref/WeakReference;

    .line 627
    return-object v1

    .line 597
    :cond_66
    :goto_66
    return-object v1
.end method

.method private blacklist getCachedHoverTarget()Landroid/view/View;
    .registers 2

    .line 589
    iget-object v0, p0, Landroid/view/HandwritingInitiator;->mCachedHoverTarget:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_6

    .line 590
    const/4 v0, 0x0

    return-object v0

    .line 592
    :cond_6
    iget-object v0, p0, Landroid/view/HandwritingInitiator;->mCachedHoverTarget:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    return-object v0
.end method

.method private blacklist getConnectedOrFocusedView()Landroid/view/View;
    .registers 3

    .line 581
    iget-boolean v0, p0, Landroid/view/HandwritingInitiator;->mInitiateWithoutConnection:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_14

    .line 582
    iget-object v0, p0, Landroid/view/HandwritingInitiator;->mFocusedView:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_a

    goto :goto_13

    :cond_a
    iget-object v0, p0, Landroid/view/HandwritingInitiator;->mFocusedView:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/view/View;

    :goto_13
    return-object v1

    .line 584
    :cond_14
    iget-object v0, p0, Landroid/view/HandwritingInitiator;->mConnectedView:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_19

    goto :goto_22

    :cond_19
    iget-object v0, p0, Landroid/view/HandwritingInitiator;->mConnectedView:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/view/View;

    :goto_22
    return-object v1
.end method

.method private blacklist getConnectedView()Landroid/view/View;
    .registers 2

    .line 280
    iget-object v0, p0, Landroid/view/HandwritingInitiator;->mConnectedView:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    .line 281
    :cond_6
    iget-object v0, p0, Landroid/view/HandwritingInitiator;->mConnectedView:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    return-object v0
.end method

.method private blacklist getCursorAnchorInfoForConnectionless(Landroid/view/View;)Landroid/view/inputmethod/CursorAnchorInfo;
    .registers 11
    .param p1, "view"    # Landroid/view/View;

    .line 939
    new-instance v0, Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    invoke-direct {v0}, Landroid/view/inputmethod/CursorAnchorInfo$Builder;-><init>()V

    .line 942
    .local v0, "builder":Landroid/view/inputmethod/CursorAnchorInfo$Builder;
    invoke-static {p1}, Landroid/view/HandwritingInitiator;->findFirstTextViewDescendent(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object v7

    .line 943
    .local v7, "textView":Landroid/widget/TextView;
    if-eqz v7, :cond_34

    .line 944
    const/4 v1, 0x0

    iget-object v2, p0, Landroid/view/HandwritingInitiator;->mTempMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v7, v1, v0, v2}, Landroid/widget/TextView;->getCursorAnchorInfo(ILandroid/view/inputmethod/CursorAnchorInfo$Builder;Landroid/graphics/Matrix;)Landroid/view/inputmethod/CursorAnchorInfo;

    .line 945
    invoke-virtual {v7}, Landroid/widget/TextView;->getSelectionStart()I

    move-result v1

    if-gez v1, :cond_62

    .line 948
    invoke-virtual {v7}, Landroid/widget/TextView;->getHeight()I

    move-result v1

    invoke-virtual {v7}, Landroid/widget/TextView;->getExtendedPaddingBottom()I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v8, v1

    .line 949
    .local v8, "bottom":F
    nop

    .line 950
    invoke-virtual {v7}, Landroid/widget/TextView;->getCompoundPaddingStart()I

    move-result v1

    int-to-float v2, v1

    .line 951
    invoke-virtual {v7}, Landroid/widget/TextView;->getExtendedPaddingTop()I

    move-result v1

    int-to-float v3, v1

    .line 949
    const/4 v6, 0x0

    move-object v1, v0

    move v4, v8

    move v5, v8

    invoke-virtual/range {v1 .. v6}, Landroid/view/inputmethod/CursorAnchorInfo$Builder;->setInsertionMarkerLocation(FFFFI)Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    .line 955
    .end local v8    # "bottom":F
    goto :goto_62

    .line 959
    :cond_34
    iget-object v1, p0, Landroid/view/HandwritingInitiator;->mTempMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v1}, Landroid/graphics/Matrix;->reset()V

    .line 960
    iget-object v1, p0, Landroid/view/HandwritingInitiator;->mTempMatrix:Landroid/graphics/Matrix;

    invoke-virtual {p1, v1}, Landroid/view/View;->transformMatrixToGlobal(Landroid/graphics/Matrix;)V

    .line 961
    iget-object v1, p0, Landroid/view/HandwritingInitiator;->mTempMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/view/inputmethod/CursorAnchorInfo$Builder;->setMatrix(Landroid/graphics/Matrix;)Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    .line 962
    nop

    .line 963
    invoke-virtual {p1}, Landroid/view/View;->isLayoutRtl()Z

    move-result v1

    if-eqz v1, :cond_50

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    goto :goto_51

    :cond_50
    const/4 v1, 0x0

    :goto_51
    move v2, v1

    .line 965
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v4, v1

    .line 966
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v5, v1

    .line 962
    const/4 v3, 0x0

    const/4 v6, 0x0

    move-object v1, v0

    invoke-virtual/range {v1 .. v6}, Landroid/view/inputmethod/CursorAnchorInfo$Builder;->setInsertionMarkerLocation(FFFFI)Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    .line 969
    :cond_62
    :goto_62
    invoke-virtual {v0}, Landroid/view/inputmethod/CursorAnchorInfo$Builder;->build()Landroid/view/inputmethod/CursorAnchorInfo;

    move-result-object v1

    return-object v1
.end method

.method private blacklist getFocusedView()Landroid/view/View;
    .registers 2

    .line 395
    iget-object v0, p0, Landroid/view/HandwritingInitiator;->mFocusedView:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    .line 396
    :cond_6
    iget-object v0, p0, Landroid/view/HandwritingInitiator;->mFocusedView:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    return-object v0
.end method

.method private static blacklist getViewHandwritingArea(Landroid/view/View;Landroid/graphics/Rect;)Z
    .registers 7
    .param p0, "view"    # Landroid/view/View;
    .param p1, "rect"    # Landroid/graphics/Rect;

    .line 786
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 787
    .local v0, "viewParent":Landroid/view/ViewParent;
    const/4 v1, 0x0

    if-eqz v0, :cond_2e

    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v2

    if-eqz v2, :cond_2e

    invoke-virtual {p0}, Landroid/view/View;->isAggregatedVisible()Z

    move-result v2

    if-eqz v2, :cond_2e

    .line 788
    invoke-virtual {p0}, Landroid/view/View;->getHandwritingArea()Landroid/graphics/Rect;

    move-result-object v2

    .line 789
    .local v2, "localHandwritingArea":Landroid/graphics/Rect;
    if-eqz v2, :cond_1d

    .line 790
    invoke-virtual {p1, v2}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    goto :goto_28

    .line 792
    :cond_1d
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v3

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v4

    invoke-virtual {p1, v1, v1, v3, v4}, Landroid/graphics/Rect;->set(IIII)V

    .line 794
    :goto_28
    const/4 v1, 0x0

    invoke-interface {v0, p0, p1, v1}, Landroid/view/ViewParent;->getChildVisibleRect(Landroid/view/View;Landroid/graphics/Rect;Landroid/graphics/Point;)Z

    move-result v1

    return v1

    .line 796
    .end local v2    # "localHandwritingArea":Landroid/graphics/Rect;
    :cond_2e
    return v1
.end method

.method private blacklist isInHandwritingArea(Landroid/graphics/Rect;FFLandroid/view/View;Z)Z
    .registers 24
    .param p1, "handwritingArea"    # Landroid/graphics/Rect;
    .param p2, "x"    # F
    .param p3, "y"    # F
    .param p4, "view"    # Landroid/view/View;
    .param p5, "isHover"    # Z

    .line 805
    move-object/from16 v0, p0

    const/4 v8, 0x0

    if-nez p1, :cond_6

    return v8

    .line 807
    :cond_6
    nop

    .line 808
    invoke-virtual/range {p4 .. p4}, Landroid/view/View;->getHandwritingBoundsOffsetLeft()F

    move-result v4

    .line 809
    invoke-virtual/range {p4 .. p4}, Landroid/view/View;->getHandwritingBoundsOffsetTop()F

    move-result v5

    .line 810
    invoke-virtual/range {p4 .. p4}, Landroid/view/View;->getHandwritingBoundsOffsetRight()F

    move-result v6

    .line 811
    invoke-virtual/range {p4 .. p4}, Landroid/view/View;->getHandwritingBoundsOffsetBottom()F

    move-result v7

    .line 807
    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    invoke-static/range {v1 .. v7}, Landroid/view/HandwritingInitiator;->contains(Landroid/graphics/Rect;FFFFFF)Z

    move-result v1

    if-nez v1, :cond_24

    .line 812
    return v8

    .line 819
    :cond_24
    invoke-virtual/range {p4 .. p4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    .line 820
    .local v1, "parent":Landroid/view/ViewParent;
    if-nez v1, :cond_2c

    .line 821
    const/4 v2, 0x1

    return v2

    .line 824
    :cond_2c
    iget-object v2, v0, Landroid/view/HandwritingInitiator;->mTempRegion:Landroid/graphics/Region;

    .line 825
    .local v2, "region":Landroid/graphics/Region;
    iget-object v3, v0, Landroid/view/HandwritingInitiator;->mTempRegion:Landroid/graphics/Region;

    invoke-virtual/range {p4 .. p4}, Landroid/view/View;->getWidth()I

    move-result v4

    invoke-virtual/range {p4 .. p4}, Landroid/view/View;->getHeight()I

    move-result v5

    invoke-virtual {v3, v8, v8, v4, v5}, Landroid/graphics/Region;->set(IIII)Z

    .line 826
    iget-object v9, v0, Landroid/view/HandwritingInitiator;->mTempMatrix:Landroid/graphics/Matrix;

    .line 827
    .local v9, "matrix":Landroid/graphics/Matrix;
    invoke-virtual {v9}, Landroid/graphics/Matrix;->reset()V

    .line 828
    move-object/from16 v10, p4

    move/from16 v11, p5

    invoke-interface {v1, v10, v2, v9, v11}, Landroid/view/ViewParent;->getChildLocalHitRegion(Landroid/view/View;Landroid/graphics/Region;Landroid/graphics/Matrix;Z)Z

    move-result v3

    if-nez v3, :cond_4b

    .line 829
    return v8

    .line 835
    :cond_4b
    invoke-virtual/range {p4 .. p4}, Landroid/view/View;->getHandwritingBoundsOffsetRight()F

    move-result v3

    sub-float v12, p2, v3

    .line 836
    .local v12, "left":F
    invoke-virtual/range {p4 .. p4}, Landroid/view/View;->getHandwritingBoundsOffsetBottom()F

    move-result v3

    sub-float v13, p3, v3

    .line 837
    .local v13, "top":F
    invoke-virtual/range {p4 .. p4}, Landroid/view/View;->getHandwritingBoundsOffsetLeft()F

    move-result v3

    add-float v3, p2, v3

    const/high16 v4, 0x3f800000    # 1.0f

    add-float v5, v12, v4

    invoke-static {v3, v5}, Ljava/lang/Math;->max(FF)F

    move-result v14

    .line 838
    .local v14, "right":F
    invoke-virtual/range {p4 .. p4}, Landroid/view/View;->getHandwritingBoundsOffsetTop()F

    move-result v3

    add-float v3, p3, v3

    add-float/2addr v4, v13

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v15

    .line 839
    .local v15, "bottom":F
    iget-object v8, v0, Landroid/view/HandwritingInitiator;->mTempRectF:Landroid/graphics/RectF;

    .line 840
    .local v8, "rectF":Landroid/graphics/RectF;
    invoke-virtual {v8, v12, v13, v14, v15}, Landroid/graphics/RectF;->set(FFFF)V

    .line 841
    invoke-virtual {v9, v8}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 843
    iget v3, v8, Landroid/graphics/RectF;->left:F

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v4

    iget v3, v8, Landroid/graphics/RectF;->top:F

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v5

    iget v3, v8, Landroid/graphics/RectF;->right:F

    .line 844
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v6

    iget v3, v8, Landroid/graphics/RectF;->bottom:F

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v7

    sget-object v16, Landroid/graphics/Region$Op;->INTERSECT:Landroid/graphics/Region$Op;

    .line 843
    move-object v3, v2

    move-object/from16 v17, v8

    .end local v8    # "rectF":Landroid/graphics/RectF;
    .local v17, "rectF":Landroid/graphics/RectF;
    move-object/from16 v8, v16

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Region;->op(IIIILandroid/graphics/Region$Op;)Z

    move-result v3

    return v3
.end method

.method private static blacklist isViewActive(Landroid/view/View;)Z
    .registers 2
    .param p0, "view"    # Landroid/view/View;

    .line 934
    if-eqz p0, :cond_16

    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-virtual {p0}, Landroid/view/View;->isAggregatedVisible()Z

    move-result v0

    if-eqz v0, :cond_16

    .line 935
    invoke-virtual {p0}, Landroid/view/View;->shouldTrackHandwritingArea()Z

    move-result v0

    if-eqz v0, :cond_16

    const/4 v0, 0x1

    goto :goto_17

    :cond_16
    const/4 v0, 0x0

    .line 934
    :goto_17
    return v0
.end method

.method private synthetic blacklist lambda$tryAcceptStylusHandwritingDelegationAsync$0(Ljava/lang/ref/WeakReference;Ljava/lang/Boolean;)V
    .registers 4
    .param p1, "viewRef"    # Ljava/lang/ref/WeakReference;
    .param p2, "delegationAccepted"    # Ljava/lang/Boolean;

    .line 501
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 502
    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-direct {p0, v0}, Landroid/view/HandwritingInitiator;->onDelegationAccepted(Landroid/view/View;)V

    .line 504
    :cond_f
    return-void
.end method

.method private blacklist largerThanTouchSlop(FFFF)Z
    .registers 10
    .param p1, "x1"    # F
    .param p2, "y1"    # F
    .param p3, "x2"    # F
    .param p4, "y2"    # F

    .line 858
    sub-float v0, p1, p3

    .line 859
    .local v0, "dx":F
    sub-float v1, p2, p4

    .line 860
    .local v1, "dy":F
    mul-float v2, v0, v0

    mul-float v3, v1, v1

    add-float/2addr v2, v3

    iget v3, p0, Landroid/view/HandwritingInitiator;->mHandwritingSlop:I

    iget v4, p0, Landroid/view/HandwritingInitiator;->mHandwritingSlop:I

    mul-int/2addr v3, v4

    int-to-float v3, v3

    cmpl-float v2, v2, v3

    if-lez v2, :cond_15

    const/4 v2, 0x1

    goto :goto_16

    :cond_15
    const/4 v2, 0x0

    :goto_16
    return v2
.end method

.method private blacklist onDelegationAccepted(Landroid/view/View;)V
    .registers 5
    .param p1, "view"    # Landroid/view/View;

    .line 509
    iget-object v0, p0, Landroid/view/HandwritingInitiator;->mState:Landroid/view/HandwritingInitiator$State;

    const/4 v1, 0x0

    if-eqz v0, :cond_10

    .line 510
    iget-object v0, p0, Landroid/view/HandwritingInitiator;->mState:Landroid/view/HandwritingInitiator$State;

    const/4 v2, 0x1

    invoke-static {v0, v2}, Landroid/view/HandwritingInitiator$State;->-$$Nest$fputmHandled(Landroid/view/HandwritingInitiator$State;Z)V

    .line 511
    iget-object v0, p0, Landroid/view/HandwritingInitiator;->mState:Landroid/view/HandwritingInitiator$State;

    invoke-static {v0, v1}, Landroid/view/HandwritingInitiator$State;->-$$Nest$fputmShouldInitHandwriting(Landroid/view/HandwritingInitiator$State;Z)V

    .line 513
    :cond_10
    if-nez p1, :cond_13

    .line 515
    return-void

    .line 517
    :cond_13
    instance-of v0, p1, Landroid/widget/TextView;

    if-eqz v0, :cond_1d

    .line 518
    move-object v0, p1

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->hideHint()V

    .line 522
    :cond_1d
    iput-boolean v1, p0, Landroid/view/HandwritingInitiator;->mShowHoverIconForConnectedView:Z

    .line 523
    return-void
.end method

.method private blacklist prepareDelegation(Landroid/view/View;)V
    .registers 9
    .param p1, "view"    # Landroid/view/View;

    .line 446
    invoke-virtual {p1}, Landroid/view/View;->getAllowedHandwritingDelegatePackageName()Ljava/lang/String;

    move-result-object v0

    .line 447
    .local v0, "delegatePackageName":Ljava/lang/String;
    if-nez v0, :cond_e

    .line 448
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v0

    .line 450
    :cond_e
    iget-object v1, p0, Landroid/view/HandwritingInitiator;->mImm:Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {v1}, Landroid/view/inputmethod/InputMethodManager;->isConnectionlessStylusHandwritingAvailable()Z

    move-result v1

    if-eqz v1, :cond_41

    .line 453
    invoke-virtual {p1}, Landroid/view/View;->getViewRootImpl()Landroid/view/ViewRootImpl;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewRootImpl;->getView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->clearFocus()V

    .line 454
    iget-object v1, p0, Landroid/view/HandwritingInitiator;->mImm:Landroid/view/inputmethod/InputMethodManager;

    .line 455
    invoke-direct {p0, p1}, Landroid/view/HandwritingInitiator;->getCursorAnchorInfoForConnectionless(Landroid/view/View;)Landroid/view/inputmethod/CursorAnchorInfo;

    move-result-object v3

    .line 456
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Landroid/view/HandwritingInitiator$$ExternalSyntheticLambda0;

    invoke-direct {v5, p1}, Landroid/view/HandwritingInitiator$$ExternalSyntheticLambda0;-><init>(Landroid/view/View;)V

    new-instance v6, Landroid/view/HandwritingInitiator$DelegationCallback;

    const/4 v2, 0x0

    invoke-direct {v6, p0, p1, v0, v2}, Landroid/view/HandwritingInitiator$DelegationCallback;-><init>(Landroid/view/HandwritingInitiator;Landroid/view/View;Ljava/lang/String;Landroid/view/HandwritingInitiator$DelegationCallback-IA;)V

    .line 454
    move-object v2, p1

    move-object v4, v0

    invoke-virtual/range {v1 .. v6}, Landroid/view/inputmethod/InputMethodManager;->startConnectionlessStylusHandwritingForDelegation(Landroid/view/View;Landroid/view/inputmethod/CursorAnchorInfo;Ljava/lang/String;Ljava/util/concurrent/Executor;Landroid/view/inputmethod/ConnectionlessHandwritingCallback;)V

    .line 457
    iget-object v1, p0, Landroid/view/HandwritingInitiator;->mState:Landroid/view/HandwritingInitiator$State;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/view/HandwritingInitiator$State;->-$$Nest$fputmShouldInitHandwriting(Landroid/view/HandwritingInitiator$State;Z)V

    goto :goto_4d

    .line 459
    :cond_41
    iget-object v1, p0, Landroid/view/HandwritingInitiator;->mImm:Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {v1, p1, v0}, Landroid/view/inputmethod/InputMethodManager;->prepareStylusHandwritingDelegation(Landroid/view/View;Ljava/lang/String;)V

    .line 460
    invoke-virtual {p1}, Landroid/view/View;->getHandwritingDelegatorCallback()Ljava/lang/Runnable;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    .line 462
    :goto_4d
    iget-object v1, p0, Landroid/view/HandwritingInitiator;->mState:Landroid/view/HandwritingInitiator$State;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Landroid/view/HandwritingInitiator$State;->-$$Nest$fputmHandled(Landroid/view/HandwritingInitiator$State;Z)V

    .line 463
    return-void
.end method

.method private blacklist requestFocusWithoutReveal(Landroid/view/View;)V
    .registers 8
    .param p1, "view"    # Landroid/view/View;

    .line 631
    invoke-static {}, Lcom/android/text/flags/Flags;->handwritingCursorPosition()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_3b

    instance-of v0, p1, Landroid/widget/EditText;

    if-eqz v0, :cond_3b

    move-object v0, p1

    check-cast v0, Landroid/widget/EditText;

    .local v0, "editText":Landroid/widget/EditText;
    iget-object v3, p0, Landroid/view/HandwritingInitiator;->mState:Landroid/view/HandwritingInitiator$State;

    invoke-static {v3}, Landroid/view/HandwritingInitiator$State;->-$$Nest$fgetmStylusDownWithinEditorBounds(Landroid/view/HandwritingInitiator$State;)Z

    move-result v3

    if-nez v3, :cond_3b

    .line 638
    iget-object v3, p0, Landroid/view/HandwritingInitiator;->mTempLocation:[I

    invoke-virtual {p1, v3}, Landroid/view/View;->getLocationInWindow([I)V

    .line 639
    iget-object v3, p0, Landroid/view/HandwritingInitiator;->mState:Landroid/view/HandwritingInitiator$State;

    invoke-static {v3}, Landroid/view/HandwritingInitiator$State;->-$$Nest$fgetmStylusDownX(Landroid/view/HandwritingInitiator$State;)F

    move-result v3

    iget-object v4, p0, Landroid/view/HandwritingInitiator;->mTempLocation:[I

    aget v4, v4, v1

    int-to-float v4, v4

    sub-float/2addr v3, v4

    iget-object v4, p0, Landroid/view/HandwritingInitiator;->mState:Landroid/view/HandwritingInitiator$State;

    invoke-static {v4}, Landroid/view/HandwritingInitiator$State;->-$$Nest$fgetmStylusDownY(Landroid/view/HandwritingInitiator$State;)F

    move-result v4

    iget-object v5, p0, Landroid/view/HandwritingInitiator;->mTempLocation:[I

    aget v5, v5, v2

    int-to-float v5, v5

    sub-float/2addr v4, v5

    invoke-virtual {v0, v3, v4}, Landroid/widget/EditText;->getOffsetForPosition(FF)I

    move-result v3

    .line 642
    .local v3, "offset":I
    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setSelection(I)V

    .line 644
    .end local v0    # "editText":Landroid/widget/EditText;
    .end local v3    # "offset":I
    :cond_3b
    invoke-virtual {p1}, Landroid/view/View;->getRevealOnFocusHint()Z

    move-result v0

    if-eqz v0, :cond_4b

    .line 645
    invoke-virtual {p1, v1}, Landroid/view/View;->setRevealOnFocusHint(Z)V

    .line 646
    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    .line 647
    invoke-virtual {p1, v2}, Landroid/view/View;->setRevealOnFocusHint(Z)V

    goto :goto_4e

    .line 649
    :cond_4b
    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    .line 651
    :goto_4e
    invoke-static {}, Lcom/android/text/flags/Flags;->handwritingCursorPosition()Z

    move-result v0

    if-eqz v0, :cond_8f

    instance-of v0, p1, Landroid/widget/EditText;

    if-eqz v0, :cond_8f

    move-object v0, p1

    check-cast v0, Landroid/widget/EditText;

    .line 653
    .restart local v0    # "editText":Landroid/widget/EditText;
    iget-object v1, p0, Landroid/view/HandwritingInitiator;->mTempLocation:[I

    invoke-virtual {p1, v1}, Landroid/view/View;->getLocationInWindow([I)V

    .line 654
    iget-object v1, p0, Landroid/view/HandwritingInitiator;->mState:Landroid/view/HandwritingInitiator$State;

    invoke-static {v1}, Landroid/view/HandwritingInitiator$State;->-$$Nest$fgetmStylusDownY(Landroid/view/HandwritingInitiator$State;)F

    move-result v1

    iget-object v3, p0, Landroid/view/HandwritingInitiator;->mTempLocation:[I

    aget v2, v3, v2

    int-to-float v2, v2

    sub-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->getLineAtCoordinate(F)I

    move-result v1

    .line 655
    .local v1, "line":I
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    .line 656
    invoke-virtual {v0}, Landroid/widget/EditText;->getLayout()Landroid/text/Layout;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/text/Layout;->getLineStart(I)I

    move-result v3

    .line 655
    const/16 v4, 0xa

    invoke-static {v2, v4, v3}, Landroid/text/TextUtils;->indexOf(Ljava/lang/CharSequence;CI)I

    move-result v2

    .line 657
    .local v2, "paragraphEnd":I
    if-gez v2, :cond_8c

    .line 658
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-interface {v3}, Landroid/text/Editable;->length()I

    move-result v2

    .line 660
    :cond_8c
    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setSelection(I)V

    .line 662
    .end local v0    # "editText":Landroid/widget/EditText;
    .end local v1    # "line":I
    .end local v2    # "paragraphEnd":I
    :cond_8f
    return-void
.end method

.method private static blacklist shouldShowHandwritingUnavailableMessageForView(Landroid/view/View;)Z
    .registers 2
    .param p0, "view"    # Landroid/view/View;

    .line 546
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_c

    invoke-static {p0}, Landroid/view/HandwritingInitiator;->shouldTriggerStylusHandwritingForView(Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method private static blacklist shouldTriggerHandwritingOrShowUnavailableMessageForView(Landroid/view/View;)Z
    .registers 2
    .param p0, "view"    # Landroid/view/View;

    .line 551
    instance-of v0, p0, Landroid/widget/TextView;

    if-nez v0, :cond_d

    invoke-static {p0}, Landroid/view/HandwritingInitiator;->shouldTriggerStylusHandwritingForView(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_d

    :cond_b
    const/4 v0, 0x0

    goto :goto_e

    :cond_d
    :goto_d
    const/4 v0, 0x1

    :goto_e
    return v0
.end method

.method private static blacklist shouldTriggerStylusHandwritingForView(Landroid/view/View;)Z
    .registers 2
    .param p0, "view"    # Landroid/view/View;

    .line 534
    invoke-virtual {p0}, Landroid/view/View;->shouldInitiateHandwriting()Z

    move-result v0

    if-nez v0, :cond_8

    .line 535
    const/4 v0, 0x0

    return v0

    .line 542
    :cond_8
    invoke-virtual {p0}, Landroid/view/View;->isStylusHandwritingAvailable()Z

    move-result v0

    return v0
.end method

.method private blacklist tryAcceptStylusHandwritingDelegationAsync(Landroid/view/View;)V
    .registers 7
    .param p1, "view"    # Landroid/view/View;

    .line 494
    nop

    .line 495
    invoke-virtual {p1}, Landroid/view/View;->getAllowedHandwritingDelegatorPackageName()Ljava/lang/String;

    move-result-object v0

    .line 496
    .local v0, "delegatorPackageName":Ljava/lang/String;
    if-nez v0, :cond_f

    .line 497
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v0

    .line 499
    :cond_f
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 500
    .local v1, "viewRef":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<Landroid/view/View;>;"
    new-instance v2, Landroid/view/HandwritingInitiator$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v1}, Landroid/view/HandwritingInitiator$$ExternalSyntheticLambda1;-><init>(Landroid/view/HandwritingInitiator;Ljava/lang/ref/WeakReference;)V

    .line 505
    .local v2, "consumer":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Boolean;>;"
    iget-object v3, p0, Landroid/view/HandwritingInitiator;->mImm:Landroid/view/inputmethod/InputMethodManager;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Landroid/view/HandwritingInitiator$$ExternalSyntheticLambda0;

    invoke-direct {v4, p1}, Landroid/view/HandwritingInitiator$$ExternalSyntheticLambda0;-><init>(Landroid/view/View;)V

    invoke-virtual {v3, p1, v0, v4, v2}, Landroid/view/inputmethod/InputMethodManager;->acceptStylusHandwritingDelegation(Landroid/view/View;Ljava/lang/String;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    .line 506
    return-void
.end method

.method private blacklist tryAcceptStylusHandwritingDelegationInternal(Landroid/view/View;)Z
    .registers 4
    .param p1, "view"    # Landroid/view/View;

    .line 480
    nop

    .line 481
    invoke-virtual {p1}, Landroid/view/View;->getAllowedHandwritingDelegatorPackageName()Ljava/lang/String;

    move-result-object v0

    .line 482
    .local v0, "delegatorPackageName":Ljava/lang/String;
    if-nez v0, :cond_f

    .line 483
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v0

    .line 485
    :cond_f
    iget-object v1, p0, Landroid/view/HandwritingInitiator;->mImm:Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {v1, p1, v0}, Landroid/view/inputmethod/InputMethodManager;->acceptStylusHandwritingDelegation(Landroid/view/View;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 486
    invoke-direct {p0, p1}, Landroid/view/HandwritingInitiator;->onDelegationAccepted(Landroid/view/View;)V

    .line 487
    const/4 v1, 0x1

    return v1

    .line 489
    :cond_1c
    const/4 v1, 0x0

    return v1
.end method


# virtual methods
.method public blacklist clearFocusedView(Landroid/view/View;)V
    .registers 3
    .param p1, "view"    # Landroid/view/View;

    .line 404
    if-eqz p1, :cond_13

    iget-object v0, p0, Landroid/view/HandwritingInitiator;->mFocusedView:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_7

    goto :goto_13

    .line 407
    :cond_7
    iget-object v0, p0, Landroid/view/HandwritingInitiator;->mFocusedView:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p1, :cond_12

    .line 408
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/view/HandwritingInitiator;->mFocusedView:Ljava/lang/ref/WeakReference;

    .line 410
    :cond_12
    return-void

    .line 405
    :cond_13
    :goto_13
    return-void
.end method

.method public blacklist onDelegateViewFocused(Landroid/view/View;)V
    .registers 3
    .param p1, "view"    # Landroid/view/View;

    .line 294
    iget-boolean v0, p0, Landroid/view/HandwritingInitiator;->mInitiateWithoutConnection:Z

    if-eqz v0, :cond_7

    .line 295
    invoke-virtual {p0, p1}, Landroid/view/HandwritingInitiator;->onEditorFocused(Landroid/view/View;)V

    .line 297
    :cond_7
    invoke-direct {p0}, Landroid/view/HandwritingInitiator;->getConnectedView()Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_10

    .line 298
    invoke-virtual {p0, p1}, Landroid/view/HandwritingInitiator;->tryAcceptStylusHandwritingDelegation(Landroid/view/View;)Z

    .line 300
    :cond_10
    return-void
.end method

.method public blacklist onEditorFocused(Landroid/view/View;)V
    .registers 4
    .param p1, "view"    # Landroid/view/View;

    .line 349
    iget-boolean v0, p0, Landroid/view/HandwritingInitiator;->mInitiateWithoutConnection:Z

    if-nez v0, :cond_5

    .line 350
    return-void

    .line 353
    :cond_5
    invoke-virtual {p1}, Landroid/view/View;->isAutoHandwritingEnabled()Z

    move-result v0

    if-nez v0, :cond_f

    .line 354
    invoke-virtual {p0, p1}, Landroid/view/HandwritingInitiator;->clearFocusedView(Landroid/view/View;)V

    .line 355
    return-void

    .line 358
    :cond_f
    invoke-direct {p0}, Landroid/view/HandwritingInitiator;->getFocusedView()Landroid/view/View;

    move-result-object v0

    .line 359
    .local v0, "focusedView":Landroid/view/View;
    if-ne v0, p1, :cond_16

    .line 360
    return-void

    .line 362
    :cond_16
    invoke-virtual {p0, p1}, Landroid/view/HandwritingInitiator;->updateFocusedView(Landroid/view/View;)Z

    .line 364
    iget-object v1, p0, Landroid/view/HandwritingInitiator;->mState:Landroid/view/HandwritingInitiator$State;

    if-eqz v1, :cond_34

    iget-object v1, p0, Landroid/view/HandwritingInitiator;->mState:Landroid/view/HandwritingInitiator$State;

    invoke-static {v1}, Landroid/view/HandwritingInitiator$State;->-$$Nest$fgetmPendingFocusedView(Landroid/view/HandwritingInitiator$State;)Ljava/lang/ref/WeakReference;

    move-result-object v1

    if-eqz v1, :cond_34

    iget-object v1, p0, Landroid/view/HandwritingInitiator;->mState:Landroid/view/HandwritingInitiator$State;

    invoke-static {v1}, Landroid/view/HandwritingInitiator$State;->-$$Nest$fgetmPendingFocusedView(Landroid/view/HandwritingInitiator$State;)Ljava/lang/ref/WeakReference;

    move-result-object v1

    .line 365
    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, p1, :cond_34

    .line 366
    invoke-virtual {p0, p1}, Landroid/view/HandwritingInitiator;->startHandwriting(Landroid/view/View;)V

    .line 368
    :cond_34
    return-void
.end method

.method public blacklist onInputConnectionClosed(Landroid/view/View;)V
    .registers 4
    .param p1, "view"    # Landroid/view/View;

    .line 377
    iget-boolean v0, p0, Landroid/view/HandwritingInitiator;->mInitiateWithoutConnection:Z

    if-eqz v0, :cond_b

    invoke-virtual {p1}, Landroid/view/View;->isHandwritingDelegate()Z

    move-result v0

    if-nez v0, :cond_b

    .line 378
    return-void

    .line 380
    :cond_b
    invoke-direct {p0}, Landroid/view/HandwritingInitiator;->getConnectedView()Landroid/view/View;

    move-result-object v0

    .line 381
    .local v0, "connectedView":Landroid/view/View;
    if-nez v0, :cond_12

    return-void

    .line 382
    :cond_12
    if-ne v0, p1, :cond_22

    .line 383
    iget v1, p0, Landroid/view/HandwritingInitiator;->mConnectionCount:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Landroid/view/HandwritingInitiator;->mConnectionCount:I

    .line 384
    iget v1, p0, Landroid/view/HandwritingInitiator;->mConnectionCount:I

    if-nez v1, :cond_25

    .line 385
    invoke-direct {p0}, Landroid/view/HandwritingInitiator;->clearConnectedView()V

    goto :goto_25

    .line 389
    :cond_22
    invoke-direct {p0}, Landroid/view/HandwritingInitiator;->clearConnectedView()V

    .line 391
    :cond_25
    :goto_25
    return-void
.end method

.method public blacklist onInputConnectionCreated(Landroid/view/View;)V
    .registers 5
    .param p1, "view"    # Landroid/view/View;

    .line 310
    iget-boolean v0, p0, Landroid/view/HandwritingInitiator;->mInitiateWithoutConnection:Z

    if-eqz v0, :cond_b

    invoke-virtual {p1}, Landroid/view/View;->isHandwritingDelegate()Z

    move-result v0

    if-nez v0, :cond_b

    .line 312
    return-void

    .line 314
    :cond_b
    invoke-virtual {p1}, Landroid/view/View;->isAutoHandwritingEnabled()Z

    move-result v0

    if-nez v0, :cond_15

    .line 315
    invoke-direct {p0}, Landroid/view/HandwritingInitiator;->clearConnectedView()V

    .line 316
    return-void

    .line 319
    :cond_15
    invoke-direct {p0}, Landroid/view/HandwritingInitiator;->getConnectedView()Landroid/view/View;

    move-result-object v0

    .line 320
    .local v0, "connectedView":Landroid/view/View;
    const/4 v1, 0x1

    if-ne v0, p1, :cond_22

    .line 321
    iget v2, p0, Landroid/view/HandwritingInitiator;->mConnectionCount:I

    add-int/2addr v2, v1

    iput v2, p0, Landroid/view/HandwritingInitiator;->mConnectionCount:I

    goto :goto_5c

    .line 323
    :cond_22
    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v2, p0, Landroid/view/HandwritingInitiator;->mConnectedView:Ljava/lang/ref/WeakReference;

    .line 324
    iput v1, p0, Landroid/view/HandwritingInitiator;->mConnectionCount:I

    .line 326
    iput-boolean v1, p0, Landroid/view/HandwritingInitiator;->mShowHoverIconForConnectedView:Z

    .line 327
    invoke-virtual {p1}, Landroid/view/View;->isHandwritingDelegate()Z

    move-result v1

    if-eqz v1, :cond_3d

    invoke-virtual {p0, p1}, Landroid/view/HandwritingInitiator;->tryAcceptStylusHandwritingDelegation(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_3d

    .line 332
    const/4 v1, 0x0

    iput-boolean v1, p0, Landroid/view/HandwritingInitiator;->mShowHoverIconForConnectedView:Z

    .line 333
    return-void

    .line 335
    :cond_3d
    iget-boolean v1, p0, Landroid/view/HandwritingInitiator;->mInitiateWithoutConnection:Z

    if-nez v1, :cond_5c

    iget-object v1, p0, Landroid/view/HandwritingInitiator;->mState:Landroid/view/HandwritingInitiator$State;

    if-eqz v1, :cond_5c

    iget-object v1, p0, Landroid/view/HandwritingInitiator;->mState:Landroid/view/HandwritingInitiator$State;

    invoke-static {v1}, Landroid/view/HandwritingInitiator$State;->-$$Nest$fgetmPendingConnectedView(Landroid/view/HandwritingInitiator$State;)Ljava/lang/ref/WeakReference;

    move-result-object v1

    if-eqz v1, :cond_5c

    iget-object v1, p0, Landroid/view/HandwritingInitiator;->mState:Landroid/view/HandwritingInitiator$State;

    invoke-static {v1}, Landroid/view/HandwritingInitiator$State;->-$$Nest$fgetmPendingConnectedView(Landroid/view/HandwritingInitiator$State;)Ljava/lang/ref/WeakReference;

    move-result-object v1

    .line 337
    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, p1, :cond_5c

    .line 338
    invoke-virtual {p0, p1}, Landroid/view/HandwritingInitiator;->startHandwriting(Landroid/view/View;)V

    .line 341
    :cond_5c
    :goto_5c
    return-void
.end method

.method public blacklist onResolvePointerIcon(Landroid/content/Context;Landroid/view/MotionEvent;)Landroid/view/PointerIcon;
    .registers 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "event"    # Landroid/view/MotionEvent;

    .line 560
    invoke-direct {p0, p2}, Landroid/view/HandwritingInitiator;->findHoverView(Landroid/view/MotionEvent;)Landroid/view/View;

    move-result-object v0

    .line 561
    .local v0, "hoverView":Landroid/view/View;
    const/4 v1, 0x0

    if-eqz v0, :cond_28

    invoke-static {v0}, Landroid/view/HandwritingInitiator;->shouldTriggerStylusHandwritingForView(Landroid/view/View;)Z

    move-result v2

    if-nez v2, :cond_e

    goto :goto_28

    .line 565
    :cond_e
    iget-boolean v2, p0, Landroid/view/HandwritingInitiator;->mShowHoverIconForConnectedView:Z

    const/16 v3, 0x3fe

    if-eqz v2, :cond_19

    .line 566
    invoke-static {p1, v3}, Landroid/view/PointerIcon;->getSystemIcon(Landroid/content/Context;I)Landroid/view/PointerIcon;

    move-result-object v1

    return-object v1

    .line 569
    :cond_19
    invoke-direct {p0}, Landroid/view/HandwritingInitiator;->getConnectedOrFocusedView()Landroid/view/View;

    move-result-object v2

    if-eq v0, v2, :cond_27

    .line 573
    const/4 v1, 0x1

    iput-boolean v1, p0, Landroid/view/HandwritingInitiator;->mShowHoverIconForConnectedView:Z

    .line 574
    invoke-static {p1, v3}, Landroid/view/PointerIcon;->getSystemIcon(Landroid/content/Context;I)Landroid/view/PointerIcon;

    move-result-object v1

    return-object v1

    .line 576
    :cond_27
    return-object v1

    .line 562
    :cond_28
    :goto_28
    return-object v1
.end method

.method public blacklist onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 14
    .param p1, "motionEvent"    # Landroid/view/MotionEvent;

    .line 172
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 173
    .local v0, "maskedAction":I
    const/4 v1, 0x1

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_16a

    :pswitch_9
    goto/16 :goto_169

    .line 184
    :pswitch_b
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v3

    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v3

    .line 185
    .local v3, "pointerId":I
    iget-object v4, p0, Landroid/view/HandwritingInitiator;->mState:Landroid/view/HandwritingInitiator$State;

    if-eqz v4, :cond_1f

    iget-object v4, p0, Landroid/view/HandwritingInitiator;->mState:Landroid/view/HandwritingInitiator$State;

    invoke-static {v4}, Landroid/view/HandwritingInitiator$State;->-$$Nest$fgetmStylusPointerId(Landroid/view/HandwritingInitiator$State;)I

    move-result v4

    if-eq v3, v4, :cond_143

    .line 187
    :cond_1f
    return v2

    .line 204
    .end local v3    # "pointerId":I
    :pswitch_20
    iget-object v3, p0, Landroid/view/HandwritingInitiator;->mState:Landroid/view/HandwritingInitiator$State;

    if-nez v3, :cond_25

    .line 205
    return v2

    .line 210
    :cond_25
    iget-object v3, p0, Landroid/view/HandwritingInitiator;->mState:Landroid/view/HandwritingInitiator$State;

    invoke-static {v3}, Landroid/view/HandwritingInitiator$State;->-$$Nest$fgetmShouldInitHandwriting(Landroid/view/HandwritingInitiator$State;)Z

    move-result v3

    if-eqz v3, :cond_13c

    iget-object v3, p0, Landroid/view/HandwritingInitiator;->mState:Landroid/view/HandwritingInitiator$State;

    invoke-static {v3}, Landroid/view/HandwritingInitiator$State;->-$$Nest$fgetmExceedHandwritingSlop(Landroid/view/HandwritingInitiator$State;)Z

    move-result v3

    if-eqz v3, :cond_37

    goto/16 :goto_13c

    .line 214
    :cond_37
    nop

    .line 215
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v3

    iget-object v5, p0, Landroid/view/HandwritingInitiator;->mState:Landroid/view/HandwritingInitiator$State;

    invoke-static {v5}, Landroid/view/HandwritingInitiator$State;->-$$Nest$fgetmStylusDownTimeInMillis(Landroid/view/HandwritingInitiator$State;)J

    move-result-wide v5

    sub-long/2addr v3, v5

    .line 216
    .local v3, "timeElapsed":J
    iget-wide v5, p0, Landroid/view/HandwritingInitiator;->mHandwritingTimeoutInMillis:J

    cmp-long v5, v3, v5

    if-lez v5, :cond_55

    .line 217
    iget-object v1, p0, Landroid/view/HandwritingInitiator;->mState:Landroid/view/HandwritingInitiator$State;

    invoke-static {v1, v2}, Landroid/view/HandwritingInitiator$State;->-$$Nest$fputmShouldInitHandwriting(Landroid/view/HandwritingInitiator$State;Z)V

    .line 218
    iget-object v1, p0, Landroid/view/HandwritingInitiator;->mState:Landroid/view/HandwritingInitiator$State;

    invoke-static {v1}, Landroid/view/HandwritingInitiator$State;->-$$Nest$fgetmHandled(Landroid/view/HandwritingInitiator$State;)Z

    move-result v1

    return v1

    .line 221
    :cond_55
    iget-object v5, p0, Landroid/view/HandwritingInitiator;->mState:Landroid/view/HandwritingInitiator$State;

    invoke-static {v5}, Landroid/view/HandwritingInitiator$State;->-$$Nest$fgetmStylusPointerId(Landroid/view/HandwritingInitiator$State;)I

    move-result v5

    invoke-virtual {p1, v5}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v5

    .line 222
    .local v5, "pointerIndex":I
    invoke-virtual {p1, v5}, Landroid/view/MotionEvent;->getX(I)F

    move-result v6

    .line 223
    .local v6, "x":F
    invoke-virtual {p1, v5}, Landroid/view/MotionEvent;->getY(I)F

    move-result v7

    .line 224
    .local v7, "y":F
    iget-object v8, p0, Landroid/view/HandwritingInitiator;->mState:Landroid/view/HandwritingInitiator$State;

    invoke-static {v8}, Landroid/view/HandwritingInitiator$State;->-$$Nest$fgetmStylusDownX(Landroid/view/HandwritingInitiator$State;)F

    move-result v8

    iget-object v9, p0, Landroid/view/HandwritingInitiator;->mState:Landroid/view/HandwritingInitiator$State;

    invoke-static {v9}, Landroid/view/HandwritingInitiator$State;->-$$Nest$fgetmStylusDownY(Landroid/view/HandwritingInitiator$State;)F

    move-result v9

    invoke-direct {p0, v6, v7, v8, v9}, Landroid/view/HandwritingInitiator;->largerThanTouchSlop(FFFF)Z

    move-result v8

    if-eqz v8, :cond_135

    .line 225
    iget-object v8, p0, Landroid/view/HandwritingInitiator;->mState:Landroid/view/HandwritingInitiator$State;

    invoke-static {v8, v1}, Landroid/view/HandwritingInitiator$State;->-$$Nest$fputmExceedHandwritingSlop(Landroid/view/HandwritingInitiator$State;Z)V

    .line 226
    iget-object v8, p0, Landroid/view/HandwritingInitiator;->mState:Landroid/view/HandwritingInitiator$State;

    invoke-static {v8}, Landroid/view/HandwritingInitiator$State;->-$$Nest$fgetmStylusDownX(Landroid/view/HandwritingInitiator$State;)F

    move-result v8

    iget-object v9, p0, Landroid/view/HandwritingInitiator;->mState:Landroid/view/HandwritingInitiator$State;

    invoke-static {v9}, Landroid/view/HandwritingInitiator$State;->-$$Nest$fgetmStylusDownY(Landroid/view/HandwritingInitiator$State;)F

    move-result v9

    invoke-direct {p0, v8, v9, v2}, Landroid/view/HandwritingInitiator;->findBestCandidateView(FFZ)Landroid/view/View;

    move-result-object v8

    .line 228
    .local v8, "candidateView":Landroid/view/View;
    if-eqz v8, :cond_135

    invoke-virtual {v8}, Landroid/view/View;->isEnabled()Z

    move-result v9

    if-eqz v9, :cond_135

    .line 229
    invoke-virtual {v8}, Landroid/view/View;->hasFocus()Z

    move-result v9

    .line 230
    .local v9, "candidateHasFocus":Z
    invoke-virtual {v8}, Landroid/view/View;->isStylusHandwritingAvailable()Z

    move-result v10

    if-nez v10, :cond_a6

    .line 231
    iget-object v1, p0, Landroid/view/HandwritingInitiator;->mState:Landroid/view/HandwritingInitiator$State;

    invoke-static {v1, v2}, Landroid/view/HandwritingInitiator$State;->-$$Nest$fputmShouldInitHandwriting(Landroid/view/HandwritingInitiator$State;Z)V

    .line 232
    return v2

    .line 233
    :cond_a6
    invoke-static {v8}, Landroid/view/HandwritingInitiator;->shouldShowHandwritingUnavailableMessageForView(Landroid/view/View;)Z

    move-result v10

    if-eqz v10, :cond_f9

    .line 234
    instance-of v10, v8, Landroid/widget/TextView;

    if-eqz v10, :cond_bd

    move-object v10, v8

    check-cast v10, Landroid/widget/TextView;

    .line 235
    .local v10, "tv":Landroid/widget/TextView;
    invoke-virtual {v10}, Landroid/widget/TextView;->isAnyPasswordInputType()Z

    move-result v11

    if-eqz v11, :cond_bd

    .line 236
    const v11, 0x1040384

    goto :goto_c0

    .line 237
    .end local v10    # "tv":Landroid/widget/TextView;
    :cond_bd
    const v11, 0x1040383

    :goto_c0
    move v10, v11

    .line 238
    .local v10, "messagesResId":I
    invoke-virtual {v8}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v11

    invoke-static {v11, v10, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v11

    .line 239
    invoke-virtual {v11}, Landroid/widget/Toast;->show()V

    .line 240
    invoke-virtual {v8}, Landroid/view/View;->hasFocus()Z

    move-result v11

    if-nez v11, :cond_d5

    .line 241
    invoke-direct {p0, v8}, Landroid/view/HandwritingInitiator;->requestFocusWithoutReveal(Landroid/view/View;)V

    .line 243
    :cond_d5
    iget-object v11, p0, Landroid/view/HandwritingInitiator;->mImm:Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {v11, v8, v2}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    .line 244
    iget-object v11, p0, Landroid/view/HandwritingInitiator;->mState:Landroid/view/HandwritingInitiator$State;

    invoke-static {v11, v1}, Landroid/view/HandwritingInitiator$State;->-$$Nest$fputmHandled(Landroid/view/HandwritingInitiator$State;Z)V

    .line 245
    iget-object v1, p0, Landroid/view/HandwritingInitiator;->mState:Landroid/view/HandwritingInitiator$State;

    invoke-static {v1, v2}, Landroid/view/HandwritingInitiator$State;->-$$Nest$fputmShouldInitHandwriting(Landroid/view/HandwritingInitiator$State;Z)V

    .line 246
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    const v2, 0xff00

    and-int/2addr v1, v2

    or-int/lit8 v1, v1, 0x3

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->setAction(I)V

    .line 249
    invoke-virtual {v8}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    .line 250
    .end local v10    # "messagesResId":I
    goto :goto_135

    :cond_f9
    invoke-direct {p0}, Landroid/view/HandwritingInitiator;->getConnectedOrFocusedView()Landroid/view/View;

    move-result-object v1

    if-ne v8, v1, :cond_108

    .line 251
    if-nez v9, :cond_104

    .line 252
    invoke-direct {p0, v8}, Landroid/view/HandwritingInitiator;->requestFocusWithoutReveal(Landroid/view/View;)V

    .line 254
    :cond_104
    invoke-virtual {p0, v8}, Landroid/view/HandwritingInitiator;->startHandwriting(Landroid/view/View;)V

    goto :goto_135

    .line 255
    :cond_108
    invoke-virtual {v8}, Landroid/view/View;->getHandwritingDelegatorCallback()Ljava/lang/Runnable;

    move-result-object v1

    if-eqz v1, :cond_112

    .line 256
    invoke-direct {p0, v8}, Landroid/view/HandwritingInitiator;->prepareDelegation(Landroid/view/View;)V

    goto :goto_135

    .line 258
    :cond_112
    iget-boolean v1, p0, Landroid/view/HandwritingInitiator;->mInitiateWithoutConnection:Z

    if-eqz v1, :cond_126

    .line 259
    if-nez v9, :cond_135

    .line 261
    iget-object v1, p0, Landroid/view/HandwritingInitiator;->mState:Landroid/view/HandwritingInitiator$State;

    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, v8}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-static {v1, v2}, Landroid/view/HandwritingInitiator$State;->-$$Nest$fputmPendingFocusedView(Landroid/view/HandwritingInitiator$State;Ljava/lang/ref/WeakReference;)V

    .line 262
    invoke-direct {p0, v8}, Landroid/view/HandwritingInitiator;->requestFocusWithoutReveal(Landroid/view/View;)V

    goto :goto_135

    .line 265
    :cond_126
    iget-object v1, p0, Landroid/view/HandwritingInitiator;->mState:Landroid/view/HandwritingInitiator$State;

    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, v8}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-static {v1, v2}, Landroid/view/HandwritingInitiator$State;->-$$Nest$fputmPendingConnectedView(Landroid/view/HandwritingInitiator$State;Ljava/lang/ref/WeakReference;)V

    .line 266
    if-nez v9, :cond_135

    .line 267
    invoke-direct {p0, v8}, Landroid/view/HandwritingInitiator;->requestFocusWithoutReveal(Landroid/view/View;)V

    .line 273
    .end local v8    # "candidateView":Landroid/view/View;
    .end local v9    # "candidateHasFocus":Z
    :cond_135
    :goto_135
    iget-object v1, p0, Landroid/view/HandwritingInitiator;->mState:Landroid/view/HandwritingInitiator$State;

    invoke-static {v1}, Landroid/view/HandwritingInitiator$State;->-$$Nest$fgetmHandled(Landroid/view/HandwritingInitiator$State;)Z

    move-result v1

    return v1

    .line 211
    .end local v3    # "timeElapsed":J
    .end local v5    # "pointerIndex":I
    .end local v6    # "x":F
    .end local v7    # "y":F
    :cond_13c
    :goto_13c
    iget-object v1, p0, Landroid/view/HandwritingInitiator;->mState:Landroid/view/HandwritingInitiator$State;

    invoke-static {v1}, Landroid/view/HandwritingInitiator$State;->-$$Nest$fgetmHandled(Landroid/view/HandwritingInitiator$State;)Z

    move-result v1

    return v1

    .line 194
    :cond_143
    :pswitch_143
    iget-object v3, p0, Landroid/view/HandwritingInitiator;->mState:Landroid/view/HandwritingInitiator$State;

    if-eqz v3, :cond_156

    .line 195
    iget-object v3, p0, Landroid/view/HandwritingInitiator;->mState:Landroid/view/HandwritingInitiator$State;

    invoke-static {v3, v2}, Landroid/view/HandwritingInitiator$State;->-$$Nest$fputmShouldInitHandwriting(Landroid/view/HandwritingInitiator$State;Z)V

    .line 196
    iget-object v3, p0, Landroid/view/HandwritingInitiator;->mState:Landroid/view/HandwritingInitiator$State;

    invoke-static {v3}, Landroid/view/HandwritingInitiator$State;->-$$Nest$fgetmHandled(Landroid/view/HandwritingInitiator$State;)Z

    move-result v3

    if-nez v3, :cond_156

    .line 199
    iput-boolean v1, p0, Landroid/view/HandwritingInitiator;->mShowHoverIconForConnectedView:Z

    .line 202
    :cond_156
    return v2

    .line 176
    :pswitch_157
    const/4 v1, 0x0

    iput-object v1, p0, Landroid/view/HandwritingInitiator;->mState:Landroid/view/HandwritingInitiator$State;

    .line 177
    invoke-virtual {p1}, Landroid/view/MotionEvent;->isStylusPointer()Z

    move-result v3

    if-nez v3, :cond_161

    .line 179
    return v2

    .line 181
    :cond_161
    new-instance v3, Landroid/view/HandwritingInitiator$State;

    invoke-direct {v3, p1, v1}, Landroid/view/HandwritingInitiator$State;-><init>(Landroid/view/MotionEvent;Landroid/view/HandwritingInitiator$State-IA;)V

    iput-object v3, p0, Landroid/view/HandwritingInitiator;->mState:Landroid/view/HandwritingInitiator$State;

    .line 182
    nop

    .line 275
    :goto_169
    return v2

    :pswitch_data_16a
    .packed-switch 0x0
        :pswitch_157
        :pswitch_143
        :pswitch_20
        :pswitch_143
        :pswitch_9
        :pswitch_157
        :pswitch_b
    .end packed-switch
.end method

.method public blacklist startHandwriting(Landroid/view/View;)V
    .registers 4
    .param p1, "view"    # Landroid/view/View;

    .line 436
    iget-object v0, p0, Landroid/view/HandwritingInitiator;->mImm:Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {v0, p1}, Landroid/view/inputmethod/InputMethodManager;->startStylusHandwriting(Landroid/view/View;)V

    .line 437
    iget-object v0, p0, Landroid/view/HandwritingInitiator;->mState:Landroid/view/HandwritingInitiator$State;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/view/HandwritingInitiator$State;->-$$Nest$fputmHandled(Landroid/view/HandwritingInitiator$State;Z)V

    .line 438
    iget-object v0, p0, Landroid/view/HandwritingInitiator;->mState:Landroid/view/HandwritingInitiator$State;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/view/HandwritingInitiator$State;->-$$Nest$fputmShouldInitHandwriting(Landroid/view/HandwritingInitiator$State;Z)V

    .line 439
    iput-boolean v1, p0, Landroid/view/HandwritingInitiator;->mShowHoverIconForConnectedView:Z

    .line 440
    instance-of v0, p1, Landroid/widget/TextView;

    if-eqz v0, :cond_1d

    .line 441
    move-object v0, p1

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->hideHint()V

    .line 443
    :cond_1d
    return-void
.end method

.method public blacklist tryAcceptStylusHandwritingDelegation(Landroid/view/View;)Z
    .registers 3
    .param p1, "view"    # Landroid/view/View;

    .line 471
    invoke-static {}, Landroid/view/inputmethod/Flags;->useZeroJankProxy()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 472
    invoke-direct {p0, p1}, Landroid/view/HandwritingInitiator;->tryAcceptStylusHandwritingDelegationAsync(Landroid/view/View;)V

    .line 476
    const/4 v0, 0x0

    return v0

    .line 474
    :cond_b
    invoke-direct {p0, p1}, Landroid/view/HandwritingInitiator;->tryAcceptStylusHandwritingDelegationInternal(Landroid/view/View;)Z

    move-result v0

    return v0
.end method

.method public blacklist updateFocusedView(Landroid/view/View;)Z
    .registers 5
    .param p1, "view"    # Landroid/view/View;

    .line 418
    invoke-virtual {p1}, Landroid/view/View;->shouldInitiateHandwriting()Z

    move-result v0

    if-nez v0, :cond_b

    .line 419
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/view/HandwritingInitiator;->mFocusedView:Ljava/lang/ref/WeakReference;

    .line 420
    const/4 v0, 0x0

    return v0

    .line 423
    :cond_b
    invoke-direct {p0}, Landroid/view/HandwritingInitiator;->getFocusedView()Landroid/view/View;

    move-result-object v0

    .line 424
    .local v0, "focusedView":Landroid/view/View;
    const/4 v1, 0x1

    if-eq v0, p1, :cond_1b

    .line 425
    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v2, p0, Landroid/view/HandwritingInitiator;->mFocusedView:Ljava/lang/ref/WeakReference;

    .line 427
    iput-boolean v1, p0, Landroid/view/HandwritingInitiator;->mShowHoverIconForConnectedView:Z

    .line 430
    :cond_1b
    return v1
.end method

.method public blacklist updateHandwritingAreasForView(Landroid/view/View;)V
    .registers 3
    .param p1, "view"    # Landroid/view/View;

    .line 530
    iget-object v0, p0, Landroid/view/HandwritingInitiator;->mHandwritingAreasTracker:Landroid/view/HandwritingInitiator$HandwritingAreaTracker;

    invoke-virtual {v0, p1}, Landroid/view/HandwritingInitiator$HandwritingAreaTracker;->updateHandwritingAreaForView(Landroid/view/View;)V

    .line 531
    return-void
.end method
